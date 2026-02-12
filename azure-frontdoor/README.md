# Azure Front Door Module

This Terraform module creates an Azure Front Door (Standard/Premium) profile with a basic configuration including an endpoint, origin group, origin, and route.

## Usage

```hcl
module "frontdoor" {
  source              = "./modules/azure-frontdoor"
  resource_group_name = "example-rg"
  profile_name        = "example-fd-profile"
  endpoint_name       = "example-fd-endpoint"
  origin_group_name   = "example-origin-group"
  origin_name         = "example-origin"
  origin_host_name    = "www.contoso.com"
  route_name          = "example-route"

  tags = {
    Environment = "Dev"
  }
}
```

## Resources

| Name | Type |
|------|------|
| [azurerm_cdn_frontdoor_profile](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_frontdoor_profile) | resource |
| [azurerm_cdn_frontdoor_endpoint](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_frontdoor_endpoint) | resource |
| [azurerm_cdn_frontdoor_origin_group](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_frontdoor_origin_group) | resource |
| [azurerm_cdn_frontdoor_origin](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_frontdoor_origin) | resource |
| [azurerm_cdn_frontdoor_route](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_frontdoor_route) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| resource_group_name | The name of the resource group | `string` | n/a | yes |
| profile_name | The name of the Front Door Profile | `string` | n/a | yes |
| sku_name | The SKU name of the Front Door Profile. Possible values include Standard_AzureFrontDoor and Premium_AzureFrontDoor | `string` | `"Standard_AzureFrontDoor"` | no |
| endpoint_name | The name of the Front Door Endpoint | `string` | n/a | yes |
| origin_group_name | The name of the Origin Group | `string` | n/a | yes |
| origin_name | The name of the Origin | `string` | n/a | yes |
| origin_host_name | The host name of the Origin | `string` | n/a | yes |
| route_name | The name of the Route | `string` | n/a | yes |
| session_affinity_enabled | Whether to enable session affinity for the origin group | `bool` | `false` | no |
| load_balancing_sample_size | The number of samples to consider for load balancing decisions | `number` | `4` | no |
| load_balancing_successful_samples_required | The number of samples within the sample period that must succeed | `number` | `3` | no |
| load_balancing_additional_latency_in_milliseconds | The additional latency in milliseconds for probes to fall into the lowest latency bucket | `number` | `50` | no |
| health_probe_path | The path to use for health probes | `string` | `"/"` | no |
| health_probe_protocol | The protocol to use for health probes | `string` | `"Http"` | no |
| health_probe_method | The request method to use for health probes | `string` | `"HEAD"` | no |
| health_probe_interval_in_seconds | The number of seconds between health probes | `number` | `100` | no |
| certificate_name_check_enabled | Whether to enable certificate name check for the origin | `bool` | `true` | no |
| origin_http_port | The HTTP port of the Origin | `number` | `80` | no |
| origin_https_port | The HTTPS port of the Origin | `number` | `443` | no |
| origin_host_header | The value of the Host header sent to the backend | `string` | `null` | no |
| supported_protocols | The supported protocols for the route | `list(string)` | `["Http", "Https"]` | no |
| patterns_to_match | The patterns to match for the route | `list(string)` | `["/*"]` | no |
| forwarding_protocol | The protocol to use when forwarding traffic | `string` | `"MatchRequest"` | no |
| link_to_default_domain | Whether to link the route to the default domain | `bool` | `true` | no |
| https_redirect_enabled | Whether to enable HTTPS redirect for the route | `bool` | `true` | no |
| tags | A mapping of tags to assign to the resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| frontdoor_profile_id | The ID of the Front Door Profile |
| frontdoor_endpoint_host_name | The host name of the Front Door Endpoint |
