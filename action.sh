#!/system/bin/sh
NAME="TwinightWheel50"
VERSION="0.1.0 | Waffle"
ANDROIDVERSION=$(getprop ro.build.version.release)
DEVICE=$(getprop ro.product.device)
MANUFACTURER=$(getprop ro.product.manufacturer)
DATE=$(date)

echo "==========================================="
echo "   $NAME"
echo "   Version : $VERSION"
echo "   Android : ${ANDROIDVERSION:-Unknown}"
echo "   Device  : ${DEVICE:-Unknown}"
echo "   Maker   : ${MANUFACTURER:-Unknown}"
echo "   Date    : $DATE"
echo "==========================================="

log() {
  echo "[ $(date '+%H:%M:%S') ] $1"
}

log "Hello World!"
echo "PACKAGES"
pm list packages
echo "FEATURES"
pm list features
