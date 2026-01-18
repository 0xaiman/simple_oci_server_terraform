variable "compartment_id" {
  description = "Compartment OCID for backend resources (object storage bucket)"
  type        = string
  default     = "ocid1.compartment.oc1..aaaaaaaa7daf4r33kunh6gka5vusw6f6u4xqgotwoxh7piido5mxygomvbla"

}

variable "bucket_name" {
  description = "Object Storage bucket name for remote state"
  type        = string
  default     = "remote-state-bucket-main-vcn"
}

variable "namespace" {
  description = "OCI Object Storage namespace"
  type        = string
  default     = "axv009z40oyq"
}

variable "versioning" {
  description = "Bucket versioning setting (Enabled or Disabled)"
  type        = string
  default     = "Enabled"
}
