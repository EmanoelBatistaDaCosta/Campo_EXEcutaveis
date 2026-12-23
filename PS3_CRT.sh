#!/bin/bash


cvt 1600 900

 xrandr --newmode "1600x900_60.00" 118.25  1600 1696 1856 2112  900 903 908 934 -hsync +vsync

xrandr --addmode VGA-1 "1600x900_60.00"

#cvt 1600 900 75
#xrandr --newmode "1600x900_75.00"  151.25  1600 1704 1872 2144  900 903 908 942 -hsync +vsync
#xrandr --addmode VGA-1 "1600x900_75.00"

