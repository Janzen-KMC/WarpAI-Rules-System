# Workflow Usage Guide

This guide explains how to use the enhanced workflows with MCP GitHub integration.

## 🚀 **1. Create Python API Project (Enhanced)**

**Workflow**: `Create Python API Project`  
**Location**: `workflows/create-python-api.yaml`

### **New GitHub Parameters Added:**
- ✅ **Create GitHub Repository**: Checkbox to create repo
- ✅ **GitHub Username**: Your GitHub username
- ✅ **Repository Visibility**: Public or Private

### **How to Use:**
1. Press `Ctrl+Shift+P` in Warp
2. Search: "Create Python API Project"
3. Fill out the form:
   - **Project Name**: `my-new-api`
   - **Description**: `My awesome API project`
   - **Author**: `Your Name`
   - **Create GitHub Repository**: ✅ `true`
   - **GitHub Username**: `your-username`
   - **Repository Visibility**: `private`
4. Click **Run**

### **What It Does:**
- ✅ Creates complete Python API project structure
- ✅ Sets up Clean Architecture
- ✅ **NEW**: Creates GitHub repository via MCP
- ✅ **NEW**: Pushes initial commit to GitHub
- ✅ **NEW**: Updates README with repo links and badges

---

## 📤 **2. Push Updates to GitHub (New Standalone)**

**Workflow**: `Push Updates to GitHub Repository`  
**Location**: `workflows/git-push-updates.yaml`

### **Parameters:**
- **Repository Owner**: GitHub username/org
- **Repository Name**: Repo name (without .git)
- **Branch**: Target branch (default: main)
- **Commit Type**: feat, fix, docs, style, etc.
- **Commit Message**: Custom message (if type is 'custom')
- **Push Description**: Detailed description for PRs
- **Check Files**: Review files before staging
- **Force Push**: Use with caution
- **Create Pull Request**: Auto-create PR

### **How to Use:**
1. Navigate to your project directory
2. Press `Ctrl+Shift+P` in Warp
3. Search: "Push Updates to GitHub Repository"
4. Fill out the form:
   - **Repository Owner**: `janestrada`
   - **Repository Name**: `TESTJANZEN`
   - **Commit Type**: `feat` (or `fix`, `docs`, etc.)
   - **Push Description**: `Added new user management features`
   - **Create Pull Request**: `true` (if you want a PR)
5. Click **Run**

### **What It Does:**
- ✅ Analyzes current git status
- ✅ Reviews changed files (if enabled)
- ✅ Creates smart commit message
- ✅ Pushes to specified branch
- ✅ **NEW**: Creates pull request via MCP (optional)
- ✅ Shows repository links and status

---

## 🔧 **MCP Server Integration**

Both workflows now leverage your configured MCP GitHub server to:
- ✅ **Create repositories** directly via GitHub API
- ✅ **Create pull requests** with proper formatting
- ✅ **Set repository metadata** (description, visibility, topics)
- ✅ **Handle authentication** seamlessly

---

## 📋 **Usage Examples**

### **Example 1: New Project with GitHub**
```
Project Name: inventory-manager
Create GitHub Repository: ✅ true
GitHub Username: janestrada
Repository Visibility: private
```
**Result**: Creates project + GitHub repo `janestrada/inventory-manager`

### **Example 2: Push Bug Fix**
```
Repository Owner: janestrada
Repository Name: TESTJANZEN
Commit Type: fix
Push Description: Fixed user validation bug in email domain
Create Pull Request: true
```
**Result**: Commits as "fix: Fixed user validation bug in email domain" + creates PR

### **Example 3: Push Documentation**
```
Repository Owner: janestrada
Repository Name: TESTJANZEN
Commit Type: docs
Push Description: Updated API documentation with new endpoints
```
**Result**: Commits as "docs: Updated API documentation with new endpoints"

---

## 🎯 **Best Practices**

### **For New Projects:**
- Always use descriptive project names
- Set repository to **private** initially
- Include comprehensive project descriptions
- Let the workflow create the GitHub repo automatically

### **For Updates:**
- Use semantic commit types (`feat`, `fix`, `docs`, etc.)
- Review files before staging (keep `check_files: true`)
- Use pull requests for main branch updates
- Add detailed descriptions for complex changes

### **Safety Tips:**
- Never use force push on shared branches
- Review changes before pushing to main/master
- Use pull requests for collaborative projects
- Keep commit messages clear and descriptive

---

## 🚀 **Quick Commands**

### **Create New Project:**
`Ctrl+Shift+P` → "Create Python API Project"

### **Push Updates:**
`Ctrl+Shift+P` → "Push Updates to GitHub Repository"

### **Manual GitHub Operations:**
Your MCP server also supports direct GitHub operations through the assistant interface.

---

## 🔍 **Troubleshooting**

### **Authentication Issues:**
- Ensure MCP GitHub server is properly configured
- Check GitHub personal access token permissions
- Verify repository access rights

### **Repository Not Found:**
- Double-check repository owner and name
- Ensure repository exists on GitHub
- Verify your access permissions

### **Push Failures:**
- Check for merge conflicts
- Verify branch exists on remote
- Ensure you have push permissions

---

## 🎉 **You're All Set!**

Your workflows are now enhanced with:
- ✅ **Automatic repository creation**
- ✅ **Smart commit management**
- ✅ **Pull request automation**
- ✅ **MCP GitHub integration**

Start creating projects and pushing updates with ease! 🚀