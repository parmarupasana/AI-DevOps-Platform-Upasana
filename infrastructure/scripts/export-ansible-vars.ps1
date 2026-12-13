# Export Terraform deployment outputs into Ansible-compatible variables.

[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Resolve project directories dynamically.
$InfrastructureDir = Split-Path -Parent $PSScriptRoot

$TerraformDir = Join-Path $InfrastructureDir 'terraform'

$EvidenceDir = Join-Path $InfrastructureDir 'evidence'

$OutputFile = Join-Path $EvidenceDir 'm4-ansible-vars.json'

# Verify Terraform availability.
if (-not (Get-Command terraform -ErrorAction SilentlyContinue)) {
    throw 'Terraform CLI is not available in PATH.'
}

if (-not (Test-Path -LiteralPath $TerraformDir -PathType Container)) {
    throw "Terraform directory not found: $TerraformDir"
}

Write-Host 'Reading Terraform deployment outputs...'

# Retrieve machine-readable Terraform outputs.
$RawOutput = terraform "-chdir=$TerraformDir" output -json

$TerraformExitCode = $LASTEXITCODE

if ($TerraformExitCode -ne 0) {
    throw "Terraform output command failed with exit code $TerraformExitCode."
}

$TerraformOutputs = ($RawOutput | Out-String) | ConvertFrom-Json

# Retrieve and validate an individual Terraform output.
function Get-RequiredTerraformOutput {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name
    )

    $Property = $TerraformOutputs.PSObject.Properties[$Name]

    if ($null -eq $Property) {
        throw "Required Terraform output is missing: $Name"
    }

    $Entry = $Property.Value

    if ($Entry.sensitive -eq $true) {
        throw "Refusing to export sensitive Terraform output: $Name"
    }

    if ($null -eq $Entry.value -or
        [string]::IsNullOrWhiteSpace([string]$Entry.value)) {
        throw "Terraform output is empty: $Name"
    }

    return $Entry.value
}

# Map Terraform outputs to Ansible variable names.
$AnsibleVariables = [ordered]@{
    platform_container_name = (
        Get-RequiredTerraformOutput 'container_name'
    )

    platform_network_name = (
        Get-RequiredTerraformOutput 'network_name'
    )

    platform_host = (
        Get-RequiredTerraformOutput 'application_host'
    )

    platform_host_port = [int](
        Get-RequiredTerraformOutput 'application_host_port'
    )

    platform_container_port = [int](
        Get-RequiredTerraformOutput 'application_container_port'
    )

    platform_expected_environment = (
        Get-RequiredTerraformOutput 'application_environment'
    )

    platform_expected_restart_policy = (
        Get-RequiredTerraformOutput 'application_restart_policy'
    )

    platform_base_url = (
        Get-RequiredTerraformOutput 'application_url'
    )

    platform_health_url = (
        Get-RequiredTerraformOutput 'health_url'
    )

    platform_expected_image_tag = (
        Get-RequiredTerraformOutput 'application_image'
    )

    platform_expected_image_id = (
        Get-RequiredTerraformOutput 'application_image_id'
    )

    platform_expected_container_id = (
        Get-RequiredTerraformOutput 'container_id'
    )

    platform_expected_network_id = (
        Get-RequiredTerraformOutput 'network_id'
    )

    platform_verify_terraform_identity = $true
}

# Validate important deployment restrictions.
if ($AnsibleVariables.platform_host -ne '127.0.0.1') {
    throw 'The application must use the local loopback host.'
}

if ($AnsibleVariables.platform_host_port -lt 1024 -or
    $AnsibleVariables.platform_host_port -gt 65535) {
    throw 'Invalid application host port.'
}

if ($AnsibleVariables.platform_container_port -ne 5000) {
    throw 'Unexpected internal application port.'
}

if ($AnsibleVariables.platform_expected_environment -notin @(
    'development',
    'testing'
)) {
    throw 'Unsupported application environment.'
}

$ExpectedBaseURL = "http://127.0.0.1:$($AnsibleVariables.platform_host_port)"

if ($AnsibleVariables.platform_base_url -ne $ExpectedBaseURL) {
    throw 'Terraform application URL does not match the host port.'
}

if ($AnsibleVariables.platform_health_url -ne "$ExpectedBaseURL/health") {
    throw 'Terraform health URL does not match the application URL.'
}

# Create the ignored individual evidence directory.
New-Item -ItemType Directory -Force -Path $EvidenceDir | Out-Null

# Convert to JSON.
$Json = $AnsibleVariables | ConvertTo-Json -Depth 5

# Write UTF-8 without a byte order mark.
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

[System.IO.File]::WriteAllText(
    $OutputFile,
    $Json + [Environment]::NewLine,
    $Utf8NoBom
)

# Verify the generated JSON can be parsed.
$null = Get-Content -LiteralPath $OutputFile -Raw | ConvertFrom-Json

Write-Host ''
Write-Host 'Terraform-to-Ansible export completed successfully.' -ForegroundColor Green

Write-Host "Generated file: $OutputFile"
Write-Host "Container: $($AnsibleVariables.platform_container_name)"
Write-Host "Network: $($AnsibleVariables.platform_network_name)"
Write-Host "Image: $($AnsibleVariables.platform_expected_image_tag)"
Write-Host "Environment: $($AnsibleVariables.platform_expected_environment)"
Write-Host "Application URL: $($AnsibleVariables.platform_base_url)"
Write-Host "Exported variables: $($AnsibleVariables.Count)"
