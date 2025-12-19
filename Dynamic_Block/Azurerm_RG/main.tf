resource "azurerm_resource_group" "RG1" {
  for_each   = var.rgs1
  name       = each.value.name
  location   = each.value.location
  managed_by = each.value.managed_by
  # tags = each.value.tags #
  # tags       = merge(
  #   each.value.tags,
  #   {
  #     timecreation = timestamp()
  #   }
  # )

}
