# Testing Plan and Report

## Table of Contents
- [6.1 Unit Testing](#61-unit-testing)
- [6.2 Test Code Coverage](#62-test-code-coverage)
- [6.3 Acceptance Testing](#63-acceptance-testing)
- [6.4 System Tests](#64-system-tests)
- [6.6 SonarQube Report](#66-sonarqube-report)
  - [6.6.1 Security Vulnerabilities](#661-security-vulnerabilities)
  - [6.6.2 Code Duplication](#662-code-duplication)
  - [6.6.3 Code Complexity](#663-code-complexity)
  - [6.6.4 Issues Report](#664-issues-report)

---
## 6.1 Unit Testing

For unit testing, we will be using **Jest **with **React Testing Library** as React Native comes with built-in support for Jest. React Testing Library will be used in tests to render React Native components, querying elements, and simulating user interactions. Tests will include assertions, snapshot testing, and mocking functions, database queries, modules, API calls, and dependencies. We will be using these tools to test React components, API calls, functions, and navigation. We will also be using diverse practices like TDD and testing techniques like IDM, Monkey, Graph, Logic Coverage, and Jest.

### Sprint 1

- No unit tests written yet, as feature implementation has not started.
- Mocking will be used to simulate real dependencies, define controlled outputs, and verify interactions with native modules.
- Ensures components and business logic are tested independently, without relying on external systems like databases, APIs, or device-specific features.

### Sprint 2

- **20 unit tests** written covering API calls, components, and Feature 1: *Exploring the map campuses*.
- Unit tests have been implemented for each issue in the **user stories**.
- **Sign-up and login features** have not been tested yet as they were not fully completed.

#### 📄 Unit Tests Report:

- Produced by Worflow: 
[Unit Test Report](https://github.com/vibqetowi/Minicap/actions/runs/13272775553/job/37055902406)
- Run ```npm run test```
![image](https://github.com/user-attachments/assets/6dbf6674-f1fb-49bd-8a85-3a6011dbe809)
---

## 6.2 Test Code Coverage

Code coverage is monitored through **Codecov**.

📊 **[Codecov Report](https://app.codecov.io/gh/AsifAliKhan2001/Minicap?displayType=list)**
- Screenshots from ```src/coverage/*.html```
![image](https://github.com/user-attachments/assets/9ba3f607-620d-424a-9d6f-7f8518c19256)

---

## 6.3 Acceptance Testing

Acceptance testing is documented and approved by the **Teaching Assistant (TA).**

📋 **[Acceptance Testing Document](https://docs.google.com/spreadsheets/d/18Wtc-ROJasvmf_37tXjRKmPG577I3O61qfTMKf7J0ac/edit?gid=0#gid=0)**


---

## 6.4 System Tests

### 🎥 Video Documentation:
📌 **[Feature 1 System Test Video](https://github.com/user-attachments/assets/18c05226-a684-4858-a7ee-be7673c9892a)**



### System Testing Approach

- Automation tools will be used to develop **system tests**.
- Testing involves **interacting** with the system itself.
- A **set of steps** is developed to verify the full functionality of a feature (**user story**).
- Each system test is **recorded and stored** in the repository.

---

## 6.6 SonarQube Report

### 🛡️ 6.6.1 Security Vulnerabilities

- No **security vulnerabilities** found in the codebase.
- Maintained a **security rating of "A"**, indicating **no vulnerabilities**.
- No need for **code remediation efforts**.

### 🔁 6.6.2 Code Duplication

- **Duplicated code density**: *1.6%*
- **Duplicated lines**: *505*
- **Duplicated code blocks**: *23*
- Most duplication comes from **index.html** files in the **coverage module**.
- Minimal code duplication; **no immediate need** for further efforts to reduce it.

### 📊 6.6.3 Code Complexity

- **Cyclomatic Complexity**:
  - Peaked at **384**
  - Settled at **243** for the latest release
  - Highest individual file complexity: **24** (*considered high risk*)
  - **Complexity sources**:
    - **ViewModel module**: *106*
    - **Coverage module**: *64*
    - **App module**: *46*
- Complexity is concentrated in a **few key modules and files**, but no urgent concerns.

### 🛠️ 6.6.4 Issues Report

- **Total issues**: *162*
- **Technical debt**: *1 day 4 hours* (*0.8% ratio*)
- **Issues per module**:
  - **Coverage module**: *143*
  - **High-severity issues**: *21* (*all flagging misuse of `var`; should use `const` or `let` instead*)

#### 🔍 Potential Bugs:
- **5 potential bugs**:
  - 4 missing `<th>` headers in tables
  - 1 missing generic font family
- Issues impact **clean code attributes** but do not affect **functionality or debugging needs**.

---

This document provides an **overview of the testing strategy, reports, and analysis** to ensure the **quality and security** of our system throughout development.
