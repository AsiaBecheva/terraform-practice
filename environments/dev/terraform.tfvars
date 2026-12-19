project_id   = "terraform-gcp-512604"
region       = "us-central1"
zone         = "us-central1-c"
network_name = "asya-vpc-third"

subnets = [
  {
    subnet_name           = "dev-subnet-01"
    subnet_ip             = "10.10.10.0/24"
    subnet_region         = "europe-west1"
    subnet_private_access = "true"
    subnet_flow_logs      = "false" # Disabled in dev to save logging costs
  }
]

routes = [
  {
    name              = "dev-egress-internet"
    description       = "Route through IGW to access internet"
    destination_range = "0.0.0.0/0"
    tags              = ["egress-inet"]
    next_hop_internet = true
  }
]
