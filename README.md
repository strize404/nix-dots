# A fairly simple nix flake for my PC and a decade old macbook air

> [!WARNING]
> Don’t use it on your machine without first reviewing the configuration and understanding what it will change.

![Demo😋](./wallpapers/showcase/demo.mp4)

## Hardware notes

In Nixos the Macbook air webcam need these options enabled to work :

```nix
services.dbus.enable = true; #a simple interprocess messaging system
hardware.facetimehd.enable = true; #the Camera kernel module

PS: you need both otherwise the wifi may stops working
```
