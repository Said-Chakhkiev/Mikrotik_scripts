# Создаем IP адрес на интерфейсе ether2 (3, 4)
/ip address add address=192.168.10.1/24 interface=ether2 comment="Local LAN IP"

# Добавляем статический маршрут с дистанцией 1
/ip route add dst-address=0.0.0.0/0 gateway=192.168.1.1 distance=1 comment="Default route"

# Создаем пул адресов для DHCP
/ip pool add name=dhcp_pool ranges=192.168.10.10-192.168.10.254

# Настраиваем DHCP сервер на interface=ether2
/ip dhcp-server add name=dhcp1 interface=ether2 address-pool=dhcp_pool lease-time=1d disabled=no

# Указываем параметры сети для dhcp (подсеть и шлюз)
/ip dhcp-server network add address=192.168.10.0/24 gateway=192.168.10.1
