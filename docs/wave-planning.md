# Wave Planning Methodology

## Sequencing Principles

1. **Wave 0 (Foundation & Pilot):** Non-critical internal tools and shared Dev/Test services to validate ExpressRoute throughput, Private DNS forwarding, and backup/monitoring agents.
2. **Wave 1 (Low-Coupling App Tier):** Stateless web portals and reporting workloads with minimal upstream dependencies.
3. **Wave 2 (Core Business & Data Tier):** Stateful ERP/CRM databases migrated using Azure Database Migration Service (online CDC) paired with VM replication.
4. **Wave 3 (High-Sensitivity / Regulated Workloads):** Payment/PCI or mission-critical core services with dedicated DR validation and dual-signoff.

See [wave-plan.csv](../waves/wave-plan.csv) for the structured wave schedule template.
