#!/bin/sh
# Builds smb.conf from environment variables and runs smbd in foreground.
# AUTH: anon | guest | user
set -e
SHARE="${SHARE:-photo}"
AUTH="${AUTH:-user}"
SMB_USER="${SMB_USER:-test}"
SMB_PASS="${SMB_PASS:-123456}"

{
  echo "[global]"
  echo "  workgroup = WORKGROUP"
  echo "  server string = smb-lab"
  echo "  unix charset = UTF-8"
  echo "  server min protocol = ${MIN_PROTO:-SMB2_02}"
  echo "  server max protocol = ${MAX_PROTO:-SMB3}"
  echo "  server signing = ${SIGNING:-auto}"
  echo "  ntlm auth = ${NTLM:-ntlmv2-only}"
  [ -n "$ENCRYPT" ] && echo "  server smb encrypt = ${ENCRYPT}"
  [ "$MIN_PROTO" = "NT1" ] && echo "  lanman auth = yes"
  echo "  log level = ${LOG_LEVEL:-1}"
  echo "  disable netbios = yes"
  echo "  smb ports = 445"
  echo "  load printers = no"
  echo "  printing = bsd"
  echo "  printcap name = /dev/null"
  echo "  disable spoolss = yes"
  if [ "$AUTH" = "anon" ]; then
    echo "  security = user"
    echo "  map to guest = Bad User"
  fi
  echo ""
  echo "[${SHARE}]"
  echo "  path = /data"
  echo "  read only = yes"
  echo "  browseable = yes"
  if [ "$AUTH" = "anon" ] || [ "$AUTH" = "guest" ]; then
    echo "  guest ok = yes"
    echo "  guest only = yes"
    echo "  force user = root"
  else
    echo "  guest ok = no"
    echo "  valid users = ${SMB_USER}"
    echo "  force user = root"
  fi
} > /etc/samba/smb.conf

if [ "$AUTH" = "user" ]; then
  adduser -D -H -s /sbin/nologin "$SMB_USER" 2>/dev/null || true
  printf '%s\n%s\n' "$SMB_PASS" "$SMB_PASS" | smbpasswd -a -s "$SMB_USER"
fi

echo "=== smb.conf ==="; cat /etc/samba/smb.conf
smbd -V
exec smbd -F --no-process-group -s /etc/samba/smb.conf
