# ToDo_2 · REST API

## Локальный запуск

Из корня репозитория в Bash (проверено на Python 3.15.2) выполните

```bash
cd server
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
export DJANGO_SECRET_KEY="$(python -c 'import secrets; print(secrets.token_urlsafe(64))')"
python manage.py migrate
python manage.py runserver 127.0.0.1:8000
```

Переменную ключа задайте один раз на сеанс. Для сохранения токенов после перезапуска передавайте один и тот же приватный ключ всем процессам через окружение. Без переменной Django создаёт случайный ключ на время жизни процесса. Не добавляйте ключ в Git.

База — SQLite, файл `server/db.sqlite3`. Миграция `main.0002` добавляет уникальность пары владельца и названия. Если в другой копии базы есть точные дубли у одного владельца, перед миграцией сделайте резервную копию и переименуйте дубли. Миграция не удаляет данные автоматически.

Проверки из `server/` в активированном окружении

```bash
python manage.py check
python manage.py makemigrations --check --dry-run
python manage.py test
```

## HTTP

Базовый адрес для локальной разработки — `http://127.0.0.1:8000`. Используйте завершающий слеш. Вне локальной разработки передавайте пароли и токены только через HTTPS.

- Для запросов с JSON-телом укажите `Content-Type: application/json`. Можно передать `Accept: application/json`.
- Для защищённых запросов укажите `Authorization: Bearer <access>`. Cookie и CSRF-токен не нужны.
- Access действует 5 минут, refresh — 24 часа. При 401 на защищённом маршруте обновите access и повторите исходный запрос один раз. При 401 на обновлении потребуется новый вход.

| Метод и путь | Bearer | Тело запроса | Успех |
|---|---|---|---|
| POST /api/auth/register/ | нет | username, password, необязательный email | 201, профиль |
| POST /api/auth/login/ | нет | username, password | 200, пара токенов |
| POST /api/auth/refresh/ | нет | refresh | 200, новый access |
| GET /api/auth/me/ | да | — | 200, профиль |
| GET /api/folders/ | да | — | 200, массив своих папок по возрастанию id, возможно [] |
| POST /api/folders/ | да | name, color | 201, папка |
| GET /api/folders/{id}/ | да | — | 200, папка |
| PATCH /api/folders/{id}/ | да | name и/или color | 200, папка целиком |
| DELETE /api/folders/{id}/ | да | — | 204, без тела |

## Пользователь

Пример регистрации

```json
{"username":"demo","password":"Sample-93!river","email":"demo@example.org"}
```

Имя пользователя уникально, до 150 символов, допускаются буквы, цифры и знаки `@ . + - _`. Пароль проверяют валидаторы Django. Минимум 8 символов, запрещены распространённые, полностью цифровые и слишком похожие на данные пользователя пароли. Пробелы по краям пароля значимы.

Ответ регистрации и GET /api/auth/me/ (при отсутствии email возвращается пустая строка)

```json
{"id":1,"username":"demo","email":"demo@example.org"}
```

Вход и пример ответа (токены сокращены)

```json
{"username":"demo","password":"Sample-93!river"}
```

```json
{"refresh":"<refresh>","access":"<access>"}
```

Обновление и ответ. Сохраните прежний refresh.

```json
{"refresh":"<refresh>"}
```

```json
{"access":"<new-access>"}
```

## Папки

POST /api/folders/

```json
{"name":"Работа","color":{"red":255,"green":100,"blue":50,"alpha":1.0}}
```

Ответ создания и чтения по ID

```json
{"id":1,"name":"Работа","userId":1,"color":{"red":255,"green":100,"blue":50,"alpha":1.0}}
```

PATCH /api/folders/1/

```json
{"name":"Проекты"}
```

Ответ PATCH

```json
{"id":1,"name":"Проекты","userId":1,"color":{"red":255,"green":100,"blue":50,"alpha":1.0}}
```

GET /api/folders/ после изменения

```json
[{"id":1,"name":"Проекты","userId":1,"color":{"red":255,"green":100,"blue":50,"alpha":1.0}}]
```

- Сервер назначает id и владельца. Поля `id`, `userId`, `user_id`, `user` при записи запрещены. Во Flutter отправляйте только изменяемые поля, не весь результат `Folder.toJson()`.
- Пробельные символы по краям name удаляются. После этого требуется от 1 до 255 символов. Название уникально у владельца с учётом регистра. «Дом» и «дом» допустимы одновременно.
- При передаче color нужны ровно четыре поля, в том числе при PATCH. red, green, blue — целые 0…255, alpha — число 0…1 включительно. Строки и логические значения недопустимы.
- DELETE каскадно удаляет вложенные списки, задачи и их свойства. Не декодируйте тело ответа 204.

## Ошибки

Для ошибок валидации HTTP 400 поле `fields` сопоставляет каждому проблемному полю массив кодов. Для общей ошибки используется `non_field_errors`. Текст для пользователя выбирает клиент.

```json
{"code":"validation_error","fields":{"name":["unique"]}}
```

| Код в fields | Значение |
|---|---|
| required, null, blank | Поле отсутствует, равно null или содержит пустую строку соответственно |
| invalid | Неверный тип, формат, состав или диапазон значений, включая ошибки color |
| max_length | Превышена длина |
| unique | Занятое имя пользователя или название папки у этого владельца |
| read_only | Попытка записать идентификатор или владельца папки |
| password_too_short, password_too_common | Короткий или распространённый пароль |
| password_entirely_numeric, password_too_similar | Только цифры или сходство с данными пользователя |
| null_characters_not_allowed, surrogate_characters_not_allowed | Недопустимые символы строки |

Для остальных ошибок обработчиков API используйте верхнеуровневый код, например

```json
{"code":"not_found"}
```

| HTTP | code | Значение |
|---|---|---|
| 400 | parse_error | Невалидный JSON |
| 401 | authentication_failed | Неверные учётные данные, отсутствующий или недействительный токен |
| 403 | permission_denied | Отказ проверки разрешений. Для чужих папок всегда 404 |
| 404 | not_found | Папки нет или она чужая |
| 405 | method_not_allowed | Неподдерживаемый метод, например PUT |
| 406 | not_acceptable | Неподдерживаемый Accept |
| 415 | unsupported_media_type | Неподдерживаемый Content-Type тела |
| 500 | server_error | Внутренняя ошибка обработчика |

Для неизвестных кодов и ответов вне маршрутов API предусмотрите общее сообщение по HTTP-статусу.

## Проверка через curl

Выполните последовательно в Bash на свежей базе. Для повторного запуска смените имя пользователя. Пример использует Python для разбора JSON.

```bash
base=http://127.0.0.1:8000/api
json='Content-Type: application/json'
credentials='{"username":"demo","password":"Sample-93!river"}'
field() { python -c 'import json,sys; print(json.load(sys.stdin)[sys.argv[1]])' "$1"; }

curl -sS -H "$json" -d "$credentials" "$base/auth/register/"
tokens=$(curl -sS -H "$json" -d "$credentials" "$base/auth/login/")
refresh=$(field refresh <<< "$tokens")
access=$(curl -sS -H "$json" -d "{\"refresh\":\"$refresh\"}" "$base/auth/refresh/" | field access)
auth="Authorization: Bearer $access"
curl -sS -H "$auth" "$base/auth/me/"

folder=$(curl -sS -H "$auth" -H "$json" -d '{"name":"Работа","color":{"red":255,"green":100,"blue":50,"alpha":1.0}}' "$base/folders/")
id=$(field id <<< "$folder")
curl -sS -H "$auth" "$base/folders/"
curl -sS -H "$auth" "$base/folders/$id/"
curl -sS -X PATCH -H "$auth" -H "$json" -d '{"name":"Проекты"}' "$base/folders/$id/"
curl -i -X DELETE -H "$auth" "$base/folders/$id/"
curl -i -H "$auth" "$base/folders/$id/"
```

Последние две команды должны вернуть 204 и 404 соответственно.
