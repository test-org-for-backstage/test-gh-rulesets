# Set Up Coverity Static Analysis

This guide walks through the steps required to enable Coverity static analysis for your project. Coverity is integrated into the build workflow and runs automatically once configured.

For detailed Coverity documentation at Eaton, see the [Eaton Coverity Guide](https://eaton.sharepoint.com/sites/ERG_DevOpsToolchain/SitePages/Coverity.aspx).

## Prerequisites

- Admin access to your GitHub repository (to configure secrets and variables)
- A Coverity Connect account (request via [Eaton Coverity Guide](https://eaton.sharepoint.com/sites/ERG_DevOpsToolchain/SitePages/Coverity.aspx))
- Your Coverity authentication key

## Step 1: Create a Coverity Project

1. Log in to the Coverity Connect server (e.g., `https://coverity.eaton.com`)
2. Navigate to **Administration** → **Projects & Streams**
3. Create a new **Project** matching your repository name
4. Create a **Stream** under that project (typically matching your main branch name, e.g., `main`)
5. Create a **Report/View** to query issues for your project

> **Note:** If you don't have admin access to Coverity Connect, request project setup through your DevOps team.

## Step 2: Configure Repository Variables

Go to your GitHub repository → **Settings** → **Secrets and variables** → **Actions** → **Variables** tab.

Add the following variables:

| Variable | Value | Example |
|----------|-------|---------|
| `COVERITY_USERNAME` | Your Coverity login email | `john.doe@eaton.com` |
| `COVERITY_URI` | Coverity server URL (without `https://`) | `coverity.eaton.com` |
| `COVERITY_STREAM` | Stream name created in Step 1 | `my-project-main` |
| `COVERITY_PROJECT` | Project name created in Step 1 | `my-project` |
| `COVERITY_REPORT` | Report/view name for issue queries | `my-project-report` |

## Step 3: Configure Repository Secrets

Go to your GitHub repository → **Settings** → **Secrets and variables** → **Actions** → **Secrets** tab.

Add the following secret:

| Secret | Value |
|--------|-------|
| `COVERITY_AUTH_KEY` | Your Coverity authentication key |

> **Tip:** To generate an auth key, use `cov-manage-im --host coverity.eaton.com --auth-key-file mykey.key --user your.email@eaton.com`. See the [Eaton Coverity Guide](https://eaton.sharepoint.com/sites/ERG_DevOpsToolchain/SitePages/Coverity.aspx) for details.

## Step 4: Verify

1. Go to **Actions** → **Build software, build documentation and Report Memory Usage**
2. Click **Run workflow** to trigger a manual run
3. Check that the Coverity steps complete successfully
4. Download the `coverity-report-*` artifact to review the HTML report

## Troubleshooting

| Issue | Solution |
|-------|----------|
| `Failed to fetch Coverity results from server` | Verify `COVERITY_URI`, `COVERITY_REPORT`, and `COVERITY_PROJECT` are correct |
| `cov-build` fails | Ensure the project builds successfully without Coverity first |
| Authentication errors | Regenerate your auth key and update the `COVERITY_AUTH_KEY` secret |
| License errors | Contact your Coverity admin to verify license availability |

## Resources

- [Eaton Coverity Documentation](https://eaton.sharepoint.com/sites/ERG_DevOpsToolchain/SitePages/Coverity.aspx)
- [CI/CD Workflows](../explanation/CICD_WORKFLOWS.md) - Overview of all workflows including Coverity
