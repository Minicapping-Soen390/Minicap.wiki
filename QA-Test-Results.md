6. Testing Plan and Report
6.1 Unit Testing
For unit testing, we will be using Jest with React Testing Library as React Native comes with built-in support for Jest. React Testing Library will be used in tests to render React Native components, querying elements, and simulating user interactions. Tests will include assertions, snapshot testing, and mocking functions, database queries, modules, API calls, and dependencies. We will be using these tools to test React components, API calls, functions, and navigation. 

We will also be using diverse practices like TDD and testing techniques like IDM, Monkey, Graph, Logic Coverage, and Jest.

For Sprint 1, we have no unit test written yet as we have not started working on the feature implementation yet. We will use mocking to simulate real dependencies, define controlled outputs, and verify interactions with native modules to effectively isolate unit tests. This ensures that our components and business logic are tested independently, without relying on external systems like databases, APIs, or device-specific features.

For Sprint 2, we have written 20 unit tests, covering API calls, components, and the code for Feature 1: Exploring the map campuses. We have also written unit tests for each issue in the user stories. However, we have yet to test the sign-up and login features, as they were not fully completed.

Unit Tests Report: 
https://github.com/vibqetowi/Minicap/actions/runs/13272775553/job/37055902406

6.2 Test code coverage
CodeCov: 
https://app.codecov.io/gh/AsifAliKhan2001/Minicap?displayType=list





6.3 Acceptance Testing
Link to Acceptance Testing with TA approval.
https://docs.google.com/spreadsheets/d/18Wtc-ROJasvmf_37tXjRKmPG577I3O61qfTMKf7J0ac/edit?gid=0#gid=0

6.4 System Tests
Video:
[Minicap/.github/Testing Documentation/Feature1.mp4 at End-to-end-testing · vibqetowi/Minicap](https://github.com/vibqetowi/Minicap/blob/End-to-end-testing/.github/Testing%20Documentation/Feature1.mp4)

Discuss what automation tools you will use to develop your system tests. Here you will be testing individual features by interacting with the system itself. Develop a set of steps that will test the full functionality of a feature (user story).
For each system test, you will record your web/mobile/desktop application or service, as shown in this [link](https://github.com/RGPosadas/WayFinder/wiki/Acceptance-Tests-GIFs) You will add the recording in your repository, and provide a link
Video





















6.6 SonarQube Report
6.6.1 Security vulnerabilities

As per SonarQubes analysis, we have no security vulnerabilities in our codebase and have maintained a security rating of “A”, attributed when there are no vulnerabilities. Because we have had no vulnerabilities, we have had no need for code remediation efforts.
6.6.2 Code Duplication

Here we observe a duplicated code density on our overall codebase of 1.6%, with 505 duplicated lines and 23 duplicated code blocks. This is a very strong rating, as our duplication can be traced back to index.html files in our coverage module. This shows we have minimal code duplication, and for now there is no need to divert more effort into ensuring no code duplication. 
6.6.2 Code Complexity

This graph shows our cyclomatic code complexity over time, with our complexity peaking at 384, and settling back to 243 for the latest release. The file with the biggest complexity is at 24, which means it is “complex and high risk” (Tom McCabe, Software Quality Metrics to Identify Risk). 106 of our total rating comes from our viewmodel module, 64 from our coverage module and 46 from our app module. This shows that our complexity is highly concentrated in few modules, and few key files, yet our highest individual complexity sits at 24. Though we could probably do some work to reduce this, it should not cause any issues. 

6.6.3 Issues report
SonarQube has identified 162 total issues on our latest release, culminating in a technical debt of 1d4h at a ratio of 0.8%. 143 of those issues originate from our coverage module. 62 of those issues are in the file Minicap/src/coverage/lcov-report/components/ThemedText.tsx.html where sonarQube flags code duplication or intentionality/consistency issues on multiple lines as an attribute which is used many times has been deprecated. This does not affect functionality, and are very minor issues. Only 21 of our sonarQube issues are marked as high severity, all of which flag a misuse of var (and to use const or let instead). As such our issues affect our clean code attribute but not our functionality or debugging needs.
In our issues we have 5 listed as potential bugs, 4 of which state a missing <th> header to a table, and the last potential bug flagging a missing generic font family. These are quickly fixable.