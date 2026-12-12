terraform {
  required_version = ">= 1.7.0"
}

module "compute-aks" {
  source = "../.."

  resource_group_name = "rg-example"
  location            = "eastus"

  workload    = "example"
  env         = "dev"
  owner       = "cloud-ops@copeland.com"
  cost_center = "CC-7200"

  aks_clusters = {} # see README Inputs table / upstream module docs for the per-entry schema
}
