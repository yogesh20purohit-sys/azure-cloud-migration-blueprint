# 6R Migration Decision Matrix

| Strategy | Trigger Criteria | Azure Target Pattern | Effort | Typical Cutover Window |
| :--- | :--- | :--- | :--- | :--- |
| **Rehost** | Urgent DC exit, COTS software, OS still supported | Azure Migrate -> Azure VMs (Managed Disks, Availability Zones) | Low | 1–2 hrs per wave |
| **Replatform** | Supported app stack with PaaS optimization gains | Azure App Service / AKS / Azure SQL Managed Instance | Medium | 2–4 hrs per wave |
| **Refactor** | Monolithic bottlenecks, high scaling costs | Microservices on AKS + Azure Container Apps + Service Bus | High | Blue/Green |
| **Rearchitect** | Legacy architecture blocking cloud-native resiliency | Event-driven serverless (Azure Functions + Cosmos DB) | High | Canary / Phased |
| **Retire** | Zero active usage over 90-day telemetry window | Archive snapshot to Immutable Blob -> Decommission | Minimal | Immediate |
| **Retain** | Hard regulatory/latency pin or scheduled EOL | Hybrid connectivity via ExpressRoute / S2S VPN | Minimal | N/A |
