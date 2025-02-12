# Refactoring History

This document tracks significant code restructuring and pattern implementations in the project.

## Major Refactorings

| Pull Request | Sprint | Pattern/Type | Motivation | Before Metrics | After Metrics | Structure Changes |
|--------------|------|--------------|------------|----------------|---------------|-------------------|
| [PR #119](https://github.com/vibqetowi/Minicap/pull/119) | 2 | MVVM Migration | Better separation of concerns, improved maintainability | Not measured | ![1739379206360](image/REFACTOR/1739379206360.png) | • Separated UI logic from business logic<br>• Created ViewModels for each view<br>• Established data binding<br>• Isolated Model layer |

*Note for future refactorings: Always capture before/after metrics using SonarCloud analysis*

