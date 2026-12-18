# Projek-Mikrotik-Manajemen-Bandwidth & Firewall-Blokir-Situs
**Nama:** Muhammad Daffa Firdaus Abqory  
**Kelas:** X TJKT
## 💡 Ringkasan

Proyek ini membangun jaringan lokal berbasis **MikroTik hAP lite (RB941-2nD)** dengan **RouterOS v7.24.7** yang terhubung ke internet melalui `ether1` (`DHCP Client` dan `NAT Masquerade`), serta memisahkan jalur akses menjadi dua segmen berbeda: jalur **PC VIP** melalui kabel LAN `ether2` (`192.168.10.1/24`, IP statis / tanpa DHCP Server) dan jalur **Wi-Fi klien** melalui `wlan1` (`192.168.20.0/24`, SSID `Project`, keamanan `WPA2-PSK`, dengan DHCP Server `192.168.20.2–192.168.20.254`).

Jalur **PC VIP** mendapatkan akses internet penuh tanpa limit bandwidth dan bebas pemblokiran situs. Sementara itu, jaringan **Wi-Fi klien** menerapkan manajemen bandwidth otomatis menggunakan metode **PCQ (Per Connection Queue)** sebesar **5 Mbps** (upload/download) per perangkat dari total `35 Mbps`, serta **Firewall Filter** (TCP port `80,443`) untuk memblokir 3 situs dengan 3 metode berbeda: **Address List** (`ugm.ac.id` / `175.111.88.3`), **Content** terjadwal (`detik.com`, aktif Sabtu–Minggu pukul `07.00–12.00` WIB), dan **Layer 7 Protocol** (`kai.id`).

<img width="663" height="485" alt="topologi" src="https://github.com/user-attachments/assets/72debf09-88f2-43de-8aa2-fe8d27530758" />
