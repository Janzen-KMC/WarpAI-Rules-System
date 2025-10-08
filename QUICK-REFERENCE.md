# 🚀 Warp AI Project Cookiecutter - Quick Reference

## 🎯 Quick Commands

### Create New Project (Interactive)
```powershell
& "C:\Users\janestrada\Documents\WARP PROJ\scripts\New-WarpProject.ps1" -Interactive
```

### Create Python API Project
```powershell
& "C:\Users\janestrada\Documents\WARP PROJ\scripts\New-WarpProject.ps1" -ProjectType python-api -Interactive
```

### Direct Agent Mode Prompt (Ctrl+I)
```
Create a new Python API project with Clean Architecture:
Project Name: {{your-project-name}}
Project Description: {{your-description}}
Author: {{your-name}}
Python Version: 3.11
Database: postgresql
Include Docker: true
Include Tests: true
Include Monitoring: true

Follow the workflow in: C:\Users\janestrada\Documents\WARP PROJ\workflows\create-python-api.yaml
```

## 📁 Directory Structure Reference

```
WARP PROJ/
├── 📖 README.md                  # Main documentation
├── 📖 SETUP.md                   # Setup instructions
├── 📖 QUICK-REFERENCE.md          # This file
├── 
├── 📁 templates/                  # Project templates
│   ├── 🐍 python-api/           # Python FastAPI template
│   ├── 🟢 node-api/             # Node.js API template  
│   ├── ⚛️  react-app/            # React application template
│   ├── 📊 data-science/          # Data science template
│   └── 🔄 fullstack/            # Full-stack template
│
├── 📁 workflows/                  # Warp Drive workflows
│   ├── create-python-api.yaml
│   ├── create-node-api.yaml
│   └── create-react-app.yaml
│
├── 📁 scripts/                    # Automation scripts
│   └── New-WarpProject.ps1       # Main project generator
│
├── 📁 global-rules/               # Global WARP.md rules
│   └── WARP.md                   # Standard rules for all projects
│
└── 📁 examples/                   # Example projects
    └── (Generated example projects)
```

## 🎨 Project Types Available

| Type | Description | Status |
|------|-------------|--------|
| `python-api` | FastAPI + Clean Architecture | ✅ Ready |
| `node-api` | Express.js + TypeScript | 🚧 Coming Soon |
| `react-app` | React + TypeScript | 🚧 Coming Soon |
| `data-science` | Jupyter + ML Libraries | 🚧 Coming Soon |
| `fullstack` | React + Python/Node API | 🚧 Coming Soon |

## 🔧 Setup Checklist

- [ ] Install Warp Terminal
- [ ] Configure Global Rules (`Settings > AI > Knowledge > Manage Rules`)
- [ ] Copy `global-rules/WARP.md` content to Global Rules
- [ ] (Optional) Add scripts to PATH
- [ ] (Optional) Upload workflows to Warp Drive

## 💡 Pro Tips

### 1. Custom Project Creation
```
Press Ctrl+I → Use workflow prompt → Customize parameters → Let AI create
```

### 2. Team Sharing
```
Share entire WARP PROJ directory → Team gets consistent templates
```

### 3. Adding New Templates
```
Create template/ directory → Add workflow → Update PowerShell script
```

### 4. Testing Templates
```powershell
# Test in a temporary directory first
cd C:\temp
& "C:\Users\janestrada\Documents\WARP PROJ\scripts\New-WarpProject.ps1" -Interactive
```

## 🏃‍♀️ Quick Start (30 seconds)

1. **Open Warp Terminal**
2. **Navigate to your dev folder**: `cd C:\Development`
3. **Run the generator**: `& "C:\Users\janestrada\Documents\WARP PROJ\scripts\New-WarpProject.ps1" -Interactive`
4. **Select project type**: Choose option (e.g., `1` for Python API)
5. **Fill parameters**: Project name, description, your name, etc.
6. **Press Ctrl+I**: Warp opens Agent Mode with your prompt
7. **Execute**: Review and approve the AI's plan
8. **Done!**: Your project is created with full structure

## 🔍 Common Patterns

### Python API Project Structure
```
my-api/
├── src/my-api/
│   ├── domain/          # Business logic
│   ├── application/     # Use cases
│   ├── infrastructure/  # External concerns
│   ├── main.py         # App entry point
│   └── config.py       # Configuration
├── tests/              # All tests
├── docs/               # Documentation
├── Dockerfile          # Container config
├── docker-compose.yml  # Multi-service setup
├── requirements.txt    # Dependencies
├── WARP.md            # Project rules
└── README.md          # Setup instructions
```

### Typical Workflow
```
1. Generate project structure
2. Navigate to project: cd my-project
3. Activate environment: .\venv\Scripts\activate (Python)
4. Install dependencies: pip install -r requirements-dev.txt
5. Start development: uvicorn main:app --reload
6. Open docs: http://localhost:8000/docs
7. Run tests: pytest
```

## 🆘 Emergency Commands

### Fix PowerShell Execution Policy
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Reset to Clean State
```powershell
# Remove generated project if something went wrong
Remove-Item -Recurse -Force "project-name"
```

### Test Script Without Execution
```powershell
# Just see what the script would do
Get-Content "C:\Users\janestrada\Documents\WARP PROJ\scripts\New-WarpProject.ps1" | Select-String "function"
```

## 📞 Getting Help

1. **Check SETUP.md**: Comprehensive setup guide
2. **Review workflows/**: See exact prompts used
3. **Use Agent Mode**: Ask Warp AI for help
4. **Check global-rules/WARP.md**: See coding standards

---

**Happy Coding! 🎉**