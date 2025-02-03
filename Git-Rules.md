# Git Rules

## Branches
* `master`: Production-ready branch. Can only be merged to using the PR model. Only `develop` can be merged to `master`.
* `develop`: Development branch. Can only be merged to using the PR model. Only tasks, user stories, and bug branches can be merged to `develop`.
* `TASK-#`: Task branches. Not all tasks need code to be edited, but if you do, please name it according to the Task number.
* `US-#`: Feature branches. Used to develop new features for the project. Please name it according to the User Story number.
* `BUG-#`: Used for bug fixing. Please name it according to the Bug number.

## Creating a New Branch
We will be basing all our branches from the `develop` branch. Why not master? Because this way, you can pull all the other features that were not yet merged to `master`, but exist in `develop`.
1. Go to your `develop` branch:
```
git checkout develop
```
2. Pull all changes that were made:
```
git pull
```
3. Create a new branch based off of `develop`:
```
git branch BRANCH-TYPE-#/Name-of-Branch
Ex: TASK-1/Ritchelle-PR
```
4. Go to your new branch and start working from there:
```
git checkout BRANCH-TYPE-#
Ex: git checkout TASK-1/Ritchelle-PR
```

## Commit Messages
* All commits must start with a first line, which will be called the **commit title**
* The title must start with an action verb in present tense
* The title must contain the issue number for the related issue, if applicable
* The title should be under 50 characters (not necessary, but good practice)
* If you need to further explain details or reasoning behind your commit, include them in a body underneath the title. There must be an extra newline between the title and body of the commit

Example commit message:
```
Update README.md #4

The README had outdated information, so it was changed 
to reflect recent modifications to the code.
```

For further reading about good practices related to commit messages: https://chris.beams.io/posts/git-commit/

## Pull Request (PR) Process

### Making a PR
1. Go to our main repo page and click on: `New pull request`
2. Select your source branch to your destination branch (unless you're doing a PR from `develop` to `master`, you're always going to merge to `develop` as your destination branch)
3. Set your PR description using this template:
```
Example PR description:
This PR references issue(s) #4
```
4. Fix any merge conflicts
5. At least 1 teammate has to approve the PR before it gets merged
6. Once merged, close your GitHub issue

### Before Merging
Please ensure your commits are clean before your PR is merged.
Remember that you must:
* Follow the [commit template](#Commit-messages)
* Squash your commits and keep only the necessary messages
* Only merge once the AC have been met
* The Team Lead and a Tech Lead need to have approved a PR

### PR Review Process
* PRs can only be merged during bi-weekly Panel Review meetings
* Panel of Peers (Team Leads and Scrum Masters) conduct collaborative code reviews
* Anyone can add code reviews to PRs at any time
* Team Leads must present their team's PRs at the bi-weekly meetings
* All Travis builds must pass before merging

## Task Naming Conventions

To ensure clarity and consistency across all tasks, use the following naming conventions incorporating your task types and numbering system `{featureNumber}.{userStory}.{taskNumber}`:

* **User Story (US):** `[US] {featureNumber}.{userStory} - {Concise User Story Title or Description}`
* **Testing (Test):** `[Test] {featureNumber}.{userStory}.{taskNumber} - {Specific Test Type} - {Task Name}`
* **Concrete Programming Task (Task):** `[Task] {featureNumber}.{userStory}.{taskNumber} - {Action Verb} - {Component or Feature}`
* **Bug (Bug):** `[Bug] {BugNumber} - {Concise Bug Description}`
* **Documentation (Doc):** `[Doc] - {Documentation Type} - {What is being documented}`
