#!/bin/sh
set -e

mkdir -p /data_rw /data_no_write /run/rpcbind
# Seed rw export with a copy-safe sample video file if empty
if [ ! -f /data_rw/rw_sample.mp4 ]; then
  dd if=/dev/urandom of=/data_rw/rw_sample.mp4 bs=1024 count=64 2>/dev/null || true
fi
chmod 777 /data_rw
chmod 666 /data_rw/* 2>/dev/null || true

# Seed no_write export owned by root (0755) to trigger permission denied under root_squash / anon uid
if [ ! -f /data_no_write/locked_sample.mp4 ]; then
  dd if=/dev/urandom of=/data_no_write/locked_sample.mp4 bs=1024 count=32 2>/dev/null || true
fi
chown -R root:root /data_no_write
chmod 755 /data_no_write
chmod 644 /data_no_write/*

cat > /etc/exports <<'EOF'
/data_ro       (ro,insecure,no_root_squash)
/data_rw       (rw,insecure,no_root_squash)
/data_no_write (rw,insecure,root_squash,anonuid=65534,anongid=65534)
EOF

echo "=== /etc/exports ==="
cat /etc/exports

rpcbind -w
# unfsd foreground with fixed NFS port (-n) and MOUNT port (-m)
exec unfsd -d -e /etc/exports -n 2049 -m 2048
