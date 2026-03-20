#!/bin/bash
echo "Network debug tool v-1.1 
1 MAC address randomizer
2 DNS address change
3 Disconnect and reconnect IP interface"

read -p "select an option" inp 

#MAC Randomizer

if [ "$inp" -eq 1 ]
then
inter=$(ip -o -4 route show to default| awk '{print $5}' | head -n1)

add=$(printf '02:%02x:%02x:%02x:%02x:%02x\n' $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)))
echo "new MAC adress: $add"

echo "interface = $inter"

sudo ip link set dev $inter down
sudo ip link set dev $inter address "$add"
sudo ip link set dev $inter up

#DNS Changer

elif [ "$inp" -eq 2 ]
then
conn=$(nmcli -t -f NAME con show --active | head -n1)
read -p "enter your DNS:" DNS

nmcli con mod "$conn" ipv4.dns "$DNS" 
nmcli con up "$conn"

#Netowork Disconnect and reconnect

elif [ "$inp" -eq 3 ]
then
inter=$(ip -o -4 route show to default| awk '{print $5}' | head -n1)
nmcli device disconnect $inter
nmcli device connect $inter
fi
