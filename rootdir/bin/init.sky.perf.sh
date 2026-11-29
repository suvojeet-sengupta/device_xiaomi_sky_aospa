#!/vendor/bin/sh
#
# Copyright (C) 2024 Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

# DDR: the post-boot script votes 1.47x the measured CPU bandwidth
# (io_percent 68) at all times. While both clusters are at light-load
# clocks (little at or under 1094 MHz, big at or under 1190 MHz) nothing is
# waiting on memory, so vote the measured bandwidth. low_power_io_percent
# must be set before the clocks: a zero divides.
for ddrbw in /sys/devices/system/cpu/bus_dcvs/DDR/*bwmon-ddr; do
	[ -d "$ddrbw" ] || continue
	echo 100 > "$ddrbw/low_power_io_percent"
	echo "1094400 1190400" > "$ddrbw/max_low_power_cluster_freqs"
done
