# Unit Testing

### Testing Stack
We currently use:
* Jest
* Enzyme

### 1. Testing Template
Say you have your component ready. The very first thing you want to do is set up a test suite for good practices.
* `describe`: test suite encompassing individual tests
* `it`: individual tests
```
describe("Test suite component", () => {
  it("component: individual test #1", () => {
    ...
  });

  it("function: individual test #2", () => {
    ...
  });
  ...
});
```

### 2. Snapshot Testing
Snapshot testing is important to us as it also helps us cover test coverage. You can view them as UI unit tests.
This is an example of a snapshot test:
```
// Important modules to import for snapshot testing
import React from "react";
import renderer from "react-test-renderer"

// The component you want to render
import BuildingLocation from "../src/components/building-location/building-location.component";

describe("BuildingLocation component", () => {
  it("BuildingLocation: snapshot renders correctly", () => {
    const tree = renderer.create(<BuildingLocation />).toJSON();
    expect(tree).toMatchSnapshot();
  });
})
```

### 3. Unit Testing
* You may be asking yourself: `what am I even supposed to be testing anyway?`
* Jest has you covered! Run `npm test --coverage` and Jest will tell you which lines you need to cover. For example, this code snippet is telling you to test the uncovered lines in order to reach 100% code coverage.
```
-------------------------------------|---------|----------|---------|---------|-----------------------------------------------
File                                 | % Stmts | % Branch | % Funcs | % Lines | Uncovered Line #s
-------------------------------------|---------|----------|---------|---------|-----------------------------------------------
All files                            |    56.9 |    32.14 |   26.92 |   58.93 |
 components/building-highlights      |   63.64 |    66.67 |      40 |   63.64 |
  building-highlights.component.tsx  |   63.64 |    66.67 |      40 |   63.64 | 23,24,41,49
 components/building-information     |    38.1 |     7.14 |   23.08 |    38.1 |
  building-information.component.tsx |    38.1 |     7.14 |   23.08 |    38.1 | 67,68,73,75,96,98,100,115,123,124,145,153,154
 components/building-location        |     100 |      100 |     100 |     100 |
  building-location.component.tsx    |     100 |      100 |     100 |     100 |
 components/campus-toggle            |   66.67 |       50 |   33.33 |   66.67 |
```
* You can see multiple example unit tests in our [tests folder](https://github.com/RGPosadas/WayFinder/tree/develop/__tests__).

#### Handy Links for Unit Testing
* [Enzyme Shallow Rendering](https://enzymejs.github.io/enzyme/docs/api/shallow.html)
* [Jest Expect](https://jestjs.io/docs/en/expect)