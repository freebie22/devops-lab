#!/bin/bash

pvcreate /dev/sdb
vgcreate vg_storage /dev/sdb
lvcreate -n lv_storage -l 100%VG vg_storage
mkfs.ext4 /dev/vg_storage/lv_storage
mkdir -p /mnt/storage
mount /dev/vg_storage/lv_storage /mnt/storage
