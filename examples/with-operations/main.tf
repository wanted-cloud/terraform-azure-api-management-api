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

  name         = "pets-manual"
  display_name = "Pets (manual)"
  path         = "pets"
  protocols    = ["https"]
  service_url  = "https://api.example.com/pets"

  operations = [
    {
      name         = "list-pets"
      display_name = "List Pets"
      method       = "GET"
      url_template = "/"
      description  = "Returns the catalogue of pets."
      response = [
        {
          status_code    = 200
          description    = "OK"
          representation = [{ content_type = "application/json" }]
        },
      ]
      tags = ["public"]
    },
    {
      name         = "create-pet"
      display_name = "Create Pet"
      method       = "POST"
      url_template = "/"
      request = {
        representation = [{ content_type = "application/json" }]
      }
      response = [
        {
          status_code    = 201
          representation = [{ content_type = "application/json" }]
        },
      ]
      policy_xml = <<-XML
        <policies>
          <inbound>
            <base />
            <rate-limit calls="10" renewal-period="60" />
          </inbound>
          <backend><base /></backend>
          <outbound><base /></outbound>
          <on-error><base /></on-error>
        </policies>
      XML
    },
  ]

  schemas = {
    pet = {
      content_type = "application/vnd.oai.openapi.components+json"
      value        = jsonencode({ components = { schemas = { Pet = { type = "object" } } } })
    }
  }

  diagnostic = {
    identifier               = "applicationinsights"
    api_management_logger_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.ApiManagement/service/example-apim/loggers/appinsights"
    sampling_percentage      = 100
    log_client_ip            = true
    verbosity                = "information"
  }

  release = {
    name  = "ga-2026"
    notes = "Initial general availability release."
  }
}
