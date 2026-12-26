output "network_name" {
  value = module.network.network_name
}

output "network_self_link" {
  value = module.network.network_self_link
}

output "subnets_names" {
  value = module.network.subnets_names
}

output "subnets_self_links" {
  value = module.network.subnets_self_links
}

output "looked_up_network_self_link" {
  value = data.google_compute_network.vpc_network.self_link
}
