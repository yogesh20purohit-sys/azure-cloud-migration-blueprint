# Production Cutover & Rollback Runbook

## 1. Roles & War Room Bridge
- **Cutover Commander:** Cloud Solutions Architect
- **Infra/Network Lead:** Azure Landing Zone Engineer
- **App/DB SME:** Workload Owner
- **SRE Monitor:** On-Call Reliability Engineer

## 2. Step-by-Step Cutover Execution
1. **T-30 min:** Verify replication lag < 5 min and run `scripts/Test-MigrationReadiness.ps1`.
2. **T-00 min:** Place source workload into read-only/maintenance mode.
3. **T+10 min:** Perform final incremental sync (Azure Migrate / Azure DMS) and shut down source host.
4. **T+20 min:** Execute planned failover to target Azure spoke subnet (`snet-app-prod`).
5. **T+35 min:** Switch DNS / Traffic Manager weight to Azure target (`TTL 60s`).
6. **T+45 min:** Run `scripts/validate_cutover.py` and business synthetic smoke tests.
7. **T+60 min:** Remove maintenance banner and announce Go-Live.

## 3. Rollback Triggers & Procedure
Trigger rollback immediately if **any** P1 smoke test fails past **T+90 min** or data integrity discrepancy is detected:
1. Revert DNS / Traffic Manager records back to on-premises VIP.
2. Power on quarantined on-premises source VMs (data unchanged since freeze).
3. Validate source service health and log incident ticket for root-cause analysis.
