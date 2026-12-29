#!/system/bin/sh
# Overclock Everything (A05) - chay sau boot
# v0.1: chi ap dung khi nguoi dung dien config.conf. Mac dinh khong doi gi.

MODDIR=${0%/*}
CONF=$MODDIR/config.conf
LOG=/data/local/tmp/oc_everything.log

log() { echo "[$(date '+%H:%M:%S')] $*" >> "$LOG"; }

until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 3; done
sleep 20

[ -f "$CONF" ] || { log "khong co config.conf, thoat"; exit 0; }
. "$CONF"
log "config: DISPLAY_HZ=$DISPLAY_HZ TOUCH_NODE=$TOUCH_NODE TOUCH_VALUE=$TOUCH_VALUE"

# ---- Man hinh: dat refresh qua framework (chi cac mode panel da bao cao) ----
if [ -n "$DISPLAY_HZ" ]; then
  if dumpsys display 2>/dev/null | grep -q "fps=${DISPLAY_HZ}\."; then
    log "display: panel co mode ${DISPLAY_HZ}Hz"
    log "display: backup peak=$(settings get system peak_refresh_rate) min=$(settings get system min_refresh_rate)"
    settings put system peak_refresh_rate "$DISPLAY_HZ"
    settings put system min_refresh_rate "$DISPLAY_HZ"
    log "display: da dat ${DISPLAY_HZ}Hz"
  else
    log "display: panel KHONG bao co mode ${DISPLAY_HZ}Hz, bo qua"
  fi
fi

# ---- Touch sampling: chi ghi khi da co node (xem action.sh) ----
if [ -n "$TOUCH_NODE" ] && [ -n "$TOUCH_VALUE" ]; then
  if [ -w "$TOUCH_NODE" ]; then
    log "touch: $TOUCH_NODE old=$(cat "$TOUCH_NODE")"
    echo "$TOUCH_VALUE" > "$TOUCH_NODE" && log "touch: new=$(cat "$TOUCH_NODE")"
  else
    log "touch: node khong ghi duoc: $TOUCH_NODE"
  fi
fi
