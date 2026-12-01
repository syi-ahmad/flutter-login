# Product

<!-- impeccable:product-schema 1 -->

## Platform

android

## Users

Mahasiswa yang mengerjakan tugas kuliah Flutter dan pengguna demo aplikasi kasir kafe. Kasir "Rani" melayani pesanan makan di tempat (dine in) untuk meja 04.

## Product Purpose

Aplikasi kasir POS sederhana untuk memilih produk dari katalog, menambahkannya ke keranjang, mengubah jumlah, dan melihat total pembayaran. Dipakai sebagai tugas sesi 6; data masih dummy.

## Operating Context

Project Flutter yang sudah berisi halaman Login, Register, dan Profil. Tugas berfokus pada Catalog dan Cart. Materi kuliah sesi 1-6; kode harus sederhana dan mudah dijelaskan.

## Capabilities and Constraints

- Catalog: pencarian, kategori, grid 2 kolom, minimal 4 produk, tombol tambah, jumlah item, navigasi ke Cart.
- Cart: daftar item, tambah/kurang jumlah, subtotal, diskon Rp 10.000 (bisa diaktifkan), pajak 10%, total, tombol Hapus, Draft, Lanjutkan.
- Data dummy disimpan di List dan diperbarui dengan setState.
- Tanpa backend, database, API, Provider/Riverpod/GetX/Bloc, atau package baru.
- Login diarahkan ke Catalog; Profil tetap dapat diakses dari bottom navigation.
- Bottom navigation menampilkan Home, Kasir, Riwayat, Profil; Home dan Riwayat hanya memberi info belum tersedia.

## Brand Commitments

Desain Paper "Warm Ocean" adalah acuan visual yang mengikat: palet ungu/oranye, kartu putih membulat, latar #F7F5FA. Halaman Login, Register, dan Profil yang sudah ada tidak dirombak.

## Evidence on Hand

Produk dummy dan harga dari desain: Kopi Susu Aren Rp 22.000, Matcha Latte Rp 26.000, Cinnamon Roll Rp 18.000, Nasi Goreng Kampung Rp 28.000, Es Teh Lemon Rp 15.000, Donat Cokelat Rp 12.000.

## Product Principles

- Utamakan kode yang bisa dijelaskan mahasiswa pemula.
- Ikuti desain Warm Ocean untuk Catalog dan Cart.
- Gunakan widget dan konsep yang sudah dipelajari (Row, Column, GridView.builder, List, setState, Navigator).
- Jangan menambah fitur di luar tugas.
