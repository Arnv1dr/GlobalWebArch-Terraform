param(
    [ValidateSet("check", "plan", "apply", "destroy")]
    [string]$Action = "check",

    [string]$VarFile = "variables.tfvars"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Always run from the directory containing this script.
Set-Location $PSScriptRoot

function Invoke-Terraform {
    param(
        [Parameter(Mandatory = $true)]
        [string[]]$TerraformArguments
    )

    Write-Host ""
    Write-Host "terraform $($TerraformArguments -join ' ')" -ForegroundColor Cyan

    & terraform @TerraformArguments

    if ($LASTEXITCODE -ne 0) {
        throw "Terraform command failed with exit code $LASTEXITCODE."
    }
}

if (-not (Get-Command terraform -ErrorAction SilentlyContinue)) {
    throw "Terraform was not found. Install Terraform and ensure it is available in PATH."
}

Write-Host "GlobalWebArch Terraform Automation" -ForegroundColor Green
Write-Host "Selected action: $Action"

if ($Action -in @("plan", "apply", "destroy") -and -not (Test-Path $VarFile)) {
    throw "Variable file '$VarFile' was not found."
}

switch ($Action) {
    "check" {
        Invoke-Terraform -TerraformArguments @("init", "-input=false")
        Invoke-Terraform -TerraformArguments @("fmt", "-recursive")
        Invoke-Terraform -TerraformArguments @("validate")

        Write-Host ""
        Write-Host "Initialization, formatting, and validation completed successfully." -ForegroundColor Green
        Write-Host "No AWS resources were created."
    }

    "plan" {
        Invoke-Terraform -TerraformArguments @("init", "-input=false")
        Invoke-Terraform -TerraformArguments @("fmt", "-recursive")
        Invoke-Terraform -TerraformArguments @("validate")
        Invoke-Terraform -TerraformArguments @("plan", "-var-file=$VarFile")
    }

    "apply" {
        Invoke-Terraform -TerraformArguments @("init", "-input=false")
        Invoke-Terraform -TerraformArguments @("fmt", "-recursive")
        Invoke-Terraform -TerraformArguments @("validate")
        Invoke-Terraform -TerraformArguments @("apply", "-var-file=$VarFile")
    }

    "destroy" {
        Invoke-Terraform -TerraformArguments @("init", "-input=false")
        Invoke-Terraform -TerraformArguments @("destroy", "-var-file=$VarFile")
    }
}
