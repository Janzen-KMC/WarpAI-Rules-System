# 🔧 PowerShell Workflows Usage Guide

## 🎯 **Overview**

These are **Type 2 workflows** - direct PowerShell execution workflows that run pure PowerShell commands without Agent Mode dependency.

## 📁 **Available PowerShell Workflows:**

### **1. Git Push (PowerShell)**
- **File**: `git-push-powershell.yaml`
- **Purpose**: Direct Git operations with semantic commits
- **Execution**: Pure PowerShell commands

### **2. Create Python API Project (PowerShell)**
- **File**: `create-python-api-powershell.yaml`  
- **Purpose**: Generate complete Python API projects
- **Execution**: Pure PowerShell file operations

## 🚀 **How to Use:**

### **Method 1: Warp Drive GUI**
1. **Open Warp Drive** in your terminal
2. **Import/Add** the PowerShell workflow YAML file
3. **Fill parameter forms** in Warp Drive interface
4. **Execute** - PowerShell script runs directly

### **Method 2: Direct PowerShell Execution**
```powershell
# Extract the PowerShell script from the YAML
# Save as .ps1 file and run with parameters

# Example - Git Push:
.\git-push.ps1 -repo_owner "Janzen-KMC" -repo_name "TESTJANZEN" -commit_type "docs" -commit_message "Update documentation"

# Example - Create Project:
.\create-python-api.ps1 -project_name "MyNewAPI" -create_github_repo $true
```

## ⚡ **Key Features:**

### **Git Push Workflow:**
- ✅ **Parameter validation** with PowerShell types
- ✅ **Semantic commit types** (feat, fix, docs, etc.)
- ✅ **File review** before commit
- ✅ **Error handling** with exit codes
- ✅ **Colored output** for better UX
- ✅ **Optional PR creation** via GitHub CLI

### **Python API Creation Workflow:**
- ✅ **Clean Architecture** structure generation
- ✅ **Complete project files** (FastAPI, requirements, configs)
- ✅ **Virtual environment** creation and setup
- ✅ **Git initialization** with first commit
- ✅ **GitHub repository** creation and push
- ✅ **Dependency installation** automation

## 🎯 **Advantages of PowerShell Workflows:**

### **vs Agent Mode:**
✅ **Predictable execution** - Same commands every time  
✅ **No AI dependency** - Pure PowerShell logic  
✅ **Faster execution** - No AI processing overhead  
✅ **Debuggable** - Standard PowerShell debugging  
✅ **Version controllable** - Exact script versions  

### **vs Manual Commands:**
✅ **Parameter validation** - Built-in PowerShell validation  
✅ **Error handling** - Proper exit codes and error messages  
✅ **Reusable** - Save and share workflows  
✅ **GUI interface** - Warp Drive parameter forms  
✅ **Documentation** - Self-documenting parameters  

## 🔄 **Workflow Comparison:**

| Feature | Agent Mode | PowerShell Workflows |
|---------|------------|---------------------|
| **Intelligence** | ✅ Context-aware | ❌ Fixed logic |
| **Flexibility** | ✅ Adapts to scenarios | ❌ Rigid execution |
| **Predictability** | ❌ Variable results | ✅ Consistent output |
| **Speed** | ❌ AI processing time | ✅ Instant execution |
| **Debugging** | ❌ Hard to debug | ✅ Standard debugging |
| **Dependencies** | ❌ Requires Agent Mode | ✅ Pure PowerShell |

## 🎯 **When to Use Each:**

### **Use PowerShell Workflows When:**
- ✅ **Repetitive tasks** with known parameters
- ✅ **Production environments** requiring predictable behavior
- ✅ **Team workflows** where consistency is key
- ✅ **CI/CD integration** where reliability is critical
- ✅ **Simple operations** that don't need AI intelligence

### **Use Agent Mode When:**
- ✅ **Complex problem solving** requiring intelligence
- ✅ **Context-dependent** operations
- ✅ **One-off tasks** that don't justify writing scripts
- ✅ **Exploratory work** where flexibility is needed
- ✅ **Learning scenarios** where you want to see different approaches

## 🚀 **Testing Your PowerShell Workflows:**

### **Test Git Push Workflow:**
```powershell
# In your TESTJANZEN project:
cd "C:\Users\janestrada\Documents\Projects\TESTJANZEN"

# Make a small change
echo "Test change" >> test.txt

# Run the workflow (when deployed to Warp Drive)
# Or extract the script and run directly
```

### **Test Python API Creation:**
```powershell
# In your projects directory:
cd "C:\Users\janestrada\Documents\Projects"

# Run the workflow to create a new project
# This will create a complete Python API structure
```

## 🎯 **Next Steps:**

1. **Deploy workflows** to Warp Drive
2. **Test both workflows** with real parameters  
3. **Compare performance** vs Agent Mode
4. **Create additional** PowerShell workflows as needed
5. **Build workflow library** for common tasks

**Your complete workflow ecosystem:**
- **Agent Mode** for intelligent, flexible tasks
- **PowerShell Workflows** for predictable, repeatable tasks
- **Prompt Lists** for quick, natural language interactions

**Best of all worlds!** 🚀