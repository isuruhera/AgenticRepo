locals {
  common_tags = {
    cost_centre = var.cost_centre
    environment = var.environment
    owner       = var.owner
    system      = "inventory-forecast"
  }

  # Shared suffix used across all resource names.
  name_suffix = "${var.environment}-inventory-forecast"
}
