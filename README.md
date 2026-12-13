# Azure Terraform Examples

This repository contains **Infrastructure as Code (IaC)** examples with Terraform on **Microsoft Azure**.

## Overview
These examples demonstrate how to deploy and manage Azure resources using Terraform, including:
- Virtual Networks (VNet)
- (More modules will be added later for Container App Service, Container Apps, etc.)

## Project Structure
### `env/`
Each environment (dev, stg, prd) has its own `main.tf`, which calls the shared modules.  
This structure helps to:
- Keep environments isolated  
- Avoid accidental resource overlap  
- Simplify CI/CD pipelines (per environment)

```
azure-terraform-examples/
├── modules/ # Reusable components (e.g., vnet functions )
│ └── rg/    # Example module for Resource Group
│ └── vnet/  # Example module for Virtual Network
│ └── snet/  # Example module for Subnet
│ └── sa/    # Example module for Stotage Account
│ └── fun/   # Example module for functions
├── env/ # Environment-specific configurations
│ ├── dev/
│ ├── stg/   # planned. Contents will be added once the design is finalized.
│ └── prd/   # planned. Contents will be added once the design is finalized.
└── README.md
```
Example `env/dev/main.tf`:

```hcl
module "vnet" {
  source = "../../modules/vnet"
  vnet_name = "dev-vnet"
  address_space = ["nn.n.n.n/nn"]
  location = "xxxxxxxx"
}
```

## Environment Support

This repository is designed to support multiple environments.

| Environment | Status | Description |
|---|---|---|
| dev | Implemented | Development and testing |
| stg | Planned | Staging environment |
| prd | Planned | Production environment |

### Implementation Notes

- The dev environment is currently implemented.
- The stg and prd environments are planned.
- Their configurations and deployment procedures
  will be added in future updates.

## Update
2025-12-16 : Create storage account modules
2025-12-07 : Create storage account README.md
2026-12-13 : Create function app README.md

## License
This project is licensed under the MIT License — see the LICENSE
 file for details.

## Author
Maintained by Sazooka

## Contact
For inquiries, please contact:
- GitHub Issues: https://github.com/Sazooka/azure-terraform-examples/issues

### Donations & Legal Notice

Donations help cover Azure costs and allow me to continue publishing free infrastructure examples. This project operates on a donation basis only and does not sell goods or services. Information required under the Act on Specified Commercial Transactions will be provided upon legitimate request.