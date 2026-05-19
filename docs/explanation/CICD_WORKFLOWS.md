# CI/CD Workflows

Automated GitHub Actions workflows maintain code quality through formatting checks, complexity analysis, and test coverage enforcement.

## Workflow Overview

| Workflow | File | Triggers | Purpose |
|----------|------|----------|---------|
| **Build & Coverity** | `.github/workflows/build.yml` | Push to `main`, Weekly, Manual | Builds firmware, Doxygen docs, memory report, and Coverity static analysis |
| **Clang-Format** | `.github/workflows/clang-format.yml` | Push, PR | Validates C/C++ formatting against Eaton standards |
| **Complexity Analysis** | `.github/workflows/code-complexity.yml` | Push to `main`, PRs | Identifies complex code using Lizard |
| **Test Execution** | `.github/workflows/test.yml` | PRs | Runs unit tests, enforces 40% coverage |

## 1. Clang-Format Check

**Purpose:** Enforces consistent code formatting across the project using Eaton coding standards.

**Process:**
1. Checks formatting in `src` and `test` directories 
   (dirs can be modified in the workflow)
2. Generates `clang-format-patch.diff` if issues found
3. Uploads artifact for easy fixing

**Fixing Issues:**

Option 1: Apply the patch from CI (recommended):
```bash
# Download artifact from workflow run, then:
git apply clang-format-patch.diff
git commit -am "fix: apply clang-format"
```

Option 2: Run clang-format locally:
```bash
# Requires clang-format installed locally
clang-format -i src/**/*.c src/**/*.h test/**/*.c test/**/*.h
git commit -am "fix: apply clang-format"
```

> **Note:** Using the patch guarantees the same formatting as CI. Local clang-format versions may differ slightly.

**No secrets required**

## 2. Complexity Analysis

**Purpose:** Identifies potentially problematic code that may be difficult to maintain or test.

**Metrics Tracked:**
- Cyclomatic complexity (> 15 = refactor recommended)
- Function length (> 100 lines = break down)
- Parameter count (> 5 = use structs)
- Lines of code and token count

**Output:** `lizard-complexity-report` artifact with detailed metrics per function

**Why This Matters:** High complexity correlates with more bugs and harder maintenance. The workflow helps catch issues early during PR review.

## 3. Test Execution & Coverage

**Purpose:** Ensures code changes are tested and maintains minimum quality bar through coverage enforcement.

**Process:**
1. Sets up ARM GCC build environment
2. Runs all unit tests (GTest framework)
3. Generates coverage reports (HTML + XML Cobertura)
4. **Fails if coverage < 40%**

**Artifacts:**
- `coverage_html_report` - Browsable HTML showing line-by-line coverage
- `coverage.xml` - Machine-readable format for tooling

**Required Secrets:**
- `CCIS_RTOS_CI_APP_ID` - GitHub App authentication
- `CCIS_RTOS_CI_APP_PRIVATE_KEY` - GitHub App private key

**Why Coverage Matters:** Enforcing minimum coverage ensures critical code paths have tests, reducing production bugs

## 4. Coverity Static Analysis (integrated into Build)

**Purpose:** Deep static analysis to find security vulnerabilities, bugs, and code defects that compilers and linters miss.

Coverity is integrated into the build workflow (`.github/workflows/build.yml`) so the build is compiled only once. This guarantees that Coverity sees the exact same compiler options and settings as the actual build.

**Schedule:** Runs on push to `main`, weekly (Sunday 11 PM UTC), and manual trigger

**Process:**
1. The CMake build is wrapped with `cov-build` to capture compilation data
2. Firmware, Doxygen docs, and memory report are generated from the same build
3. Runs `cov-analyze` with security-focused checkers
4. Uploads results to Coverity Connect server
5. Fails if outstanding issues exist

**Required Variables** (Settings > Secrets and variables > Actions > Variables):

| Variable | Description |
|----------|-------------|
| `COVERITY_USERNAME` | Coverity login email |
| `COVERITY_URI` | Server URL (e.g., `coverity.eaton.com`) |
| `COVERITY_STREAM` | Target stream name |
| `COVERITY_PROJECT` | Project name in Coverity |

**Required Secrets** (Settings > Secrets and variables > Actions > Secrets):

| Secret | Description |
|--------|-------------|
| `COVERITY_AUTH_KEY` | Coverity authentication key |

**Artifacts:** `coverity-report-*` with HTML report, JSON results, and build logs

**Triage Workflow:** Review and manage issues at `https://<COVERITY_URI>` → Projects → Your Project

**Resources:** [Eaton Coverity Documentation](https://eaton.sharepoint.com/sites/ERG_DevOpsToolchain/SitePages/Coverity.aspx) - Internal guide for setup, configuration, and best practices

**First time setup?** See [Set Up Coverity](../how-to/setup-coverity.md) for step-by-step instructions on creating a Coverity project and configuring your repository.

## Accessing Artifacts

Workflow outputs are stored as GitHub Actions artifacts (90-day retention):

1. Navigate to **Actions** tab → specific workflow run
2. Scroll to **Artifacts** section
3. Download artifact (ZIP file)

## Customization Examples

**Adjust coverage threshold** (in `test.yml`):
```yaml
minimum_coverage: 40  # Change this value
```

**Change formatting folders** (in `clang-format.yml`):
```yaml
env:
  INCLUDE_FOLDERS: "src test include"
```

**Modify triggers** (in any workflow):
```yaml
on:
  push:
    branches: [main, develop]
    paths: ['src/**', 'test/**']
```

## Common Issues

| Issue | Solution |
|-------|----------|
| Formatting check fails | Download `clang-format-patch.diff`, apply with `git apply`, commit |
| Missing secrets error | Contact admin to configure `CCIS_RTOS_CI_APP_ID` and `CCIS_RTOS_CI_APP_PRIVATE_KEY` |
| High complexity warnings | Refactor functions with complexity > 15, length > 100, or parameters > 5 |
| Coverage below threshold | Review `coverage_html_report`, add tests, or adjust threshold |

## Best Practices

- Run `clang-format -i src/**/*.c src/**/*.h` locally before pushing
- Review complexity reports regularly to prevent technical debt
- Write tests alongside new features to maintain coverage
- Fix formatting in separate commits for cleaner code review

## Resources

- [GitHub Actions](https://docs.github.com/en/actions)
- [Lizard Complexity Tool](https://github.com/terryyin/lizard)
- [Eaton Coding Standards](https://github.com/etn-electrical/coding-standards)
- [Gcovr Coverage Tool](https://gcovr.com/)
