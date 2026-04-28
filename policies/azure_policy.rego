package main

# ✅ Helper: resources that support tags
allowed_tag_resources = {
  "azurerm_resource_group",
  "azurerm_virtual_network",
  "azurerm_storage_account"
}

# ❌ Storage must not allow public access
deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "azurerm_storage_account"
  resource.change.after.allow_nested_items_to_be_public != false
  msg := "Storage account public access must be disabled"
}

# ❌ Region enforcement
deny[msg] {
  resource := input.resource_changes[_]
  resource.change.after.location != "centralindia"
  msg := sprintf("Resource %s must be deployed in centralindia", [resource.address])
}

# ❌ Tag enforcement ONLY for allowed resources
deny[msg] {
  resource := input.resource_changes[_]

  allowed_tag_resources[resource.type]

  not resource.change.after.tags.ManagedBy

  msg := sprintf("Resource %s must have ManagedBy tag", [resource.address])
}
