variable "compartment_id" {
  description = "Compartment OCID for core resources (VCN)"
  type        = string
  default     = "ocid1.compartment.oc1..aaaaaaaa7daf4r33kunh6gka5vusw6f6u4xqgotwoxh7piido5mxygomvbla"
}

variable "cidr_block" {
  description = "CIDR block for the VCN"
  type        = string
  default     = "10.0.0.0/16"
}

variable "display_name" {
  description = "Display name for the VCN"
  type        = string
  default     = "main-vcn"
}
