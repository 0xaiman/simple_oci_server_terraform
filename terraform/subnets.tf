resource "oci_core_subnet" "public" {
  #Required
  compartment_id = var.compartment_id
  vcn_id         = oci_core_vcn.main.id
  cidr_block     = var.subnet_cidr_block
}
