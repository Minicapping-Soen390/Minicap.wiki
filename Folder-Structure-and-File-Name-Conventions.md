# Project Structure

## Environment Variables

Contained within a `.env` file in project root and in secrets in the Github Repo.

### Name Conventions

`MAPS_API_KEY`: Google Maps API key

## Core Directories

### `/src`

Root directory for all source code.

### `/src/MVVM/models`

Data contracts (interfaces) that define the shape of our data.

- Each model is a TypeScript interface
- Defines the structure of data objects 
- No implementation logic, just type definitions
- Example: `Building.ts`, `Room.ts`, `Shuttle.ts`, `Weather.ts`
- Include `Audit.ts` for base audit properties

### `/src/MVVM/repositories`

Data access layer that provides interfaces and implementations for accessing data.

- Repositories extend `BaseRepository` class
- Include interface definitions in `/Interfaces` subdirectory
- Repository implementations named with `RepositoryImpl` suffix
- Handle CRUD operations and data queries
- Example: `ShuttleRepositoryImpl`, `RoomRepository`, `UserRepositoryImpl`

### `/src/MVVM/services`

Business logic layer that interfaces between repositories and viewmodels.

- Services extend `BaseService` class
- Handle complex operations like API calls, data transformations
- Manage external service integrations
- Example: `ShuttleService`, `SvgProcessorService`, `RoomSearchService`

### `/src/MVVM/viewmodels`

State management and business logic controllers for views.

- ViewModels extend `BaseViewModel` for state management
- Depend on repositories and services
- Handle UI state, loading states, and errors
- Example: `ShuttleViewModel`, `SvgProcessorViewModel`

### `/src/components`

Reusable UI components.

- Shared components used across multiple screens
- Each component in its own directory with related files
- Example: `ThemedText.tsx`, `Loader.tsx`

### `/src/app`

Screen components and navigation.

- Main screens and navigation logic
- Uses Expo Router file-based routing
- Example: `(tabs)/Home.tsx`, `pages/Login.tsx`

### `/src/assets`

Static assets.

- Images, icons, and fonts
- Organized by type (images/, icons/, fonts/)

### `/src/Shared/utils`

Utility functions and helpers.

- General utility functions
- Domain-specific utilities separated into files
- Example: `generalUtils.ts`, `shuttleUtils.tsx`

### `/src/hooks`

Custom React hooks.

- Shared logic between components
- Example: `useViewModel.ts`, `useThemeColor.ts`

### `/src/constants`

Shared constants and configuration.

- Colors, theme values, API endpoints
- Example: `Colors.ts`

## Architecture Pattern

The application follows the MVVM (Model-View-ViewModel) pattern with additional layers:

1. **Models** - Data structures and interfaces
2. **Repositories** - Data access interfaces and implementations
3. **Services** - Business logic and external integrations
4. **ViewModels** - State management and UI logic
5. **Views** - UI components and screens

This separation allows for clear boundaries between data, business logic, and UI.

## File Naming Conventions

1. Use PascalCase for:

   - Components: `ThemedText.tsx`
   - ViewModels: `ShuttleViewModel.ts`
   - Services: `ShuttleService.ts`
   - Repositories: `RoomRepository.ts` 
   - Interfaces: `IShuttleRepository.ts`
   
2. Use kebab-case for:

   - Configuration files: `tailwind.config.js`
   - Documentation: `folder-structure.md`
   
3. Use camelCase for:

   - Utility files: `shuttleUtils.tsx`
   - Hook files: `useViewModel.ts`

## Testing

Place test files in `__test__` directory:

- Mirror the source directory structure
- Name test files with `.test.tsx` suffix
- Example: `__test__/components/ThemedText.test.tsx`

## Documentation

Keep documentation in the wiki:

- Technical guides
- Architecture decisions
- Coding standards
- Example: `MVVM-guide.md`
