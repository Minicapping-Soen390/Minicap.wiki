# Acceptance Tests with Detox

  * [Android Disclaimer](#android-disclaimer)
  * [Running Tests on iOS](#running-tests-on-ios)
  * [What is Detox?](#what-is-detox-)
  * [What Do I Even Test For?](#what-do-i-even-test-for-)
  * [Writing Tests](#writing-tests)
    + [Setting up your file](#setting-up-your-file)
    + [Setting up your import](#setting-up-your-import)
    + [Setting up reloads](#setting-up-reloads)
    + [The test structure](#the-test-structure)
    + [Your testing tools](#your-testing-tools)

## Android Disclaimer
* Currently, most tests cannot run on an Android emulator.
* The reason: our project mainly deals with the user zooming in and out of the map. The [detox function](https://github.com/wix/Detox/blob/master/docs/APIRef.ActionsOnElement.md#pinchwithangledirection-speed-angle--ios-only) that handles that currently only works for iOS.

## Running Tests on iOS
Follow the steps on our [README.md](https://github.com/RGPosadas/WayFinder/blob/TASK-10/setup-detox/README.md#acceptance-tests).

## What is Detox?
* Detox is a testing tool specifically used for end-to-end testing. In our project, we are using it for acceptance testing - which you can see as e2e testing on a smaller scale.

## What Do I Even Test For?
* You create an acceptance test **per user story**.
* You mimic a user by following the steps in the `User Flow Acceptance Test` that we have in every user story.

## Writing Tests

### Setting up your file
* All files are found in the [`e2e` folder](https://github.com/RGPosadas/WayFinder/tree/TASK-10/setup-detox/e2e)
* Please name your file as `e2e/user-story-#.spec.ts`

### Setting up your file for testing
* These are the important imports that you need to have for every single acceptance test file:
```ts
// For detox types
import { by, device, expect, element, waitFor } from "detox";

// For reloading expo apps
const { reloadApp } = require("detox-expo-helpers");
```

### Setting up reloads
* How often do you want to reload your acceptance tests? In every file, choose...
```ts
// Reload per file
beforeAll(async () => {
  await reloadApp();
});

// Reload per test within a file
beforeEach(async () => {
  await reloadApp();
});
```

### The test structure
```ts
import { by, device, expect, element, waitFor } from "detox";

const { reloadApp } = require("detox-expo-helpers");

beforeAll(async () => {
  await reloadApp();
});

describe("US-#: User Story Title", () => {
  it("should do something #1", async () => {
       ...
       ...
  });

  it("should do something #2", async () => {
       ...
       ...
  });
});
```

### Your testing tools
* All tools are found in [Detox/docs](https://github.com/wix/Detox/tree/master/docs)
* The ones you mainly need are (but are not limited to):
  * [ActionsOnElements](https://github.com/wix/Detox/blob/master/docs/APIRef.ActionsOnElement.md)
  * [Expect](https://github.com/wix/Detox/blob/master/docs/APIRef.Expect.md)
  * [Matchers](https://github.com/wix/Detox/blob/master/docs/APIRef.Matchers.md)
  * [waitFor](https://github.com/wix/Detox/blob/master/docs/APIRef.waitFor.md)