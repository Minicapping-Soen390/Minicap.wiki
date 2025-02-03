# Code Standards 

## Pre-commit Standards

We use pre-commit for coding standards.

### Installation

1. Install here: https://pre-commit.com/#install
2. `pre-commit install`
3. Once there exists a `.pre-commit-config.yaml` file, you can run `pre-commit run -a`

### How does it work?

* Pre-commit is a local Git hook that runs when you do a `git commit ...` command
* Your commit will pass if all pre-commit checks have passed
* Otherwise, pre-commit will make the changes for you so that the checks will pass, and you have to re-commit

### Benefits

* Enforces coding standards automatically
* **First layer of code protection**: running pre-commit locally to pass all checks
* **Second layer of code protection**: running pre-commit checks on Travis
* **Third layer of code protection**: you cannot merge any PR unless all Travis builds have passed

## UI Component Standards

### Centralized Styling

All styling should be managed through:

1. **global.css** - For app-wide styles and utility classes
2. **tailwind.config.js** - For theme configuration
3. **gluestack-ui-provider/config.ts** - For component-specific theme variables

### Component Guidelines

1. **Use Tailwind Classes**

```tsx
// Good
<View className="flex-1 items-center justify-center bg-background-0">

// Avoid
<View style={{ flex: 1, alignItems: 'center', justifyContent: 'center' }}>
```

2. **Create Reusable Patterns in global.css**

```css
@layer components {
  .safe-area-view {
    @apply flex-1 bg-white;
  }

  .centered-container {
    @apply flex-1 items-center justify-center;
  }
}
```

3. **Use Theme Variables**

```tsx
// Good - Uses theme colors
<Text className="text-typography-900">

// Avoid - Hardcoded colors
<Text className="text-[#000000]">
```

4. **Component Props**
   When passing properties to a component, names must match:

```tsx
// Good
<Component propertyName={propertyName}/>

// Avoid
<Component propertyname={propertyName}/>
```

### Theme Customization

1. Edit `gluestack-ui-provider/config.ts` for:

   - Color palettes
   - Typography scales
   - Spacing values
   - Component-specific themes
2. Edit `tailwind.config.js` for:

   - Extended theme values
   - Custom plugins
   - Safelist patterns

## Definition of Done

### Documentation Requirements

1. Every component and function must have JSDoc documentation:

```ts
/**
 * Description of Function/Component
 *
 * @param param1 Description of parameter 1
 * @param param2 Description of parameter 2
 */
```

### Testing Requirements

1. Unit and snapshot tests for every component and function
2. All unit tests must pass (`npm test`)
3. If ticket is a user story, must have automated acceptance test
4. All acceptance tests must pass (`detox test`)

### Implementation Requirements

1. Implementation matches corresponding Figma mockup
2. Pre-commit hooks pass
3. Code review approved
4. No console errors or warnings
5. Responsive on all required screen sizes

### PR Requirements

For templates, see [Issue and PR Templates](https://github.com/RGPosadas/WayFinder/wiki/Issue,-Bug-and-PR-Templates)
