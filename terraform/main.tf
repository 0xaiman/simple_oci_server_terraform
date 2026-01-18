resource "oci_core_vcn" "vcn" {
  compartment_id = "ocid1.compartment.oc1..aaaaaaaa7daf4r33kunh6gka5vusw6f6u4xqgotwoxh7piido5mxygomvbla"
  cidr_block     = "10.0.0.0/16"
  display_name   = "main-vcn"


}
