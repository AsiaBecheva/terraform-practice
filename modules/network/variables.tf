variable "project_id" {
  description = "The project ID to host the network in"
  type        = string
}

variable "network_name" {
  description = "The name of the network to create"
  type        = string
}

variable "region" {
  description = "The region to create the network in"
  type        = string
  default     = "us-central1"

}

variable "zone" {
  description = "The zone to create the network in"
  type        = string
  default     = "us-central1-c"
}

variable "routing_mode" {
  description = "The routing mode of the network"
  type        = string
  default     = "REGIONAL"

  validation {
    condition     = contains(["REGIONAL", "GLOBAL"], var.routing_mode)
    error_message = "Routing mode must be either 'REGIONAL' or 'GLOBAL'."
  }
}

variable "subnets" {
  description = "A list of subnets to create in the network"
  type        = list(map(string))
  default     = []
}

variable "secondary_ranges" {
  description = "A list of secondary ranges to create in the network"
  type = map(list(object({
    range_name    = string
    ip_cidr_range = string
  })))
  default = {}
}

variable "routes" {
  description = "List of custom routes to create in the VPC."
  type = list(object({
    name              = string
    description       = optional(string)
    destination_range = string
    tags              = optional(list(string), [])
    next_hop_internet = optional(bool, false)
  }))
  default = []
}


