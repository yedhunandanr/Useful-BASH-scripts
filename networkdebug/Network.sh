#!/bin/bash
inter=$(ip -o -4 route show to default| awk '{print $5}' | head -n1)
nmcli device disconnect $inter
nmcli device connect $inter
