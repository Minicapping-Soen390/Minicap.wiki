# Gang of Four (GoF) Design Patterns Implementation

This document outlines the various GoF design patterns implemented in the Minicap project codebase.

## Structural Patterns

### 1. Facade Pattern with MVVM

As noted in our initial documentation "faceade with mvvm and other", we've implemented the Facade pattern to provide a simplified interface to the complex subsystems in our application:

#### POI Facade (`Shared/utils/poiUtils.tsx`)

```typescript
export const createPOIFacade = () => {
  // Internal cache of POIs to maintain state between calls
  let allPOIs: POI[] = [];

  let categoryFilters = {
    [POICategory.RESTAURANT]: true,
    [POICategory.CAFE]: true,
    [POICategory.BAR]: true,
    [POICategory.BATHROOM]: true,
    [POICategory.LIBRARY]: true
  };

  // Helper function to extract coordinates from location string
  const getCoordinates = (location: string) => {
    const [lat, lng] = location.split(',').map(Number);
    return { latitude: lat, longitude: lng };
  };

  return {
    findNearbyPOIs: async (latitude, longitude, radius) => {
      try {
        const apiKey = Constants.expoConfig?.extra?.googleMapsApiKey || process.env.EXPO_PUBLIC_GOOGLE_MAPS_API_KEY

        // Fetch the raw restaurant data
        const rawResults = await fetchNearbyRestaurants(
          { latitude, longitude },
          radius,
          apiKey
        );

        // Map each raw result to a POI
        allPOIs = rawResults.map(mapToPOI);
        return allPOIs;
      } catch (error) {
        console.error("Error finding nearby POIs:", error);
        return [];
      }
    },
    getAllPOIs: () => { return allPOIs; },
    getFilteredPOIs: () => { return allPOIs.filter(poi => poi.category && categoryFilters[poi.category] === true); },
    // Other facade methods...
  };
};
```

This facade encapsulates the complexity of managing POI (Points of Interest) data, including filtering, caching, and state management, providing a simplified interface for components to interact with POIs.

#### Map Facade (`Shared/utils/mapUtils.tsx`)

```typescript
export const createMapFacade = (params: {
  setUserLocation: (region: Region) => void;
  setLocationError: (error: string | null) => void;
  setPermissionGranted: (flag: boolean) => void;
  // ... many other parameters
}) => {
  // Complex implementations hidden inside facade
  
  return {
    getUserLocation,
    handleMapPress,
    renderBuildings,
    handleBuildingSelection,
    fetchRegularDirections,
    fetchDirections,
    resetNavigation,
    handleNavigationPopup,
    handleTransportModeChange,
  };
};
```

The Map Facade encapsulates complex map operations and state management, providing a clean API for map functionality.

### 2. Adapter Pattern

The Adapter pattern is implemented in how we convert external data to our internal models:

#### POI Data Adapter (`Shared/utils/poiUtils.tsx`)

```typescript
const mapToPOI = (doc: any): POI => {
  // Determine category based on types
  let category = POICategory.RESTAURANT; // Default

  if (doc.types) {
    if (doc.types.includes("CAFE")) {
      category = POICategory.CAFE;
    } else if (doc.types.includes("BAR")) {
      category = POICategory.BAR;
    }
  }

  // Create a POI object that follows the POI interface
  return {
    _id: doc.place_id || generateId,
    type: doc.types ? doc.types[0] : "place",
    name: doc.name,
    category: category,
    description: doc.vicinity || "",
    location: `${doc.geometry.location.lat},${doc.geometry.location.lng}`,
  };
};
```

This function adapts Google Places API response data to our internal POI model.

## Behavioral Patterns

### 1. Strategy Pattern

As noted in our initial documentation "strategy with shuttle bus", we've implemented the Strategy pattern to define a family of algorithms and make them interchangeable:

#### Transportation Mode Strategy (`MVVM/services/ShuttleService.ts` and `Shared/utils/mapUtils.tsx`)

In our shuttle service and map utilities, we implement different strategies for routing:

```typescript
// Inside mapUtils.tsx
const fetchDirections = async (
  mode: string,
  googleMapsApiKey: string,
  customStartPoint?: any,
  customEndPoint?: any
) => {
  // ...
  try {
    if (realStart.campus !== realEnd.campus && mode === "transit") {
      // Shuttle routing strategy
      const { shuttlePolyline, directions } = await shuttleFacade.fetchShuttleDirections(
        realStart, realEnd, googleMapsApiKey, decodePolyline, sanitizeHtmlContent
      );
      // ...
    } else {
      // Regular routing strategy
      const { decodedRoute, steps } = await fetchRegularDirections(
        realStart, realEnd, mode, googleMapsApiKey
      );
      // ...
    }
  } catch (error) {
    // ...
  }
};
```

```typescript
// From ShuttleService.ts
estimateWaitingTime(shuttle: any, stop: typeof SHUTTLE_STOPS.SGW): number {
  if (!shuttle) return this.getNextDepartureTime(stop === SHUTTLE_STOPS.SGW ? 'SGW' : 'LOYOLA').waitTime;

  const distanceToStop = this.calculateDistance(
    { latitude: parseFloat(shuttle.Latitude), longitude: parseFloat(shuttle.Longitude) },
    { latitude: stop.latitude, longitude: stop.longitude }
  );

  // Rough estimate: 1km = 2 minutes (30km/h average speed)
  return Math.round(distanceToStop * 2);
}
```

This pattern allows us to switch between different routing algorithms based on context (cross-campus vs. same campus).

### 2. Observer Pattern (via MobX)

Our ShuttleViewModel uses MobX for reactive state management, implementing the Observer pattern:

```typescript
// MVVM/viewmodels/ShuttleViewModel.ts
export class ShuttleViewModel extends BaseViewModel<ShuttleState> {
  private repository: ShuttleRepositoryImpl;
  private service: ShuttleService;
  private state: ShuttleState;

  constructor() {
    super();
    // Use repositories without implementing the interface
    this.repository = (ShuttleRepositoryImpl as any).getInstance();
    this.service = (ShuttleService as any).getInstance();
    
    // Initialize state with audit properties
    const auditObj = createAuditObject();
    this.state = {
      locations: [],
      route: null,
      estimatedWaitTime: null,
      isLoading: false,
      error: null,
      _id: auditObj._id,
      createdAt: auditObj.createdAt,
      updatedAt: auditObj.updatedAt
    };
    makeAutoObservable(this);  // MobX observer setup
  }

  async fetchShuttleLocations(): Promise<void> {
    this.assertNotDisposed();
    try {
      runInAction(() => {  // Notify observers of state change
        this.state.isLoading = true;
        this.state.error = null;
      });
      
      // Use repository to get data
      const locations = await this.repository.getShuttleLocations();
      const route = await this.repository.createRouteFromShuttles(locations);
      const waitTime = locations.length > 0 ? 
        await this.repository.estimateWaitingTime(locations[0]._id) : null;

      runInAction(() => {  // Notify observers of state change
        this.state.locations = locations;
        this.state.route = route;
        this.state.estimatedWaitTime = waitTime;
        this.state.updatedAt = new Date();
      });
    } catch (error) {
      runInAction(() => {
        this.state.error = error instanceof Error ? getErrorMessage(error) : 'Failed to fetch shuttle locations';
      });
    } finally {
      runInAction(() => {
        this.state.isLoading = false;
      });
    }
  }
}
```

## Creational Patterns

### Factory Method Pattern

Factory methods are used for creating objects with consistent interfaces:

```typescript
// In ShuttleViewModel.ts and elsewhere
const auditObj = createAuditObject();
this.state = {
  // ...
  _id: auditObj._id,
  createdAt: auditObj.createdAt,
  updatedAt: auditObj.updatedAt
};
```

```typescript
// Examples of other factory methods
// From SvgProcessorService.ts
private generateId(name: string): string {
  return name.toLowerCase().replace(/\s+/g, '-');
}
```

This pattern encapsulates the object creation process and ensures consistent object initialization.

## Architectural Patterns

### MVVM (Model-View-ViewModel)

Our project structure follows MVVM architecture:

```
/MVVM
  /models        # Data models like Room.ts, Building.ts
  /viewmodels    # ViewModels like ShuttleViewModel.ts
  /repositories  # Data access like FloorRepository.ts
  /services      # Business logic like SvgProcessorService.ts
```

This is demonstrated by:

```typescript
// MVVM/viewmodels/BaseViewModel.ts
export abstract class BaseViewModel<T extends Audit> {
    protected _disposed: boolean = false;

    constructor() {
        makeAutoObservable(this);
    }

    get isDisposed(): boolean {
        return this._disposed;
    }

    dispose(): void {
        this._disposed = true;
    }

    protected assertNotDisposed(): void {
        if (this._disposed) {
            throw new Error('ViewModel is disposed');
        }
    }

    protected abstract mapToDTO(doc: any): T;
}
```

The MVVM pattern clearly separates UI components from business logic and data access.

## Summary

The Minicap project employs several GoF design patterns:

1. **Structural Patterns**:
   - Facade Pattern: POIFacade and MapFacade provide simplified interfaces
   - Adapter Pattern: Converting external data to internal models

2. **Behavioral Patterns**:
   - Strategy Pattern: Different routing algorithms for shuttle buses
   - Observer Pattern: MobX-based reactive state management

3. **Creational Patterns**:
   - Factory Method: Standardized object creation methods

These patterns, combined with the MVVM architectural approach, create a robust and maintainable codebase that effectively separates concerns and promotes code reuse.