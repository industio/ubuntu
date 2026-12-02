#!/bin/bash -e

PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

if ! lsmod | grep -q "dhd_static_buf"; then
        [ -f /system/lib/modules/dhd_static_buf.ko ] && insmod /system/lib/modules/dhd_static_buf.ko
fi

if ! lsmod | grep -q "bcmdhd"; then
        [ -f /system/lib/modules/bcmdhd.ko ] && insmod /system/lib/modules/bcmdhd.ko
fi

exit 0
