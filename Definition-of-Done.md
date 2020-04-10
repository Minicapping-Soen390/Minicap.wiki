# Common Acceptance Criteria for all Issues
1. Documentation present for every component and function 
```ts
/**
 * Description of Function/Component
 *
 * @param param1 Description of parameter 1
 * @param param2 Description of parameter 2
 */
```
2. Unit and snapshot tests are implemented for every component and function

3. All unit tests pass.
    * `npm test`

4. Implementation matches the corresponding mockup from Figma
5. All acceptance tests pass.
* `detox test`
6. If ticket is a user story, there must exist an automated acceptance test for it

**NOTE**: For templates, please see our [Issue and PR Templates](https://github.com/RGPosadas/WayFinder/wiki/Issue,-Bug-and-PR-Templates)