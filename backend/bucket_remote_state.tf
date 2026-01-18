resource "oci_objectstorage_bucket" "main-vcn-state-bucket" {
  #Required
  compartment_id = "ocid1.compartment.oc1..aaaaaaaa7daf4r33kunh6gka5vusw6f6u4xqgotwoxh7piido5mxygomvbla"
  name           = "remote-state-bucket-main-vcn"
  namespace      = "axv009z40oyq" #provoded by oci (oci-cli to check:oci os ns get)
  versioning     = "Enabled"
}
