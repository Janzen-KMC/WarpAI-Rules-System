# Warp AI Project Cookiecutter - Setup Guide

This guide will help you set up and use the Warp AI Project Cookiecutter system for seamless project creation.

## 📋 Prerequisites

Before using this system, ensure you have:

1. **Warp Terminal** installed and configured
2. **PowerShell** (Windows) or Bash (Unix-like systems)
3. **Git** for version control
4. **Python 3.9+** (for Python projects)
5. **Node.js 16+** (for Node.js/React projects)
6. **Docker** (optional, for containerization)

## 🚀 Initial Setup

### 1. Configure Global Warp Rules

1. Open Warp terminal
2. Go to `Settings > AI > Knowledge > Manage Rules`
3. Copy the contents from `global-rules/WARP.md` into your Global Rules
4. This ensures all projects follow consistent standards

### 2. Add Scripts to PATH (Optional)

For easier access to the project creation scripts:

```powershell
# Add the scripts directory to your PowerShell profile
$profilePath = $PROFILE
if (!(Test-Path $profilePath)) { New-Item -Path $profilePath -ItemType File -Force }
Add-Content $profilePath '$env:PATH += ";C:\Users\janestrada\Documents\WARP PROJ\scripts"'
```

### 3. Configure Warp Drive (Recommended)

1. Open Warp Command Palette (`Ctrl+Shift+P`)
2. Search for "Warp Drive"
3. Upload the workflow files from the `workflows/` directory
4. This enables quick access to project templates

## 🎯 Usage Methods

### Method 1: PowerShell Script (Interactive)

The easiest way to create new projects:

```powershell
# Navigate to your development directory
cd "C:\Development"

# Run the interactive project generator
& "C:\Users\janestrada\Documents\WARP PROJ\scripts\New-WarpProject.ps1" -Interactive
```

This will:
1. Show available project templates
2. Ask for project parameters
3. Generate a Warp AI prompt
4. Guide you through the creation process

### Method 2: Direct Warp AI Agent Mode

For custom or one-off projects:

1. Press `Ctrl+I` to open Agent Mode
2. Use one of the workflow prompts from the `workflows/` directory
3. Customize parameters as needed
4. Let the AI create your project

### Method 3: Warp Drive Workflows

If you've uploaded workflows to Warp Drive:

1. Open Command Palette (`Ctrl+Shift+P`)
2. Search for your workflow (e.g., "Create Python API Project")
3. Fill in the parameters
4. Execute the workflow

## 🏗️ Project Templates

### Python API (`python-api`)

**Features:**
- FastAPI with Clean Architecture
- Layered structure (Domain, Application, Infrastructure)
- SQLAlchemy ORM with Alembic migrations
- Pytest testing framework
- Docker containerization
- Comprehensive documentation

**Usage:**
```powershell
.\New-WarpProject.ps1 -ProjectType python-api -Interactive
```

**Parameters:**
- `project_name`: Your project name
- `project_description`: Brief description
- `author_name`: Your name
- `python_version`: Python version (3.9, 3.10, 3.11, 3.12)
- `database_type`: Database (postgresql, mysql, sqlite, mongodb)
- `include_docker`: Include Docker configuration
- `include_tests`: Include test framework
- `include_monitoring`: Include monitoring tools

### Node.js API (`node-api`)

Coming soon - Express.js API with TypeScript and layered architecture.

### React App (`react-app`)

Coming soon - Modern React application with TypeScript.

### Data Science (`data-science`)

Coming soon - Jupyter-based data science project.

### Full-Stack (`fullstack`)

Coming soon - Complete full-stack application.

## 🔄 Workflow Process

### 1. Project Initialization

When you run the script or workflow:

1. **Parameter Collection**: Script gathers project requirements
2. **Prompt Generation**: Creates a comprehensive AI prompt
3. **Agent Mode Launch**: Opens Warp AI with the prompt
4. **Project Creation**: AI creates the complete project structure

### 2. AI Agent Actions

The AI will:

1. Create the directory structure
2. Generate all necessary files
3. Configure dependencies
4. Set up Docker containers
5. Initialize git repository
6. Create virtual environment
7. Install dependencies
8. Generate documentation

### 3. Post-Creation Setup

After AI completes the project:

1. Navigate to the project directory
2. Activate virtual environment (Python projects)
3. Review the generated README.md
4. Start the development server
5. Begin development

## 🛠️ Customization

### Adding New Project Templates

1. Create a new directory in `templates/`
2. Add a `template.yaml` configuration file
3. Create template files with Jinja2 syntax
4. Add workflow in `workflows/` directory
5. Update the PowerShell script configurations

### Modifying Existing Templates

1. Edit files in the respective `templates/` directory
2. Update workflow configurations if needed
3. Test with a sample project creation

### Custom Rules

Create project-specific rules by:

1. Adding rules to the global `WARP.md` file
2. Creating custom workflow files
3. Modifying the PowerShell script parameters

## 📚 Examples

### Creating a Python API Project

```powershell
# Interactive mode
.\New-WarpProject.ps1 -Interactive

# Non-interactive mode
.\New-WarpProject.ps1 -ProjectType python-api -ProjectName "my-awesome-api"
```

### Using Agent Mode Directly

Press `Ctrl+I` and use this prompt:

```
Create a new Python API project with Clean Architecture following these specifications:

Project Name: my-awesome-api
Project Description: A RESTful API for managing user data
Author: Jane Estrada
Python Version: 3.11
Database: postgresql
Include Docker: true
Include Tests: true
Include Monitoring: true

Please follow the workflow defined in: C:\Users\janestrada\Documents\WARP PROJ\workflows\create-python-api.yaml

Create the complete project structure with:
- Layered architecture (Domain, Application, Infrastructure)
- Sample User entity with CRUD operations
- FastAPI endpoints
- Database models and migrations
- Comprehensive tests
- Docker configuration
- Complete documentation
```

## 🔧 Troubleshooting

### Common Issues

**PowerShell Execution Policy:**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**Missing Dependencies:**
Ensure Python, Node.js, Git, and Docker are installed and in PATH.

**Warp AI Context Issues:**
Make sure the global rules are properly configured in Warp settings.

**Template Not Found:**
Verify the templates directory structure matches the configuration.

### Getting Help

1. Check the project README.md files
2. Review the generated WARP.md file in your project
3. Use Warp AI Agent Mode for debugging
4. Consult the workflow files for reference

## 🎉 Next Steps

Once you have a project created:

1. **Development**: Start coding your application logic
2. **Testing**: Run the provided test suite
3. **Deployment**: Use the included Docker configuration
4. **Documentation**: Update the project README and docs
5. **Collaboration**: Share WARP.md rules with your team

## 📖 Advanced Features

### Team Collaboration

- Share the entire `WARP PROJ` directory with your team
- Use version control for workflow files
- Maintain consistent project structures across the team

### CI/CD Integration

- Generated projects include GitHub Actions workflows
- Docker configurations for easy deployment
- Testing and linting configurations

### Monitoring and Observability

- Built-in logging configuration
- Health check endpoints
- Monitoring tool integration (when enabled)

This system is designed to grow with your needs. Feel free to customize templates, add new project types, and adapt workflows to match your team's requirements!