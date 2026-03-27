Review the code in this Flutter project against the following project requirements. Report clearly which requirements are MET, PARTIALLY MET, or NOT MET, with specific file references and line numbers where applicable.

## Project Requirements

### 1. Fake Store API Consumption
- [ ] Uses Dart to make requests to **at least 3 different endpoints** of the Fake Store API (https://fakestoreapi.com)
- [ ] Endpoints expected: products, categories, carts (or similar distinct endpoints)

### 2. Data Models
- [ ] At least one Dart model per consumed endpoint
- [ ] Models represent the data obtained from each endpoint (fields like id, title, description, price, category, image, rating, etc.)
- [ ] Models enforce **immutability** (all fields `final`, no setters, use `const` constructors where possible)

### 3. Error Handling with Either (dartz)
- [ ] `dartz` package is present in `pubspec.yaml` dependencies
- [ ] `Either<Failure, T>` (or equivalent) is used as return type in API/repository methods
- [ ] Failure cases are explicitly handled (network errors, parsing errors, etc.)
- [ ] No raw `try/catch` that swallows errors without returning a typed Left

### 4. Console Output
- [ ] Data from API responses is processed and printed to console in a readable format
- [ ] Output includes relevant model fields: title, description, price, or equivalent per endpoint
- [ ] Output is structured/labeled (not just raw JSON dumps)

## How to Review

1. Read `pubspec.yaml` to verify dependencies (`dartz`, `http` or `dio`).
2. Scan `lib/` for model files — check immutability and field coverage per endpoint.
3. Scan repository/service/datasource files for `Either` usage and error handling patterns.
4. Check `main.dart` or any runner file for console print logic and which fields are displayed.
5. Count the distinct Fake Store API endpoints called.

## Output Format

For each requirement, output:
- Status: ✅ MET / ⚠️ PARTIALLY MET / ❌ NOT MET
- Evidence: file path and line number
- Notes: what is missing or incorrect (if applicable)

At the end, provide a short overall summary and list any critical issues that must be fixed.
