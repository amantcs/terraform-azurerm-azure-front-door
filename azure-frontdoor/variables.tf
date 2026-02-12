variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "profile_name" {
  description = "The name of the Front Door Profile"
  type        = string
}

variable "sku_name" {
  description = "The SKU name of the Front Door Profile. Possible values include Standard_AzureFrontDoor and Premium_AzureFrontDoor"
  type        = string
  default     = "Standard_AzureFrontDoor"
}

variable "endpoint_name" {
  description = "The name of the Front Door Endpoint"
  type        = string
}

variable "origin_group_name" {
  description = "The name of the Origin Group"
  type        = string
}

variable "session_affinity_enabled" {
  description = "Whether to enable session affinity for the origin group"
  type        = bool
  default     = false
}

variable "load_balancing_sample_size" {
  description = "The number of samples to consider for load balancing decisions"
  type        = number
  default     = 4
}

variable "load_balancing_successful_samples_required" {
  description = "The number of samples within the sample period that must succeed"
  type        = number
  default     = 3
}

variable "load_balancing_additional_latency_in_milliseconds" {
  description = "The additional latency in milliseconds for probes to fall into the lowest latency bucket"
  type        = number
  default     = 50
}

variable "health_probe_path" {
  description = "The path to use for health probes"
  type        = string
  default     = "/"
}

variable "health_probe_protocol" {
  description = "The protocol to use for health probes"
  type        = string
  default     = "Http"
}

variable "health_probe_method" {
  description = "The request method to use for health probes"
  type        = string
  default     = "HEAD"
}

variable "health_probe_interval_in_seconds" {
  description = "The number of seconds between health probes"
  type        = number
  default     = 100
}

variable "origin_name" {
  description = "The name of the Origin"
  type        = string
}

variable "origin_host_name" {
  description = "The host name of the Origin"
  type        = string
}

variable "certificate_name_check_enabled" {
  description = "Whether to enable certificate name check for the origin"
  type        = bool
  default     = true
}

variable "origin_http_port" {
  description = "The HTTP port of the Origin"
  type        = number
  default     = 80
}

variable "origin_https_port" {
  description = "The HTTPS port of the Origin"
  type        = number
  default     = 443
}

variable "origin_host_header" {
  description = "The value of the Host header sent to the backend"
  type        = string
  default     = null
}

variable "route_name" {
  description = "The name of the Route"
  type        = string
}

variable "supported_protocols" {
  description = "The supported protocols for the route"
  type        = list(string)
  default     = ["Http", "Https"]
}

variable "patterns_to_match" {
  description = "The patterns to match for the route"
  type        = list(string)
  default     = ["/*"]
}

variable "forwarding_protocol" {
  description = "The protocol to use when forwarding traffic"
  type        = string
  default     = "MatchRequest"
}

variable "link_to_default_domain" {
  description = "Whether to link the route to the default domain"
  type        = bool
  default     = true
}

variable "https_redirect_enabled" {
  description = "Whether to enable HTTPS redirect for the route"
  type        = bool
  default     = true
}

variable "tags" {
  description = "A mapping of tags to assign to the resources"
  type        = map(string)
  default     = {}
}
