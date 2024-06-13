

module "wder" {
  source    = "../../modules/features/username"
  name      = "wder"
  password  = "test123"
  secret    = "test1234"
  privilege = 15
}
