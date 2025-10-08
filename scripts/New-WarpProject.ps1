&lt;#
.SYNOPSIS
    Creates a new project using Warp AI with predefined templates and workflows.

.DESCRIPTION
    This script automates project creation using Warp AI Agent Mode. It provides
    an interactive interface for selecting project types and configuring parameters.

.PARAMETER ProjectType
    The type of project to create (python-api, node-api, react-app, data-science, fullstack)

.PARAMETER ProjectName
    The name of the project to create

.PARAMETER Interactive
    Run in interactive mode to prompt for all parameters

.EXAMPLE
    .\New-WarpProject.ps1 -ProjectType python-api -ProjectName "my-api" -Interactive

.EXAMPLE
    .\New-WarpProject.ps1 -Interactive
#&gt;

[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [ValidateSet("python-api", "node-api", "react-app", "data-science", "fullstack")]
    [string]$ProjectType,
    
    [Parameter(Mandatory = $false)]
    [string]$ProjectName,
    
    [Parameter(Mandatory = $false)]
    [switch]$Interactive
)

# Configuration
$WarpProjRoot = "C:\Users\janestrada\Documents\WARP PROJ"
$WorkflowsPath = Join-Path $WarpProjRoot "workflows"
$TemplatesPath = Join-Path $WarpProjRoot "templates"

# Project type configurations
$ProjectTypes = @{
    "python-api" = @{
        Name = "Python API with Clean Architecture"
        Description = "FastAPI application with layered architecture"
        WorkflowFile = "create-python-api.yaml"
        DefaultParams = @{
            python_version = "3.11"
            database_type = "postgresql"
            include_docker = $true
            include_tests = $true
            include_monitoring = $true
        }
    }
    "node-api" = @{
        Name = "Node.js API"
        Description = "Express.js API with TypeScript"
        WorkflowFile = "create-node-api.yaml"
        DefaultParams = @{
            node_version = "18"
            database_type = "postgresql"
            include_docker = $true
            include_tests = $true
        }
    }
    "react-app" = @{
        Name = "React Application"
        Description = "Modern React application with TypeScript"
        WorkflowFile = "create-react-app.yaml"
        DefaultParams = @{
            react_version = "18"
            include_routing = $true
            include_testing = $true
        }
    }
    "data-science" = @{
        Name = "Data Science Project"
        Description = "Jupyter-based data science project"
        WorkflowFile = "create-data-science.yaml"
        DefaultParams = @{
            python_version = "3.11"
            include_jupyter = $true
            include_ml_libs = $true
        }
    }
    "fullstack" = @{
        Name = "Full-Stack Application"
        Description = "Complete full-stack application"
        WorkflowFile = "create-fullstack.yaml"
        DefaultParams = @{
            frontend = "react"
            backend = "python"
            database_type = "postgresql"
        }
    }
}

function Show-ProjectTypes {
    Write-Host "`n🚀 Available Project Templates:" -ForegroundColor Cyan
    Write-Host "================================" -ForegroundColor Cyan
    
    $i = 1
    foreach ($key in $ProjectTypes.Keys) {
        $config = $ProjectTypes[$key]
        Write-Host "$i. $($config.Name)" -ForegroundColor Green
        Write-Host "   $($config.Description)" -ForegroundColor Gray
        Write-Host ""
        $i++
    }
}

function Get-ProjectTypeChoice {
    Show-ProjectTypes
    
    do {
        $choice = Read-Host "Select project type (1-$($ProjectTypes.Count))"
        $choiceNum = [int]$choice
    } while ($choiceNum -lt 1 -or $choiceNum -gt $ProjectTypes.Count)
    
    $projectTypeKey = ($ProjectTypes.Keys | Sort-Object)[$choiceNum - 1]
    return $projectTypeKey
}

function Get-ProjectParameters {
    param([string]$ProjectType)
    
    $config = $ProjectTypes[$ProjectType]
    $params = @{}
    
    # Always required parameters
    if (-not $ProjectName) {
        $params.project_name = Read-Host "Enter project name"
    } else {
        $params.project_name = $ProjectName
    }
    
    $params.project_description = Read-Host "Enter project description (optional)"
    if ([string]::IsNullOrEmpty($params.project_description)) {
        $params.project_description = $config.Description
    }
    
    $params.author_name = Read-Host "Enter your name"
    
    # Project-specific parameters
    switch ($ProjectType) {
        "python-api" {
            $params.python_version = Read-Host "Python version (default: 3.11)"
            if ([string]::IsNullOrEmpty($params.python_version)) { $params.python_version = "3.11" }
            
            $params.database_type = Read-Host "Database type [postgresql/mysql/sqlite/mongodb] (default: postgresql)"
            if ([string]::IsNullOrEmpty($params.database_type)) { $params.database_type = "postgresql" }
            
            $dockerChoice = Read-Host "Include Docker? [y/N] (default: y)"
            $params.include_docker = ($dockerChoice -eq "y" -or $dockerChoice -eq "Y" -or [string]::IsNullOrEmpty($dockerChoice))
            
            $testsChoice = Read-Host "Include tests? [y/N] (default: y)"
            $params.include_tests = ($testsChoice -eq "y" -or $testsChoice -eq "Y" -or [string]::IsNullOrEmpty($testsChoice))
            
            $monitoringChoice = Read-Host "Include monitoring? [y/N] (default: y)"
            $params.include_monitoring = ($monitoringChoice -eq "y" -or $monitoringChoice -eq "Y" -or [string]::IsNullOrEmpty($monitoringChoice))
        }
        # Add other project types here...
    }
    
    return $params
}

function Invoke-WarpAIProjectCreation {
    param(
        [string]$ProjectType,
        [hashtable]$Parameters
    )
    
    $config = $ProjectTypes[$ProjectType]
    Write-Host "`n🔨 Creating $($config.Name) project..." -ForegroundColor Yellow
    
    # Create the Warp AI prompt
    $warpPrompt = @"
Create a new $($config.Name) project with the following specifications:

Project Name: $($Parameters.project_name)
Project Description: $($Parameters.project_description)
Author: $($Parameters.author_name)
"@

    # Add project-specific parameters
    foreach ($key in $Parameters.Keys) {
        if ($key -notin @('project_name', 'project_description', 'author_name')) {
            $warpPrompt += "`n$($key.Replace('_', ' ').ToTitleCase()): $($Parameters[$key])"
        }
    }
    
    # Add the workflow instructions
    $workflowPath = Join-Path $WorkflowsPath $config.WorkflowFile
    if (Test-Path $workflowPath) {
        $workflowContent = Get-Content $workflowPath -Raw
        $warpPrompt += "`n`nPlease follow the workflow defined in: $workflowPath"
    }
    
    # Launch Warp AI Agent Mode
    Write-Host "`n🤖 Launching Warp AI Agent Mode..." -ForegroundColor Cyan
    Write-Host "Please use the following prompt in Agent Mode (Ctrl+I):" -ForegroundColor Green
    Write-Host "=" * 60 -ForegroundColor Gray
    Write-Host $warpPrompt -ForegroundColor White
    Write-Host "=" * 60 -ForegroundColor Gray
    
    # Copy to clipboard if available
    try {
        $warpPrompt | Set-Clipboard
        Write-Host "`n✅ Prompt copied to clipboard!" -ForegroundColor Green
    } catch {
        Write-Host "`n⚠️  Could not copy to clipboard. Please copy the prompt manually." -ForegroundColor Yellow
    }
    
    Write-Host "`nNext steps:" -ForegroundColor Cyan
    Write-Host "1. Press Ctrl+I to open Agent Mode in Warp" -ForegroundColor White
    Write-Host "2. Paste the prompt (or it should be there already)" -ForegroundColor White
    Write-Host "3. Review and approve the AI's project creation plan" -ForegroundColor White
    Write-Host "4. Let the AI create your project structure" -ForegroundColor White
    
    return $Parameters.project_name
}

function Show-PostCreationInstructions {
    param([string]$ProjectName)
    
    Write-Host "`n🎉 Project creation initiated!" -ForegroundColor Green
    Write-Host "Once the AI completes the project setup:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "📁 Navigate to your project:" -ForegroundColor Yellow
    Write-Host "   cd $ProjectName" -ForegroundColor White
    Write-Host ""
    Write-Host "🔧 Activate virtual environment (Python projects):" -ForegroundColor Yellow
    Write-Host "   .\\venv\\Scripts\\activate" -ForegroundColor White
    Write-Host ""
    Write-Host "🚀 Start development server:" -ForegroundColor Yellow
    Write-Host "   # Follow the README.md instructions in your project" -ForegroundColor White
    Write-Host ""
    Write-Host "📖 View API documentation:" -ForegroundColor Yellow
    Write-Host "   # Visit http://localhost:8000/docs (for FastAPI)" -ForegroundColor White
    Write-Host ""
    Write-Host "🧪 Run tests:" -ForegroundColor Yellow
    Write-Host "   pytest  # (Python) or npm test (Node.js)" -ForegroundColor White
}

# Main execution
function Main {
    Write-Host "🌟 Warp AI Project Generator" -ForegroundColor Magenta
    Write-Host "============================" -ForegroundColor Magenta
    
    # Validate Warp Proj directory
    if (-not (Test-Path $WarpProjRoot)) {
        Write-Error "Warp Project directory not found: $WarpProjRoot"
        exit 1
    }
    
    # Get project type
    if (-not $ProjectType -or $Interactive) {
        $ProjectType = Get-ProjectTypeChoice
    }
    
    if (-not $ProjectTypes.ContainsKey($ProjectType)) {
        Write-Error "Invalid project type: $ProjectType"
        exit 1
    }
    
    # Get parameters
    $parameters = Get-ProjectParameters -ProjectType $ProjectType
    
    # Show summary
    Write-Host "`n📋 Project Summary:" -ForegroundColor Cyan
    Write-Host "===================" -ForegroundColor Cyan
    Write-Host "Type: $($ProjectTypes[$ProjectType].Name)" -ForegroundColor White
    Write-Host "Name: $($parameters.project_name)" -ForegroundColor White
    Write-Host "Description: $($parameters.project_description)" -ForegroundColor White
    Write-Host "Author: $($parameters.author_name)" -ForegroundColor White
    
    $confirm = Read-Host "`nProceed with project creation? [Y/n]"
    if ($confirm -eq "n" -or $confirm -eq "N") {
        Write-Host "Project creation cancelled." -ForegroundColor Yellow
        exit 0
    }
    
    # Create project
    $projectName = Invoke-WarpAIProjectCreation -ProjectType $ProjectType -Parameters $parameters
    
    # Show instructions
    Show-PostCreationInstructions -ProjectName $projectName
}

# Run the main function
Main