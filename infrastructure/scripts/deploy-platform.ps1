# Unified Terraform and Ansible deployment automation.

[CmdletBinding()]
param(
    [string]$WslDistribution = 'Ubuntu',

    [switch]$PlanOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Resolve directories dynamically.
$InfrastructureDir = Split-Path -Parent $PSScriptRoot
$ProjectRoot = Split-Path -Parent $InfrastructureDir

$TerraformDir = Join-Path $InfrastructureDir 'terraform'
$EvidenceDir = Join-Path $InfrastructureDir 'evidence'

$ExportScript = Join-Path $PSScriptRoot 'export-ansible-vars.ps1'
$AnsibleScript = Join-Path $PSScriptRoot 'run-ansible.sh'

$VariablesFile = Join-Path $EvidenceDir 'm4-ansible-vars.json'
$PlanName = 'm4-deployment.tfplan'
$PlanFile = Join-Path $TerraformDir $PlanName

# Check external command exit codes.
function Assert-ExitCode {
    param(
        [int]$ExitCode,
        [string]$Operation
    )

    if ($ExitCode -ne 0) {
        throw "$Operation failed with exit code $ExitCode."
    }
}

try {
    Write-Host ''
    Write-Host '========================================'
    Write-Host 'AI DevOps Platform - Unified Deployment'
    Write-Host '========================================'

    # Verify required commands.
    foreach ($Command in @('terraform', 'docker', 'wsl.exe')) {
        if (-not (Get-Command $Command -ErrorAction SilentlyContinue)) {
            throw "Required command not found: $Command"
        }
    }

    # Verify required project files.
    $RequiredFiles = @(
        $ExportScript
        $AnsibleScript
        (Join-Path $TerraformDir 'terraform.tfvars')
        (Join-Path $TerraformDir '.terraform.lock.hcl')
        (Join-Path $InfrastructureDir 'ansible\playbook.yml')
        (Join-Path $InfrastructureDir 'ansible\ansible.cfg')
        (Join-Path $InfrastructureDir 'ansible\inventory.yml')
    )

    foreach ($RequiredFile in $RequiredFiles) {
        if (-not (Test-Path -LiteralPath $RequiredFile -PathType Leaf)) {
            throw "Required file missing: $RequiredFile"
        }
    }

    # Verify Windows Docker Engine.
    $DockerOS = docker info --format '{{.OSType}}'
    Assert-ExitCode $LASTEXITCODE 'Windows Docker connectivity check'

    if (($DockerOS | Out-String).Trim() -ne 'linux') {
        throw 'Expected a Linux Docker Engine.'
    }

    # Resolve the Windows repository path inside WSL.
    $LinuxProjectRoot = wsl.exe -d $WslDistribution --exec wslpath -a -u "$ProjectRoot"
    Assert-ExitCode $LASTEXITCODE 'WSL path conversion'

    $LinuxProjectRoot = ($LinuxProjectRoot | Out-String).Trim()

    if ([string]::IsNullOrWhiteSpace($LinuxProjectRoot)) {
        throw 'Unable to resolve the WSL project path.'
    }

    $LinuxAnsibleScript = "$LinuxProjectRoot/infrastructure/scripts/run-ansible.sh"

    # Verify WSL prerequisites before provisioning.
    $LinuxUserID = wsl.exe -d $WslDistribution --exec id -u
    Assert-ExitCode $LASTEXITCODE 'WSL user verification'

    if (($LinuxUserID | Out-String).Trim() -eq '0') {
        throw 'WSL must use a normal Linux user.'
    }

    $WslDockerOS = wsl.exe -d $WslDistribution --exec docker info --format '{{.OSType}}'
    Assert-ExitCode $LASTEXITCODE 'WSL Docker connectivity check'

    if (($WslDockerOS | Out-String).Trim() -ne 'linux') {
        throw 'WSL cannot access the expected Linux Docker Engine.'
    }

    wsl.exe -d $WslDistribution --exec bash -n "$LinuxAnsibleScript"
    Assert-ExitCode $LASTEXITCODE 'Bash script syntax check'

    wsl.exe -d $WslDistribution --exec bash -c 'export PATH="$HOME/.local/bin:$PATH"; command -v ansible-playbook >/dev/null && command -v python3 >/dev/null'
    Assert-ExitCode $LASTEXITCODE 'Ansible prerequisites check'

    New-Item -ItemType Directory -Force -Path $EvidenceDir | Out-Null

    # Initialize Terraform without upgrading the locked provider.
    Write-Host ''
    Write-Host '[1/7] Initializing Terraform...'

    terraform "-chdir=$TerraformDir" init -input=false -lockfile=readonly
    Assert-ExitCode $LASTEXITCODE 'Terraform initialization'

    # Check formatting and configuration.
    Write-Host ''
    Write-Host '[2/7] Validating Terraform configuration...'

    terraform "-chdir=$TerraformDir" fmt -check
    Assert-ExitCode $LASTEXITCODE 'Terraform formatting check'

    terraform "-chdir=$TerraformDir" validate
    Assert-ExitCode $LASTEXITCODE 'Terraform validation'

    # Remove an obsolete deployment plan.
    if (Test-Path -LiteralPath $PlanFile) {
        Remove-Item -LiteralPath $PlanFile -Force
    }

    # Generate a new execution plan.
    Write-Host ''
    Write-Host '[3/7] Generating Terraform plan...'

    terraform "-chdir=$TerraformDir" plan `
        -input=false `
        -detailed-exitcode `
        "-out=$PlanName"

    $PlanExitCode = $LASTEXITCODE

    Write-Host "Terraform plan exit code: $PlanExitCode"

    if ($PlanExitCode -notin @(0, 2)) {
        throw "Terraform planning failed with exit code $PlanExitCode."
    }

    # Inspect the saved plan.
    if ($PlanExitCode -eq 2) {
        terraform "-chdir=$TerraformDir" show "$PlanName"
        Assert-ExitCode $LASTEXITCODE 'Terraform plan review'
    }

    # Stop here if the user only requested planning.
    if ($PlanOnly) {
        Write-Host ''
        Write-Host 'Plan-only mode completed successfully.'
        Write-Host 'No infrastructure changes were applied.'
        exit 0
    }

    # Apply changes only after explicit approval.
    Write-Host ''
    Write-Host '[4/7] Processing Terraform plan...'

    if ($PlanExitCode -eq 0) {
        Write-Host 'No infrastructure changes required. Skipping apply.'
    }
    else {
        Write-Host 'Review the Terraform plan carefully.'
        Write-Host 'Changes may include resource replacement or deletion.' -ForegroundColor Yellow

        $Approval = Read-Host 'Type APPLY to execute the reviewed plan'

        if ($Approval -cne 'APPLY') {
            Write-Host 'Deployment cancelled. No plan was applied.'
            exit 3
        }

        terraform "-chdir=$TerraformDir" apply `
            -input=false `
            "$PlanName"

        Assert-ExitCode $LASTEXITCODE 'Terraform apply'
    }

    # Export fresh deployment information.
    Write-Host ''
    Write-Host '[5/7] Exporting Terraform variables...'

    & $ExportScript

    if (-not (Test-Path -LiteralPath $VariablesFile -PathType Leaf)) {
        throw 'Ansible variable export file was not created.'
    }

    # Execute integrated Ansible automation in WSL.
    Write-Host ''
    Write-Host '[6/7] Executing Ansible automation...'

    wsl.exe -d $WslDistribution --exec bash "$LinuxAnsibleScript"

    Assert-ExitCode $LASTEXITCODE 'Ansible automation'

    # Verify final infrastructure consistency.
    Write-Host ''
    Write-Host '[7/7] Verifying final infrastructure state...'

    terraform "-chdir=$TerraformDir" plan `
        -input=false `
        -detailed-exitcode

    $FinalPlanExitCode = $LASTEXITCODE

    if ($FinalPlanExitCode -ne 0) {
        throw "Final Terraform verification returned exit code $FinalPlanExitCode."
    }

    $Variables = Get-Content -LiteralPath $VariablesFile -Raw |
        ConvertFrom-Json

    $HealthResponse = Invoke-RestMethod `
        -Uri $Variables.platform_health_url `
        -TimeoutSec 10

    if ($HealthResponse.status -ne 'healthy') {
        throw 'Application health verification failed.'
    }

    if ($HealthResponse.environment -ne
        $Variables.platform_expected_environment) {
        throw 'Application environment verification failed.'
    }

    Write-Host ''
    Write-Host '========================================'
    Write-Host 'Unified deployment completed successfully.' -ForegroundColor Green
    Write-Host '========================================'

    Write-Host "Application URL: $($Variables.platform_base_url)"
    Write-Host "Environment: $($HealthResponse.environment)"
    Write-Host "Health: $($HealthResponse.status)"
    Write-Host "Terraform final plan exit code: $FinalPlanExitCode"
    Write-Host 'Deployment exit code: 0'

    exit 0
}
catch {
    Write-Host ''
    Write-Host "DEPLOYMENT FAILED: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host 'Deployment exit code: 1'
    exit 1
}
