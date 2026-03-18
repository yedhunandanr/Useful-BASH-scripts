#!/bin/bash

inter=$(ip -o -4 route show to default| awk '{print $5}' | head -n1)

add=$(printf '02:%02x:%02x:%02x:%02x:%02x\n' $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)))
echo "new MAC adress: $add"

echo "interface = $inter"

sudo ip link set dev $inter down
sudo ip link set dev $inter address "$add"
sudo ip link set dev $inter up

