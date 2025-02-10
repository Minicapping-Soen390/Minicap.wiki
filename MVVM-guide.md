# MVVM Guide: From Theory to Our Code 🚀

## What's MVVM?

Three key parts working together:
1. Models: Data structures
2. ViewModels: Business logic 
3. Views: UI components

## 1. Models

Models are TypeScript interfaces defining our data structures. From our actual code:
```typescript
interface Building {
  id: string;
  name: string;
  address: string;
  campusId: string;
}
```

Why interfaces?
- They're like a blueprint - everyone agrees what fields exist
- TypeScript checks we're using the right fields
- We can change the actual data source without breaking code
- Different parts of the app know exactly what data to expect

## Repositories (The "API Contracts" 🤝)

Repositories define HOW we talk to APIs or databases. They're interfaces that say "here's what goes in, here's what comes out".

Example:
```typescript
interface BuildingRepository {
  findById(id: string): Promise<Building>;
  create(data: Omit<Building, 'id'>): Promise<Building>;
  update(id: string, data: Partial<Building>): Promise<Building>;
}
```

Why repository interfaces?
- We agree on method names and parameters
- We can swap implementations (real API, mock data, etc.)
- Easy to test because we can fake the responses
- Clear separation between "what we want to do" and "how we do it"

## ViewModels (The "Brain" 🧠)

ViewModels implement the actual logic. They:
1. Use repositories to get/save data
2. Handle business logic
3. Keep track of loading/error states
4. Tell the view when to update

Example:
```typescript
class BuildingViewModel extends BaseViewModel<Building> {
  constructor(private repository: BuildingRepository) {
    super();
  }

  async loadBuilding(id: string): Promise<void> {
    try {
      this.setLoading(true);
      const building = await this.repository.findById(id);
      this.setData(building);
    } catch (error) {
      this.setError(error);
    } finally {
      this.setLoading(false);
    }
  }
}
```

## Putting It All Together 🎯

Here's how it flows:

1. Define what data looks like (Model interface):
```typescript
// models/Building.ts
interface Building {
  id: string;
  name: string;
  address: string;
  campusId: string;
}
```

2. Define how to get/save data (Repository interface):
```typescript
// repositories/BuildingRepository.ts
interface BuildingRepository {
  findById(id: string): Promise<Building>;
}
```

3. Implement the logic (ViewModel):
```typescript
// viewmodels/BuildingViewModel.ts
class BuildingViewModel {
  constructor(private repo: BuildingRepository) {}
  
  async loadBuilding(id: string) {
    const building = await this.repo.findById(id);
    this.setData(building);
  }
}
```

4. Use in a component:
```typescript
// components/BuildingProfile.tsx
function BuildingProfile() {
  const { viewModel, data, loading } = useViewModel(BuildingViewModel);
  
  useEffect(() => {
    viewModel.loadBuilding('123');
  }, []);

  if (loading) return <Loading />;
  
  return <Text>{data.name}</Text>;
}
```

## Why This Pattern Rules 👑

1. **Flexibility**: Change implementations without breaking other code
   - Switch from REST API to GraphQL? Just create new repository implementation
   - Need to mock data for tests? Create test repository
   - Add caching? Wrap repository with cache layer

2. **Type Safety**: TypeScript ensures data shape matches everywhere
   - Can't forget required fields
   - Can't misspell property names
   - IDE shows exactly what fields exist

3. **Testing**: Easy to test each part separately
   - Test business logic without real API calls
   - Mock repositories for predictable data
   - Test UI with fake ViewModels

4. **Clean Code**: Each part has clear responsibility
   - Models: What data looks like
   - Repositories: How to get/save data
   - ViewModels: Business logic
   - Components: How to display

## Common Patterns 🔄

1. **Loading States**:
```typescript
if (loading) return <Loading />;
if (error) return <Error message={error.message} />;
return <Data data={data} />;
```

2. **Error Handling**:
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

3. **Data Updates**:
```typescript
// In ViewModel
async updateBuilding(data: Partial<Building>) {
  const updated = await this.repository.update(this.data.id, data);
  this.setData(updated);
}
```

Remember: The goal is to make code predictable and maintainable. Interfaces are our friends - they help us agree on how things should work before we build them! 🎉
