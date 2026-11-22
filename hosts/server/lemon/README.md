# lemon

iptables -t NAT -A PREROUTING -p tcp --destination 10.142.0.2 --dport 443 -j REDIRECT --to-ports 8006
