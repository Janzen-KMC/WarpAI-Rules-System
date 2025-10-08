# 🔍 PROJECT CONTEXT REVIEW PROMPT

## 🎯 **Purpose:**
This prompt helps me quickly understand the current state, structure, and progress of any ongoing project to prevent hallucinations and provide accurate assistance.

## 🚀 **The Prompt:**

```
Please help me understand the current project context by analyzing:

**1. PROJECT OVERVIEW:**
- Current working directory and project name
- Main purpose/goal of this project
- Technology stack being used
- Project type (API, web app, library, workflow system, etc.)

**2. DIRECTORY STRUCTURE:**
- Show current directory structure with key files/folders
- Identify main entry points (main.py, index.js, etc.)
- List configuration files (package.json, requirements.txt, etc.)
- Note any special directories (src/, tests/, docs/, workflows/, etc.)

**3. RECENT FILES & CHANGES:**
- List recently modified files (last 5-10 files)
- Show git status if this is a git repository
- Identify any new files created in recent work
- Note any deleted or moved files

**4. PROJECT STATE:**
- What was the last major task/feature worked on?
- Current development stage (setup, implementation, testing, deployment)
- Any known issues or blockers
- Dependencies that have been set up

**5. KEY CONFIGURATIONS:**
- Main configuration files and their purpose
- Environment variables or settings files
- Build/deployment configurations
- Testing setup

**6. RELATED PROJECTS/CONTEXT:**
- Is this part of a larger system?
- Related repositories or projects
- Dependencies on other projects
- Integration points

**Please provide a concise summary that gives me complete context about where we are and what we're working on.**
```

---

## 📋 **Quick Context Commands:**

### **Basic Structure Review:**
```bash
# Show directory structure
tree /F /A
# OR
Get-ChildItem -Recurse -Directory | Select-Object Name, FullName

# Show recent files
Get-ChildItem -File | Sort-Object LastWriteTime -Descending | Select-Object -First 10 Name, LastWriteTime
```

### **Git Context:**
```bash
# Current git status
git status
git log --oneline -5
git branch -v
```

### **Project Files:**
```bash
# Find configuration files
Get-ChildItem -Recurse -Include "*.json","*.yaml","*.yml","*.toml","*.ini","*.cfg" | Select-Object Name, Directory
```

---

## 🎯 **Usage Scenarios:**

### **When Starting New Session:**
Use this prompt to quickly understand what we were working on and current project state.

### **When Switching Between Projects:**
Get oriented with different project structure and current status.

### **Before Major Changes:**
Review current state to ensure changes align with existing architecture.

### **When Debugging Issues:**
Understand current file structure and recent changes that might be related.

---

## 🔄 **Template for Quick Review:**

```
CURRENT PROJECT: [Name]
LOCATION: [Directory Path]
PURPOSE: [Brief Description]
TECH STACK: [Technologies Used]
LAST WORKED ON: [Recent Task/Feature]
STATUS: [Current State]
KEY FILES: [Important Files List]
NEXT STEPS: [What's Planned Next]
```

---

## ⚡ **Quick Commands for Context:**

### **Full Project Review:**
```powershell
Write-Host "=== PROJECT CONTEXT REVIEW ===" -ForegroundColor Cyan
Write-Host "Current Directory: $PWD" -ForegroundColor Green
Write-Host "Files in directory:" -ForegroundColor Yellow
Get-ChildItem | Format-Table Name, Length, LastWriteTime
Write-Host "Git Status:" -ForegroundColor Yellow
git status --short 2>$null
Write-Host "Recent commits:" -ForegroundColor Yellow  
git log --oneline -3 2>$null
```

### **Structure Only:**
```powershell
Write-Host "=== DIRECTORY STRUCTURE ===" -ForegroundColor Cyan
tree /F /A
```

### **Recent Activity:**
```powershell
Write-Host "=== RECENT ACTIVITY ===" -ForegroundColor Cyan
Get-ChildItem -Recurse -File | Sort-Object LastWriteTime -Descending | Select-Object -First 10 | Format-Table Name, LastWriteTime, Directory
```

---

This prompt will help me quickly get back up to speed on any project and provide accurate, context-aware assistance! 🎯