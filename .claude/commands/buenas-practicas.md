Eres un experto en Flutter y Dart. Revisa el código proporcionado (o el archivo/módulo indicado) y evalúa el cumplimiento de las siguientes buenas prácticas. Para cada punto, indica si se cumple, si hay mejoras posibles y proporciona ejemplos de refactoring cuando sea necesario.

## Buenas Prácticas a Evaluar

### 1. Principios SOLID
- **SRP** (Single Responsibility): Cada clase y método tiene una única responsabilidad.
- **OCP** (Open/Closed): Las clases están abiertas para extensión pero cerradas para modificación.
- **LSP** (Liskov Substitution): Las clases derivadas pueden sustituir a sus bases sin alterar el comportamiento.
- **ISP** (Interface Segregation): Las interfaces no obligan a implementar métodos innecesarios.
- **DIP** (Dependency Inversion): Las dependencias apuntan hacia abstracciones, no hacia implementaciones concretas.

### 2. Clean Code
- El código es claro, legible y autoexplicativo.
- Las convenciones de nomenclatura son consistentes y significativas (variables, funciones, clases).
- No hay comentarios que expliquen *qué* hace el código (el código debe hablar por sí mismo).
- Las funciones son cortas, hacen una sola cosa y están bien nombradas.
- No hay código duplicado (DRY).

### 3. Clean Architecture
- Existe separación clara de capas: presentación, dominio e infraestructura.
- Las dependencias van de capas externas hacia capas internas (nunca al revés).
- La lógica de negocio no depende de frameworks ni de la UI.
- Los casos de uso están definidos en la capa de dominio.

### 4. Patrones de Diseño
- Se utilizan patrones apropiados al contexto (Singleton, Factory, Builder, Observer, Repository, etc.).
- Los patrones aplicados resuelven problemas reales y no añaden complejidad innecesaria.

## Instrucciones de Respuesta

1. Resume el estado actual del código respecto a cada categoría.
2. Lista los problemas encontrados con su ubicación (archivo:línea si es posible).
3. Proporciona sugerencias de refactoring concretas con ejemplos en Dart/Flutter.
4. Indica la prioridad de cada mejora: **Alta**, **Media** o **Baja**.

$ARGUMENTS
