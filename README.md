# FrEeClOcKeRKeRnEl

##### only for devices using a exynos 9820 or eynos 9825 chipset, aka samsung S10 and note 10 series + galaxy F62

This is a fork of FrEeRuNnErKeRnEl - but with extra goods.

What modifications this includes, compared to regular FrEeRuNnErKeRnEl:

Adjustable CPU overclock for prime cores, unlocking the 3 hidden sram frequencies which are 2808Mhz, 2912Mhz, and 3016Mhz

Adjustable GPU overclock by injecting a custom frequency and voltage, verfied by DVFS table in DTB

Modified build script, to be cleaner as it was originally written by AI. will be completely rewritten in future

A [DTB image patcher](scripts/patch-on-device/dtb.conf), as the device tree does not quite match the stock device tree blob correctly


## Mod configuration

to configure the overclocks more, you can edit these four configs in .config:

`MUNKENHAGG_CPU_PRIME_OC_LEVEL`: Adjusts how many extra overclock levels for the CPU to unlock from firmware. do not try to force a value over 3 as it is hardcoded in the firmware and cannot be bypassed simply by editing this number.

`EXYNOS982X_MUNKENHAGG_GPU_OC`: On or off, bool to apply GPU overclock in kernel image or not
`CONFIG_MAX_GPU_FREQ_OC_UV`: Adjusts the voltage of the new gpu entry in the kernel, if `EXYNOS982X_MUNKENHAGG_GPU_OC` is enabled - in microvolt
`CONFIG_MAX_GPU_FREQ_OC_KHZ`: Same as last, but adjusts the frequency - in kilohertz

### IMPORTANT

if you use the gpu overclock, you will also need to match `CONFIG_MAX_GPU_FREQ_OC_KHZ` to the top line (`MAXCLK`) in the [GPU DTB patch configuration](dtb-gpu-patch/gpu.conf) or you will instead lose the current top gpu clock instead of overclocking it.

## Compiling

recommended environment is termux.

To compile it, Prefer manually using make commands instead of the [build script](build.sh). Tho the build script can be easier to use for beginners who will not do any modifications. a uldated and better build script is coming soon.

Here is a list of commands to compile the kernel:

```shell
make exynos9820-<device_codename>_defconfig O=out/<device_codename>/ LLVM=1 CONFIG_SHELL="$PREFIX/bin/bash"
make olddefconfig O=out/<device_codename>/ LLVM=1 CONFIG_SHELL="$PREFIX/bin/bash"
make -j$(nproc) O=out/<device_codename>/ LLVM=1 CONFIG_SHELL="$PREFIX/bin/bash"

```

Where you replace `<device_codename>` with the codename of your phone (e.g. `beyond1lte`)
and O= can be wherever you want the output files to end up. 

To then package the kernel if you used the manual way, use the [package.sh script](package.sh) and provide the O= directory you used

## Extra step for GPU overclock

After the kernel is installed, you can use the DTB patcher to actually unlock the gpu frequency. you just simply do:

```Shell
su -c "bash scripts/patch-on-device-dtb.sh"
```


## CREDITS

[LeDrew2017](https://github.com/LeDrew2017) - Original discovery of FrEeRuNnErKeRnEl

[Project-Mattrix-New](https://github.com/Project-Matrixx-New) - Kernel source code

[sidex15](https://github.com/sidex15) - susfs4ksu

[Lordify97](https://github.com/Lordify97) - AnyKernel3

---

standard kernel guide

---

Linux kernel
============

This file was moved to Documentation/admin-guide/README.rst

Please notice that there are several guides for kernel developers and users.
These guides can be rendered in a number of formats, like HTML and PDF.

In order to build the documentation, use ``make htmldocs`` or
``make pdfdocs``.

There are various text files in the Documentation/ subdirectory,
several of them using the Restructured Text markup notation.
See Documentation/00-INDEX for a list of what is contained in each file.

Please read the Documentation/process/changes.rst file, as it contains the
requirements for building and running the kernel, and information about
the problems which may result by upgrading your kernel.
