# Recipe App

This project is a Flutter application designed to browse and view recipes, featuring authentication, offline caching, and a clean architecture approach.

## Architecture Explanation
The application follows **Clean Architecture** principles to ensure separation of concerns, testability, and maintainability. The codebase is divided into three main layers:

- **Domain Layer**: Contains the core business logic, including abstract repository definitions and business entities. This layer is independent of any external frameworks.
- **Data Layer**: Implements the repositories defined in the domain layer. It handles data retrieval from remote sources (API) and local sources (SharedPreferences). It also includes data models and data source implementations.
- **Presentation Layer**: Contains the UI components (Pages, Widgets) and state management logic (BLoC). It reacts to user input and updates the UI based on state changes.

Dependency Injection is managed using the `get_it` package, configured in `injection_container.dart`.

## State Management Approach
The application utilizes the **BLoC (Business Logic Component)** pattern via the `flutter_bloc` package.
- **Events**: User actions (e.g., `LoginEvent`, `FetchRecipesEvent`) are dispatched to the BLoC.
- **States**: The BLoC emits new states (e.g., `RecipeListLoaded`, `AuthError`) which the UI listens to and rebuilds accordingly.
- **Equatable**: Used to implement value equality for events and states, ensuring efficient UI updates.

## Token Refresh Strategy
Authentication is handled via `Dio` and `FlutterSecureStorage`.
- The `ApiClient` is configured with `Dio` interceptors.
- When an authentication token expires, the application uses the `refreshToken` method in the `ApiClient` to request a new access token using the stored refresh token.
- The `AuthBloc` manages the authentication state, ensuring that the router redirects users appropriately based on their authenticated status.

## Offline Caching Strategy
The application implements a repository-pattern-based caching strategy to provide a seamless offline experience:

- **Recipe List Caching**:
  - The `RecipeRepositoryImpl` checks if a request is "simple" (no filters, search queries, or sorting applied).
  - If the request is simple, it attempts to fetch from `RecipeLocalDataSource` (SharedPreferences) first.
  - If the network request fails, the repository falls back to the cached list if available.
  - Only unfiltered lists are cached to ensure data consistency.

- **Recipe Detail Caching**:
  - When a user requests a specific recipe by ID, the repository first checks the local cache.
  - If the data is not found locally, it fetches from the network and caches the result using the recipe ID as a key (`RECIPE_DETAIL_$id`).
  - If the network request fails, the repository attempts to retrieve the specific recipe detail from the local cache as a fallback.
