#!/system/bin/sh

NAME="TwinightWheel50"
VERSION="0.1.0 | Waffle"
ANDROIDVERSION=$(getprop ro.build.version.release)
DEVICE=$(getprop ro.product.device)
MANUFACTURER=$(getprop ro.product.manufacturer)
DATE=$(date)

sleep 2

echo "==========================================="
echo "   $NAME"
echo "   Version : $VERSION"
echo "   Android : ${ANDROIDVERSION:-Unknown}"
echo "   Device  : ${DEVICE:-Unknown}"
echo "   Maker   : ${MANUFACTURER:-Unknown}"
echo "   Date    : $DATE"
echo "==========================================="
cmd notification post -S bigtext -t 'TwinightWheel50' '⚡' " Hello World!"