from unittest.mock import patch

from django.contrib.auth import get_user_model
from rest_framework.test import APITestCase
from rest_framework_simplejwt.tokens import RefreshToken

from .models import Folder, List, Task, TaskProperties

User = get_user_model()
COLOR = {"red": 255, "green": 100, "blue": 50, "alpha": 1.0}
DATA = {"name": "Работа", "color": COLOR}


class ApiTests(APITestCase):
    def assert_error(self, response, field, code):
        self.assertEqual(response.status_code, 400, response.content)
        self.assertEqual(response.json()["code"], "validation_error")
        self.assertIn(code, response.json()["fields"][field])


class AuthTests(ApiTests):
    credentials = {"username": "demo", "password": "Sample-93!river"}

    def test_registration_login_refresh_me(self):
        data = {**self.credentials, "email": "demo@example.org"}
        result = self.client.post("/api/auth/register/", data, format="json")
        self.assertEqual(result.status_code, 201)
        user = User.objects.get(username="demo")
        self.assertTrue(user.check_password(data["password"]))
        profile = {"id": user.pk, "username": "demo", "email": data["email"]}
        self.assertEqual(result.json(), profile)
        self.assert_error(self.client.post("/api/auth/register/", data, format="json"),
                          "username", "unique")
        login = self.client.post("/api/auth/login/", self.credentials, format="json")
        self.assertEqual(login.status_code, 200)
        self.assertEqual(set(login.json()), {"access", "refresh"})
        refresh = {"refresh": login.json()["refresh"]}
        result = self.client.post("/api/auth/refresh/", refresh, format="json")
        self.assertEqual(result.status_code, 200)
        self.assertEqual(set(result.json()), {"access"})
        for token in (login.json()["access"], result.json()["access"]):
            self.client.credentials(HTTP_AUTHORIZATION=f"Bearer {token}")
            self.assertEqual(self.client.get("/api/auth/me/").json(), profile)
        user.delete()
        self.assertEqual(self.client.post("/api/auth/refresh/", refresh, format="json").status_code, 401)

    def test_password_spaces_are_significant(self):
        data = {**self.credentials, "password": " " + self.credentials["password"] + " "}
        for path, status in [("register", 201), ("login", 200)]:
            result = self.client.post(f"/api/auth/{path}/", data, format="json")
            self.assertEqual(result.status_code, status)
        result = self.client.post("/api/auth/login/", self.credentials, format="json")
        self.assertEqual(result.status_code, 401)

    def test_invalid_registration(self):
        for key, value, code in [
            ("username", "bad name", "invalid"), ("username", "", "blank"),
            ("email", "bad", "invalid"), ("password", "123", "password_too_short"),
            ("password", "123456789", "password_entirely_numeric"),
        ]:
            with self.subTest(key=key, value=value):
                data = {**self.credentials, key: value}
                self.assert_error(self.client.post("/api/auth/register/", data, format="json"), key, code)
        self.assertFalse(User.objects.exists())

    def test_invalid_credentials_and_tokens(self):
        for path, data in [("login", self.credentials), ("refresh", {"refresh": "bad"})]:
            result = self.client.post(f"/api/auth/{path}/", data, format="json")
            self.assertEqual(result.status_code, 401)
            self.assertEqual(result.json(), {"code": "authentication_failed"})
        self.client.credentials(HTTP_AUTHORIZATION="Bearer bad")
        self.assertEqual(self.client.get("/api/auth/me/").status_code, 401)

    def test_anonymous(self):
        for method, url in [
            ("get", "auth/me/"), ("get", "folders/"), ("post", "folders/"),
            ("get", "folders/1/"), ("patch", "folders/1/"), ("delete", "folders/1/"),
        ]:
            self.assertEqual(getattr(self.client, method)("/api/" + url).status_code, 401)


class FolderTests(ApiTests):
    @classmethod
    def setUpTestData(cls):
        cls.user = User.objects.create_user(username="owner")
        cls.other = User.objects.create_user(username="other")

    def setUp(self):
        token = RefreshToken.for_user(self.user).access_token
        self.client.credentials(HTTP_AUTHORIZATION=f"Bearer {token}")

    def create(self, **changes):
        return self.client.post("/api/folders/", {**DATA, **changes}, format="json")

    def test_crud_and_cascade(self):
        result = self.create()
        self.assertEqual(result.status_code, 201)
        folder = Folder.objects.get()
        expected = {**DATA, "id": folder.pk, "userId": self.user.pk}
        url = f"/api/folders/{folder.pk}/"
        self.assertEqual(result.json(), expected)
        self.assertEqual(self.client.get(url).json(), expected)
        self.assertEqual(self.client.get("/api/folders/").json(), [expected])
        for changes in [{"name": " Дом "}, {"color": {**COLOR, "alpha": 0.5}}]:
            result = self.client.patch(url, changes, format="json")
            self.assertEqual(result.status_code, 200)
            expected.update(changes)
            expected["name"] = "Дом"
            self.assertEqual(result.json(), expected)
        task_list = List.objects.create(folder=folder, name="List")
        Task.objects.create(list=task_list, name="Task")
        self.assertTrue(TaskProperties.objects.exists())
        self.assertEqual(self.client.delete(url).status_code, 204)
        self.assertEqual(self.client.get(url).status_code, 404)
        for model in (Folder, List, Task, TaskProperties):
            self.assertFalse(model.objects.exists())

    def test_foreign_folder(self):
        folder = Folder.objects.create(user=self.other, **DATA)
        url = f"/api/folders/{folder.pk}/"
        self.assertEqual(self.client.get("/api/folders/").json(), [])
        for result in (self.client.get(url), self.client.patch(url, {"name": "x"}, format="json"),
                       self.client.delete(url)):
            self.assertEqual(result.status_code, 404)
            self.assertEqual(result.json(), {"code": "not_found"})
        folder.refresh_from_db()
        self.assertEqual(folder.name, DATA["name"])
        self.assertEqual(self.create().status_code, 201)

    def test_server_fields(self):
        folder = Folder.objects.create(user=self.user, name="Private")
        for field in ("id", "user", "user_id", "userId"):
            changes = {field: self.other.pk}
            self.assert_error(self.create(**changes), field, "read_only")
            result = self.client.patch(f"/api/folders/{folder.pk}/", changes, format="json")
            self.assert_error(result, field, "read_only")
        folder.refresh_from_db()
        self.assertEqual(folder.user, self.user)
        self.assertEqual(Folder.objects.count(), 1)

    def test_names(self):
        for name, code in [("", "blank"), (" \t ", "blank"), (1, "invalid"),
                           (None, "null"), ("a" * 256, "max_length")]:
            self.assert_error(self.create(name=name), "name", code)
        self.assertEqual(self.create(name="a" * 255).status_code, 201)

    def test_unique_names(self):
        self.assertEqual(self.create().status_code, 201)
        self.assert_error(self.create(name=" Работа "), "name", "unique")
        result = self.create(name="работа")
        self.assertEqual(result.status_code, 201)
        url = f"/api/folders/{result.json()['id']}/"
        self.assert_error(self.client.patch(url, DATA, format="json"), "name", "unique")
        self.assertEqual(self.client.patch(url, {"name": "работа"}, format="json").status_code, 200)

    def test_colors(self):
        for key in COLOR:
            for value in [-1, True, "1", None, 1.1 if key == "alpha" else 256, 2.5]:
                with self.subTest(key=key, value=value):
                    self.assert_error(self.create(color={**COLOR, key: value}), "color", "invalid")
        for color in [[], {}, {**COLOR, "extra": 0}, {"red": 1}]:
            self.assert_error(self.create(color=color), "color", "invalid")
        self.assert_error(self.client.post("/api/folders/", {"name": "x"}, format="json"),
                          "color", "required")

    def test_errors(self):
        result = self.client.post("/api/folders/", "{", content_type="application/json")
        self.assertEqual(result.json(), {"code": "parse_error"})
        self.assertEqual(self.client.put("/api/folders/1/", {}, format="json").status_code, 405)
        with patch("main.views.Folder.objects.filter", side_effect=RuntimeError("private")):
            result = self.client.get("/api/folders/")
            self.assertEqual(result.status_code, 500)
            self.assertEqual(result.json(), {"code": "server_error"})
