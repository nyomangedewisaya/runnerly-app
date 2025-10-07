<div align="center">

# Runnerly App 📱👟

**A Mobile App for the Runnerly fitness & running tracker platform**

<p>Aplikasi mobile modern untuk mencatat, menganalisis, dan mencapai target kebugaran Anda. Dibuat sebagai referensi Lomba Kompetensi Siswa (LKS) Nasional 2025.</p>

</div>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/GetX-8739E5?style=for-the-badge&logo=reactivex&logoColor=white" alt="GetX">
</p>


## 📋 Tentang Aplikasi

**Runnerly App** adalah aplikasi mobile lintas platform (cross-platform) yang berfungsi sebagai antarmuka (frontend) untuk **[Runnerly API](https://github.com/nyomangedewisaya/runnerly-api)**. Aplikasi ini memungkinkan pengguna untuk melacak aktivitas lari mereka, berpartisipasi dalam tantangan, dan memantau kemajuan statistik mereka secara real-time.

Dengan antarmuka yang bersih, modern, dan berfokus pada pengalaman pengguna, Runnerly App dirancang untuk menjadi teman setia bagi para pelari, baik pemula maupun profesional.

---

## ✨ Fitur Unggulan

<table width="100%">
  <tbody>
    <tr>
      <td width="50%" valign="top">
        <h3>🏠 Halaman Utama (Dashboard)</h3>
        <ul>
          <li>📊 Ringkasan statistik mingguan.</li>
          <li>⚡ Tombol akses cepat untuk "Log Run" & "Challenges".</li>
          <li>📜 Menampilkan 5 aktivitas lari terbaru.</li>
          <li>👋 Desain yang intuitif dan mudah dibaca.</li>
        </ul>
      </td>
      <td width="50%" valign="top">
        <h3>🔐 Autentikasi & Sesi</h3>
        <ul>
          <li> Splash screen dengan pengecekan sesi otomatis.</li>
          <li>🔑 Halaman Login & Registrasi dengan validasi.</li>
          <li>🔒 Penyimpanan token sesi yang aman di perangkat.</li>
          <li>🚪 Fungsi Logout untuk mengakhiri sesi.</li>
        </ul>
      </td>
    </tr>
    <tr>
      <td width="50%" valign="top">
        <h3>👟 Pelacakan Aktivitas</h3>
        <ul>
          <li>📝 Halaman "Log Run" untuk mencatat aktivitas baru.</li>
          <li>📅 Pemilih tanggal & waktu yang interaktif.</li>
          <li>🔢 Input untuk jarak dan durasi lari.</li>
          <li>🔄 Refresh data otomatis setelah aktivitas baru disimpan.</li>
        </ul>
      </td>
      <td width="50%" valign="top">
        <h3>📜 Riwayat & Filter</h3>
        <ul>
          <li>🏃 Halaman "My Runs" untuk melihat semua riwayat lari.</li>
          <li>🗓️ Filter aktivitas berdasarkan rentang tanggal (Start & End Date).</li>
          <li>♾️ Daftar yang dapat di-scroll untuk semua aktivitas.</li>
          <li>🎨 UI yang bersih dan fungsional.</li>
        </ul>
      </td>
    </tr>
    <tr>
        <td width="50%" valign="top">
        <h3>🏆 Tantangan & Kompetisi</h3>
        <ul>
            <li>🥇 Halaman "Challenges" untuk melihat tantangan aktif.</li>
            <li>📈 Kartu informasi tantangan yang detail.</li>
            <li>🔗 Tombol navigasi ke halaman Leaderboard.</li>
            <li>🔄 Pengambilan data tantangan secara real-time dari API.</li>
        </ul>
        </td>
        <td width="50%" valign="top">
        <h3>⚙️ Arsitektur & State Management</h3>
        <ul>
            <li>🏗️ Arsitektur bersih dengan pemisahan UI, Logic, & Services.</li>
            <li>🚀 State Management menggunakan GetX (Controllers & Obx).</li>
            <li>🛣️ Navigasi antar halaman yang efisien dengan GetX Routing.</li>
            <li>🎨 Tema dan warna yang terpusat dan konsisten.</li>
        </ul>
        </td>
    </tr>
  </tbody>
</table>

---

## 🚀 Panduan Memulai

<details>
<summary><strong>Klik untuk melihat langkah-langkah instalasi & konfigurasi</strong></summary>
<br>

### **📦 Prasyarat**
Pastikan environment Anda telah siap:
<ul>
  <li>🌐 Runnerly API Server: Aplikasi ini tidak dapat berjalan tanpa backend. Pastikan server <strong><a href="https://github.com/nyomangedewisaya/runnerly-api">Runnerly API</a></strong> sudah berjalan di jaringan lokal Anda.</li>
  <li>🐦 Flutter SDK (versi 3.10 atau lebih baru)</li>
  <li>💻 Android Studio / Visual Studio Code dengan ekstensi Flutter.</li>
  <li>📱 Emulator Android / iOS atau perangkat fisik.</li>
</ul>

### 1. Clone Repository
```bash
git clone https://github.com/nyomangedewisaya/runnerly-app.git
cd runnerly-app
```

### 2. Install Dependensi
```bash
flutter pub get
```

### 3. Konfigurasi Koneksi API
Buka file lib/constructor.dart dan sesuaikan baseUrl dengan alamat IP server Runnerly API Anda.
```bash
class Constructor {
  // Gunakan 10.0.2.2 untuk Emulator Android
  // Gunakan alamat IP lokal Anda (misal: 192.168.1.10) untuk perangkat fisik
  static const String baseUrl = 'http://10.0.2.2:3000/api';
}
```

### 4. Running App
Pastikan emulator atau perangkat fisik Anda sudah terdeteksi oleh Flutter dengan menjalankan:
```bash
flutter devices
```
Kemudian, jalankan aplikasi:
```bash
flutter run
```


**🎉 Aplikasi Anda sekarang siap digunakan!**

</details>

<hr>

<div align="center">

<h3>💡 Runnerly App – Wujudkan Target Kebugaran Anda, Mulai dari Genggaman</h3>

<p>Jika proyek ini bermanfaat, jangan lupa beri bintang ⭐ di repository untuk mendukung pengembangan lebih lanjut!</p>

</div>
