# MVVM Guide for Beginners 🚀

## What's MVVM and Why Do We Care? 

MVVM (Model-View-ViewModel) helps us organize our code by separating:
- What the data looks like (Models)
- How we get/save the data (Repositories)
- How we handle the data (ViewModels)
- How we show the data (Views/Components)

## Models (The "Contracts" 📝)

Models are TypeScript interfaces that define what our data looks like. Think of them as contracts or agreements about data shape.

Example:
```typescript
interface User {
  id: UUID;
  name: string;
  email: string;
  createdAt: string;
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
interface UserRepository {
  findById(id: UUID): Promise<User>;
  create(data: Omit<User, 'id'>): Promise<User>;
  update(id: UUID, data: Partial<User>): Promise<User>;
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
class UserViewModel extends BaseViewModel<User> {
  constructor(private repository: UserRepository) {
    super();
  }

  async loadUser(id: UUID): Promise<void> {
    try {
      this.setLoading(true);
      const user = await this.repository.findById(id);
      this.setData(user);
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
// models/User.ts
interface User {
  id: UUID;
  name: string;
}
```

2. Define how to get/save data (Repository interface):
```typescript
// repositories/UserRepository.ts
interface UserRepository {
  findById(id: UUID): Promise<User>;
}
```

3. Implement the logic (ViewModel):
```typescript
// viewmodels/UserViewModel.ts
class UserViewModel {
  constructor(private repo: UserRepository) {}
  
  async loadUser(id: UUID) {
    const user = await this.repo.findById(id);
    this.setData(user);
  }
}
```

4. Use in a component:
```typescript
// components/UserProfile.tsx
function UserProfile() {
  const { viewModel, data, loading } = useViewModel(UserViewModel);
  
  useEffect(() => {
    viewModel.loadUser('123');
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
async updateUser(data: Partial<User>) {
  const updated = await this.repository.update(this.data.id, data);
  this.setData(updated);
}
```

Remember: The goal is to make code predictable and maintainable. Interfaces are our friends - they help us agree on how things should work before we build them! 🎉
