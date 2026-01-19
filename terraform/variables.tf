variable "compartment_id" {
  description = "Compartment OCID for core resources (VCN)"
  type        = string
  default     = "ocid1.compartment.oc1..aaaaaaaa7daf4r33kunh6gka5vusw6f6u4xqgotwoxh7piido5mxygomvbla"
}

variable "vcn_cidr_block" {
  description = "CIDR block for the VCN"
  type        = string
  default     = "10.0.0.0/16"
}

variable "display_name" {
  description = "Display name for the VCN"
  type        = string
  default     = "main-vcn"
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/25"
}

