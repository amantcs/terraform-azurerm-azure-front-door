resource "azurerm_cdn_frontdoor_profile" "main" {
  name                = var.profile_name
  resource_group_name = var.resource_group_name
  sku_name            = var.sku_name
  tags                = var.tags
}

resource "azurerm_cdn_frontdoor_endpoint" "main" {
  name                     = var.endpoint_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id
  tags                     = var.tags
}

resource "azurerm_cdn_frontdoor_origin_group" "main" {
  name                     = var.origin_group_name
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.main.id
  session_affinity_enabled = var.session_affinity_enabled

  load_balancing {
    sample_size                 = var.load_balancing_sample_size
    successful_samples_required = var.load_balancing_successful_samples_required
    additional_latency_in_milliseconds = var.load_balancing_additional_latency_in_milliseconds
  }

  health_probe {
    path                = var.health_probe_path
    protocol            = var.health_probe_protocol
    request_type        = var.health_probe_method
    interval_in_seconds = var.health_probe_interval_in_seconds
  }
}

resource "azurerm_cdn_frontdoor_origin" "main" {
  name                          = var.origin_name
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.main.id

  enabled                        = true
  certificate_name_check_enabled = var.certificate_name_check_enabled
  host_name                      = var.origin_host_name
  http_port                      = var.origin_http_port
  https_port                     = var.origin_https_port
  origin_host_header             = var.origin_host_header
  priority                       = 1
  weight                         = 1000
}

resource "azurerm_cdn_frontdoor_route" "main" {
  name                          = var.route_name
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.main.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.main.id
  cdn_frontdoor_origin_ids      = [azurerm_cdn_frontdoor_origin.main.id]

  supported_protocols    = var.supported_protocols
  patterns_to_match      = var.patterns_to_match
  forwarding_protocol    = var.forwarding_protocol
  link_to_default_domain = var.link_to_default_domain
  https_redirect_enabled = var.https_redirect_enabled
}
