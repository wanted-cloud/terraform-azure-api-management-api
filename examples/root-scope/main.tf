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

module "api" {
  source = "../.."

  api_management_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.ApiManagement/service/example-apim"

  name         = "petstore"
  display_name = "Pet Store"
  path         = "petstore"
  protocols    = ["https"]
  description  = "Pet Store sample API imported from the public OpenAPI definition."

  import = {
    content_format = "openapi-link"
    content_value  = "https://raw.githubusercontent.com/OAI/OpenAPI-Specification/main/examples/v3.0/petstore.yaml"
  }

  policy_xml = <<-XML
    <policies>
      <inbound>
        <base />
        <set-header name="x-source" exists-action="override">
          <value>terraform-azure-api-management-api</value>
        </set-header>
      </inbound>
      <backend><base /></backend>
      <outbound><base /></outbound>
      <on-error><base /></on-error>
    </policies>
  XML

  product_ids = ["starter"]
}
