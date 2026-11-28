#!/bin/bash

# vfs.sh
# Notes
# Skill #1: VFS virtual file system

## Unix Design Philosophy:
# "everything is a file" -> "everything is a stream of bytes" as quoted and explained by Linus Torvalds

## Reference:
# The Art of Unix Programming by Eric S. Raymond 

## Notes:
# since everything is a stream of bytes any hardware resources can be exposed by the kernel
# this means you can find information about the hardware whenever you ask for it

## Important:
# Hardware information values aren't stored permanently on a disk like ordinary files are
# The kernel exposes these values through sysfs attributes
# These attributes behave like readable files hence "file" in the name
# but aren't persistent on the disk hence the "virtual" in the name

### Exploring this file system mechanism under "/sys":
cat /sys

# /sys is a directory so we can explore its contents:
ls /sys

ls /sys/block
ls /sys/bus
ls /sys/class

ls /sys/class/power_supply

ls /sys/class/power_supply/BAT0 # or BAT1 battery type
ls /sys/class/power_supply/BAT0/capacity