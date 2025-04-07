# MVVM Guide: Our Implementation 🚀

## How We Use MVVM

Our architecture has four key layers working together:
1. **Models**: Data structures and interfaces
2. **Repositories**: Data access interfaces and implementations 
3. **Services**: Business logic and external integrations
4. **ViewModels**: State management for views
5. **Views**: UI components (not in MVVM directory)

## Deep Dive into Each Layer

### 1. Models: Data Contracts 📝

Models are TypeScript interfaces that define our data structures:
```typescript
// Example from Room.ts
export interface Room extends Audit {
  name: string;
  label: string;
  coordinates: Point[];
  floor: string;
  building: string;
  type: string;
  searchTerms: string[];
  roomNumber?: string;
  boundingBox: BoundingBox;
  center: Point;
  metadata?: {
    style?: {
      [key: string]: string;
    };
    [key: string]: any;
  };
}
```

Models:
- Define consistent data structure across the app
- Extend `Audit` for consistent tracking fields
- Are pure type definitions with no logic
- Provide TypeScript intellisense and compile-time checking

### 2. Repositories: Data Access Layer 💾

Repositories define interfaces and implementations for data access:

```typescript
// Interface definition
export interface IShuttleRepository {
  getShuttleLocations(): Promise<ShuttlePoint[]>;
  getNextDepartureTime(campus: 'SGW' | 'LOYOLA'): Promise<ShuttleDepartureInfo>;
  getShuttleStops(): Promise<ShuttleStop[]>;
  // ...more methods
}

// Implementation
export class ShuttleRepositoryImpl extends BaseRepository<ShuttlePoint> implements IShuttleRepository {
  // Method implementations
  async getShuttleLocations(): Promise<ShuttlePoint[]> {
    // Implementation details
  }
}
```

Repositories:
- Extend `BaseRepository` for common functionality
- Have clear interfaces in `/Interfaces` directory
- Abstract the data source from the rest of the app
- Allow for easy mocking in tests

### 3. Services: Business Logic Layer 🧰

Services handle complex business operations and external integrations:

```typescript
export class ShuttleService extends BaseService {
  private sessionInitialized: boolean = false;

  private async initializeSession(): Promise<void> {
    // Implementation details
  }

  async getShuttleLocations(): Promise<ShuttlePoint[]> {
    // Implementation details
  }
  
  // ...more methods
}
```

Services:
- Extend `BaseService` for common functionality
- Handle complex operations like API calls
- Process and transform data
- Isolate external dependencies

### 4. ViewModels: UI State Management 🧠

ViewModels manage state and business logic for views:

```typescript
export class ShuttleViewModel extends BaseViewModel<ShuttleState> {
  private repository: ShuttleRepositoryImpl;
  private service: ShuttleService;
  private state: ShuttleState;

  constructor() {
    super();
    this.repository = (ShuttleRepositoryImpl as any).getInstance();
    this.service = (ShuttleService as any).getInstance();
    // Initialize state
  }

  async fetchShuttleLocations(): Promise<void> {
    // Implementation using repository and service
  }
  
  // State accessors and other methods
}
```

ViewModels:
- Extend `BaseViewModel` for state management
- Use repositories and services to fetch and process data
- Manage UI state including loading and error states
- Provide observable properties for views

## The Complete Flow

Here's how all layers work together using the Shuttle feature as an example:

1. **Models** define data structures (`ShuttlePoint`, `ShuttleRoute`, etc.)
2. **Repository Interface** declares data access methods (`getShuttleLocations()`)
3. **Repository Implementation** provides actual data access logic
4. **Service** handles complex operations like API session management
5. **ViewModel** uses repositories and services to manage UI state
6. **View** (React components) consumes the ViewModel

## Benefits of Our Implementation 👑

1. **Clear Separation of Concerns**
   - Models: Pure data structures
   - Repositories: Data access patterns
   - Services: Business logic and external integrations
   - ViewModels: UI state management
   - Views: Pure UI components

2. **Testability**
   - Each layer can be tested independently
   - Mock repositories and services for unit tests
   - Test business logic without UI dependencies

3. **Maintainability**
   - Consistent patterns across the application
   - Modular components that can be developed independently
   - Single responsibility principle applied at each layer

4. **Type Safety**
   - TypeScript interfaces ensure data consistency
   - Compile-time checking for errors
   - IDE support with autocomplete

## Best Practices in Our Codebase 🔄

1. **State Management in ViewModels**
   - Use `makeAutoObservable` for reactive properties
   - Handle loading, error, and success states
   - Expose only necessary properties and methods

2. **Service Implementation**
   - Keep services focused on specific domains
   - Handle external integrations in services
   - Abstract complex operations from ViewModels

3. **Repository Pattern**
   - Define clear interfaces before implementation
   - Keep repository methods focused on data access
   - Use standard patterns for CRUD operations

4. **Error Handling**
   - Use consistent error handling patterns
   - Provide meaningful error messages
   - Handle errors at the appropriate layer

## Example: SvgProcessor Feature

The SvgProcessor feature demonstrates our MVVM architecture:

- **Model**: `Room.ts` and `Building.ts` define structure
- **Service**: `SvgProcessorService` handles SVG parsing logic
- **Repository**: `RoomRepository` handles saving and loading building data
- **ViewModel**: `SvgProcessorViewModel` coordinates parsing and saving

This separation allows each component to focus on its specific responsibility while working together to provide a complete feature.

Remember: The goal is maintainable, predictable code through clear separation of concerns! 🎉
