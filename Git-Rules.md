# Git Rules
Table of Contents
* [Branches](#branches)
* [Creating a New Branch](#creating-a-new-branch)
* [Commit Messages](#commit-messages)
* [Making a PR](#making-a-pr)
* [Keeping Commits Clean](#keeping-commits-clean)
* [ZenHub User Story Template](#zenhub-user-story-template)
* [Bug Template](#bug-template)
## Branches
* `master`: Production-ready branch. Can only be merged to using the PR model. Only `develop` can be merged to `master`.
* `develop`: Development branch. Can only be merged to using the PR model. Only tasks, user stories, and bug branches can be merged to `develop`.
* `TASK-#`: Task branches. Not all tasks need code to be edited, but if you do, please name it according to the Task number.
* `US-#`: Feature branches. Used to develop new features for the project. Please name it according to the User Story number.
* `BUG-#`: Used for bug fixing. Please name it according to the Bug number.
* `SPIKE-#`: Used for spikes. Please name it according to the Spike number.


### Creating a New Branch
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
* The title must start with an action verb in present tense.
* The title must contain the issue number for the related issue, if applicable.
* The title should be under 50 characters (not necessary, but good practice).
* If you need to further explain details or reasoning behind your commit, include them in a body underneath the title. There must be an extra newline between the title and body of the commit.
* If your commit includes refactoring, then prefix your commit with `refactor: <very specificc refactoring message here>`
  * Remember that refactoring commits should not include functionality change, and should only cleanup/move code around.

Example commit message:
```
Update README.md #4

The README had outdated information, so it was changed 
to reflect recent modifications to the code.
```

For further reading about good practices related to commit messages: https://chris.beams.io/posts/git-commit/
## Making a PR
1. Go to our main repo page and click on: `New pull request`.
2. Select your source branch to your destination branch (unless you're doing a PR from `develop` to `master`, you're always going to merge to `develop` as your destination branch).
3. Set your PR description using this template:
```
Example PR description:
This PR references issue(s) #4
```
4. Fix any merge conflicts.
5. At least 1 teammate has to approve the PR before it gets merged.
6. Once merged, close your GitHub issue.

### Before Merging
Please ensure your commits are clean before your PR is merged.
Remember that you must:
* Follow the [commit template](#Commit-messages)
* Squash your commits and keep only the necessary messages
* Only merge once the AC have been met
