# Shiba
Shiba is a ChromeOS shim builder built on top of PicoShim that aims to make building shims convenient. Generally, shims built with Shiba should be about 50 MB once compiled. Currently, it only works on Linux.

## Getting Started

### Getting the board
You must find your Chromebook's board. This can be done by pressing Esc+Refresh+Power on your Chromebook and finding the model of your Chromebook. Only the first word matters.

| <img src="/assets/old.png" width="400"> | <img src="/assets/new.png" width="400"> |  
| ----- | ----- |
| Older firmware | Newer firmware |

After you find your model, look it up on [cros.tech](https://cros.tech) and find the board:
<img src="/assets/crostech.png" width="400">

### Setting up Shiba
(Note that this project is a work in progress and this was written in preparation)

`git clone` this repository. Then, run `./download.sh {board}`, where `{board}` is the board present in cros.tech. There are not yet options for using a local shim.

After you've downloaded the shim, run `./init.sh {project}` to create a Shiba project. You will be able to modify your shim's executable or library dependencies via `shiba.json` and put files in the `x86_64`, `noarch`, and `aarch64` directories.

To build your shim, run `./build.sh {board}`. It will compile your shim and write it to `{board}.bin` in the current directory. Once building is done, you may flash it to a USB or SD card.

### Flashing it
You may use the Device Recovery Utility or `dd`.

For the Device Recovery Utility, install Google Chrome or Chromium, then install the Device Recovery Utility extension. Click its icon in the extensions toolbar and a menu will show up. Click the gear, then "Use local image" (TODO: finish this)

For dd, run `lsblk` and find your media's partition. The most useful hint is the storage of the partition. Lastly, run `sudo dd if={board}.bin of=/dev/${partition} bs=4M status=progress`, where `{board}` is your device's board and `partition` is the name of your media's partition (usually starts with "sd").

### Booting into it
Press Esc+Refresh+Power on your Chromebook. Then, press Ctrl+D+Enter. Your system will restart into "OS verification is OFF," "You are in developer mode," or "Continue returning to secure mode."

Press Esc+Refresh+Power again, then plug in your media. If your screen does not immediately turn black, your device is likely unable to boot into shims (signed with leaked keys), or it is an issue with Shiba's compiler itself.

## Restrictions on enrolled devices

Shims are able to do almost anything on enrolled devices, except write to the TPM spaces 0x1007, 0x1008, and 0x100A, and open the CCD.