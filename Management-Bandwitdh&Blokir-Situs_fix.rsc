# 2026-12-18 18:59:15 by RouterOS 7.24.7
# software id = QRLU-18IZ
#
# model = RB941-2nD
# serial number = HMB0BCK4Z45
/interface wireless
set [ find default-name=wlan1 ] band=2ghz-b/g/n disabled=no mode=ap-bridge \
    ssid=Project
/interface wireless security-profiles
set [ find default=yes ] authentication-types=wpa2-psk mode=dynamic-keys \
    supplicant-identity=MikroTik
/ip firewall layer7-protocol
add name=kai.id regexp="^.+(kai.id).*\$"
/ip pool
add name=dhcp_pool0 ranges=192.168.20.2-192.168.20.254
/ip dhcp-server
add address-pool=dhcp_pool0 interface=wlan1 name=dhcp1
/queue type
add kind=pcq name=PCQ-Download pcq-classifier=dst-address pcq-rate=5M
add kind=pcq name=PCQ-Upload pcq-classifier=src-address pcq-rate=5M
/queue simple
add max-limit=35M/35M name=Limit-Otomatis-WiFi queue=PCQ-Upload/PCQ-Download \
    target=192.168.20.0/24
/ip address
add address=192.168.10.1/24 interface=ether2 network=192.168.10.0
add address=192.168.20.1/24 interface=wlan1 network=192.168.20.0
/ip dhcp-client
add interface=ether1 name=client1
/ip dhcp-server network
add address=192.168.20.0/24 gateway=192.168.20.1
/ip dns
set allow-remote-requests=yes
/ip firewall address-list
add address=175.111.88.3 list=ugm
/ip firewall filter
add action=drop chain=forward dst-address-list=ugm dst-port=80,443 protocol=\
    tcp src-address=192.168.20.0/24
# inactive time
add action=drop chain=forward content=detik.com dst-port=80,443 protocol=tcp \
    src-address=192.168.20.0/24 time=7h-12h,sun,sat
add action=drop chain=forward dst-port=80,443 layer7-protocol=kai.id \
    protocol=tcp src-address=192.168.20.0/24
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1
/system clock
set time-zone-name=Asia/Jakarta
/system identity
set name="daffa F"
