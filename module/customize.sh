# shellcheck shell=sh disable=SC2154,SC2034
[ "$KSU" = true ] || abort "! This module is for KernelSU / KernelSU Next"
hyperos_version=$(getprop ro.mi.os.version.name)
case "$hyperos_version" in
    OS[0-9]*) ;;
    *) abort "! HyperFlight requires Xiaomi HyperOS. HyperOS version could not be detected." ;;
esac
set_perm_recursive "$MODPATH" 0 0 0755 0644
# Works right away, no reboot: nothing here needs a startup.
if [ "$KSU_HAS_HOT_INSTALL" = true ]; then
    MODULE_HOT_INSTALL_REQUEST=true
else
    # Older KernelSU Next has no hot install, so put the files where it looks for them now.
    # The next normal restart finishes the install by itself.
    L=/data/adb/modules/$KSU_MODULE
    [ -n "$KSU_MODULE" ] || L=/data/adb/modules/hyperflight
    if mkdir -p "$L/webroot" && cp -f "$MODPATH/webroot/index.html" "$L/webroot/index.html" &&
        cp -f "$MODPATH/switch.sh" "$MODPATH/skip_mount" "$MODPATH/module.prop" "$L/"; then
        rm -f "$L/action.sh"   # the Action button of v1.0 and v1.1
        set_perm_recursive "$L" 0 0 0755 0644
    else
        ui_print "! Could not switch it on right away. Reboot once to use it."
    fi
fi
ui_print "- Open this module and turn the switch on to hide the icon. No reboot needed."
