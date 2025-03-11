# Code Standards

## General Standards

### Version Control
1. Branch Creation
   - Always create branches through GitHub issue interface
   - Never use command line for branch creation
   - All branches must be created from `dev`

2. Commit and PR Standards
   - Commit messages follow conventional commits
   - Pull requests required for all changes
   - CI checks must pass before merge
   - Reference issue numbers in commits and PRs

### Environment Variables
1. Location
   - `.env` file must be in root directory
   - Never commit `.env` files
   - Include `.env.example` in repository
   - Document all required variables

2. Usage
   - All secrets must be in `.env`
   - No hardcoded credentials anywhere
   - Use appropriate naming: `CATEGORY_VARIABLE_NAME`
   - Load using environment variable loader

3. Required Structure
   ```plaintext
   # .env.example
   # Database
   DB_CONNECTION_STRING=mongodb://localhost:27017
   DB_NAME=myapp
   
   # Authentication
   JWT_SECRET=your-secret-here
   JWT_EXPIRY=24h
   
   # API Keys
   API_KEY=your-api-key
   ```

### Documentation
1. All public methods require JSDoc
2. README.md for each major directory
3. Update wiki for architectural changes
4. Include examples in documentation

### Testing
1. Unit tests for business logic
2. Integration tests for APIs
3. E2E tests for critical paths
4. Test coverage minimum: 80%

## Backend Standards

### Database
1. Collections
   - PascalCase names
   - Include indexes definition
   - Document schema changes

2. Models
   - Must extend `Audit`
   - Use `string` for references
   - Define strict types
   ```typescript
   interface Entity extends Audit {
       name: string;         // Required
       description?: string; // Optional
       parentId: string;   // Reference
   }
   ```

3. ViewModels
   - Extend `BaseViewModel<T>`
   - Implement repository interface
   - Use `withCollection` wrapper
   - Handle all errors properly
   - Map DTOs consistently

4. Error Handling
   - Use custom error types
   - Include error context
   - Log errors appropriately
   - Return proper status codes


### Audit System
1. Model Requirements
   ```typescript
   // Every model must extend Audit
   interface Audit {
       _id: string;
   }
   ```

### BaseViewModel Standards
1. Database Connection
   ```typescript
   // Required pattern for DB operations
   protected async withCollection<R>(
       collectionName: string,
       operation: (collection: Collection) => Promise<R>
   ): Promise<R>
   ```

2. Required Implementations
   - `mapToDTO(doc: any): T`
   - `updateAudit()`
   - Error handling
   - Type safety

3. Connection Management
   - Singleton client
   - Connection pooling
   - Proper cleanup
   - Error recovery

4. Error Standards
   - Use custom error types
   - Include stack traces
   - Log all errors
   - Handle cleanup

## Frontend Standards

### Centralized Styling
1. All styling should be managed through:
   - **globalStyles.ts** - For app-wide styles, components, and colors
   - **brandColors** - For all color definitions across the app
   - **tailwind.config.js** - For theme configuration
   - **gluestack-ui-provider/config.ts** - For component-specific theme variables

2. **Color Usage**
   - Always import and use colors from `brandColors` object
   - Never use hardcoded color values in components
   - Define new colors in the `brandColors` object when needed
   - Use semantic color naming (e.g., `primaryButton`, `errorText`)

3. **Style Reuse**
   - Import styles from `globalStyles` for common components
   - Extend base styles rather than duplicating
   - Use composition for complex styling needs
   - Follow style naming conventions:
     ```typescript
     // Example style naming and usage
     button: {/* base button styles */},
     buttonPrimary: {/* extends button */},
     buttonSecondary: {/* extends button */},
     ```

4. **Global Style Management**
   - Define new styles in appropriate categories:
     - viewStyles - For View components
     - textStyles - For Text components
     - imageStyles - For Image components
     - navigationStyles - For navigation components
   - Export styles through globalStyles object
   - Document all new style additions

### Component Guidelines

1. **Use Global Styles**
   ```typescript
   import { globalStyles, brandColors } from "../styles/globalStyles";
   
   // Good
   <View style={globalStyles.container}>
     <Text style={globalStyles.headerText}>Title</Text>
   </View>
   
   // Bad
   <View style={{ 
     padding: 10, 
     backgroundColor: '#FFFFFF' // Hardcoded color
   }}>
     <Text style={{fontSize: 16}}>Title</Text>
   </View>
   ```

2. **Extend Global Styles When Needed**
   ```typescript
   // Good
   <View style={[
     globalStyles.container, 
     { marginTop: 10 }
   ]}>
   
   // Bad
   <View style={{
     flex: 1,
     padding: 20,
     backgroundColor: '#FFFFFF'
   }}>
   ```

3. **Custom Component Styling**
   - Create component-specific styles in a separate file
   - Import and use brandColors
   - Follow naming conventions
   - Document style purpose

### Components
1. **Structure**
   ```typescript
   // Single responsibility
   // Props interface
   // Functional component
   // Hooks at top
   // JSX at bottom
   ```

2. **Styling**
   - Follow wireframe designs
   - Use mobile-first approach
   - Maintain consistent spacing

3. **State Management**
   - Use React Query for API data
   - Context for global state
   - Local state for UI
   - Avoid prop drilling

### Data Handling
1. **API Calls**
   - Use custom hooks
   - Handle loading states
   - Implement error boundaries
   - Type all responses

2. **Forms**
   - Implement form validation
   - Display clear error messages
   - Show loading states
   - Provide success feedback

### TypeScript
1. Enable strict mode
2. Avoid using `any` types
3. Define interfaces for all data structures
4. Use generics appropriately

## Quality Assurance

### Pre-commit Checks
1. Linting
2. Type checking
3. Unit tests
4. Format verification

### Code Review
1. Architecture review
2. Security review
3. Performance review
4. Accessibility check

### Definition of Done
1. Tests passing
2. Documentation updated
3. PR reviewed
4. QA approved
