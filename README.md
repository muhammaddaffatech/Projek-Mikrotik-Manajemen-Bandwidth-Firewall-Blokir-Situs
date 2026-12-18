# Projek-Mikrotik-Manajemen-Bandwidth & Firewall-Blokir-Situs
**Nama:** Muhammad Daffa Firdaus Abqory  
**Kelas:** X TJKT
## Ringkasan

Proyek ini membangun jaringan lokal berbasis **MikroTik hAP lite (RB941-2nD)** dengan **RouterOS v7.24.7** yang terhubung ke internet melalui `ether1` (`DHCP Client` dan `NAT Masquerade`), serta memisahkan jalur akses menjadi dua segmen berbeda: jalur **PC VIP** melalui kabel LAN `ether2` (`192.168.10.1/24`, IP statis / tanpa DHCP Server) dan jalur **Wi-Fi klien** melalui `wlan1` (`192.168.20.0/24`, SSID `Project`, keamanan `WPA2-PSK`, dengan DHCP Server `192.168.20.2–192.168.20.254`).

Jalur **PC VIP** mendapatkan akses internet penuh tanpa limit bandwidth dan bebas pemblokiran situs. Sementara itu, jaringan **Wi-Fi klien** menerapkan manajemen bandwidth otomatis menggunakan metode **PCQ (Per Connection Queue)** sebesar **5 Mbps** (upload/download) per perangkat dari total `35 Mbps`, serta **Firewall Filter** (TCP port `80,443`) untuk memblokir 3 situs dengan 3 metode berbeda: **Address List** (`ugm.ac.id` / `175.111.88.3`), **Content** terjadwal (`detik.com`, aktif Sabtu–Minggu pukul `07.00–12.00` WIB), dan **Layer 7 Protocol** (`kai.id`).

## Topologi
<img width="663" height="485" alt="topologi" src="https://github.com/user-attachments/assets/72debf09-88f2-43de-8aa2-fe8d27530758" />

## Media dan Konfigurasi 

* MikroTik hAP lite (RB941-2nD) — RouterOS v7.24.7
* WinBox
* Visual Paradigm (diagram topologi)
* DHCP Client, DHCP Server & NAT Masquerade
* Simple Queue (PCQ)
* Firewall Filter (Address List, Content & Layer 7 Protocol)

 ##  Pengujian

1. **Uji Jalur PC VIP (`ether2`):**
   * Atur IP statis pada segmen `192.168.10.x/24` (gateway `192.168.10.1`)
   * Cek *speedtest* (kecepatan tidak tertahan di `5 Mbps`) dan pastikan `ugm`, `detik.com`, dan `kai.id` terbuka normal
2. **Uji Klien Wi-Fi (`wlan1`):**
   * Hubungkan HP/laptop ke SSID `Project` dan pastikan mendapat IP otomatis (`192.168.20.2–.254`)
   * Cek *speedtest* (tertahan sekitar `5 Mbps/perangkat`) dan tes akses 3 situs blokir lewat mode *Incognito*

## Fitur-Fitur yang Diterapkan

* **Pemisahan Jalur Jaringan (VIP vs Wi-Fi):** Jalur kabel LAN `ether2` (`192.168.10.1/24`, IP statis / non-DHCP) dikhususkan untuk PC VIP agar tetap *full speed* dan bebas blokir, terpisah dari jaringan Wi-Fi `wlan1` (`192.168.20.1/24`, SSID `Project`).
* **Internet Otomatis & Proteksi Wi-Fi:** Mengambil koneksi ISP via `DHCP Client` (`ether1`) + `NAT Masquerade`, mengaktifkan DNS `allow-remote-requests`, serta mengamankan Wi-Fi dengan `WPA2-PSK`.
* **DHCP Server Khusus Wi-Fi:** Membagikan IP otomatis kepada klien Wi-Fi di rentang `192.168.20.2–192.168.20.254` (`dhcp_pool0`).
* **Manajemen Bandwidth Otomatis (PCQ):** Membatasi tiap perangkat Wi-Fi maksimal **5 Mbps** upload/download dari total alokasi **35 Mbps** (`Limit-Otomatis-WiFi`) secara otomatis tanpa input IP manual.
* **Firewall Blokir Situs (3 Metode):** Memblokir trafik TCP port `80,443` khusus klien Wi-Fi (`192.168.20.0/24`) dengan tiga pendekatan berbeda:
  * **Address List:** `ugm` (`175.111.88.3`) — aktif setiap saat.
  * **Content (Terjadwal):** `detik.com` — aktif Sabtu & Minggu pukul `07.00–12.00` WIB (zona waktu `Asia/Jakarta`).
  * **Layer 7 Protocol:** `kai.id` — aktif setiap saat.

File konfigurasi: [Management-Bandwitdh&Blokir-Situs_fix.rsc](./Management-Bandwitdh&Blokir-Situs_fix.rsc) *(identity router: `daffa F`; password Wi-Fi disembunyikan otomatis oleh `/export` RouterOS v7)*
disembunyikan oleh `/export` RouterOS v7)*

---

*Selesai disetting, diuji, dan dirapikan oleh **Muhammad Daffa Firdaus Abqory (X TJKT)** — WinBox.*
