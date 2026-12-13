# Azure Cloud Migration Blueprint

[![Azure Migrate](https://img.shields.io/badge/Azure%20Migrate-CAF%20Methodology-0078D4?logo=microsoftazure&logoColor=white)](https://learn.microsoft.com/azure/migrate/)
[![Migration Strategy](https://img.shields.io/badge/Strategy-6R%20Wave%20Execution-00C853)](./docs/decision-matrix.md)
[![Validation](https://img.shields.io/badge/Automation-PowerShell%20%2B%20Python-3776AB)](./scripts/Test-MigrationReadiness.ps1)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](./LICENSE)

Enterprise **Cloud Migration Blueprint** aligned with the Microsoft Cloud Adoption Framework (CAF), containing a 6R Decision Matrix, multi-wave migration planner, pre/during/post-migration checklists, zero-downtime cutover runbooks, and automated readiness/post-cutover validation scripts.

---

## Migration Wave & Cutover Flow

```mermaid
flowchart LR
    Assess["1. Discovery & Dependency Mapping"] --> SixR["2. 6R Disposition & Wave Grouping"]
    SixR --> LandingZone["3. Landing Zone & Hybrid Network Ready"]
    LandingZone --> Replicate["4. Azure Migrate / DMS Replication"]
    Replicate --> DryRun["5. Isolated Test Failover (UAT)"]
    DryRun --> Cutover["6. Freeze Window & DNS Cutover"]
    Cutover --> Validate["7. Smoke Tests & Hypercare Sign-off"]
```

---

## Repository Structure

```text
azure-cloud-migration-blueprint/
├── checklists/
│   └── migration-checklists.md
├── docs/
│   ├── decision-matrix.md
│   └── wave-planning.md
├── runbooks/
│   └── cutover-runbook.md
├── scripts/
│   ├── Test-MigrationReadiness.ps1
│   └── validate_cutover.py
├── waves/
│   └── wave-plan.csv
├── .gitignore
├── LICENSE
└── README.md
```

---

## Quick Start

```powershell
# 1. Verify Azure Landing Zone & target subnet/policy readiness before Wave execution
.\scripts\Test-MigrationReadiness.ps1 -SubscriptionId "<sub-id>" -ResourceGroupName "rg-spoke-prod-centralindia" -TargetVnetName "vnet-spoke-prod-centralindia"
```

```bash
# 2. Validate post-cutover HTTP endpoints, DNS resolution, and TLS health
python3 scripts/validate_cutover.py --endpoints https://api.example.internal/health https://app.example.internal/
```
