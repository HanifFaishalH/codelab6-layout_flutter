# 📸 Pertemuan 9: Kamera

**👨‍🎓 NIM:** 2341720116
**🧑‍💻 Nama:** Hanif Faishal Hilmi

---

## 🔧 Praktikum

### 🧩 **Praktikum 1 — Mengambil Foto dengan Kamera di Flutter**

Pada praktikum ini, dilakukan implementasi pengambilan foto menggunakan kamera perangkat melalui `camera` package di Flutter. Setelah foto diambil, hasilnya ditampilkan di layar lain (Display Picture Screen).

#### 📷 Tampilan Program

| Halaman               | Gambar                                                      |
| --------------------- | ----------------------------------------------------------- |
| Main                  | ![Main](assets/main.png)                                    |
| TakePicture Screen    | ![TakePicture\_Screen](assets/TakePicture_Screen.png)       |
| DisplayPicture Screen | ![DisplayPicture\_Screen](assets/DisplayPicture_Screen.png) |

#### 📸 Hasil Pengambilan Gambar

| Langkah              | Hasil                                        |
| -------------------- | -------------------------------------------- |
| Saat mengambil foto  | ![TakePicture](assets/TakePicture.jpg)       |
| Setelah foto diambil | ![DisplayPicture](assets/DisplayPicture.jpg) |

---

### 🧩 **Praktikum 2 — Filter Carousel**

Pada praktikum ini, dibuat fitur **filter carousel**, yaitu menampilkan beberapa filter (efek visual) pada gambar yang dapat digeser secara horizontal menggunakan `PageView` atau `CarouselSlider`.

#### 🌀 Tampilan Filter Carousel

![Carousel gif](assets/CarouselFilter.gif)

---

### 💡 **Tugas Praktikum**

#### 🎯 **Tujuan**

Menggabungkan hasil **Praktikum 1** (pengambilan foto dengan kamera) dengan **Praktikum 2** (filter carousel).
Sehingga setelah pengguna mengambil foto, foto tersebut langsung dapat diberikan efek filter melalui carousel.

#### 🧪 **Hasil Akhir**

![TakeAndFilterPicture](assets/TakeAndFilterPicture.gif)

---

## 📘 **Pertanyaan dan Jawaban**

### 🔹 1. Jelaskan maksud `void async` pada Praktikum 1!

`void async` berarti fungsi tersebut berisi operasi **asinkron** yang tidak langsung selesai (seperti pengambilan foto atau pembacaan file).
Dengan `async`, aplikasi dapat tetap berjalan tanpa membeku saat menunggu proses selesai.

---

### 🔹 2. Jelaskan fungsi dari anotasi `@immutable` dan `@override`!

* **`@immutable`** → Menandakan bahwa **semua properti dalam class tidak dapat diubah** setelah objek dibuat.
  Biasanya digunakan pada `StatelessWidget` untuk menjaga konsistensi dan mencegah perubahan data tanpa rebuild.

* **`@override`** → Menunjukkan bahwa fungsi tersebut **mengganti (override)** fungsi dari **class induk (superclass)**.
  Misalnya, `build()` dalam `StatelessWidget` ditulis ulang oleh class turunan untuk menampilkan UI sesuai kebutuhan.
