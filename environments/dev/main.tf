
module "network" {
  source = "../../modules/network"

  project_id       = var.project_id
  network_name     = var.network_name
  routing_mode     = var.routing_mode
  subnets          = var.subnets
  secondary_ranges = var.secondary_ranges
  routes           = var.routes
}
