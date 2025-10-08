# Flexible "Push Updates to GitHub" Workflow

## 🎯 **Warp Drive Workflow Configuration**

### **Workflow Name:** `Push Updates to GitHub`
### **Description:** `Push local changes to GitHub with smart commits and PR creation`

### **Parameters (Form Fields):**

```yaml
repo_owner:
  type: text
  label: "Repository Owner"
  description: "GitHub username or organization (e.g., Janzen-KMC)"
  required: true
  placeholder: "Janzen-KMC"

repo_name:
  type: text
  label: "Repository Name"
  description: "Repository name without .git (e.g., TESTJANZEN)"
  required: true
  placeholder: "TESTJANZEN"

target_branch:
  type: text
  label: "Target Branch"
  description: "Branch to push to"
  default: "main"

commit_type:
  type: dropdown
  label: "Commit Type"
  options:
    - "feat"
    - "fix"
    - "docs"
    - "style"
    - "refactor"
    - "test"
    - "chore"
    - "perf"
    - "ci"
  default: "feat"

commit_message:
  type: text
  label: "Commit Message"
  description: "Custom commit message (optional)"
  placeholder: "Enhanced user management features"

push_description:
  type: textarea
  label: "Push Description"
  description: "Detailed description for PR (optional)"
  placeholder: "Describe changes made in this update..."

check_files:
  type: checkbox
  label: "Review Files Before Staging"
  default: true

create_pr:
  type: checkbox
  label: "Create Pull Request"
  default: false

force_push:
  type: checkbox
  label: "Force Push (Dangerous)"
  default: false
```

---

## 🔥 **Prompt Template (What Gets Executed)**

```
I need to push updates to GitHub with these specifications:

Repository: {{repo_owner}}/{{repo_name}}
Target Branch: {{target_branch}}
Commit Type: {{commit_type}}
Commit Message: {{commit_message}}
Push Description: {{push_description}}
Review Files: {{check_files}}
Create Pull Request: {{create_pr}}
Force Push: {{force_push}}

**Execute these steps:**

1. **Pre-push Analysis**:
   - Run `git status` to show current state
   - Verify we're in a git repository
   - Check current branch with `git branch`
   - Show uncommitted changes with `git diff --stat`
   - Verify remote matches: {{repo_owner}}/{{repo_name}}

2. **File Staging** (if {{check_files}} is true):
   - Display all changed files: `git status --porcelain`
   - List specific changes: `git diff --name-only`
   - Ask for confirmation: "Stage these files? [Y/n]"
   - Stage selected files: `git add [files]`
   - Show what's staged: `git diff --cached --stat`

3. **Smart Commit Creation**:
   {{#if commit_message}}
   - Create commit with: "{{commit_type}}: {{commit_message}}"
   {{else}}
   - Auto-generate commit message based on {{commit_type}} and file changes
   {{/if}}
   {{#if push_description}}
   - Add detailed description: "{{push_description}}"
   {{/if}}
   - Execute: `git commit -m "[generated message]"`

4. **Safety & Push**:
   {{#if force_push}}
   - ⚠️ WARNING: Force push enabled! Confirm necessity
   - Use: `git push --force-with-lease origin {{target_branch}}`
   {{else}}
   - Standard push: `git push origin {{target_branch}}`
   {{/if}}
   - Handle push conflicts or authentication issues

5. **Pull Request** (if {{create_pr}} is true):
   - Use MCP GitHub server to create PR:
     - Repository: {{repo_owner}}/{{repo_name}}
     - Title: From commit message
     - Body: {{push_description}}
     - Base: main, Head: {{target_branch}}
   - Display PR URL when created

6. **Summary**:
   - Repository: https://github.com/{{repo_owner}}/{{repo_name}}
   - Latest commit hash and message
   - Push status and any warnings
   {{#if create_pr}}
   - Pull request: [URL]
   {{/if}}

Handle all errors gracefully and ask for confirmation on destructive operations.
```

---

## 📋 **How to Set This Up:**

### **Step 1: Create Warp Drive Workflow**
1. `Ctrl+Shift+P` → "Warp Drive" 
2. "Create New Workflow"
3. **Name**: `Push Updates to GitHub`
4. **Add all parameters** from above
5. **Save** (no execution part yet)

### **Step 2: Usage**
1. Navigate to any Git project
2. `Ctrl+Shift+P` → "Push Updates to GitHub"
3. **Fill the form**:
   ```
   Repository Owner: Janzen-KMC
   Repository Name: TESTJANZEN
   Commit Type: feat
   Commit Message: Added workflow automation
   ☑️ Review Files Before Staging
   ☑️ Create Pull Request
   ```
4. **Execute** → The prompt template runs with your variables!

### **Step 3: Result**
The AI receives this **dynamic prompt**:
```
I need to push updates to GitHub with these specifications:

Repository: Janzen-KMC/TESTJANZEN
Target Branch: main
Commit Type: feat
Commit Message: Added workflow automation
...
```

And executes all the Git operations automatically!
```