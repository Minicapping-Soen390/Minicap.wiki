# Testing Plan and Report

## Table of Contents
- [Code Quality Metrics Over Time](#code-quality-metrics-over-time)
- [Release 1](#release-1)
  - [1.6.1 Unit Testing](#161-unit-testing)
  - [1.6.2 Test Code Coverage](#162-test-code-coverage)
  - [1.6.3 Acceptance Testing](#163-acceptance-testing)
  - [1.6.4 System Tests](#164-system-tests)
  - [1.6.6 SonarQube Report](#166-sonarqube-report)

- [Release 2](#release-2)
  - [6.1 Unit Testing](#261-unit-testing)
  - [6.2 Test Code Coverage](#262-test-code-coverage)
  - [6.3 Acceptance Testing](#263-acceptance-testing)
  - [6.4 System Tests](#264-system-tests)
  - [6.5 Usability Testing](#265-usability-testing)
  - [6.6 SonarQube Report](#266-sonarqube-report)

- [Release 3](#release-3)
  - [6.1 Unit Testing](#361-unit-testing)
  - [6.2 Test Code Coverage](#362-test-code-coverage)
  - [6.3 Acceptance Testing](#363-acceptance-testing)
  - [6.4 System Tests](#364-system-tests)
  - [6.5 Usability Testing](#365-usability-testing)
  - [6.6 SonarQube Report](#366-sonarqube-report)

## Code Quality Metrics Over Time

```csv
Metric,Release1,Release2,Release3
Security Vulnerabilities,"No vulnerabilities detected, Security rating: A","No vulnerabilities detected, Security rating: A","No vulnerabilities detected, Security rating: A"
Code Duplication,1.6% (505 duplicated lines and 23 duplicated code blocks),"0.4% duplication (193 duplicated lines, 6 duplicated blocks)","0.0% duplication (0 duplicated lines, 0 duplicated blocks)"
Code Complexity,384,Cyclomatic complexity: 292 (most complex file: 60), "Cyclomatic complexity: 687 (most complex file: 76)",
Technical Debt,1 day 4 hours (0.8%),1 hour 16 minutes (0.1%)"1 hour 31 minutes (0.1%)",
Issues Reported,162 total issues (143 from coverage module),"33 total issues (14 medium, 11 low)"
```
![image](https://github.com/user-attachments/assets/0b414c9b-e796-4aec-a049-8431309d1c84)

![image](https://github.com/user-attachments/assets/3cca93f9-10b1-407e-944b-777185326cc3)
![image](https://github.com/user-attachments/assets/43b304a0-cd81-4e3a-b2f7-61051ec528d2)
![image](https://github.com/user-attachments/assets/d5a715df-beb8-408a-861c-9d359984b9d1)

## 1.6.1 Unit Testing

For unit testing, we will be using **Jest** with **React Testing Library** as React Native comes with built-in support for Jest. React Testing Library will be used in tests to render React Native components, querying elements, and simulating user interactions. Tests will include assertions, snapshot testing, and mocking functions, database queries, modules, API calls, and dependencies. We will be using these tools to test React components, API calls, functions, and navigation. We will also be using diverse practices like TDD and testing techniques like IDM, Monkey, Graph, Logic Coverage, and Jest.

### Sprint 1

- No unit tests written yet, as feature implementation has not started.
- Mocking will be used to simulate real dependencies, define controlled outputs, and verify interactions with native modules.
- Ensures components and business logic are tested independently, without relying on external systems like databases, APIs, or device-specific features.

### Sprint 2

- **20 unit tests** written covering API calls, components, and Feature 1: *Exploring the map campuses*.
- Unit tests have been implemented for each issue in the **user stories**.
- **Sign-up and login features** have not been tested yet as they were not fully completed.
- Test folder: ```https://github.com/vibqetowi/Minicap/tree/108-ut---task-79/src/__test__```
#### 📄 Unit Tests Report:

- Produced by Worflow: 
[Unit Test Report](https://github.com/vibqetowi/Minicap/actions/runs/13272775553/job/37055902406)
- Run ```npm run test```
![image](https://github.com/user-attachments/assets/6dbf6674-f1fb-49bd-8a85-3a6011dbe809)
---

## 1.6.2 Test Code Coverage

Code coverage is monitored through **Codecov**.

📊 **[Codecov Report](https://app.codecov.io/gh/AsifAliKhan2001/Minicap?displayType=list)**
- Screenshots from ```src/coverage/*.html```
![image](https://github.com/user-attachments/assets/9ba3f607-620d-424a-9d6f-7f8518c19256)

---

## 1.6.3 Acceptance Testing
* 1.1 - Support both SGW and Loyola Campus Maps
* 1.3 - Toggle Between SGW and Loyola Maps

Acceptance testing is documented and approved by the **Teaching Assistant (TA).**

📋 **[Acceptance Testing Document](https://docs.google.com/spreadsheets/d/18Wtc-ROJasvmf_37tXjRKmPG577I3O61qfTMKf7J0ac/edit?gid=0#gid=0)**


---

## 1.6.4 System Tests

### 🎥 Video Documentation:
📌 **[Feature 1 System Test Video](https://github.com/user-attachments/assets/c2706b15-7545-45bc-bb8a-baa7ae5e55f3)**



### System Testing Approach

- For End-to-End (E2E) testing, we are using Maestro with a GitHub Actions workflow to automate tests (Have an issue currently with the setup) and generate GIF videos for each user test.
- System tests are developed using automation tools to validate the overall system functionality.
- Testing involves interacting with the system itself to verify its behavior under real-world conditions.
- A set of steps is designed to ensure that each feature (user story) works as expected.
- Each system test is recorded and stored in the repository for documentation and validation purposes.

E2E Tests: ```https://github.com/vibqetowi/Minicap/tree/End-to-end-testing/src/maestro```

### Acceptance Test GIFs

#### US 1.1
Links to [US 1.1 issue](https://github.com/vibqetowi/Minicap/issues/20)
![Test GIF](https://raw.githubusercontent.com/vibqetowi/Minicap/End-to-end-testing/src/maestro/test1-1.gif)

#### US 1.2
Links to [US 1.2 issue](https://github.com/vibqetowi/Minicap/issues/22)

#### US 1.3
Links to [US 1.3 issue](https://github.com/vibqetowi/Minicap/issues/23)
![Test GIF](https://raw.githubusercontent.com/vibqetowi/Minicap/End-to-end-testing/src/maestro/test1-3.gif)


#### US 1.4
Links to [US 1.4 issue](https://github.com/vibqetowi/Minicap/issues/25)

#### US 1.5
Links to [US 1.5 issue](https://github.com/vibqetowi/Minicap/issues/24)



---

## 1.6.6 SonarQube Report

### 🛡️ Security Vulnerabilities

![Picture1](https://github.com/user-attachments/assets/99e49dd7-a0a1-4196-bcb9-73f257dc7d6e)

As per SonarQubes analysis, we have no security vulnerabilities in our codebase and have maintained a security rating of “A”, attributed when there are no vulnerabilities. Because we have had no vulnerabilities, we have had no need for code remediation efforts.

### 🔁 Code Duplication

![Picture2](https://github.com/user-attachments/assets/ff3fb87c-c2f1-4564-bbfc-634ce0c283a0)

Here we observe a duplicated code density on our overall codebase of 1.6%, with 505 duplicated lines and 23 duplicated code blocks. This is a very strong rating, as our duplication can be traced back to index.html files in our coverage module. This shows we have minimal code duplication, and for now there is no need to divert more effort into ensuring no code duplication. 


### 📊 Code Complexity

![Picture3](https://github.com/user-attachments/assets/7c034a9f-2d37-40e9-b7aa-e16c8e88515c)

This graph shows our cyclomatic code complexity over time, with our complexity peaking at 384, and settling back to 243 for the latest release. The file with the biggest complexity is at 24, which means it is “complex and high risk” (Tom McCabe, Software Quality Metrics to Identify Risk). 106 of our total rating comes from our viewmodel module, 64 from our coverage module and 46 from our app module. This shows that our complexity is highly concentrated in few modules, and few key files, yet our highest file complexitiy sits at 24. As of right now this raises no flags, and no refactoring is needed.

### 🛠️ Issues Report

SonarQube has identified 162 total issues on our latest release, culminating in a technical debt of 1d4h at a ratio of 0.8%. 143 of those issues originate from our coverage module. 62 of those issues are in the file ```Minicap/src/coverage/lcov-report/components/ThemedText.tsx.html``` where SonarQube flags code duplication or intentionality/consistency issues on multiple lines as an attribute which is used many times has been deprecated. This does not affect functionality, and are very minor issues. Only 21 of our SonarQube issues are marked as high severity, all of which flag a misuse of var (and to use const or let instead). As such our issues affect our clean code attribute but not our functionality or debugging needs.
In our issues we have 5 listed as potential bugs, 4 of which state a missing ```<th>``` header to a table, and the last potential bug flagging a missing generic font family. These are quickly fixable. 

---

This document provides an **overview of the testing strategy, reports, and analysis** to ensure the **quality and security** of our system throughout development.

# Release 2

90% with 7 Test Suites and 36 Unit Tests
- **Workflows Used**: CodeCov, UT Reports
- **Untested Parts**:  
  - Google Calendar (native component; requires E2E testing)  
  - Exception handling and error scenarios  
---
**Tested Features** (User Stories: Edge Cases, Assumptions, Mocking)

**User Stories Covered**
- ✅ **1.1** - Support both SGW and Loyola Campus Maps  
- ✅ **1.2** - Distinguish Campus Buildings from City Buildings  
- ✅ **1.3** - Toggle Between SGW and Loyola Maps  
- ✅ **1.4** - Show Current Location Building  
- ✅ **1.5** - Show Additional Building Information  
- ✅ **2.X** - Search Building feature

## 2.6.1 Unit Testing

For unit testing, **Jest** with **React Testing Library** is used as React Native has built-in support for Jest. 
You can find the test folder: https://github.com/Minicapping-Soen390/Minicap/tree/dev/src/__test__

### React Testing Library Usage:
- Rendering React Native components  
- Querying elements and simulating user interactions  

### Test Types:
- Assertions, Snapshot Testing  
- Mocking (Functions, Database Queries, Modules, API Calls, and Dependencies)  
- Navigation and Component Testing  

**Sprint 3**
- Additional 5 Unit Tests** added for:
- Search and filtering buildings
- Error handling for incorrect user inputs
- Mocked API failure scenarios
- Due to constant modification of CampusMap.tsx and refactoring, many tests that were broken were fixed.

**Sprint 4**

- 16 More Unit Tests for testing components and edge cases and to cover unexpected cases
- Memory leak checks for React Native components
- Checked for token expiration handling  
- Ensured secure API communication using mocks  

![image](https://github.com/user-attachments/assets/c668d778-1861-409c-b317-01353c2c4ddb)

## 2.6.2 Test Code Coverage
### **CodeCov Report**: [Link](https://app.codecov.io/gh/Minicapping-Soen390/Minicap/tree/unit-testing?search=&displayType=list)
**Untested Parts:**
**Google Calendar (native component; requires E2E testing)**
**Exception handling and error scenarios**

![image](https://github.com/user-attachments/assets/48bd1df3-481e-4747-bc97-6765ce100496)
![image](https://github.com/user-attachments/assets/60ef0b1f-f6d4-4142-a222-8de81f83d411)
![image](https://github.com/user-attachments/assets/600a7792-b161-4658-aa26-52d0c4386522)


## 2.6.3 Acceptance Testing

* 1.2 - Distinguish Campus Buildings from City Buildings
* 1.4 - Show Current Location Building
* 1.5 - Show Additional Building Information

Acceptance testing is documented and approved by the **Teaching Assistant (TA).**

📋 **[Acceptance Testing Document](https://docs.google.com/spreadsheets/d/18Wtc-ROJasvmf_37tXjRKmPG577I3O61qfTMKf7J0ac/edit?gid=0#gid=0)**


## 2.6.4 System Tests

1.2 - Distinguish Campus Buildings from City Buildings

https://github.com/user-attachments/assets/37b903c4-71b6-4c8b-8831-d9081f11ae61

1.4 - Show Current Location Building

https://github.com/user-attachments/assets/7762594c-bcb5-4834-ab89-c0e26b6c8983

1.5 - Show Additional Building Information

https://github.com/user-attachments/assets/f0cff33d-59e9-4870-a9d0-c5fa3d7c04ab


## 2.6.5 Usability testing

**Google Docs:** [Usability tests for Release 2](https://docs.google.com/document/d/1CgxMvSmgnDNukucPRQ_QCKhEzexdcLv8RW3GG55NQ48/edit?usp=sharing)

## 2.6.6 SonarQube Report

**SonarQube Dashboard**: https://sonarcloud.io/project/overview?id=Minicapping-Soen390_Minicap

**Please make sure you read the SonarQube report from Release 1: [1.6.6 SonarQube Report](#166-sonarqube-report)**


### 🛡️ Security Vulnerabilities

![image](https://github.com/user-attachments/assets/8a7b9afb-b1b7-47c4-b525-400c555deb88)

According to SonarQube's analysis, our codebase has no security vulnerabilities and maintains a security rating of 'A,' which is assigned when no vulnerabilities are detected. Since we have had no vulnerabilities, no code remediation efforts have been necessary. We have .env file to store our API keys.

### 🔁 Code Duplication

![image](https://github.com/user-attachments/assets/70c9c9cd-8327-42bd-90d4-ea119eae0ce0)

We observe a duplicated code density of 0.4% across our codebase, which consists of 44,000 lines, including 193 duplicated lines and 6 duplicated code blocks. This is a strong rating, as the duplication primarily comes from test files. We were able to resolve duplication in the coverage folder, meaning that the main source of duplication is in unit test files rather than the actual code. This indicates minimal code duplication, and for now, there is no need to allocate additional effort toward eliminating it. We can refactor these unit test files in our next sprint.


### 📊 Code Complexity

![image](https://github.com/user-attachments/assets/8766ac89-6595-4121-9db3-c6618aeb35e9)

Over time, we were unable to gain useful insights into our cyclomatic complexity due to management and deployment changes. Specifically, we had to switch the repository owner and create an organization, which broke our repository’s connection to both the SonarQube and CodeCov reports. Our cyclomatic complexity peaked at 292 and has remained constant. The most complex file has a complexity of 60, which falls under the 'Too complex, needs major refactoring' category, as defined by Tom McCabe in Software Quality Metrics to Identify Risk. The files with the highest cyclomatic complexity are: 
* src/__test__/app/CampusMap.test.tsx 
* src/app/(tabs)/CampusMap.tsx 
* src/__test__/app/FindBuilding.test.tsx 

Of our total complexity rating, 145 comes from our unit test files and the CampusMap.tsx file, which contains our code for Feature 1. We have 36 unit tests spread across 7 files, with complexity distributed as follows: 108 from the app module 110 from the __test__ module This analysis indicates that our complexity is highly concentrated in a few key modules and files. We have an ongoing refactoring task aimed at reducing complexity, which is expected to be completed by the end of this release or in our next sprint.


### 🛠️ Issues Report

During the last release, SonarQube identified a total of 162 issues, resulting in a technical debt of 1 day and 4 hours at a ratio of 0.8%. Of these, 143 issues originated from our coverage module. The coverage module is only necessary for generating Jest coverage reports and contains HTML files within the lcov-report folder. To resolve these issues, we retained only the essential files for the CI pipeline—junit.xml and lcov.info. for code coverage reporting. All identified issues from the last release have been addressed. We also run the linter regularly to catch errors, enforce coding standards, and improve code quality. Additionally, we use the Prettier extension in VS Code to enforce consistent styling for better readability. 

In this release, SonarQube has identified 33 total issues, reducing our technical debt to 1 hour and 16 minutes, with a ratio of 0.1%—a significant improvement compared to the previous release. The file with the highest technical debt is _layout.tsx, contributing 25 minutes due to 9 code smells. SonarQube flags these as intentionality and consistency issues, primarily because an attribute used multiple times has been deprecated. However, these issues do not affect functionality and are considered minor. Among the identified issues: 14 are marked as medium severity, mostly flagging unused code. 11 are marked as low severity, also primarily due to unused code. These issues impact our clean code quality but do not affect functionality or debugging. Since they are quickly fixable, we will address them in the next iteration.


# Release 3

**Tested Features** (User Stories: Edge Cases, Assumptions, Mocking)

**User Stories Covered**


## 3.6.1 Unit Testing

For unit testing, **Jest** with **React Testing Library** is used as React Native has built-in support for Jest. 
You can find the test folder: https://github.com/Minicapping-Soen390/Minicap/tree/vibqetowi-patch-1/src/__test__

### React Testing Library Usage:
- Rendering React Native components  
- Querying elements and simulating user interactions  

### Test Types:
- Assertions, Snapshot Testing  
- Mocking (Functions, Database Queries, Modules, API Calls, and Dependencies)  
- Navigation and Component Testing  

**Sprint 5**
- Due to constant modification of CampusMap.tsx and refactoring, 14 unit tests that were broken were fixed.
- Added 10 UTs for shuttleUtils and MapUtils 
- Error handling for incorrect user inputs
- Mocked API failure scenarios

**Sprint 6**
- Additional 20 Unit Tests** added for CampusMap.tsx, Utils files, and service files for outdoor navigation
- Reduced duplicated lines in test files and condensed some unit tests. (e.g. render the component in beforeEach instead of repeating the same lines over and over again
- Due to constant modification of CampusMap.tsx with its the related files and refactoring, many tests that were broken were fixed.


#### 📄 Unit Tests Report:
![image](https://github.com/user-attachments/assets/703b6eaa-f1b0-4ee4-8c76-6f3632011beb)

## 3.6.2 Test Code Coverage

**Achieved a code coverage over 85%.**

CodeCov dashboard: https://app.codecov.io/gh/Minicapping-Soen390/Minicap/tree/vibqetowi-patch-1

![image](https://github.com/user-attachments/assets/a5d1a1c9-242c-4002-a685-2bba9fef97dd)
![image](https://github.com/user-attachments/assets/24486e01-588f-4a1b-9a00-ca8b6b535bc3)
![image](https://github.com/user-attachments/assets/2221983b-b2c2-4200-bc11-1a7d76f52332)
![image](https://github.com/user-attachments/assets/361ccb7b-80f0-4efb-b6d8-7d2e70a72120)

## 3.6.3 Acceptance Testing

https://docs.google.com/spreadsheets/d/18Wtc-ROJasvmf_37tXjRKmPG577I3O61qfTMKf7J0ac/edit?gid=0#gid=0

## 3.6.4 System Tests

E2E tests 

- ✅ **2.1** - Select Start and Destination Building for Outdoor Directions
- ✅ **2.2** - Use Current Location as Start for Outdoor Directions
- ✅ **2.3** - Show Outdoor Directions on Map
- ✅ **2.4** - Directions from SGW to Loyola and Vice Versa
- ✅ **2.5** - Support Multiple Transportation Modes
- ✅ **2.6** - Support for the Concordia Shuttle Service


## 2 - Outdoor Navigation
#### US 2.1
Links to [US 2.1 issue](https://github.com/Minicapping-Soen390/Minicap/issues/229)

![2-1](https://github.com/user-attachments/assets/31017e31-8b81-4354-ae7f-af2a8929c2f0)

#### US 2.2
Links to [US 2.2 issue](https://github.com/Minicapping-Soen390/Minicap/issues/231)

The app detects that the user is inside a Concordia building and automatically sets up the user's start location to the building they are in without needing to manually set up a start location

![2 2part1](https://github.com/user-attachments/assets/03c634bb-7893-4c98-af65-2e1ce49b81df)

The app detects that the user is outside a Concordia building and prompts the user to set up a start location 

![2 2part2](https://github.com/user-attachments/assets/a93a5c20-8c2e-4cbb-9e0e-2eae21e80718)

#### US 2.4
Links to [US 2.4 issue](https://github.com/Minicapping-Soen390/Minicap/issues/228)

![2 4](https://github.com/user-attachments/assets/3575076b-b7b6-4928-96e8-c676e3c57be1)

#### US 2.6
Links to [US 2.6 issue](https://github.com/Minicapping-Soen390/Minicap/issues/246)

https://github.com/user-attachments/assets/d9a4e88b-f914-468d-8289-a21bc0902a38

---

## 3 - Class Schedule & Directions to The Next Class

https://github.com/user-attachments/assets/b7881cc9-afb0-4f9f-a088-82bdb4977623


### 3.1 - View Class Schedule and Classroom Locations
Links to [US 3.1 issue](https://github.com/vibqetowi/Minicap/issues/51)


### 3.2 - Retrieve Classroom Location from Next Event
Links to [US 3.2 issue](https://github.com/vibqetowi/Minicap/issues/52)


### 3.3 - Generate Directions to My Next Class
Links to [US 3.3 issue](https://github.com/vibqetowi/Minicap/issues/159)

## 5 - Indoor Directions

https://github.com/user-attachments/assets/694838da-0e97-416e-8fe3-4780bdaeda0d

### 5.1 - Locate Rooms on a Specific Floor  
Links to [US 5.1 issue](https://github.com/vibqetowi/Minicap/issues/53)  

### 5.2 - Show Shortest Indoor Path Directions  
Links to [US 5.2 issue](https://github.com/vibqetowi/Minicap/issues/54)  

### 5.3 - Show Indoor Directions for Users with Disabilities  
Links to [US 5.3 issue](https://github.com/vibqetowi/Minicap/issues/55)  

### 5.4 - Highlight Indoor Points of Interest  
Links to [US 5.4 issue](https://github.com/vibqetowi/Minicap/issues/56)  

### 5.5 - Show Directions Between Rooms on Different Floors  
Links to [US 5.5 issue](https://github.com/vibqetowi/Minicap/issues/57)  

### 5.6 - Indoor Directions from SGW to Loyola and Vice Versa  
Links to [US 5.6 issue](https://github.com/vibqetowi/Minicap/issues/58)  


<!-- Point of Interests -->

## 6 - Point of Interests

https://github.com/user-attachments/assets/ee7c0d10-0186-4737-98c1-37bbc47da18e

### 6.1 - Show Nearest Outdoor Points of Interest  
Links to [US 6.1 issue](https://github.com/vibqetowi/Minicap/issues/59)  

### 6.2 - Show Directions to a Selected Outdoor Point of Interest  
Links to [US 6.2 issue](https://github.com/vibqetowi/Minicap/issues/60)

## 3.6.5 Usability testing

**Google Docs:** [Usability tests for Release 3](https://docs.google.com/document/d/1CgxMvSmgnDNukucPRQ_QCKhEzexdcLv8RW3GG55NQ48/edit?usp=sharing)

[Usability investingation issue #1](https://github.com/Minicapping-Soen390/Minicap/issues/319)

[Usability investigation issue #2](https://github.com/Minicapping-Soen390/Minicap/issues/320)

## 3.6.6 SonarQube Report

**SonarQube Dashboard**: https://sonarcloud.io/component_measures?id=Minicapping-Soen390_Minicap

### 🛡️ Security Vulnerabilities
![image](https://github.com/user-attachments/assets/3cd7d3b9-4d37-4e8f-ae93-0d8b8453e5f2)
According to SonarQube's analysis, our codebase has no security vulnerabilities and maintains a security rating of 'A,' which is assigned when no vulnerabilities are detected. Since we have had no vulnerabilities, no code remediation efforts have been necessary. We have .env file to store our API keys.

### 🔁 Code Duplication
![image](https://github.com/user-attachments/assets/7d3c96c7-70b4-49bc-8efb-84feb2f5f0d4)
During Release 2, we observe a duplicated code density of 0.4% across our codebase, which consists of 44,000 lines, including 193 duplicated lines and 6 duplicated code blocks. This Release, we observe a duplicated code density of 0.0% across our codebase, which consists of approximately 34,000 lines, including 0 duplicated lines and 0 duplicated code blocks. This is an excellent rating, as any previous duplication primarily originated from test files. During the first release, we resolved duplication in the coverage folder, confirming that the main source of duplication was within unit test files rather than the actual production code. In this release, we addressed those remaining issues. This indicates an insignificant level of code duplication, and at this point, there is no need to allocate further effort toward eliminating it. Additionally, we improved maintainability and reduced redundancy by refactoring repeated render(<XComponent />) calls and other duplicated elements in unit tests into a shared setup() helper function. To avoid repetitive fireEvent.press and console.log assertions, we abstracted them using a forEach loop with expectations.

### 📊 Code Complexity
![image](https://github.com/user-attachments/assets/f215e6d5-5c10-4c65-bbaa-0d9887fa3221)

Over time, we can observe useful insights into our cyclomatic complexity. Despite the fact the implementation of new features, we can observe that the cyclomatic complexity was reduced two times. We conducted two major pull requests where we addressed. It addressed the objectives of low coupling and high cohesion.

- https://github.com/Minicapping-Soen390/Minicap/pull/289

```CampusMap.tsx``` has been refactored so that the functions now reside in ```mapUtils``` and ```shuttleUtils``` The coordinates of the campus centers have been moved to their own JSON file in the data folder. It has reduced our cyclomatic complexity from 484 to 419.

- https://github.com/Minicapping-Soen390/Minicap/pull/303

Where we addressed two bugs, one warning, all the SonarQube issues at the time. ```CampusMap.test.tsx``` was also refactored with ```mapUtils.test```, shuttleUtils.tsx based on the first refactoring PR. It has reduced our cyclomatic complexity from 750 to 687.

Specifically, we had to switch the repository owner and create an organization, which broke our repository’s connection to both the SonarQube and CodeCov reports. Our cyclomatic complexity is currently at 687. The most complex file has a complexity of 76, which falls under the 'Too complex, needs major refactoring' category, as defined by Tom McCabe in Software Quality Metrics to Identify Risk. The files with the highest cyclomatic complexity are:
- src/app/(tabs)/CampusMap.tsx
- src/Shared/utils/mapUtils.tsx
- src/MVVM/services/SvgProcessorService.ts

Of our total complexity rating, 43 comes from CampusMap.test.tsx and 76 from CampusMap.tsx, which contains the core logic for most of our features. We currently have 66 unit tests spread across 11 files, with complexity distributed as follows: 129 in the app module and 161 in the test module. This analysis indicates that complexity is highly concentrated in a few key modules.

### 🛠️ Issues Report
![image](https://github.com/user-attachments/assets/19232c99-cf3b-4993-a52d-9e21142f12a2)

We addressed most of our code smells and maintainability issues by commenting on every pull request and highlighting relevant SonarQube issues for resolution. During refactoring, we resolved many high-level concerns to reduce cognitive complexity. For example, we replaced var with let where appropriate, as advised by SonarQube. We also substituted the || operator with the safer ?? (nullish coalescing operator) and removed all unnecessary commented-out code. To improve modularity, we refactored nested functions to promote low coupling and high cohesion. We also run the linter regularly to catch errors, enforce coding standards, and enhance overall code quality. Additionally, we use the Prettier extension in VS Code to enforce consistent styling and improve readability. In this release, SonarQube identified a total of 35 issues, reducing our technical debt to 1 hour and 31 minutes, with a low ratio of just 0.1%. We successfully maintained this low ratio even as more features and code were added. The file with the highest technical debt is CampusMap.tsx, contributing 25 minutes due to 7 code smells. SonarQube flags these primarily as intentionality and consistency issues—mainly related to a deprecated attribute used multiple times. However, these issues are minor and do not impact functionality. Among the identified issues, 17 are marked as medium severity, mostly related to unused imports or suggestions to enhance readability. Another 17 are marked as low severity, primarily due to unused code. While these affect clean code quality, they do not impair functionality or debugging.















