locals {
  subnets = {
    web  = "10.20.1.0/24"
    app  = "10.20.2.0/24"
    db   = "10.20.3.0/24"
    mgmt = "10.20.4.0/24"
  }
}

locals {
  inbound_rules = {
    web-http  = { tier = "web", source = "Internet", port = "80", priority = 100 }
    web-https = { tier = "web", source = "Internet", port = "443", priority = 110 }
    app-web   = { tier = "app", source = local.subnets.web, port = "8080", priority = 100 }
    db-app    = { tier = "db", source = local.subnets.app, port = "5432", priority = 100 }
    mgmt-ssh  = { tier = "mgmt", source = var.admin_cidr, port = "22", priority = 100 }
    web-admin = { tier = "web", source = local.subnets.mgmt, port = "22", priority = 120 }
    app-admin = { tier = "app", source = local.subnets.mgmt, port = "22", priority = 120 }
    db-admin  = { tier = "db", source = local.subnets.mgmt, port = "22", priority = 120 }
  }
}
