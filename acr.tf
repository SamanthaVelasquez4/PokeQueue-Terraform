resource "azurerm_container_registry" "container_registry" {
    name = "acr${ lower(var.project) }${ var.environment }"
    resource_group_name = azurerm_resource_group.resource_group.name
    location = var.location
    sku = "Basic"

    admin_enabled = true

    tags = var.tags
}