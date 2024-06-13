# cli command for troubleshooting - monitor log profile restconf internal

module "wder" {
  source    = "../../modules/features/username"
  name      = "wder"
  secret    = "test123"
  privilege = 15
}

