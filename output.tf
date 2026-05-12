output "subscriptions" {
  value = data.azurerm_subscriptions.subs.subscriptions
}

output "SubscriptionIDs" {
  value = {
    for s in data.azurerm_subscriptions.subs.subscriptions :
    s.display_name => s.subscription_id
    
  }
}

output "TenantIDs" {
  value = {
    for s in data.azurerm_subscriptions.subs.subscriptions :
    s.display_name => s.tenant_id
  }
}