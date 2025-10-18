#!/usr/bin/env bash
set -e

useradd -m -G wheel -s /bin/zsh acite
echo "acite:1145141919" | chpasswd
echo '%wheel ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/00_wheel
echo "aarch" > /etc/hostname
cp -r /opt/addons/plymouth/themes/arch-mac-style /usr/share/plymouth/themes/

if ! command -v plymouth-set-default-theme >/dev/null 2>&1; then
  echo "ERROR: plymouth binary not found. Make sure 'plymouth' is present in packages.x86_64"
  exit 1
fi

plymouth-set-default-theme arch-mac-style

for u in /usr/lib/systemd/system/plymouth*.service; do
  [ -e "$u" ] || continue
  systemctl enable "$(basename "$u")" || true
done

mkinitcpio -P
systemctl enable gdm.service

su - acite -c "
cd /home/acite
tar -xJvf /opt/data/dots.tar.xz
dbus-run-session -- bash -c 'dconf load /org/gnome/ < /opt/data/gnome-settings.ini'
dbus-run-session -- bash -c 'dconf load /io/github/jeffshee/hanabi-extension/ < /opt/data/hanabi.ini'
"
