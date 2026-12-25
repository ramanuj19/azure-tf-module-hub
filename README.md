# azure-tf-module-hub

[![Terraform Check](https://github.com/ramanuj19/azure-tf-module-hub/actions/workflows/terraform-validate.yml/badge.svg)](https://github.com/ramanuj19/azure-tf-module-hub/actions/workflows/terraform-validate.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Centralized, versioned, reusable **Terraform child modules** for Azure
infrastructure. Every project repo (`nextops-dashboard-infra`, etc.) pulls its
modules from this single source of truth using Git tags instead of copy-pasting
module code.

---

## How Projects Consume These Modules

```mermaid
flowchart LR
    Hub["azure-tf-module-hub<br/>(Tagged v1.0.0)"]
    NextOps["nextops-dashboard-infra<br/>dev / qa / prod"]
    Other["Future App Infra Repos"]
    ADO["Azure Pipelines<br/>(ado-infra-pipeline-kit)"]

    Hub -->|"?ref=v1.0.0"| NextOps
    Hub -->|"?ref=v1.0.0"| Other
    ADO --> NextOps
    ADO --> Other
```

---

## Available Modules

| Module | Path | Resources Created |
| --- | --- | --- |
| **Resource Group** | `modules/azurerm_resource_group` | `azurerm_resource_group` |
| **Virtual Network** | `modules/azurerm_virtual_network` | `azurerm_virtual_network` |
| **Subnet** | `modules/azurerm_subnet` | `azurerm_subnet` |
| **Public IP** | `modules/azurerm_public_ip` | `azurerm_public_ip` |
| **Linux VM Stack** | `modules/azurerm_linux_virtual_machine` | `azurerm_network_interface`, `azurerm_linux_virtual_machine` (Ubuntu 22.04 LTS Gen2), `azurerm_network_security_group` (SSH `22` + custom port), `azurerm_subnet_network_security_group_association` |

All modules use simple `for_each` maps and consistent `each.value.<key>` inputs.

---

## Usage Example

```hcl
module "rg" {
  source = "git::https://github.com/ramanuj19/azure-tf-module-hub.git//modules/azurerm_resource_group?ref=v1.0.0"
  rg     = var.rg
}

module "vnet" {
  source     = "git::https://github.com/ramanuj19/azure-tf-module-hub.git//modules/azurerm_virtual_network?ref=v1.0.0"
  vnet       = var.vnet
  depends_on = [module.rg]
}

module "vm" {
  source            = "git::https://github.com/ramanuj19/azure-tf-module-hub.git//modules/azurerm_linux_virtual_machine?ref=v1.0.0"
  vm                = var.vm
  vm_admin_password = var.vm_admin_password
  depends_on        = [module.subnet, module.public_ip]
}
```

### Passing `vm_admin_password` Safely

Never commit passwords in `terraform.tfvars`. Pass the password at runtime:

```powershell
# Local
$env:TF_VAR_vm_admin_password = "<strong-password>"
terraform plan

# Azure DevOps Pipeline
# Map a secret pipeline / Key Vault variable to TF_VAR_vm_admin_password
```

---

## NSG Rule Pattern (`azurerm_linux_virtual_machine`)

Each VM automatically gets:
1. **Fixed rule:** `AllowSSH` (priority `100`, inbound TCP `22`)
2. **Per-VM rule:** configured in `terraform.tfvars` via:
   - `nsg-rule-name` (e.g., `"AllowHTTP"` or `"AllowPort8000"`)
   - `nsg-rule-priority` (e.g., `110` or `120`)
   - `nsg-rule-port` (e.g., `"80"` or `"8000"`)

---

## Versioning

Consumers should always pin to a Git release tag (`?ref=v1.0.0`) so updates to
this hub never break existing environments unexpectedly.

## License

MIT — see [LICENSE](LICENSE).
