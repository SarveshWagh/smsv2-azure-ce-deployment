# Create SMSV2 site object 1 on XC for Azure
resource "volterra_securemesh_site_v2" "node-1" {
  name = "${var.prefix}-node-1"
  namespace = "system"
  description = var.description
  labels = {
    "vsite" = "${var.prefix}-virtualsite"
  }
  block_all_services = true
  logs_streaming_disabled = true
  azure {
    not_managed {
      node_list {
        type     = "Control"
        hostname = "${var.prefix}-node-1"
        interface_list {
          ethernet_interface {
          device = "eth0"
          mac = ""
          }
          dhcp_client = true
          name = "eth0"
          mtu = 0
          network_option {
            site_local_network = true          
          }
          priority = 0
        }
        interface_list {
          ethernet_interface {
          device = "eth1"
          mac = ""
        }
        dhcp_client = true
        name = "eth1"
        mtu = 0
        network_option {
          site_local_inside_network = true          
        }
        priority = 0
      }
      }
    }
  }
  disable_ha = true
  re_select {
    geo_proximity = true
  }
  lifecycle {
    ignore_changes = [labels]
  }
}

# Create site token 1 on XC for the site registration
resource "volterra_token" "token-1" {
  name = "${var.prefix}-token-1"
  namespace = "system"
  type = 1
  site_name = volterra_securemesh_site_v2.node-1.name
  depends_on = [ volterra_securemesh_site_v2.node-1 ]
}

# Create SMSV2 site object 2 on XC for Azure
resource "volterra_securemesh_site_v2" "node-2" {
  name = "${var.prefix}-node-2"
  namespace = "system"
  description = var.description
  labels = {
    "vsite" = "${var.prefix}-virtualsite"
  }
  block_all_services = true
  logs_streaming_disabled = true
  azure {
    not_managed {
      node_list {
        type     = "Control"
        hostname = "${var.prefix}-node-2"
        interface_list {
          ethernet_interface {
          device = "eth0"
          mac = ""
          }
          dhcp_client = true
          name = "eth0"
          mtu = 0
          network_option {
            site_local_network = true          
          }
          priority = 0
        }
        interface_list {
          ethernet_interface {
          device = "eth1"
          mac = ""
        }
        dhcp_client = true
        name = "eth1"
        mtu = 0
        network_option {
          site_local_inside_network = true          
        }
        priority = 0
      }
      }
    }
  }
  disable_ha = true
  re_select {
    geo_proximity = true
  }
  lifecycle {
    ignore_changes = [labels]
  }
}

# Create site token 2 on XC for the site registration
resource "volterra_token" "token-2" {
  name = "${var.prefix}-token-2"
  namespace = "system"
  type = 1
  site_name = volterra_securemesh_site_v2.node-2.name
  depends_on = [ volterra_securemesh_site_v2.node-2 ]
}

# Create SMSV2 site object 3 on XC for Azure
resource "volterra_securemesh_site_v2" "node-3" {
  name = "${var.prefix}-node-3"
  namespace = "system"
  description = var.description
  labels = {
    "vsite" = "${var.prefix}-virtualsite"
  }
  block_all_services = true
  logs_streaming_disabled = true
  azure {
    not_managed {
      node_list {
        type     = "Control"
        hostname = "${var.prefix}-node-3"
        interface_list {
          ethernet_interface {
          device = "eth0"
          mac = ""
          }
          dhcp_client = true
          name = "eth0"
          mtu = 0
          network_option {
            site_local_network = true          
          }
          priority = 0
        }
        interface_list {
          ethernet_interface {
          device = "eth1"
          mac = ""
        }
        dhcp_client = true
        name = "eth1"
        mtu = 0
        network_option {
          site_local_inside_network = true          
        }
        priority = 0
      }
      }
    }
  }
  disable_ha = true
  re_select {
    geo_proximity = true
  }
  lifecycle {
    ignore_changes = [labels]
  }
}

# Create site token 1 on XC for the site registration
resource "volterra_token" "token-3" {
  name = "${var.prefix}-token-3"
  namespace = "system"
  type = 1
  site_name = volterra_securemesh_site_v2.node-3.name
  depends_on = [ volterra_securemesh_site_v2.node-3 ]
}

# Create a virtual site
# resource "volterra_virtual_site" "vs-name" {
#     name = var.virtual-site-name
#     namespace = "wagh"
#     site_type = "CUSTOMER_EDGE"
#     site_selector {
#       expressions = ["myapp in (sar-site)"]
#     }
# }
