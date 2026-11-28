resource "netbox_config_context" "patching" {
    for_each  = { for p in local.choice_lists.patching : p[0] => p }
    name = "patching-${each.key}"
    data = jsonencode({ patching = each.value[1] })
    lifecycle {
        ignore_changes = [
            platforms
        ]
    }
}