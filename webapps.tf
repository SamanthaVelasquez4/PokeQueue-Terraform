resource "azurerm_service_plan" "service_plan" {
    name = "sp-${ var.project }-${ var.environment }"
    location = var.location
    resource_group_name = azurerm_resource_group.resource_group.name
    sku_name = "B1"
    os_type = "Linux"

    tags = var.tags
}

resource "azurerm_linux_web_app" "webappapi" {
    name = "api-${ var.project }-${ var.environment }"
    location = var.location
    resource_group_name = azurerm_resource_group.resource_group.name
    service_plan_id = azurerm_service_plan.service_plan.id

    site_config {
        always_on = true
        application_stack {
            docker_image_name        = "pokeapi:latest"
            docker_registry_url      = "https://acrpokequeuedoriandev.azurecr.io"
            docker_registry_username = "acrpokequeuedoriandev"
            docker_registry_password = var.docker_registry_password
        }
    }

    app_settings = {
        WEBSITES_PORT = "80"
        DOCKER_ENABLE_CI = "true"
    }

    tags = var.tags
}

resource "azurerm_linux_web_app" "webappui" {
    name = "ui-${ var.project }-${ var.environment }"
    location = var.location
    resource_group_name = azurerm_resource_group.resource_group.name
    service_plan_id = azurerm_service_plan.service_plan.id

    site_config {
        always_on = true
        application_stack {
            docker_registry_url = "https://index.docker.io"
            docker_image_name = "nginx:latest"
        }
    }

    app_settings = {
        WEBSITES_PORT = "80"
    }

    tags = var.tags
}