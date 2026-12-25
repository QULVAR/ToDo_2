from rest_framework.exceptions import ValidationError
from rest_framework.response import Response
from rest_framework.views import exception_handler


def api_exception_handler(exc, context):
    response = exception_handler(exc, context)
    if response is None:
        return Response({"code": "server_error"}, status=500)

    if isinstance(exc, ValidationError):
        fields = exc.get_codes()
        if not isinstance(fields, dict):
            fields = {"non_field_errors": fields}
        response.data = {
            "code": "validation_error",
            "fields": {
                key: value if isinstance(value, list) else [value]
                for key, value in fields.items()
            },
        }
    else:
        codes = {
            400: "parse_error",
            401: "authentication_failed",
            403: "permission_denied",
            404: "not_found",
            405: "method_not_allowed",
            406: "not_acceptable",
            415: "unsupported_media_type",
        }
        response.data = {"code": codes.get(response.status_code, "request_error")}
    return response
