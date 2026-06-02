module "api" {
  source = "../.."

  api_management_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.ApiManagement/service/example-apim"

  name         = "petstore"
  display_name = "Pet Store"
  path         = "petstore"
  protocols    = ["https"]
}
