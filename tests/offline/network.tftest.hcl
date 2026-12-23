# Only the workload variable and local declarations are loaded by the test runner.
variables {
  admin_cidr           = "203.0.113.10/32"
  storage_account_name = "stgreenfieldlab12345"
}

run "address_plan_and_private_defaults" {
  command = plan
  assert {
    condition = local.subnets == {
      web  = "10.20.1.0/24"
      app  = "10.20.2.0/24"
      db   = "10.20.3.0/24"
      mgmt = "10.20.4.0/24"
    }
    error_message = "The four subnets must match the address plan."
  }
  assert {
    condition     = !var.storage_public_network_access
    error_message = "Public storage access must default to disabled."
  }
}

run "inbound_allow_matrix" {
  command = plan
  assert {
    condition = { for name, rule in local.inbound_rules :
      name => "${rule.source}|${rule.tier}|${rule.port}|${rule.priority}"
      } == {
      web-http  = "Internet|web|80|100"
      web-https = "Internet|web|443|110"
      app-web   = "10.20.1.0/24|app|8080|100"
      db-app    = "10.20.2.0/24|db|5432|100"
      mgmt-ssh  = "203.0.113.10/32|mgmt|22|100"
      web-admin = "10.20.4.0/24|web|22|120"
      app-admin = "10.20.4.0/24|app|22|120"
      db-admin  = "10.20.4.0/24|db|22|120"
    }
    error_message = "The eight ingress rules must match the published security design."
  }
}

run "ssh_follows_admin_address" {
  command = plan
  variables {
    admin_cidr = "198.51.100.27/32"
  }
  assert {
    condition     = local.inbound_rules.mgmt-ssh.source == "198.51.100.27/32"
    error_message = "The management SSH source must track admin_cidr."
  }
}

run "reject_open_ssh" {
  command = plan
  variables {
    admin_cidr = "0.0.0.0/0"
  }
  expect_failures = [var.admin_cidr]
}

run "reject_invalid_ipv4" {
  command = plan
  variables {
    admin_cidr = "310.0.1.2/32"
  }
  expect_failures = [var.admin_cidr]
}

run "reject_invalid_storage_name" {
  command = plan
  variables {
    storage_account_name = "Bad-Storage"
  }
  expect_failures = [var.storage_account_name]
}
