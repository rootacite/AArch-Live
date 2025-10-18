# AArch-Live
Live ISO of AArch, including a graphical interface and an easy-to-use install script

## How to build

```bash
sudo pacman -S archiso
git clone https://github.com/rootacite/AArch-Live
cd AArch-Live
sudo mkarchiso -v -o out/ .

# The bootable ISO image file is now in the out directory
```
