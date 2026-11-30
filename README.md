# CarsonOS-Ubuntu
why should ubuntu be a bloat os?
# CarsonOS-Ubuntu is the Ubuntu LTS edition of CarsonOS.

## Build target

- **Base:** Ubuntu 26.04.1 LTS (Resolute Raccoon)
- **Desktop:** Cinnamon only
- **Architecture:** AMD64 (x86_64)
- **Installer:** Ubuntu graphical desktop installer
- **Boot:** UEFI and legacy BIOS, as provided by the Ubuntu Cinnamon image build
- **Package management:** APT / DEB
- **Init:** systemd

The image build uses Ubuntu's `livecd-rootfs` tooling and the Ubuntu Cinnamon image project. This keeps the desktop, live session, and graphical installer aligned with the supported Ubuntu Cinnamon build rather than trying to bolt Cinnamon onto the standard GNOME desktop image.

## Build an ISO

1. Open the **Actions** tab.
2. Select **Build CarsonOS-Ubuntu ISO**.
3. Choose **Run workflow** and start the build.
4. When it finishes, download the ISO and SHA-256 checksum from the workflow's Artifacts.

The build includes the custom CarsonOS-Ubuntu wallpaper at `/usr/share/backgrounds/carsonos/carsonos-ubuntu-wallpaper.svg` and configures it as the default background for Cinnamon and GNOME sessions. The wallpaper source lives in `artwork/` and is included automatically in ISO builds.

## Safety

Test the ISO in a virtual machine first. Installing an operating system can erase the selected target disk; verify the destination carefully before confirming installation.

## Upstream

- [Ubuntu 26.04 LTS releases](https://releases.ubuntu.com/26.04/)
- [Ubuntu Cinnamon 26.04.1 image](https://cdimage.ubuntu.com/ubuntucinnamon/releases/resolute/release/)
- [Ubuntu image build documentation](https://ubuntu.com/hardware/docs/image-cookbook/howto/images/create_installer_image/)
