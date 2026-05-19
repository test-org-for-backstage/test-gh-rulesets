# Contributions

## Types of contributions
The following types of contribution are welcome:
- Bug reports
- Feature requests
- Documentation
- Source code

More detailed information is provided below.

## Bug reports
Report bugs in the [project's Jira](https://eaton-corp.atlassian.net/jira/software/c/projects/Rerum molestias ad d/summary). If you do not have access, please use GitHub Issues to report bugs instead.

Set the issue type to Bug and include the following:
- Version in which the bug was found
- How to reproduce the bug
- What happens when the bug occurs
- What you would expect when there is no bug
- Any other information you think is important

## Feature requests
Use GitHub Issues to request a new feature.

Set the issue type to Feature and include the following:
- A description of the feature
- Why it is useful
- How you expect the feature to work

## Contributing source code and documentation

This repository follows the [Calendar Flow Git branching model](https://github.com/etn-ccis/branch-merge-models/tree/main). Feature and Bugfix contributions are welcome using the following steps and branch naming according to Calendar Flow:

- Clone the repository.
- Make a branch from the head of `dev` branch.
    - Follow the branch naming convention laid out for [Calendar Flow](https://github.com/etn-ccis/branch-merge-models/tree/main).
- Add, test and commit the contribution.
- Create a PR to merge it to `dev`.

## Repository Management

Effective repository management ensures that the repository remains organized, secure, and easy to maintain. This section provides guidelines for managing team memberships, permissions, and code ownership.

### Team Membership and Permissions

1. **Administrators**:
   - The **group:default/quia reiciendis et o** team manages this repository.
   - Members have full administrative access to configure repository settings, CI/CD pipelines, and manage collaborators.

2. **Write Permissions**:
   - The **group:default/non accusantium plac** team has write permissions for this repository.
   - Members can push changes, create pull requests, and review contributions.

### Pull Request Approval

- At least **one group:default/quia reiciendis et o approval** is required for each pull request to ensure code quality and adherence to repository standards.
- Reviewers should verify that the code follows project conventions, passes all tests, and includes appropriate documentation.

### CODEOWNERS File

The `CODEOWNERS` file ensures that specific teams or individuals are automatically requested for code reviews. In this repository, the `@test-org-for-backstage/group:default/quia reiciendis et o` team and `@AlecCompton-eaton` are responsible for reviewing all changes. This helps maintain code quality and consistency across the project.

For more details, refer to the [GitHub CODEOWNERS documentation](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners).