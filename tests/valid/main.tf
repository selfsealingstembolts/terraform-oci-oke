terraform {
  required_providers {
    oci = {
      source = "oracle/oci"
    }
  }
}

provider "oci" {
  region = "us-ashburn-1"
}

module "oke" {
  source = "../.."

  providers = {
    oci.home = oci
  }
}
