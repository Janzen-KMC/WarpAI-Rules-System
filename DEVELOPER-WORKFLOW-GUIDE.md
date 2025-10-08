# 👨‍💻 Developer Workflow Guide

## 🎯 **Your Daily Workflow (Following DevOps Best Practices)**

### **What You Do:**
✅ **Push to development branch** only  
✅ **Use your WARP Push workflow**  
✅ **Create feature branches** (optional)  
✅ **Communicate with DevOps** for releases  

### **What You DON'T Do:**
❌ **Never push to main/master**  
❌ **Never create version tags** (v1.0.0)  
❌ **Never push directly to production**  

---

## 🔄 **Step-by-Step Process**

### **Daily Development:**
1. **Work on development branch**:
   ```bash
   git checkout development
   git pull origin development  # Get latest changes
   # Make your changes
   ```

2. **Use "Push Updates to Github" workflow** with these settings:
   - **repo_owner**: `Janzen-KMC`
   - **repo_name**: `TESTJANZEN`
   - **target_branch**: `development` ← **Always development**
   - **commit_type**: Choose appropriate type (feat, fix, docs, etc.)
   - **commit_message**: Describe your changes

3. **CI automatically builds**: Development Docker image
   ```
   Result: ghcr.io/janzen-kmc/testjanzen:dev-{commit-sha}
   ```

### **For Releases:**
1. **Communicate with DevOps**: "Ready for staging/production"
2. **DevOps creates tags**: `v1.0.0-alpha` (staging), `v1.0.0` (production)  
3. **CI builds release images** automatically

---

## 🏗️ **Branch Strategy (Based on Your DevOps CI Workflow)**

```
main (production)     ← DevOps creates v*.*.* tags here
  ↑
development          ← You push here (triggers dev builds)
  ↑
feature/your-work    ← Optional: Your feature branches

Note: No separate staging branch - staging uses v*.*.*-alpha tags
```

### **Your Workflow Settings:**
```yaml
# Always use these in your Push workflow:
target_branch: development  # Never main!
create_pr: false           # Direct push to development
check_files: true          # Review before pushing
```

### **Update Your Current Workflow:**
Your current workflow defaults to `main` - you should change it to `development`:
```powershell
# Current (risky):
[string]$target_branch = "main",

# Should be (safe):
[string]$target_branch = "development",
```

---

## 📋 **Example Scenarios**

### **Scenario 1: New Feature**
```
You: Work on user authentication
You: Push to development branch via WARP workflow
CI: Builds ghcr.io/janzen-kmc/repo:dev-abc1234
DevOps: Merges development → main when ready
DevOps: Creates v1.1.0-alpha tag on main
CI: Builds ghcr.io/janzen-kmc/repo:v1.1.0-alpha (staging)
DevOps: Creates v1.1.0 tag on main after testing  
CI: Builds ghcr.io/janzen-kmc/repo:v1.1.0 (production)
```

### **Scenario 2: Bug Fix**
```
You: Fix login bug
You: Push to development (commit_type: fix)
CI: Builds ghcr.io/janzen-kmc/repo:dev-def5678
DevOps: Merges development → main for hotfix
DevOps: Creates v1.0.1-alpha tag on main
CI: Builds ghcr.io/janzen-kmc/repo:v1.0.1-alpha (staging)
DevOps: Creates v1.0.1 tag on main after verification
CI: Builds ghcr.io/janzen-kmc/repo:v1.0.1 (production)
```

---

## 🎯 **Communication with DevOps**

### **When to Contact DevOps:**
- ✅ **Feature complete**: "User auth feature ready for staging"
- ✅ **Bug fix ready**: "Login bug fixed, ready for hotfix release"
- ✅ **Major changes**: "Database migration needed for next release"
- ✅ **Dependencies**: "New dependencies added, may need Dockerfile update"

### **What DevOps Handles:**
- 🔧 **Version tagging**: Creating v1.0.0, v1.0.0-alpha tags
- 🔧 **Production merges**: Merging development → main
- 🔧 **Release management**: Coordinating deployments
- 🔧 **Infrastructure**: Docker images, deployments, monitoring

---

## 🚀 **Your Optimized WARP Workflow**

### **Standard Development Push:**
```
repo_owner: Janzen-KMC
repo_name: TESTJANZEN
target_branch: development    ← Always development
commit_type: feat             ← Choose appropriate type
commit_message: Add user login system
push_description: Implemented JWT authentication with role-based access
check_files: ✓                ← Review changes
create_pr: ✗                  ← Direct push to development
force_push: ✗                 ← Never force push
```

### **Result:**
- ✅ **Code pushed** to development branch
- ✅ **CI builds** development Docker image  
- ✅ **Ready for DevOps** to manage releases
- ✅ **No production risks** - can't break anything!

**This workflow keeps you productive while following enterprise best practices!** 🎯