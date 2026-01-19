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

variable "availability_domain" {
  description = "Availability domain for instances (use full AD name or populate via data source)"
  type        = string
  default     = "iSbe:PHX-AD-1"
}



variable "instance_display_name" {
  description = "Display name for the instance"
  type        = string
  default     = "web-server"

}

variable "instance_source_id" {
  description = "Source id for the Instance Image"
  type        = string
  default     = "ocid1.image.oc1.phx.aaaaaaaa5gpxxac3r7wcxdumlaoac3o6hby3rqawsi3sorcr734cyx37yvca"
}

variable "instance_shape" {
  description = "Shape for the instance"
  type        = string
  default     = "VM.Standard.E2.1.Micro"

}
variable "key_path" {
  description = "SSH key path for the Instance "
  type        = string
  default     = "/home/aimandani/.ssh/oci_vpc1.pub"
}

variable "instance_source_type" {
  description = "Source Type for the Instance "
  type        = string
  default     = "image"
}
