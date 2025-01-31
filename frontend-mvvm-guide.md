# Frontend Development with MVVM Pattern

## Overview

This guide explains how to work with the Model-View-ViewModel (MVVM) pattern in our frontend application.

## Architecture

### Models

- Plain TypeScript interfaces defining data structures
- Follow ERD exactly
- Use UUID for IDs
- Example: `POIInterface`, `LocationInterface`

### ViewModels

- Extend `BaseViewModel<T>`
- Handle business logic and state management
- Can compose other ViewModels
- Example:

```typescript
class MapViewModel extends BaseViewModel<MapState> {
  private routeViewModel: RouteViewModel;
  
  async calculateRoute(): Promise<void> {
    // Business logic here
  }
}
```

### Views (Components)

- React components using `useViewModel` hook
- Handle UI rendering and user interactions
- Example:

```typescript
function MapView() {
  const { viewModel, data, loading, error } = useViewModel(MapViewModel);
  
  if (loading) return <LoadingSpinner />;
  if (error) return <ErrorMessage error={error} />;
  
  return <Map data={data} />;
}
```

## Key Patterns

### State Management

- ViewModels own and manage state
- Components receive state via `useViewModel` hook
- State updates trigger re-renders automatically

### Error Handling

```typescript
try {
  this.setLoading(true);
  await this.repository.doSomething();
} catch (error) {
  this.setError(error);
} finally {
  this.setLoading(false);
}
```

### Composition

- ViewModels can use other ViewModels
- Example: MapViewModel using RouteViewModel for navigation

### Repository Pattern

- Repositories handle data access
- ViewModels use repositories, never direct API calls
- Example:

```typescript
class BuildingViewModel extends BaseViewModel<Building[]> {
  private repository: BuildingRepository;
  
  async loadBuildings(): Promise<void> {
    const buildings = await this.repository.findAll();
    this.setData(buildings);
  }
}
```

## Best Practices

### Component Structure

1. Use hooks at the top
2. Handle loading/error states first
3. Return main UI last

```typescript
function MyComponent() {
  // 1. Hooks
  const { viewModel, data } = useViewModel(MyViewModel);
  const [localState, setLocalState] = useState();

  // 2. Loading/Error
  if (!data) return <Loading />;

  // 3. Main UI
  return <View>{/* ... */}</View>;
}
```

### ViewModel Tips

1. Keep ViewModels focused on single responsibility
2. Use interfaces for complex state
3. Handle all async operations
4. Provide clear public methods

### State Updates

- Use `setData` for all state updates
- Keep state immutable
- Consider using state interfaces for complex state

```typescript
interface MapState {
  pois: POIInterface[];
  selectedPOI: POIInterface | null;
  isIndoorMode: boolean;
}
```

## Common Patterns

### Navigation

```typescript
// In ViewModel
async navigate(destination: Location): Promise<void> {
  await this.routeViewModel.calculateRoute(destination);
  this.setData({ ...this.getData(), currentDestination: destination });
}

// In Component
<Button onPress={() => viewModel.navigate(destination)}>
  Navigate
</Button>
```

### Data Loading

```typescript
// In ViewModel
async loadData(): Promise<void> {
  try {
    this.setLoading(true);
    const data = await this.repository.fetch();
    this.setData(data);
  } catch (error) {
    this.setError(error);
  } finally {
    this.setLoading(false);
  }
}

// In Component
useEffect(() => {
  viewModel.loadData();
}, [viewModel]);
```

### Form Handling

```typescript
// In ViewModel
async submit(data: FormData): Promise<void> {
  try {
    await this.repository.save(data);
    this.setData({ ...this.getData(), submitted: true });
  } catch (error) {
    this.setError(error);
  }
}

// In Component
<Form onSubmit={data => viewModel.submit(data)}>
  {/* form fields */}
</Form>
```

## Testing

While QA handles most testing, here are patterns for testable components:

1. ViewModels contain all business logic
2. Components are pure renders of ViewModel state
3. Use dependency injection via repositories

## Troubleshooting

Common issues and solutions:

1. Component not updating

   - Check if using `setData`
   - Verify ViewModel state changed
   - Confirm component uses `useViewModel`
2. Lost state after navigation

   - Consider composing ViewModels
   - Use persistent storage if needed
3. Memory leaks

   - Clean up subscriptions in useEffect
   - Cancel async operations on unmount

## Migration Notes

- MapView requires special styling consideration
