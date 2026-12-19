project_id   = "terraform-gcp-512604"
region       = "us-central1"
zone         = "us-central1-c"
network_name = "asya-vpc-fourth"

subnets = [
  {
    subnet_name           = "prod-subnet-01"
    subnet_ip             = "10.20.10.0/24"
    subnet_region         = "europe-west1"
    subnet_private_access = "true"
    subnet_flow_logs      = "true" # Enabled in prod for auditing & troubleshooting
  },
  {
    subnet_name           = "prod-subnet-02"
    subnet_ip             = "10.20.20.0/24"
    subnet_region         = "us-central1"
    subnet_private_access = "true"
    subnet_flow_logs      = "true"
  }
]

routes = [
  {
    name              = "prod-egress-internet"
    description       = "Route through IGW to access internet"
    destination_range = "0.0.0.0/0"
    tags              = ["egress-inet"]
    next_hop_internet = true
  }
]


