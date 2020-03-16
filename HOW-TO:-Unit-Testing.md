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
* Jest has you covered! Run `npm test --coverage` and Jest will tell you which lines you need to cover. For example:
![example](https://imgur.com/a/6DfQIj7)

#### Handy Links for Unit Testing
* [Enzyme Shallow Rendering](https://enzymejs.github.io/enzyme/docs/api/shallow.html)
* [Jest Expect](https://jestjs.io/docs/en/expect)