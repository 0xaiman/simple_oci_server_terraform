resource "oci_objectstorage_bucket" "main-vcn-state-bucket" {
  #Required
  compartment_id = var.compartment_id
  name           = var.bucket_name
  namespace      = var.namespace #provoded by oci (oci-cli to check:oci os ns get)
  versioning     = var.versioning
}
