# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Initial `azurerm_api_management_api` resource with support for `import`, `subscription_key_parameter_names`, `oauth2_authorization`, `openid_authentication`, `license`, and `contact` nested blocks.
- Optional API Version Set creation. Workspace-scoped variant (`azurerm_api_management_workspace_api_version_set`) when `workspace_id` is provided; root-scoped variant otherwise.
- Operations (`azurerm_api_management_api_operation`) with request, response, template parameter, and representation nested blocks, plus per-operation policies and tag links.
- API-level XML policy (`azurerm_api_management_api_policy`).
- API schemas (`azurerm_api_management_api_schema`) keyed by `schema_id`.
- API tag attachments (`azurerm_api_management_api_tag`).
- API diagnostics (`azurerm_api_management_api_diagnostic`) with all logging nested blocks.
- Product links (`azurerm_api_management_product_api`) to existing products.
- API releases (`azurerm_api_management_api_release`).
- Examples: `base`, `root-scope`, `workspace-scope`, `with-operations`.

### Known limitations

- The AzureRM provider (as of 4.60+) does not expose workspace-scoped variants for `api_operation`, `api_operation_policy`, `api_operation_tag`, `api_policy`, `api_schema`, `api_tag`, `api_diagnostic`, `api_release`, or `product_api`. When `workspace_id` is set, the module still provisions these resources at the service root. Only the API Version Set has a workspace-scoped variant in the provider.
