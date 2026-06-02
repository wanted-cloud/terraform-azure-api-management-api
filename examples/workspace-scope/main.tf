terraform {
  required_version = ">= 1.11"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=4.60.0"
    }
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}

# Workspace gap note:
# Only the version set lands inside the workspace because the AzureRM provider currently
# only ships a workspace-scoped variant for api_version_set. Operations, policies, schemas,
# diagnostics, product links, tags, and releases land at the service root regardless.
module "api" {
  source = "../.."

  api_management_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.ApiManagement/service/example-apim"
  workspace_id      = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.ApiManagement/service/example-apim/workspaces/team-a"

  name         = "petstore-v2"
  display_name = "Pet Store v2"
  path         = "petstore"
  protocols    = ["https"]
  api_version  = "v2"

  version_set = {
    name              = "petstore-versions"
    display_name      = "Pet Store"
    versioning_scheme = "Segment"
  }
}
