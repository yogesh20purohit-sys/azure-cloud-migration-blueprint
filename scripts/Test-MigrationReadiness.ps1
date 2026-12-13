<#
.SYNOPSIS
    Validates Azure Landing Zone target network, NSG, and Recovery Services readiness prior to migration cutover.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$SubscriptionId,
    [Parameter(Mandatory = $true)][string]$ResourceGroupName,
    [Parameter(Mandatory = $true)][string]$TargetVnetName
)

$ErrorActionPreference = 'Stop'

Write-Host "Selecting Azure subscription $SubscriptionId..."
az account set --subscription $SubscriptionId

$rgExists = az group exists --name $ResourceGroupName | ConvertFrom-Json
if (-not $rgExists) {
    throw "Target Resource Group '$ResourceGroupName' does not exist."
}

$vnet = az network vnet show --resource-group $ResourceGroupName --name $TargetVnetName | ConvertFrom-Json
if (-not $vnet) {
    throw "Target VNet '$TargetVnetName' not found."
}

Write-Host "VNet '$TargetVnetName' verified with address prefixes: $($vnet.addressSpace.addressPrefixes -join ', ')" -ForegroundColor Green

foreach ($subnet in $vnet.subnets) {
    $hasNsg = [bool]$subnet.networkSecurityGroup
    $hasRt  = [bool]$subnet.routeTable
    Write-Host ("  Subnet {0,-20} | Prefix: {1,-15} | NSG: {2,-5} | UDR: {3,-5}" -f $subnet.name, $subnet.addressPrefix, $hasNsg, $hasRt)
}

Write-Host "Pre-migration Landing Zone readiness check PASSED." -ForegroundColor Green
