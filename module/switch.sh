#!/system/bin/sh
# switch.sh state|show|hide   used by the switch in the WebUI
# Adds or removes "airplane" in the list used by status bar icon customization.
# Every other icon keeps its setting. This does not toggle flight mode itself.
K=status_bar_hide_icon_slot_name
old=$(settings --user 0 get system $K) || { echo "! Could not read the setting. Nothing changed."; exit 1; }
[ "$old" = null ] && {
    echo "! HyperOS has not created its hidden-icon list yet. In Settings, open Customize icon display and change an icon setting, then try again. Nothing was changed."
    exit 1
}
new=; is=show
IFS=,
for i in $old; do
    [ "$i" = airplane ] && { is=hide; continue; }
    [ -n "$i" ] && new="$new${new:+,}$i"
done
unset IFS
case "$1" in
    state) echo $is; exit 0 ;;
    show|hide) want=$1 ;;
    *) echo "! Use state, show or hide."; exit 1 ;;
esac
[ "$want" = hide ] && new="$new${new:+,}airplane"
settings --user 0 put system $K "$new"
now=$(settings --user 0 get system $K)
[ "$now" = "$new" ] || { echo "! The phone did not accept the change."; exit 1; }
echo "$want"
