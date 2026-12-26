module "network" {
  source = "git::https://github.com/AsiaBecheva/terraform-practice.git//modules/network?ref=8730a5dee4b101822f809d87d29741aab8d150a9"

  project_id       = var.project_id
  network_name     = var.network_name
  routing_mode     = var.routing_mode
  subnets          = var.subnets
  secondary_ranges = var.secondary_ranges
  routes           = var.routes
}

data "google_compute_network" "vpc_network" {
  name    = module.network.network_name
  project = var.project_id
}