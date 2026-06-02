variable "api_management_id" {
  description = "Resource ID of the parent API Management service. The module parses the resource group and service name out of the ID."
  type        = string

  validation {
    condition     = length(split("/", var.api_management_id)) >= 9
    error_message = "api_management_id must be a fully-qualified Azure resource ID of an API Management service."
  }
}

variable "workspace_id" {
  description = "Optional API Management workspace ID to scope the API to. When set, the version set (if created by this module) is provisioned through `azurerm_api_management_workspace_api_version_set`. Other sub-resources land at the service root because the AzureRM provider currently lacks workspace-scoped variants for them."
  type        = string
  default     = null
}

variable "name" {
  description = "Resource name of the API Management API instance."
  type        = string
}

variable "display_name" {
  description = "Display name presented in the developer portal."
  type        = string
}

variable "path" {
  description = "Relative URL path under which the API is exposed at the gateway."
  type        = string
}

variable "revision" {
  description = "Revision identifier for the API. Defaults to `1`."
  type        = string
  default     = "1"
}

variable "protocols" {
  description = "Transport protocols exposed by the API. Values must be subset of `http`, `https`, `ws`, `wss`."
  type        = list(string)
  default     = ["https"]

  validation {
    condition     = length(setsubtract(var.protocols, ["http", "https", "ws", "wss"])) == 0
    error_message = "Each protocol must be one of http, https, ws, wss."
  }
}

variable "api_type" {
  description = "Type of API. One of `graphql`, `http`, `soap`, `websocket`."
  type        = string
  default     = "http"

  validation {
    condition     = contains(["graphql", "http", "soap", "websocket"], var.api_type)
    error_message = "api_type must be one of graphql, http, soap, websocket."
  }
}

variable "description" {
  description = "Free-text description of the API. Supports HTML formatting tags."
  type        = string
  default     = null
}

variable "service_url" {
  description = "Absolute URL of the backend service implementing the API."
  type        = string
  default     = null
}

variable "subscription_required" {
  description = "Whether a subscription key is required to call the API."
  type        = bool
  default     = true
}

variable "terms_of_service_url" {
  description = "URL pointing to the Terms of Service for the API."
  type        = string
  default     = null
}

variable "subscription_key_parameter_names" {
  description = "Names of the HTTP header and query parameter that carry the subscription key."
  type = object({
    header = string
    query  = string
  })
  default = null
}

variable "oauth2_authorization" {
  description = "OAuth2 server association for the API."
  type = object({
    authorization_server_name = string
    scope                     = optional(string)
  })
  default = null
}

variable "openid_authentication" {
  description = "OpenID Connect provider association for the API."
  type = object({
    openid_provider_name         = string
    bearer_token_sending_methods = optional(list(string))
  })
  default = null
}

variable "license" {
  description = "License metadata to publish on the API."
  type = object({
    name = optional(string)
    url  = optional(string)
  })
  default = null
}

variable "contact" {
  description = "Contact metadata to publish on the API."
  type = object({
    name  = optional(string)
    email = optional(string)
    url   = optional(string)
  })
  default = null
}

variable "import" {
  description = "Imports the API definition from an OpenAPI, WSDL, WADL, or similar document. `content_value` may be inline content or a URL — the provider picks the right path based on `content_format`."
  type = object({
    content_format = string
    content_value  = string
    wsdl_selector = optional(object({
      service_name  = string
      endpoint_name = string
    }))
  })
  default = null
}

variable "version_set_id" {
  description = "Existing API Version Set ID to associate the API with. Mutually exclusive with `version_set`."
  type        = string
  default     = null
}

variable "version_set" {
  description = "Definition for a NEW API Version Set created by this module. Mutually exclusive with `version_set_id`. When `workspace_id` is set, the workspace-scoped variant is used."
  type = object({
    name                = string
    display_name        = string
    versioning_scheme   = string
    description         = optional(string)
    version_header_name = optional(string)
    version_query_name  = optional(string)
  })
  default = null

  validation {
    condition = var.version_set == null ? true : contains(
      ["Header", "Query", "Segment"], var.version_set.versioning_scheme
    )
    error_message = "version_set.versioning_scheme must be one of Header, Query, Segment."
  }

  validation {
    condition = var.version_set == null ? true : (
      var.version_set.versioning_scheme != "Header" || var.version_set.version_header_name != null
    )
    error_message = "version_set.version_header_name is required when versioning_scheme is Header."
  }

  validation {
    condition = var.version_set == null ? true : (
      var.version_set.versioning_scheme != "Query" || var.version_set.version_query_name != null
    )
    error_message = "version_set.version_query_name is required when versioning_scheme is Query."
  }
}

variable "api_version" {
  description = "API version identifier when the API belongs to a Version Set."
  type        = string
  default     = null
}

variable "policy_xml" {
  description = "Raw XML policy document attached at API scope. Use `file(...)` from the caller to load from disk."
  type        = string
  default     = null
}

variable "operations" {
  description = "Operations to declare on the API when not importing the surface from an OpenAPI/WSDL document. Each operation may carry its own policy XML and list of tag names."
  type = list(object({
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
  default = []
}

variable "schemas" {
  description = "Schemas exposed by the API, keyed by `schema_id`."
  type = map(object({
    content_type = string
    value        = optional(string)
  }))
  default = {}
}

variable "product_ids" {
  description = "List of existing API Management Product short names (not full Azure resource IDs) the API is linked to. Matches the `product_id` argument expected by `azurerm_api_management_product_api`."
  type        = list(string)
  default     = []
}

variable "diagnostic" {
  description = "Diagnostics settings for the API. `identifier` must match one of the supported sinks (`applicationinsights` or `azuremonitor`) and `api_management_logger_id` must reference an existing logger."
  type = object({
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
  default = null

  validation {
    condition = var.diagnostic == null ? true : contains(
      ["applicationinsights", "azuremonitor"], var.diagnostic.identifier
    )
    error_message = "diagnostic.identifier must be one of applicationinsights, azuremonitor."
  }

  validation {
    condition = var.diagnostic == null || var.diagnostic.verbosity == null ? true : contains(
      ["verbose", "information", "error"], coalesce(var.diagnostic.verbosity, "verbose")
    )
    error_message = "diagnostic.verbosity must be one of verbose, information, error."
  }

  validation {
    condition = var.diagnostic == null || var.diagnostic.http_correlation_protocol == null ? true : contains(
      ["None", "Legacy", "W3C"], coalesce(var.diagnostic.http_correlation_protocol, "None")
    )
    error_message = "diagnostic.http_correlation_protocol must be one of None, Legacy, W3C."
  }
}

variable "tags" {
  description = "Names of existing API Management tags to attach to the API. Tag entities must already exist on the APIM service — this module does not create tags."
  type        = list(string)
  default     = []
}

variable "release" {
  description = "Creates an API release entry exposing the current revision."
  type = object({
    name  = string
    notes = optional(string)
  })
  default = null
}
