# QWEN.md - Project Context for yt6801-linux-driver

## Project Overview

This directory contains the Linux device driver for Motorcomm YT6801 Gigabit Ethernet controllers with a PCI-Express interface. The driver is designed for Linux kernels 4.19 and later. It provides the necessary kernel modules (`yt6801.ko`) and installation scripts to enable network connectivity for hardware based on this controller.

Key files and directories:
- `README`: Contains basic information about the driver, installation steps, and usage instructions (e.g., configuring network settings, modifying MAC address, Jumbo Frames).
- `Makefile` (Root): Orchestrates the build process by delegating tasks to the `src/Makefile`.
- `src/`: The core source code directory containing the driver implementation, split into multiple C files (e.g., `fuxi-gmac-net.c`, `fuxi-gmac-pci.c`) and header files (e.g., `fuxi-gmac.h`, `fuxi-gmac-reg.h`). It also contains its own `Makefile` for kernel module compilation.
- `yt_nic_install.sh`: A shell script to automate the driver installation process, including checking for old drivers, building the module, installing it, and updating the initramfs if necessary.

## Building and Running

### Requirements
- Linux kernel source tree (version 4.19 or later).
- Compiler and binutils for kernel compilation.

### Build Process
The standard build process is handled by the `yt_nic_install.sh` script. However, the underlying steps involve:
1.  Navigating to the project root directory.
2.  Running `make all`. This command:
    a.  Prints build variables (like compiler version, kernel version).
    b.  Calls `make clean` in the `src/` directory.
    c.  Calls `make modules` in the `src/` directory. This uses the kernel's build system (`make -C $(KSRC) M=$(PWD) modules`) to compile the source files (`yt6801-objs`) into the `yt6801.ko` module.
    d.  Calls `make install` in the `src/` directory. This uses the kernel's build system to install the module (`make -C $(KSRC) M=$(PWD) INSTALL_MOD_DIR=$(KDST) modules_install`), runs `depmod`, and loads the module using `modprobe`.

### Installation
Run the provided script with root privileges:
```bash
sudo ./yt_nic_install.sh
```
This script automates the build and installation steps, including unloading any old version of the driver.

### Uninstallation
To uninstall the driver, use the script with the 'clean' argument:
```bash
sudo ./yt_nic_install.sh clean
```

### Manual Commands (based on Makefiles)
- **Build Module**: `make modules` (from project root or `src` directory).
- **Install Module**: `make install` (from project root or `src` directory).
- **Uninstall Module**: `make uninstall` (from project root or `src` directory).
- **Clean Build Files**: `make clean` (from project root or `src` directory).

## Development Conventions

- **Licensing**: Files include SPDX-License-Identifier headers, typically `GPL-2.0+` or `GPL-2.0-only`.
- **Copyright**: Files contain copyright notices for "Motor-comm Corporation" or "Motorcomm, Inc."
- **Code Structure**: The driver is modularized into separate files for different functionalities:
    - `fuxi-gmac-net.c`: Core network device operations (NAPI polling, netdev ops).
    - `fuxi-gmac-pci.c`: PCI bus specific probe/remove/shutdown functions.
    - `fuxi-gmac-hw.c`: Hardware-specific register access and configuration.
    - `fuxi-gmac-phy.c`: PHY management.
    - `fuxi-gmac-desc.c`: Descriptor ring management.
    - `fuxi-gmac-ethtool.c`: Ethtool support.
    - `fuxi-gmac-ioctl.c`: Custom ioctl implementation.
    - `fuxi-efuse.c`: Handling of data stored in the device's efuse.
    - Header files define constants, data structures, and function prototypes.
- **Kernel Compatibility**: The code includes conditional compilation directives (e.g., `#if (RHEL_RELEASE_CODE ...)` in `fuxi-gmac-net.c`) to handle differences between kernel versions or distributions.
- **Debugging**: Debug prints are guarded by `FXGMAC_DEBUG` (defined in `src/Makefile`) and use macros like `DPRINTK`.
