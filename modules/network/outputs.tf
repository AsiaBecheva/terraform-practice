output "network_name" {
  description = "The name of the VPC being created."
  value       = module.vpc.network_name
}

output "network_id" {
  description = "The ID of the VPC being created."
  value       = module.vpc.network_id
}

output "network_self_link" {
  description = "The URI of the VPC being created."
  value       = module.vpc.network_self_link
}

output "subnets" {
  description = "A map with keys of form 'region/subnet_name' and values being the full subnet objects."
  value       = module.vpc.subnets
}

output "subnets_names" {
  description = "The names of the subnets being created."
  value       = module.vpc.subnets_names
}

output "subnets_ids" {
  description = "The IDs of the subnets being created."
  value       = module.vpc.subnets_ids
}

output "subnets_self_links" {
  description = "The self-links of the subnets being created."
  value       = module.vpc.subnets_self_links
}
