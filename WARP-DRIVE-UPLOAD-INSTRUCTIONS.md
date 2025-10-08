# 🚀 Warp Drive Workflow Upload Instructions

## **"Push Updates to GitHub" Workflow**

### **📁 Files Created:**
- `workflows/push-github-updates.yaml` - Full workflow configuration
- `workflows/warp-drive-push-updates.json` - Simplified Warp Drive format

### **🔧 How to Upload to Warp Drive:**

1. **Open Warp Command Palette**: `Ctrl+Shift+P`
2. **Search**: "Warp Drive" or "Manage Workflows"
3. **Select**: "Upload Workflow" or "Import Workflow" 
4. **Choose File**: `C:\Users\janestrada\Documents\WARP PROJ\workflows\warp-drive-push-updates.json`
5. **Upload**: Confirm and save

### **🎯 After Upload - How to Use:**

1. **Navigate** to any Git project directory
2. **Open Command Palette**: `Ctrl+Shift+P`
3. **Search**: "Push Updates to GitHub"
4. **Fill Form** with these fields:

```
┌─────────────────────────────────────────┐
│ Push Updates to GitHub                  │
├─────────────────────────────────────────┤
│ Repository Owner: Janzen-KMC            │
│ Repository Name: TESTJANZEN             │
│ Target Branch: main                     │
│ Commit Type: [feat/fix/docs/etc] ▼      │
│ Commit Message: [optional]              │
│ Push Description: [optional textarea]   │
│ ☑️ Review Files Before Staging          │
│ ☐ Create Pull Request                   │
│ ☐ Force Push                           │
└─────────────────────────────────────────┘
```

5. **Click Execute** - The AI will handle the rest!

### **✨ What the Workflow Does:**

1. **🔍 Pre-push Analysis**:
   - Checks git status 
   - Verifies repository
   - Shows file changes

2. **📁 File Review** (if enabled):
   - Lists all changed files
   - Asks for confirmation
   - Stages selected files

3. **💬 Smart Commit**:
   - Creates formatted commit message
   - Uses semantic commit types
   - Adds detailed description

4. **🚀 Push to GitHub**:
   - Pushes to specified branch
   - Handles errors gracefully
   - Shows push results

5. **🔗 Pull Request** (if enabled):
   - Creates PR via MCP GitHub server
   - Uses commit message as title
   - Adds description from form

6. **📊 Summary**:
   - Shows repository URL
   - Displays commit details
   - Provides next steps

### **🎯 Example Usage:**

**For Bug Fix:**
```
Repository Owner: Janzen-KMC
Repository Name: TESTJANZEN  
Commit Type: fix
Commit Message: user validation in email domain
```
**Result**: `fix: user validation in email domain`

**For New Feature:**
```
Repository Owner: Janzen-KMC
Repository Name: TESTJANZEN
Commit Type: feat
Commit Message: user management API endpoints
Create Pull Request: ✅ true
```
**Result**: `feat: user management API endpoints` + creates PR

**For Documentation:**
```
Repository Owner: Janzen-KMC
Repository Name: TESTJANZEN
Commit Type: docs
Commit Message: API usage examples in README
```
**Result**: `docs: API usage examples in README`

### **🛡️ Safety Features:**

- ✅ **Force Push Warning**: Confirms destructive operations
- ✅ **File Review**: Shows what will be committed
- ✅ **Branch Validation**: Checks target branch
- ✅ **Error Handling**: Graceful failure recovery
- ✅ **MCP Integration**: Seamless GitHub operations

---

## **🎉 Ready to Use!**

Once uploaded, your new workflow will appear in the Command Palette as:
**"Push Updates to GitHub"**

Just like your existing **"Create Python API Project"** workflow, but for pushing updates to any repository!

### **🔄 Workflow Comparison:**

| Feature | Create Python API | Push Updates to GitHub |
|---------|------------------|----------------------|
| **Purpose** | Create new projects | Push existing changes |
| **Form Fields** | Project details | Repository & commit details |
| **Output** | New project structure | Git commits & PRs |
| **MCP Integration** | ✅ Repo creation | ✅ PR creation |
| **Usage** | One-time setup | Ongoing development |

Both workflows work together perfectly for your development workflow! 🚀