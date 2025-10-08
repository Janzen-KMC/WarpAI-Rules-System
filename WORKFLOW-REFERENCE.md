# 🚀 WARP DRIVE WORKFLOW REFERENCE

## 📋 **"Push Updates to GitHub" Workflow Configuration**

### **Workflow Details:**
- **Name**: `Push Updates to GitHub`
- **Description**: `Push local changes to GitHub repository with smart commits and PR creation`
- **Category**: `Git & GitHub`
- **Usage**: Universal - works with any Git repository

### **Form Parameters (Variables):**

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
  description: "Repository name without .git extension (e.g., TESTJANZEN)"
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
  description: "Type of changes being committed"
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
  required: false
  placeholder: "Enhanced user management features"

push_description:
  type: textarea
  label: "Push Description"
  description: "Detailed description for PR body (optional)"
  required: false
  placeholder: "Describe changes made in this update..."

check_files:
  type: checkbox
  label: "Review Files Before Staging"
  description: "Review and confirm files before staging"
  default: true

create_pr:
  type: checkbox
  label: "Create Pull Request"
  description: "Create a pull request after pushing"
  default: false

force_push:
  type: checkbox
  label: "Force Push (Dangerous)"
  description: "Force push - use with extreme caution!"
  default: false
```

---

## 🔥 **PROMPT TEMPLATE (Execution Trigger):**

```
Push updates to GitHub repository: {{repo_owner}}/{{repo_name}}

Branch: {{target_branch}}
Commit Type: {{commit_type}}
Message: {{commit_message}}
Description: {{push_description}}
Review Files: {{check_files}}
Create PR: {{create_pr}}
Force Push: {{force_push}}

Steps:
1. Check git status and verify repository
2. Stage files (ask confirmation if {{check_files}} is true)
3. Create commit with "{{commit_type}}: {{commit_message}}"
4. Push to {{target_branch}} (force if {{force_push}} is true)
5. Create PR using MCP GitHub server if {{create_pr}} is true
6. Show summary with repo URL and commit details

Handle errors gracefully and confirm destructive operations.
```

---

## 🎯 **USAGE EXAMPLES:**

### **Example 1: Bug Fix**
```
Repository Owner: Janzen-KMC
Repository Name: TESTJANZEN
Target Branch: main
Commit Type: fix
Commit Message: user validation in authentication
Push Description: Fixed email validation bug that was causing login issues
Review Files: ✅ true
Create PR: ☐ false
Force Push: ☐ false
```
**Result**: `fix: user validation in authentication`

### **Example 2: New Feature with PR**
```
Repository Owner: Janzen-KMC
Repository Name: DellPortTracer
Target Branch: main
Commit Type: feat
Commit Message: added batch port scanning
Push Description: Implemented batch scanning functionality for multiple hosts
Review Files: ✅ true
Create PR: ✅ true
Force Push: ☐ false
```
**Result**: `feat: added batch port scanning` + creates pull request

### **Example 3: Documentation Update**
```
Repository Owner: client-org
Repository Name: client-project
Target Branch: main
Commit Type: docs
Commit Message: updated API documentation
Push Description: Added examples and usage instructions
Review Files: ✅ true
Create PR: ☐ false
Force Push: ☐ false
```
**Result**: `docs: updated API documentation`

---

## 🔄 **WORKFLOW PROCESS:**

1. **Navigate** to any Git project directory
2. **`Ctrl+Shift+P`** → "Push Updates to GitHub"
3. **Fill form** with project-specific details
4. **Execute** → AI handles all Git operations
5. **Get results** with repo URL, commit hash, PR links

---

## ✨ **KEY FEATURES:**

- ✅ **Universal**: Works with any Git repository
- ✅ **Flexible**: Different parameters each time
- ✅ **Smart Commits**: Semantic commit messages
- ✅ **MCP Integration**: Automatic PR creation
- ✅ **Safety Checks**: Confirms destructive operations
- ✅ **File Review**: Optional staging confirmation
- ✅ **Error Handling**: Graceful failure recovery

---

## 🚀 **COMPANION WORKFLOWS:**

### **1. Create Python API Project** (Existing)
- **Purpose**: Create new Python API projects with Clean Architecture
- **Usage**: One-time project setup
- **Includes**: GitHub repo creation option

### **2. Push Updates to GitHub** (New)
- **Purpose**: Push changes to existing repositories
- **Usage**: Ongoing development workflow
- **Includes**: Smart commits and PR creation

**Both workflows work together for complete development lifecycle!**

---

## 📝 **SETUP INSTRUCTIONS:**

1. **Open Warp**: `Ctrl+Shift+P` → "Warp Drive"
2. **Create Workflow**: "Create New Workflow"
3. **Name**: `Push Updates to GitHub`
4. **Add Parameters**: Copy all parameters from above
5. **Add Prompt**: Copy the prompt template from above
6. **Save**: Now available in Command Palette
7. **Use**: Navigate to project → `Ctrl+Shift+P` → workflow name

---

**This workflow is now permanently saved and ready for use across all your projects!** 🎉