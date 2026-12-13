# Pre / During / Post-Migration Checklists

## Pre-Migration (T-7 Days to T-1 Day)
- [ ] Target Landing Zone subscription, Resource Groups, NSGs, and UDRs provisioned via Terraform.
- [ ] ExpressRoute / Site-to-Site VPN BGP routes and Private DNS Zone links verified.
- [ ] Azure Migrate replication health = `Protected` and RPO < 15 minutes.
- [ ] Isolated Test Failover completed in UAT subnet with functional sign-off.
- [ ] DNS TTL lowered to `60s` on cutover records 48 hours prior.
- [ ] On-premises application backup & Azure Recovery Services Vault policy verified.

## During Migration (Cutover Window)
- [ ] Freeze write traffic / enable maintenance banner on source application.
- [ ] Trigger final delta replication sync and verify zero pending data loss.
- [ ] Shut down source VMs cleanly and initiate planned failover in Azure Migrate / DMS.
- [ ] Attach Azure VMs to target NSGs, Private Endpoints, and Azure Monitor AMA agent.
- [ ] Update Private/Public DNS A/CNAME records to target Azure endpoints.

## Post-Migration (T+0 to T+72 Hours Hypercare)
- [ ] Execute `scripts/validate_cutover.py` for HTTP 200, TLS cert, and latency checks.
- [ ] Verify Log Analytics ingestion, Defender for Cloud onboarding, and Azure Backup job.
- [ ] Confirm FinOps tags (`Environment`, `Owner`, `CostCenter`, `Wave`) are applied.
- [ ] Keep source VMs powered off (quarantined) for 14 days before decommissioning.
