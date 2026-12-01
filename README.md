# s9083s-linux

Linux driver for SmartChip S9083 wifi (SDIO, id `02e7:9086`). Only 2.4 GHz.

I use it in my MXQ RK3229 tv box, with Armbian and kernel 6.18 (armv7).
I did not test other box or kernel.

The original driver did not work in my box, so this one has some fixes.

## What changed

- build on kernel 6.18
- check if board have 24 or 40 MHz crystal, and use correct clock
  (can force with `xtal_mhz=24` or `xtal_mhz=40`)
- after scan, go back to correct channel
- check for missed SDIO interrupt (`irq_watch_ms=0` turn off)
- if chip is still on when driver load, turn it off first
- start interrupt only after rx queue is ready
- wait more time for wifi login reply
- removed memory debug, it was crashing

## Build

Need kernel headers.

    make
    sudo modprobe cfg80211
    sudo insmod s9083s.ko

If it can't find the headers on Armbian:

    make KSRC=/usr/src/linux-headers-$(uname -r)

## Firmware

Firmware is not here. Put this file:

    /lib/firmware/smartchip/ram-fw-908x-old-r1549.bin

You can find it in the original repo, inside `trunk_driver/fw`.
To use other path: `sudo insmod s9083s.ko fw=/path/file.bin`

## Problems

- PC hotspot (Windows) did not work good for me. Phone hotspot works good.
- use good power supply. With weak one my box keep restarting.
- if kernel update, need to build again

## Credits

Original driver is from SmartChip. I got it from
[ChalesYu/rtl8822bs-aml](https://github.com/ChalesYu/rtl8822bs-aml),
branch `smartchip_sci_s9012p`. Thanks!

## License

Driver module says GPL. Most files are GPL-2.0-or-later, some files have no
license text. GPL-2.0 text is in `COPYING`.
