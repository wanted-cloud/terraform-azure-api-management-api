<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-azure-api-management-api

Terraform building block managing an Azure API Management API and its associated sub-resources (version sets, operations, policies, schemas, diagnostics, product links, releases, tags).

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (>= 1.11)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (>=4.60.0)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (>=4.60.0)

## Required Inputs

The following input variables are required:

### <a name="input_api_management_id"></a> [api\_management\_id](#input\_api\_management\_id)

Description: Resource ID of the parent API Management service. The module parses the resource group and service name out of the ID.

Type: `string`

### <a name="input_display_name"></a> [display\_name](#input\_display\_name)

Description: Display name presented in the developer portal.

Type: `string`

### <a name="input_name"></a> [name](#input\_name)

Description: Resource name of the API Management API instance.

Type: `string`

### <a name="input_path"></a> [path](#input\_path)

Description: Relative URL path under which the API is exposed at the gateway.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_api_type"></a> [api\_type](#input\_api\_type)

Description: Type of API. One of `graphql`, `http`, `soap`, `websocket`.

Type: `string`

Default: `"http"`

### <a name="input_api_version"></a> [api\_version](#input\_api\_version)

Description: API version identifier when the API belongs to a Version Set.

Type: `string`

Default: `null`

### <a name="input_contact"></a> [contact](#input\_contact)

Description: Contact metadata to publish on the API.

Type:

```hcl
object({
    name  = optional(string)
    email = optional(string)
    url   = optional(string)
  })
```

Default: `null`

### <a name="input_description"></a> [description](#input\_description)

Description: Free-text description of the API. Supports HTML formatting tags.

Type: `string`

Default: `null`

### <a name="input_diagnostic"></a> [diagnostic](#input\_diagnostic)

Description: Diagnostics settings for the API. `identifier` must match one of the supported sinks (`applicationinsights` or `azuremonitor`) and `api_management_logger_id` must reference an existing logger.

Type:

```hcl
object({
    identifier                = string
    api_management_logger_id  = string
    sampling_percentage       = optional(number)
    always_log_errors         = optional(bool)
    log_client_ip             = optional(bool)
    verbosity                 = optional(string)
    http_correlation_protocol = optional(string)
    operation_name_format     = optional(string)
    frontend_request = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
    }))
    frontend_response = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
    }))
    backend_request = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
    }))
    backend_response = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
    }))
  })
```

Default: `null`

### <a name="input_import"></a> [import](#input\_import)

Description: Imports the API definition from an OpenAPI, WSDL, WADL, or similar document. `content_value` may be inline content or a URL — the provider picks the right path based on `content_format`.

Type:

```hcl
object({
    content_format = string
    content_value  = string
    wsdl_selector = optional(object({
      service_name  = string
      endpoint_name = string
    }))
  })
```

Default: `null`

### <a name="input_license"></a> [license](#input\_license)

Description: License metadata to publish on the API.

Type:

```hcl
object({
    name = optional(string)
    url  = optional(string)
  })
```

Default: `null`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

### <a name="input_oauth2_authorization"></a> [oauth2\_authorization](#input\_oauth2\_authorization)

Description: OAuth2 server association for the API.

Type:

```hcl
object({
    authorization_server_name = string
    scope                     = optional(string)
  })
```

Default: `null`

### <a name="input_openid_authentication"></a> [openid\_authentication](#input\_openid\_authentication)

Description: OpenID Connect provider association for the API.

Type:

```hcl
object({
    openid_provider_name         = string
    bearer_token_sending_methods = optional(list(string))
  })
```

Default: `null`

### <a name="input_operations"></a> [operations](#input\_operations)

Description: Operations to declare on the API when not importing the surface from an OpenAPI/WSDL document. Each operation may carry its own policy XML and list of tag names.

Type:

```hcl
list(object({
    name         = string
    method       = string
    url_template = string
    display_name = string
    description  = optional(string)
    policy_xml   = optional(string)
    tags         = optional(list(string), [])
    request = optional(object({
      description = optional(string)
      header = optional(list(object({
        name          = string
        required      = bool
        type          = string
        description   = optional(string)
        default_value = optional(string)
        values        = optional(list(string))
      })), [])
      query_parameter = optional(list(object({
        name          = string
        required      = bool
        type          = string
        description   = optional(string)
        default_value = optional(string)
        values        = optional(list(string))
      })), [])
      representation = optional(list(object({
        content_type = string
        schema_id    = optional(string)
        type_name    = optional(string)
      })), [])
    }))
    response = optional(list(object({
      status_code = number
      description = optional(string)
      header = optional(list(object({
        name          = string
        required      = bool
        type          = string
        description   = optional(string)
        default_value = optional(string)
        values        = optional(list(string))
      })), [])
      representation = optional(list(object({
        content_type = string
        schema_id    = optional(string)
        type_name    = optional(string)
      })), [])
    })), [])
    template_parameter = optional(list(object({
      name          = string
      required      = bool
      type          = string
      description   = optional(string)
      default_value = optional(string)
      values        = optional(list(string))
    })), [])
  }))
```

Default: `[]`

### <a name="input_policy_xml"></a> [policy\_xml](#input\_policy\_xml)

Description: Raw XML policy document attached at API scope. Use `file(...)` from the caller to load from disk.

Type: `string`

Default: `null`

### <a name="input_product_ids"></a> [product\_ids](#input\_product\_ids)

Description: List of existing API Management Product short names (not full Azure resource IDs) the API is linked to. Matches the `product_id` argument expected by `azurerm_api_management_product_api`.

Type: `list(string)`

Default: `[]`

### <a name="input_protocols"></a> [protocols](#input\_protocols)

Description: Transport protocols exposed by the API. Values must be subset of `http`, `https`, `ws`, `wss`.

Type: `list(string)`

Default:

```json
[
  "https"
]
```

### <a name="input_release"></a> [release](#input\_release)

Description: Creates an API release entry exposing the current revision.

Type:

```hcl
object({
    name  = string
    notes = optional(string)
  })
```

Default: `null`

### <a name="input_revision"></a> [revision](#input\_revision)

Description: Revision identifier for the API. Defaults to `1`.

Type: `string`

Default: `"1"`

### <a name="input_schemas"></a> [schemas](#input\_schemas)

Description: Schemas exposed by the API, keyed by `schema_id`.

Type:

```hcl
map(object({
    content_type = string
    value        = optional(string)
  }))
```

Default: `{}`

### <a name="input_service_url"></a> [service\_url](#input\_service\_url)

Description: Absolute URL of the backend service implementing the API.

Type: `string`

Default: `null`

### <a name="input_subscription_key_parameter_names"></a> [subscription\_key\_parameter\_names](#input\_subscription\_key\_parameter\_names)

Description: Names of the HTTP header and query parameter that carry the subscription key.

Type:

```hcl
object({
    header = string
    query  = string
  })
```

Default: `null`

### <a name="input_subscription_required"></a> [subscription\_required](#input\_subscription\_required)

Description: Whether a subscription key is required to call the API.

Type: `bool`

Default: `true`

### <a name="input_tags"></a> [tags](#input\_tags)

Description: Names of existing API Management tags to attach to the API. Tag entities must already exist on the APIM service — this module does not create tags.

Type: `list(string)`

Default: `[]`

### <a name="input_terms_of_service_url"></a> [terms\_of\_service\_url](#input\_terms\_of\_service\_url)

Description: URL pointing to the Terms of Service for the API.

Type: `string`

Default: `null`

### <a name="input_version_set"></a> [version\_set](#input\_version\_set)

Description: Definition for a NEW API Version Set created by this module. Mutually exclusive with `version_set_id`. When `workspace_id` is set, the workspace-scoped variant is used.

Type:

```hcl
object({
    name                = string
    display_name        = string
    versioning_scheme   = string
    description         = optional(string)
    version_header_name = optional(string)
    version_query_name  = optional(string)
  })
```

Default: `null`

### <a name="input_version_set_id"></a> [version\_set\_id](#input\_version\_set\_id)

Description: Existing API Version Set ID to associate the API with. Mutually exclusive with `version_set`.

Type: `string`

Default: `null`

### <a name="input_workspace_id"></a> [workspace\_id](#input\_workspace\_id)

Description: Optional API Management workspace ID to scope the API to. When set, the version set (if created by this module) is provisioned through `azurerm_api_management_workspace_api_version_set`. Other sub-resources land at the service root because the AzureRM provider currently lacks workspace-scoped variants for them.

Type: `string`

Default: `null`

## Outputs

The following outputs are exported:

### <a name="output_api_id"></a> [api\_id](#output\_api\_id)

Description: Resource ID of the API.

### <a name="output_api_name"></a> [api\_name](#output\_api\_name)

Description: Name of the API.

### <a name="output_api_path"></a> [api\_path](#output\_api\_path)

Description: Relative URL path of the API at the gateway.

### <a name="output_api_revision"></a> [api\_revision](#output\_api\_revision)

Description: Revision identifier of the API.

### <a name="output_operation_ids"></a> [operation\_ids](#output\_operation\_ids)

Description: Map of operation name to operation resource ID.

### <a name="output_product_links"></a> [product\_links](#output\_product\_links)

Description: Map of product\_id to product-link resource ID.

### <a name="output_schema_ids"></a> [schema\_ids](#output\_schema\_ids)

Description: Map of schema\_id to schema resource ID.

### <a name="output_version_set_id"></a> [version\_set\_id](#output\_version\_set\_id)

Description: Resource ID of the associated API Version Set. Echoes the caller-provided value when `version_set_id` is set, otherwise returns the ID of the version set created by this module. Null when neither applies.

## Resources

The following resources are used by this module:

- [azurerm_api_management_api.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api) (resource)
- [azurerm_api_management_api_diagnostic.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api_diagnostic) (resource)
- [azurerm_api_management_api_operation.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api_operation) (resource)
- [azurerm_api_management_api_operation_policy.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api_operation_policy) (resource)
- [azurerm_api_management_api_operation_tag.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api_operation_tag) (resource)
- [azurerm_api_management_api_policy.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api_policy) (resource)
- [azurerm_api_management_api_release.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api_release) (resource)
- [azurerm_api_management_api_schema.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api_schema) (resource)
- [azurerm_api_management_api_tag.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api_tag) (resource)
- [azurerm_api_management_api_version_set.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_api_version_set) (resource)
- [azurerm_api_management_product_api.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_product_api) (resource)
- [azurerm_api_management_workspace_api_version_set.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_workspace_api_version_set) (resource)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "example" {
  source  = "wanted-cloud/..."
  version = "x.y.z"
}
```

### Basic usage example

The minimal usage for the module is as follows:

```hcl
module "api" {
  source = "../.."

  api_management_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.ApiManagement/service/example-apim"

  name         = "petstore"
  display_name = "Pet Store"
  path         = "petstore"
  protocols    = ["https"]
}
```
## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->