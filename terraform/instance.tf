resource "oci_core_instance" "public" {
  compartment_id      = var.compartment_id
  availability_domain = var.availability_domain
  shape               = var.instance_shape
  display_name        = var.instance_display_name

  # Required: specify image source
  source_details {
    source_type = var.instance_source_type
    source_id   = var.instance_source_id
  }

  create_vnic_details {
    subnet_id = oci_core_subnet.public.id
  }

  metadata = {
    ssh_authorized_keys = file(var.key_path)
  }


}
