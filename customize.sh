#!/system/bin/sh
ui_print "- Overclock Everything (A05) v0.1"
ui_print "- Mac dinh chua thay doi gi. Chay Action de probe."
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/action.sh" 0 0 0755
