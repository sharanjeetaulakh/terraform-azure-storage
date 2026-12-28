resource "azurerm_storage_account" "storage_account" {
  for_each = var.storage_accounts

  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
}

resource "azurerm_storage_container" "container" {
  for_each = var.containers

  name                   = each.value.name
  storage_account_id     = data.azurerm_storage_account.storage_account[each.value.storage_key].id
  container_access_type  = each.value.container_access_type
}

resource "azurerm_storage_blob" "blob" {
  for_each = var.blobs

  name                 = each.value.name
  storage_container_id = data.azurerm_storage_container.container[each.value.container_key].id
  type                 = each.value.type
  source               = each.value.source
}