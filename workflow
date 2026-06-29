# Nama workflow Anda
name: Alur Kerja Pertama Saya

# Menentukan kapan workflow ini akan berjalan (Trigger)
on:
  push:
    branches: [ "main" ] # Berjalan otomatis setiap ada push ke branch main
  pull_request:
    branches: [ "main" ] # Berjalan otomatis saat ada pull request ke branch main

# Menentukan apa saja pekerjaan yang harus dilakukan
jobs:
  build:
    # Menentukan sistem operasi virtual yang digunakan oleh GitHub runner
    runs-on: ubuntu-latest

    # Langkah-langkah urutan kerja yang dieksekusi
    steps:
    # Langkah 1: Mengunduh/menyalin kode repositori ke mesin virtual GitHub
    - name: Ambil Kode Repositori
      uses: actions/checkout@v4

    # Langkah 2: Menjalankan perintah satu baris di terminal virtual
    - name: Jalankan Perintah Sederhana
      run: echo "Halo Dunia! Workflow GitHub Actions berhasil dijalankan."

    # Langkah 3: Menjalankan perintah multi baris
    - name: Jalankan Perintah Multi Baris
      run: |
        echo "Memulai proses pengecekan..."
        node --version
        echo "Pengecekan selesai."
