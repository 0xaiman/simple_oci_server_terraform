resource "oci_core_subnet" "public" {
  compartment_id             = var.compartment_id
  vcn_id                     = oci_core_vcn.main.id
  cidr_block                 = var.subnet_cidr_block
  route_table_id             = oci_core_route_table.public.id
  prohibit_public_ip_on_vnic = false
}
