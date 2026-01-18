terraform {

  backend "oci" {
    bucket    = "remote-state-bucket-main-vcn"
    namespace = "axv009z40oyq"


  }
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "7.30.0"
    }
  }
}

provider "oci" {
  region = "us-phoenix-1"
}
