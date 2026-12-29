#!/system/bin/sh
# Probe: thu thong tin node touch/man hinh. Ket qua: /sdcard/oc_probe.txt
OUT=/sdcard/oc_probe.txt
{
echo "=== DEVICE ==="
getprop ro.product.model; getprop ro.product.device; getprop ro.build.display.id; uname -a
echo
echo "=== INPUT DEVICES ==="
for d in /sys/class/input/event*; do echo "$d: $(cat $d/device/name 2>/dev/null)"; done
echo
echo "=== GETEVENT -P (touch) ==="
for e in /dev/input/event*; do
  n=$(cat /sys/class/input/${e##*/}/device/name 2>/dev/null)
  case "$n" in *touch*|*tddi*|*chipone*|*TP*|*tp_*) echo "--- $e ($n)"; getevent -p $e | head -60;; esac
done
echo
echo "=== INPUT BOOSTER ==="
ls -R /sys/class/input_booster 2>/dev/null | head -40
echo
echo "=== NODE SYSFS LIEN QUAN TOUCH ==="
find /sys -maxdepth 8 \( -iname '*report_rate*' -o -iname '*sample*' -o -iname '*tddi*' -o -iname '*chipone*' -o -iname '*tsp*' -o -iname '*touch*' \) 2>/dev/null | head -150
echo
echo "=== DRM / PANEL ==="
find /sys/class/drm /sys/devices -maxdepth 6 \( -iname '*fps*' -o -iname '*refresh*' -o -iname '*lcm*' -o -iname '*panel*' \) 2>/dev/null | head -100
echo
echo "=== DISPLAY MODES (dumpsys) ==="
dumpsys display 2>/dev/null | grep -i 'fps=' | head -30
echo
echo "=== SETTINGS ==="
echo "peak=$(settings get system peak_refresh_rate) min=$(settings get system min_refresh_rate)"
} > $OUT 2>&1
echo "Xong: $OUT"
