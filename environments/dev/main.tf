module "storage" {
  source = "git::https://github.com/sharanjeetaulakh/terraform-azure-storage.git?ref=main"
  storage_accounts = var.storage_accounts
  containers       = var.containers
  blobs            = var.blobs
}