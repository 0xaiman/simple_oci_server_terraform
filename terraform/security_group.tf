resource "oci_core_network_security_group" "public" {
  #Required
  compartment_id = var.compartment_id
  vcn_id         = oci_core_vcn.main.id

}
