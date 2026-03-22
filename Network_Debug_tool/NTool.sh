#!/bin/bash

while true; do
clear

echo -e "\e[32mNetwork debug tool v-1.2
1 MAC address randomizer
2 DNS address change
3 Disconnect and reconnect IP interface
4 Check network status
5 Exit\e[0m"

read -p "select an option: " inp

#MAC Randomizer

if [ "$inp" -eq 1 ]
then
inter=$(ip -o -4 route show to default| awk '{print $5}' | head -n1)

add=$(printf '02:%02x:%02x:%02x:%02x:%02x\n' $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)))

sudo ip link set dev $inter down
sudo ip link set dev $inter address "$add"
sudo ip link set dev $inter up
echo -e "\e[32mMAC changed successfully to $add\e[0m"
sleep 2

#DNS Changer

elif [ "$inp" -eq 2 ]
then
conn=$(nmcli -t -f NAME con show --active | head -n1)
read -p "enter your DNS:" DNS

nmcli con mod "$conn" ipv4.dns "$DNS"
nmcli con up "$conn"
nmcli con mod "$conn" ipv4.ignore-auto-dns yes
echo -e "\e[32mDNS changed successfully to $DNS\e[0m"
sleep 2

#Network Disconnect and reconnect

elif [ "$inp" -eq 3 ]
then
inter=$(ip -o -4 route show to default| awk '{print $5}' | head -n1)
nmcli device disconnect $inter
nmcli device connect $inter
echo -e "\e[32mInterface disconnected and reconnected successfully\e[0m"
sleep 2

#Network status

elif [ "$inp" -eq 4 ]
then
echo -e "\e[32mPinging google press ctrl + c to terminate\e[0m"
sleep 1
ping google.com
echo -e "\e[32mPinging github press ctrl + c to terminate\e[0m"
sleep 1
ping github.com

#Exit

elif [ "$inp" -eq 5 ]
then
echo -e "\e[31mexiting\e[0m"
sleep 2
break

else
echo "Invalid Option"
sleep 1
fi

done
