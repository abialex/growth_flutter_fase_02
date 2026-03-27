# Growth Flutter — Fase 02

Proyecto Flutter que demuestra una arquitectura limpia y escalable centrada en el manejo de red, errores y estado reactivo sin depender de frameworks pesados de gestión de estado.

---

## Arquitectura general

```
lib/
├── core/
│   ├── container.dart               # Inyección de dependencias (GetIt)
│   ├── errors/
│   │   └── failures.dart            # Capa de Failures (dominio)
│   └── utils/
│       └── network_handler_mixin.dart  # Mixin de manejo de errores de red
├── data/
│   ├── models/                      # Modelos *Response (Freezed + JSON)
│   │   ├── auth/
│   │   ├── cart/
│   │   └── user/
│   └── services/
│       └── fake_store_api_service.dart  # Servicio que consume la API
└── main.dart                        # Entry point + páginas (part files)
    pages/
    ├── login_page.dart
    ├── carts_page.dart
    ├── users_page.dart
    └── shared_widgets.dart

packages/
└── network_manager/                 # Paquete local reutilizable
```

---

## network\_manager — paquete local

El paquete `network_manager` vive en `packages/network_manager` y es **independiente del proyecto principal**, lo que permite reutilizarlo en cualquier otra app.

### Contrato (`AppNetworkClient`)

Define la interfaz abstracta de red:

```dart
abstract class AppNetworkClient {
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters});
  Future<dynamic> post(String path, {dynamic data, Map<String, dynamic>? queryParameters});
  Future<dynamic> put(String path, {dynamic data, Map<String, dynamic>? queryParameters});
  Future<dynamic> delete(String path, {dynamic data, Map<String, dynamic>? queryParameters});
  Future<dynamic> patch(String path, {dynamic data, Map<String, dynamic>? queryParameters});
}
```

El contrato permite conectar **cualquier implementación HTTP** (Dio, http, Retrofit, etc.) sin cambiar el resto del proyecto.

### Implementación con Dio (`AppDioNetworkClient`)

La implementación concreta usa Dio e incluye:

- Configuración de `baseUrl`, timeouts, headers por defecto.
- Soporte para `Bearer Token`, `API Key`, parámetros dinámicos y refresh token.
- Logging de requests/responses en modo debug con **Talker** (ver sección siguiente).
- Dos interceptores propios:
  - `DioInterceptorHeaderHandler` — inyecta el token de autorización y notifica cambios de carga.
  - `DioInterceptorErrorHandler` — maneja errores globales (401 → callback `onUnauthorized`).

### Logging con `talker_dio_logger`

Cuando `isDebug: true`, el cliente registra un interceptor de `TalkerDioLogger` que imprime en consola toda la actividad HTTP de forma estructurada y legible. La configuración define exactamente qué se muestra:

```dart
TalkerDioLogger(
  talker: talker,
  settings: const TalkerDioLoggerSettings(
    printRequestHeaders:  true,   // headers enviados
    printResponseHeaders: true,   // headers recibidos
    printRequestData:     true,   // body del request
    printResponseData:    true,   // body de la respuesta
    printErrorData:       true,   // body del error
    printErrorMessage:    true,   // mensaje del error
  ),
)
```

Cada flag es independiente, por lo que en producción se puede deshabilitar por completo pasando `isDebug: false`, o ajustar qué campos se exponen según el entorno (por ejemplo, omitir `printRequestHeaders` si contiene tokens sensibles).

### Instanciación con GetIt

El cliente se registra en `core/container.dart` con GetIt, inyectando `AppDioNetworkClient` donde el contrato espera un `AppNetworkClient`:

```dart
getIt.registerSingleton<AppNetworkClient>(
  AppDioNetworkClient(baseUrl: 'https://fakestoreapi.com', isDebug: true),
);
getIt.registerSingleton(FakeStoreApiService(getIt<AppNetworkClient>()));
```

---

## Errores de red (`AppNetworkException`)

El paquete define una jerarquía de excepciones propia:

```
AppNetworkException
├── UnauthorizedException   (401)
├── BadRequestException     (400)
└── ServerException         (5xx)
```

Estas excepciones se lanzan internamente desde `AppDioNetworkClient` y son capturadas por el `NetworkHandlerMixin`.

---

## Capa de Failures (dominio)

Independiente del paquete de red, `core/errors/failures.dart` define los **Failures** del dominio:

```dart
abstract class Failure { final String message; final int? code; }

class ServerFailure     extends Failure { ... }
class CacheFailure      extends Failure { ... }
class NetworkFailure    extends Failure { ... }  // "No hay conexión a internet"
class ValidationFailure extends Failure { ... }
```

Esta separación permite que la UI y la lógica de negocio dependan de `Failure` (dominio), **nunca** de `AppNetworkException` (infraestructura).

---

## `NetworkHandlerMixin` — puente entre red y dominio

El mixin `NetworkHandlerMixin` actúa como la capa traductora entre los errores del paquete de red y los Failures del dominio:

```dart
mixin NetworkHandlerMixin {
  Future<Either<Failure, T>> runNetworkCall<T>(Future<T> Function() call) async {
    try {
      return Right(await call());
    } on AppNetworkException catch (e) {
      if (e is UnauthorizedException) return Left(ServerFailure('No autorizado', code: e.statusCode));
      if (e is BadRequestException)   return Left(ValidationFailure('Error de formato'));
      return Left(ServerFailure(e.message ?? 'Error de servidor', code: e.statusCode));
    } catch (e) {
      return Left(ValidationFailure('error'));
    }
  }
}
```

**Por qué esta capa extra es valiosa:**
Cada microservicio puede tener un estándar de respuesta JSON diferente. Al pasar por `NetworkHandlerMixin`, cada servicio puede personalizar cómo mapea sus errores específicos a un `Failure` concreto, sin que la UI tenga que saber nada del protocolo HTTP subyacente.

El servicio simplemente usa el mixin:

```dart
class FakeStoreApiService with NetworkHandlerMixin {
  final AppNetworkClient _client;
  FakeStoreApiService(this._client);

  Future<Either<Failure, AuthModelResponse>> login({...}) =>
      runNetworkCall(() async {
        final data = await _client.post('/auth/login', data: {...});
        return AuthModelResponse.fromJson(data);
      });
}
```

---

## Modelos `*Response`

Todos los modelos de datos terminan en `Response` (ej. `AuthModelResponse`, `UserModelResponse`) para indicar que son representaciones crudas del JSON de la API, **listos para convertirse a entidades de dominio**. Se generan con **Freezed** + **json\_serializable**:

```dart
@freezed
class AuthModelResponse with _$AuthModelResponse {
  const factory AuthModelResponse({required String token}) = _AuthModelResponse;
  factory AuthModelResponse.fromJson(Map<String, dynamic> json) => _$AuthModelResponseFromJson(json);
}
```

---

## UI — `main.dart` y `part` files

La UI principal está en `main.dart` pero dividida en **4 archivos `part`** para reducir las líneas de código por archivo y mantener la legibilidad:

```
main.dart          → HomePage (PageView + AppBar + indicadores)
pages/
├── login_page.dart     → _LoginPage
├── carts_page.dart     → _CartsPage
├── users_page.dart     → _UsersPage
└── shared_widgets.dart → widgets reutilizables
```

### Estado reactivo con `ValueNotifier` + `ValueListenableBuilder`

En lugar de `Obx` de GetX, el proyecto usa `ValueNotifier<ViewState<T>>` combinado con `ValueListenableBuilder`, que es el equivalente nativo de Flutter:

```dart
// Declaración
final _loginState = ValueNotifier<ViewState<AuthModelResponse>>(ViewState.loading());

// Actualización (equivalente a controller.value = ...)
_loginState.value = result.fold(
  (failure) => ViewState.error(failure),
  (auth)    => ViewState.success(auth),
);

// Escucha en la UI (equivalente a Obx(() => ...))
ValueListenableBuilder<ViewState<AuthModelResponse>>(
  valueListenable: _loginState,
  builder: (context, state, _) => _LoginPage(
    loading: state.loading,
    auth: state.data,
    error: state.error,
  ),
);
```

`ViewState<T>` es un contenedor genérico de estado:

```dart
class ViewState<T> {
  final bool loading;
  final T? data;
  final Failure? error;

  factory ViewState.loading() => ViewState._(loading: true);
  factory ViewState.success(T data) => ViewState._(data: data);
  factory ViewState.error(Failure error) => ViewState._(error: error);
}
```

---

## Dependencias principales

| Paquete | Uso |
|---|---|
| `dio` | Cliente HTTP (dentro de `network_manager`) |
| `talker` + `talker_dio_logger` | Logging de red en debug |
| `dartz` | Tipo `Either<L, R>` para manejo funcional de errores |
| `get_it` | Inyección de dependencias (service locator) |
| `freezed` + `freezed_annotation` | Modelos inmutables con generación de código |
| `json_serializable` + `json_annotation` | Serialización JSON |
| `flutter_lints` | Análisis estático |

---

## Pre-commit hook

El proyecto incluye un hook de pre-commit en `.githooks/pre-commit` que:

1. Detecta automáticamente si se usa FVM.
2. Analiza los archivos `.dart` staged (excluye `.freezed.dart` y `.g.dart`).
3. Ejecuta `dart analyze` con salida estructurada.
4. Genera reportes detallados en `.claude/dart_reviews/`.
5. **Bloquea el commit** si existen errores o advertencias.

Para activarlo:

```bash
git config core.hooksPath .githooks
```

---

## Herramientas utilizadas

- **[Claude Code](https://claude.ai/code)** — Asistente de ingeniería de software usado durante el desarrollo para generar código, revisar arquitectura y documentar el proyecto.
- **Skills de Claude Code** — Skills personalizados (`/buenas-practicas`, `/review`) para revisión de código Flutter contra estándares del proyecto.
- **Pre-commit hook** — Hook Bash configurado en `.githooks/` para garantizar calidad de código antes de cada commit mediante análisis estático con `dart analyze`.
