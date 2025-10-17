-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 03 Okt 2025 pada 11.52
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smkn4`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `agendas`
--

CREATE TABLE `agendas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kegiatan` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `waktu_mulai` time NOT NULL,
  `waktu_selesai` time DEFAULT NULL,
  `tempat` varchar(255) DEFAULT NULL,
  `penyelenggara` varchar(255) DEFAULT NULL,
  `peserta` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `agendas`
--

INSERT INTO `agendas` (`id`, `nama_kegiatan`, `deskripsi`, `tanggal_mulai`, `tanggal_selesai`, `waktu_mulai`, `waktu_selesai`, `tempat`, `penyelenggara`, `peserta`, `url`, `poster`, `created_at`, `updated_at`) VALUES
(28, 'Sosialisasi Kompetisi Karya Jurnalistik MediaMIND 2025: Pertambangan untuk Masa Depan Indonesia', '<div>Mengusung tema “Pertumbuhan dan Pemerataan Ekonomi Melalui Penguasaan Sains dan Teknologi”, KSTI 2025 menjadi forum strategis berskala nasional dan internasional dalam upaya mempercepat transformasi ekonomi nasional berbasis sains dan teknologi.<br><br>Acara ini akan mempertemukan lebih dari 3.000 peserta dari berbagai kalangan, termasuk ilmuwan terkemuka, teknokrat, CEO BUMN, pelaku industri strategis nasional, pengambil kebijakan tingkat tinggi, hingga diaspora Indonesia.<br><br>Konvensi ini menitikberatkan pada integrasi riset, pendidikan tinggi, dan industri dalam delapan sektor prioritas: pangan, energi, kesehatan, pertahanan, maritim, hilirisasi dan industrialisasi, digitalisasi (termasuk AI dan semikonduktor), serta material dan manufaktur maju. Seluruh sektor tersebut dipilih berdasarkan kebutuhan strategis Indonesia menuju kemandirian teknologi dan peningkatan daya saing global.<br><br>Kegiatan KSTI 2025 meliputi sesi diskusi panel, executive session bersama jajaran kementerian dan lembaga strategis, sharing session dari para peraih Nobel dan akademisi dunia, pameran hasil riset dan inovasi industri, hingga penghargaan BRIN Award untuk institusi riset dan karya ilmiah terbaik.&nbsp;</div>', '2025-08-28', '2025-09-03', '15:00:00', '17:00:00', 'Sasana Budaya Ganesa', 'SMK 4 Payakumbuh', 'Umum peserta', 'https://ksti2025.kemdiktisaintek.go.id/index.html', 'agenda/1755427306_0820 - Pertambangan untuk Masa Depan Indonesia.jpeg', NULL, '2025-08-26 20:53:54'),
(34, 'PASAR SENI ITB 2025: Laju Temu Laku', '<div>Kembali hadir. Sekali lagi. Untuk semua.<br><br>Tanggal: 19 Oktober 2025<br>Lokasi: ITB Kampus Ganesha – Sasana Budaya Ganesha – Sepanjang Jalan Ganesha<br>Pukul: 08.00 – 17.00 WIB<br><br>Ratusan stan. Puluhan komunitas dan seniman. Panggung, pertunjukan, karya, pertemuan—semua mengalir jadi satu arus besar: Pasar Seni ITB 2025.<br><br>Bukan sekadar festival. Ini adalah titik temu: antara yang seni, yang hidup, dan yang kau cari.<br><br>30+ Artistik<br>50+ Komunitas &amp; Seniman<br>20+ Penampil<br>300+ Stan<br>3 Panggung<br><br>Ayo, melaju.<br>Ayo, bertemu.<br>Ayo, melaku.<br>Di Pasar Seni ITB 2025&nbsp;</div>', '2025-09-19', '2025-10-03', '08:00:00', NULL, 'ITB Kampus Ganesha', 'SMK 4 Payakumbuh', 'Umum peserta', 'https://www.instagram.com/pasarseniitb/', 'agenda/1756266957_0730-Agenda-PasarSeni.jpg', '2025-08-26 20:55:57', '2025-08-26 20:56:23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `beritas`
--

CREATE TABLE `beritas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_berita` varchar(255) NOT NULL,
  `keterangan_berita` text NOT NULL,
  `gambar_utama` varchar(255) NOT NULL DEFAULT 'No file chosen',
  `gambar_berita` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`gambar_berita`)),
  `category_berita` enum('utama','pengumuman','prestasi','berita') NOT NULL DEFAULT 'berita',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `beritas`
--

INSERT INTO `beritas` (`id`, `nama_berita`, `keterangan_berita`, `gambar_utama`, `gambar_berita`, `category_berita`, `created_at`, `updated_at`) VALUES
(21, 'SELESAI PKL LANGSUNG DIREKRUT', 'Perkenalkan Erlangga Saputra \r\n\r\nSiswa kelas  XII TKJ 1 SMKN 4 Payakumbuh ini membuktikan bahwa masa depan cerah bisa dimulai bahkan sebelum lulus sekolah.  Setelah menuntaskan PKL selama 6 bulan di PT Herza Cloud Indonesia, performa dan sikap profesionalnya membuat perusahaan langsung menawarkan kontrak probation sebagai calon karyawan. \r\n\r\nSebuah pencapaian yang tak datang secara instan, tapi lahir dari kombinasi antara kompetensi teknis, semangat belajar, dan attitude luar biasa.\r\n\r\nSebagai System Administrator bertugas untuk :\r\n\r\nMenjalankan monitoring sistem server untuk memastikan layanan hosting tetap optimal. \r\nMengelola akun pengguna dan kontrol akses sistem berbasis Linux. \r\nMelakukan konfigurasi jaringan internal dan eksternal, termasuk setup DNS, DHCP, dan firewall. \r\nMenjaga keamanan server dari serangan dan gangguan, serta melakukan update sistem berkala. \r\nMelakukan troubleshooting saat terjadi gangguan layanan — dari sisi sistem maupun jaringan.\r\nApa yang membentuk Erlangga hingga siap kerja bahkan sebelum lulus?\r\n\r\nPembelajaran di SMK:\r\n\r\nSelama 3 tahun di jurusan Teknik Komputer dan Jaringan, Erlangga dibekali dengan materi penting seperti:\r\n\r\n– Jaringan Komputer Dasar \r\n– Administrasi Infrastruktur Jaringan \r\n– Sistem Operasi Jaringan \r\n– Keamanan Jaringan \r\n\r\nYang tidak hanya teori, tapi langsung dipraktikkan melalui lab dan simulasi proyek.\r\n\r\nPengalaman:\r\n\r\nSebagai Runner Up LKS IT Network System Administration tingkat Sumatera Barat, Erlangga sudah terbiasa:\r\n\r\n– Menyusun dan mengelola server secara mandiri \r\n– Melakukan pengujian sistem real-time \r\n– Berpikir cepat saat troubleshooting \r\n– Menghadapi tekanan dan tantangan kompetitif  Pengalaman ini bukan hanya membentuk keahlian, tapi juga mental kerja keras dan fokus tinggi.\r\n\r\nPKL sebagai Gerbang menuju Dunia Industri:\r\n\r\nSaat menjalani PKL di Herza Cloud, Erlangga tidak hanya “menyelesaikan tugas”,  tapi mengambil inisiatif, beradaptasi cepat, dan selalu menunjukkan etika kerja yang baik. Itulah yang membuat ia tidak dilepas, tapi justru direkrut oleh perusahaan.\r\n\r\n“Saya belajar banyak dari guru-guru, dari lomba, dan dari pengalaman langsung di tempat PKL. Semua itu saling terhubung dan jadi bekal saya untuk masuk dunia kerja lebih cepat dari yang saya bayangkan – Erlangga.”\r\n\r\nPesan untuk siswa SMK:\r\n\r\nJangan anggap enteng PKL, lomba, atau pelajaran di kelas. Semua itu akan menjadi nilai tambah yang nyata saat kamu terjun ke dunia kerja. \r\n\r\nBangun kompetensi. Jaga attitude. Karena keduanya adalah kunci sukses sesungguhnya.\r\n\r\nProfil Siswa Berprestasi \r\nNama: Erlangga Saputra \r\nKelas: XII TKJ 1 — SMKN 4 Payakumbuh \r\nRunner Up LKS ITNSA Sumbar \r\nDirekrut: PT Herza Cloud Indonesia – Jakarta \r\nPosisi: System Administrator \r\nIngin seperti Erlangga?\r\n\r\nSekolah di tempat yang tepat adalah awal dari masa depan yang hebat.\r\n\r\nSMKN 4 Payakumbuh bukan hanya mendidik, tapi mempersiapkanmu untuk langsung masuk dunia industri dengan percaya diri dan kemampuan yang nyata.\r\n\r\n#SMKN4Payakumbuh #SystemAdministrator #LKSITNSA #AnakSMK #SMKBisa #PKL', 'berita/1755744741_WhatsApp-Image-2025-04-30-at-08.20.31_0e8d8f90-310x165 (1).jpg', '[\"berita\\/1755744741_WhatsApp-Image-2025-04-30-at-08.20.31_0e8d8f90-310x165 (1).jpg\",\"berita\\/1755744741_WhatsApp-Image-2025-04-30-at-08.29.33_93f82809-300x249.jpg\"]', 'prestasi', '2025-08-17 21:02:06', '2025-08-20 19:52:25'),
(22, 'Muhammad Fadli Mewakili Sumatera Barat di Jambore GTK Hebat 2024', 'Inovasi Tenaga Administrasi Sekolah yang Membanggakan \r\n\r\nPada puncak perayaan Hari Guru Nasional (HGN) 2024, Muhammad Fadli (Instagram), seorang Tenaga Administrasi Sekolah (TAS) dari SMKN 4 Payakumbuh, mewakili Provinsi Sumatera Barat pada kategori Tenaga Administrasi Sekolah (TAS) di ajang Jambore GTK Hebat 2024 yang diselenggarakan di Jakarta. Keberhasilannya ini bukan hanya mengharumkan nama sekolahnya, namun juga mewakili Sumatera Barat di tingkat nasional. Perjalanan menuju kemenangan tersebut penuh dengan tantangan yang, dan melibatkan seleksi berjenjang yang ketat di tingkat kota hingga provinsi. \r\n\r\nAwal Perjalanan: Seleksi Tingkat Kota \r\n\r\nPerjalanan Muhammad Fadli dimulai dengan langkah pertama yang penuh tantangan di tingkat Kota Payakumbuh. Dengan tekad yang kuat, ia mengajukan proposal inovatifnya, “Pengadministrasian Absensi dan Jurnal Pembelajaran Digital Berbasis QR Code Terintegrasi Dapodik dan WhatsApp Orang Tua (Link dokumen) Klik Saja.”  \r\n\r\nTantangan di Tingkat Provinsi: Mempertajam Inovasi \r\n\r\nSetelah berhasil lolos dari seleksi kota, Muhammad Fadli melangkah ke tahap berikutnya, yaitu seleksi tingkat Provinsi Sumatera Barat. Di sini, tantangannya semakin besar. Tidak hanya harus meyakinkan juri, tetapi juga harus bersaing dengan perwakilan dari berbagai daerah dengan inovasi yang tak kalah kreatif. Pada tahap ini, Muhammad Fadli harus mempertajam presentasinya, menggali lebih dalam potensi ide yang ia bawa, dan menyesuaikan dengan kebutuhan dunia pendidikan yang terus berkembang. Tidak mudah untuk menarik perhatian dewan juri yang terdiri dari para profesional dan praktisi pendidikan. Kompetisi di tingkat Provinsi begitu ketat, dengan berbagai ide cemerlang yang bersaing. Muhammad Fadli harus melewati berbagai seleksi ketat, mempresentasikan ide dan solusi praktis yang dapat mempermudah administrasi sekolah. \r\n\r\nDukungan Luar biasa dari SMKN 4 Payakumbuh \r\n\r\nSelama perjalanan seleksi ini, Muhammad Fadli tidak pernah berjalan sendirian. Dukungan penuh dari seluruh unsur di SMKN 4 Payakumbuh, mulai dari Kepala Sekolah hingga rekan-rekan guru, menjadi sumber semangat yang tak terhingga. Kepala Sekolah SMKN 4 Payakumbuh, Wisnarti, S.Si., M.Pd., memberikan dorongan motivasi dan memastikan bahwa Muhammad Fadli mendapatkan segala fasilitas yang dibutuhkan untuk mengembangkan inovasi ini. \r\n\r\nTak hanya itu, para guru di SMKN 4 Payakumbuh juga berperan aktif dalam memberikan ide dan masukan berharga yang memperkaya proposal Muhammad Fadli. Mereka bersama-sama memantau perkembangan ide dan memberikan dukungan moral yang sangat berarti bagi Muhammad Fadli, sehingga ia semakin percaya diri untuk melangkah lebih jauh. \r\n\r\nSetelah melewati berbagai seleksi yang ketat di tingkat Provinsi, akhirnya Muhammad Fadli terpilih menjadi perwakilan Sumatera Barat di ajang Jambore GTK Hebat 2024 di Jakarta. Perjuangannya menuju Jakarta tidak hanya menyisakan cerita tentang seleksi yang menguras energi, tetapi juga tentang keberanian, kerja keras, dan komitmennya untuk memberikan dampak positif bagi dunia pendidikan. Pengumuman hasil seleksi tingkat nasional di Jakarta pun berlangsung dramatis.\r\n\r\nMembanggakan Sumatera Barat dan SMKN 4 Payakumbuh \r\n\r\nPencapaian dari Muhammad Fadli di Jakarta membawa kebanggaan luar biasa bagi Sumatera Barat dan SMKN 4 Payakumbuh. Tidak hanya sebagai prestasi pribadi, tetapi juga sebagai bukti nyata bahwa inovasi dan kreativitas dari tenaga administrasi sekolah dapat memberikan kontribusi besar dalam meningkatkan kualitas pendidikan di Indonesia. Prestasi ini menginspirasi banyak pihak untuk tidak pernah berhenti berinovasi, berkontribusi, dan terus belajar demi kemajuan dunia pendidikan. \r\n\r\nKeberhasilan yang Menginspirasi \r\n\r\nMelalui seleksi berjenjang yang ketat dan penuh tantangan, Muhammad Fadli telah menunjukkan bahwa dengan tekad, inovasi, dan semangat pantang menyerah, siapa pun dapat mewujudkan impian mereka, tak terkecuali para tenaga administrasi sekolah. Kemenangan ini bukan hanya untuknya, tetapi untuk semua tenaga administrasi yang berjuang memberikan yang terbaik untuk pendidikan Indonesia. \r\n\r\nSelamat kepada Muhammad Fadli atas prestasi luar biasa ini. Semoga inovasi yang telah dibuatnya dapat terus memberikan dampak positif bagi sekolah-sekolah di Indonesia, serta menginspirasi lebih banyak tenaga administrasi untuk berinovasi dan memberikan yang terbaik bagi pendidikan kita!', 'berita/1755489902_thumbnailjambore-310x165.jpeg', '', 'pengumuman', '2025-08-17 21:05:02', '2025-08-17 21:05:02'),
(23, 'Internasional SMK Expo 2024 Sukses Digelar di Payakumbuh: Ajang Kreativitas dan Inovasi Siswa SMK', 'Payakumbuh, 11 Agustus 2024 – Internasional SMK Expo 2024, yang berlangsung dari tanggal 7 hingga 11 Agustus di Kota Payakumbuh, Sumatera Barat, telah berhasil menjadi ajang bergengsi bagi Sekolah Menengah Kejuruan (SMK) di seluruh Indonesia. Event ini mengumpulkan para inovator muda dari berbagai SMK yang ada di Sumatera Barat, menampilkan karya-karya unggulan yang mencerminkan kreativitas dan inovasi siswa SMK dalam berbagai bidang kejuruan.\r\n\r\nAcara pembukaan yang megah dan meriah dihadiri oleh sejumlah tokoh penting, termasuk Dirjen Pendidikan Vokasi Kementerian Pendidikan dan Kebudayaan  Bapak Muhammad Yusro, Gubernur Sumatera Barat Bapak Mahyeldi, dan Kepala Dinas Pendidikan Provinsi Sumatera Barat Bapak Barlius. Tidak ketinggalan juga Bapak Supardi selaku  Ketua DPRD Provinsi Sumatera Barat  yang menjadi penggagas utama acara ini  turut hadir untuk memberikan dukungan penuh.\r\n\r\n80 Booth SMK Menampilkan Produk Kreatif\r\n\r\nEvent ini diisi oleh 80 booth SMK dari seluruh Sumatera Barat, yang menampilkan produk-produk kreatif hasil karya siswa. Setiap produk yang dipamerkan telah melalui proses kurasi ketat oleh tim ahli yang dipimpin oleh Bapak Sepris , memastikan bahwa yang ditampilkan adalah karya terbaik yang siap bersaing di pasar nasional maupun internasional. Booth-booth ini menyajikan beragam inovasi mulai dari teknologi informasi, manufaktur, kuliner, hingga seni dan desain.\r\n\r\nBeberapa produk unggulan yang menarik perhatian pengunjung antara lain adalah teknologi VR, aplikasi berbasis mobile, produk kerajinan tangan yang memadukan kearifan lokal dengan sentuhan modern, serta berbagai produk kreatif lainnya yang menunjukkan potensi besar siswa SMK dalam menciptakan inovasi yang aplikatif.\r\n\r\nSMKN 4 Payakumbuh Tampil Sebagai SMK Pusat Keunggulan\r\n\r\nSalah satu peserta yang mendapatkan sorotan khusus adalah SMKN 4 Payakumbuh sebagai SMK Pusat Keunggulan.  Pada Expo kali ini SMKN 4 Payakumbuh memamerkan 4 Produk Inovatif antara lain :\r\n\r\nProduk Berbasis Virtual Reality ( VR) – Fashion Minangkabau Virtual Reality\r\nBucket SMK – Platform Marketplace Berbasis Web\r\nSurvID – Platform Berbasis Web Untuk Layanan Survey Online\r\nNetwork Carrier – Platform Berbasis web untuk Layanan Karis Lulusan SMK\r\nPlatform Network Carrier adalah sebuah Platform berbasis web yang bertujuan untuk menghubungkan lulusan SMK dengan Dunia Industri dan Pencari Kerja.  Bucket SMK (Marketplace) adalah sebuah platform e-commerce yang memungkinkan siswa untuk menjual produk-produk hasil karya mereka secara online, memberikan mereka pengalaman berharga dalam dunia bisnis digital.\r\n\r\nKedua produk ini tidak hanya mencerminkan keunggulan teknologi dan keterampilan siswa SMKN 4 Payakumbuh, tetapi juga menunjukkan kemampuan mereka dalam menjawab kebutuhan industri dan masyarakat dengan solusi yang relevan dan inovatif.\r\n\r\nTestimoni dan Apresiasi\r\n\r\nDalam sambutannya, Dirjen Pendidikan Vokasi, Muhammad Yusro, mengapresiasi kualitas produk-produk yang dipamerkan. “Saya sangat bangga melihat bagaimana siswa-siswa SMK di seluruh Indonesia mampu menghasilkan karya yang tidak hanya inovatif, tetapi juga memiliki nilai ekonomi tinggi. Ini adalah bukti bahwa pendidikan vokasi kita berada di jalur yang benar,” ungkapnya.\r\n\r\nGubernur Sumatera Barat, Mahyeldi, juga menyampaikan apresiasinya terhadap kontribusi SMK dalam memajukan perekonomian daerah. “Payakumbuh bangga menjadi tuan rumah event ini. Kita melihat sendiri bagaimana SMK di Sumatera Barat, khususnya Payakumbuh, mampu menjadi pionir dalam menciptakan produk yang inovatif dan berdaya saing. Ini sejalan dengan visi kita untuk menjadikan Sumatera Barat sebagai pusat pendidikan vokasi yang unggul,” tuturnya.\r\n\r\nKetua DPRD Provinsi Sumatera Barat, Bapak Supardi, yang menjadi inisiator acara ini, juga menyampaikan harapannya agar event seperti ini terus digelar di masa mendatang. “Internasional SMK Expo 2024 bukan hanya ajang pameran, tetapi juga tempat berbagi ilmu dan pengalaman bagi para siswa dan pendidik. Saya berharap event ini bisa menjadi agenda tahunan yang terus berkembang dan semakin besar di masa depan,” ujarnya.\r\n\r\nWIsnarti, S.Si, M.Pd selaku Kepala SMKN 4 Payakumbuh terus membangun iklim positif dan sehat di lingkungan sekolah untuk dapat berkembang dan berinovasi dalam bidang Teknologi Informasi. International Expo ini adalah salah satu ajang untuk memamerkan inovasi – inovasi karya anak bangsa khususnya di Jenjang SMK. Semoga Event ini terus dilaksanakan setiap tahun dengan kualitas yang lebih baik.\r\n\r\nPenutupan dan Harapan\r\n\r\nEvent Internasional SMK Expo 2024 ditutup dengan penyerahan penghargaan kepada booth-booth terbaik yang dinilai berdasarkan inovasi, kreativitas, dan potensi pasar dari produk yang ditampilkan. Harapan besar dari acara ini adalah agar para siswa SMK semakin termotivasi untuk terus berkarya dan berinovasi, serta membawa nama Indonesia ke kancah internasional melalui produk-produk unggulan mereka. Dengan suksesnya acara ini, Payakumbuh semakin memperkuat posisinya sebagai pusat pendidikan vokasi yang mampu mencetak generasi muda yang siap bersaing di era industri 4.0.', 'berita/1755489984_IMG_4264-310x165.jpg', '', 'pengumuman', '2025-08-17 21:06:24', '2025-08-17 21:06:24'),
(24, 'Serah Terima Jabatan Kepala Sekolah di SMKN 4 Payakumbuh: Era Baru dalam Memperingati 8 Tahun Perjuangan dan Serah Terima Tongkat Estafet Kepemimpinan dalam Memperkuat Tradisi dan Meningkatkan Kualitas Pendidikan', 'Pada Tanggal 19 April 2024 diselenggarakan Serah Terima Jabatan Kepala Sekolah di SMKN 4 Payakumbuh dari Bapak Drs. Aizur Hedi, MM kepada Ibu Wisnarti, S.Si, M.Pd. Kegiatan ini dihadiri oleh Kacabdin Dinas Pendidikan Provinsi Sumatera Barat Wilayah IV, Bapak Ketua Komite Drs.  Hasan Basri, SY, Bapak Kordinator Pengawas SMA/SMK Drs. Authaf Muzarli, MT beserta segenap  Bapak/Ibu Kepala SMK ( MKKS) se Kota Payakumbuht.\r\n\r\nSertijab ini idak hanya sebagai tonggak perubahan kepemimpinan, namun juga merupakan momen refleksi atas perjalanan 8 tahun berdirinya sekolah ini. Bapak Drs. Aizur Hedi, MM selaku Kepala Sekolah yang lama telah berperan penting dalam membangun sekolah ini dari titk nol sampai dengan saat ini.\r\n\r\nSMKN 4 Payakumbuh didirikan pada tahun 2015 dengan visi dan misi untuk memberikan pendidikan berkualitas kepada generasi muda di Payakumbuh dan sekitarnya. Selama 8 tahun berdiri, sekolah ini telah menunjukkan perkembangan yang signifikan dalam bidang akademik maupun non-akademik.\r\n\r\nBapak Drs. Aizur Hedi, MM sebagai Kepala Sekolah yang lama  telah memainkan peran krusial dalam membangun SMKN 4 Payakumbuh dari awal. Di bawah kepemimpinannya, sehingga sekolah ini berhasil:\r\n\r\nMembangun Fondasi Akademik: Menetapkan standar pendidikan yang tinggi dan melaksanakan berbagai program unggulan untuk meningkatkan prestasi akademik siswa.\r\nPembangunan Sarana dan Prasarana: Mengalokasikan dana untuk memperbaiki dan memperluas fasilitas sekolah demi mendukung proses belajar mengajar.\r\nPengembangan Kurikulum: Mengadaptasi kurikulum yang relevan dengan kebutuhan industri dan teknologi saat ini, serta mengembangkan program keahlian sesuai dengan potensi daerah.\r\nDalam acara serah terima jabatan yang dihadiri para tamu undangan juga diikut oleh seluruh jajaran majelis guru dan Tenaga Administrasi Sekolah SMKN 4 Payakumbuh. Dalam acara ini Bapak Drs. Aizur Hedi, MM secara simbolis menyerahkan tongkat estafet kepemimpinan kepada Kepala Sekolah yang baru, Ibu Wisnarti, S.Si, M.Pd\r\n\r\nDalam pidatonya Bapak Drs. Aizur Hedi, MM menyampaikan harapannya agar kepemimpinan berikutnya dapat melanjutkan dan meningkatkan kualitas pendidikan di SMKN 4 Payakumbuh. Ia juga berharap agar dapat terus bekerja sama dengan seluruh komponen sekolah untuk mencapai visi misi sekolah yang lebih baik.\r\n\r\n“Setiap orang ada masanya, dan setiap masa ada orangnya. Kami di SMKN 4 Payakumbuh mengucapkan terima kasih yang mendalam kepada Bapak Drs. Aizur Hedi, MM atas segala dedikasi dan pengabdiannya dalam membangun sekolah ini. Dan Selamat Bergabung Kepalda Ibu Wisnarti, S.Si, M.Pd “', 'berita/1755524165_WhatsApp-Image-2024-04-19-at-10.26.08-300x200.jpeg', '[\"berita\\/1755524165_WhatsApp-Image-2024-04-19-at-10.24.05-300x200.jpeg\",\"berita\\/1755524165_WhatsApp-Image-2024-04-19-at-10.25.47-300x200.jpeg\",\"berita\\/1755524165_WhatsApp-Image-2024-04-19-at-10.25.54-300x200.jpeg\",\"berita\\/1755524165_WhatsApp-Image-2024-04-19-at-10.25.59-683x1024.jpeg\",\"berita\\/1755524165_WhatsApp-Image-2024-04-19-at-10.26.08-300x200.jpeg\",\"berita\\/1755524165_WhatsApp-Image-2024-04-19-at-10.26.20-768x512.jpeg\",\"berita\\/1755524165_WhatsApp-Image-2024-04-19-at-10.26.21-768x512.jpeg\",\"berita\\/1755524165_WhatsApp-Image-2024-04-19-at-10.27.50-683x1024.jpeg\"]', 'pengumuman', '2025-08-17 21:06:58', '2025-08-18 06:37:24'),
(25, 'Penandatanganan dan Cap Jari Penyelesaian Ijazah SMKN 4 Payakumbuh', 'Sehubungan dengan dilaksanakannya pembaharuan ruangan di SMK Negeri 4 Payakumbuh maka bagi siswa-siswi yang belum mengambil ijazah dan dokumen lainnya agar datang pada :\r\n\r\n            Hari                             : Senin – Jum’at\r\n\r\n            Tanggal                       : 10 Januari 2023 s/d 10 Februari 2023\r\n\r\n            Waktu                         : 08.00  WIB s/d  12.00 WIB\r\n\r\nJenis Dokumen           : 1. Ijazah\r\n\r\n                                      2. SKHU \r\n\r\n                                      3. Sertifikat\r\n\r\n            Bertemu dengan          : Novitha Sari,S.Kom (Bag. Kesiswaan)\r\n\r\n            Keterangan                  : Apabila sampai dengan batas waktu tersebut tidak diambil,\r\n\r\n                                                  Sekolah tidak bertanggung jawab atas kerusakan / kehilangan Dokumen.\r\n\r\nDemikian surat pemberitahuan pengambilan ijazah ini kami sampaikan, atas perhatian dan kehadirannya, kami ucapkan terima kasih.', 'berita/1755490125_WhatsApp-Image-2023-01-09-at-14.32.19-1122x1536 (1).jpeg', '', 'pengumuman', '2025-08-17 21:08:45', '2025-08-17 21:08:45'),
(26, 'SMKN 4 Payakumbuh Kembali Mewakili Sumatera Barat di LKS Nasional 2025', '<div>Payakumbuh, Juni 2025 — Komitmen kuat SMKN 4 Payakumbuh dalam mencetak generasi muda unggul di bidang teknologi kembali membuahkan hasil. Tahun ini, sekolah vokasi unggulan tersebut kembali dipercaya mewakili Provinsi Sumatera Barat dalam ajang paling prestisius bagi siswa SMK, yaitu Lomba Kompetensi Siswa (LKS) Nasional 2025, yang akan digelar di Jakarta.<br><br>Perwakilan dari SMKN 4 Payakumbuh adalah Muhammad Zafirul Akbar, siswa kelas XI TKJ 1, yang akan berlaga di Cabang Cloud Computing, didampingi oleh pembimbing Wince Aprianita Opisa, S.Pd. Prestasi ini melanjutkan tradisi juara berturut-turut sejak tahun 2022, yang menjadi bukti nyata konsistensi dan kualitas pendidikan vokasi di SMKN 4 Payakumbuh.<br><br><br>Proses Seleksi yang Ketat dan Bertahap<br><br>Perjalanan menuju LKS Nasional bukanlah hal yang instan. Seleksi diawali dari tingkat sekolah, di mana siswa-siswa terbaik disaring melalui ujian kompetensi dan simulasi proyek riil. Dari sana, mereka melanjutkan ke tingkat Kota Payakumbuh, bersaing dengan siswa dari berbagai SMK lain. Hanya mereka yang menunjukkan kemampuan teknis, daya analisis, dan kecepatan berpikir terbaik yang akhirnya melaju ke tingkat provinsi.<br><br>LKS sendiri merupakan ajang resmi dan tertinggi dalam dunia SMK, di bawah naungan Kementerian Pendidikan, Kebudayaan yang menjadi barometer kompetensi siswa vokasi di bidang masing-masing. Di sinilah siswa SMK diuji kemampuannya secara nasional, menghadapi tantangan dan standar industri nyata.<br><br><br>Prestasi Gemilang di Tingkat Provinsi Sumatera Barat 2025<br><br>Di ajang LKS Provinsi Sumatera Barat, SMKN 4 Payakumbuh menurunkan perwakilan terbaiknya di tiga cabang lomba unggulan, dan berhasil memborong prestasi membanggakan:<br><br>Juara I Cabang Cloud Computing<br>Muhammad Zafirul Akbar<br>Pembimbing: Wince Aprianita Opisa, S.Pd<br>Juara III Cabang IT Network &amp; System Administration (ITNSA)<br>Muhammad Fajar<br>Pembimbing: Wahyudi, S.Pd<br>Juara III Cabang Cyber Security (Tim)<br>Ramses Corda &amp; Muhammad Region<br>Pembimbing: Nazwita, M.Kom<br>Prestasi ini menandakan bahwa seluruh peserta dari SMKN 4 Payakumbuh mampu bersaing dan masuk dalam jajaran terbaik se-Sumatera Barat, membawa nama baik sekolah dan daerah ke tingkat yang lebih tinggi.<br><br><br>Dukungan Penuh Sekolah dan Sinergi dengan Dunia Industri<br><br>Kepala SMKN 4 Payakumbuh, Ibu Wisnarti, S.Si, M.Pd, menyampaikan kebanggaannya atas perjuangan dan semangat luar biasa para siswa dan guru pembimbing. Beliau menegaskan bahwa prestasi ini adalah bagian dari visi besar sekolah untuk menjadi pusat unggulan vokasi bidang Teknologi Informasi di Sumatera Barat.<br><br>Sebagai bentuk keseriusan, SMKN 4 Payakumbuh telah menjalin kemitraan dengan berbagai industri besar di Indonesia, serta bekerjasama dengan vendor internasional kelas dunia, di antaranya:<br><br>🌐 Cisco Networking Academy<br>☁️ AWS Academy<br>🛡️ Red Hat Academy<br>🌍 Mikrotik Academy<br>Saat ini, SMKN 4 Payakumbuh juga sedang dalam proses menjadi Kandidat Sekolah Rujukan Google, yang akan memperkuat posisinya sebagai sekolah yang siap menyongsong masa depan pembelajaran digital berbasis global.<br><br><br>SMKN 4 Payakumbuh: Pilihan Terbaik Bagi Calon Siswa yang Ingin Unggul di Dunia IT<br><br>Prestasi ini menjadi daya tarik kuat bagi calon peserta didik yang bercita-cita menekuni karier di bidang teknologi informasi dan komunikasi. Dengan guru-guru profesional, fasilitas berstandar industri, dan atmosfer pembelajaran berbasis proyek, SMKN 4 Payakumbuh adalah pilihan utama bagi generasi muda yang ingin siap kerja dan siap bersaing secara global.<br><br>“SMKN 4 Payakumbuh — Siap Menjadi yang Terdepan, Unggul, dan Mendunia!”<br><br>SMKN 4 Payakumbuh tidak hanya mencetak lulusan teknisi, tetapi juga melahirkan pemimpin digital masa depan yang adaptif, inovatif, dan berjiwa kompetitif.<br><br>🟢 Artikel ini tersedia untuk versi cetak, website, dan adaptasi sosial media. Hubungi tim redaksi SMKN 4 Payakumbuh untuk versi desain dan visualisasi konten.&nbsp;</div>', 'berita/1756351626_Gemini_Generated_Image_glfx8kglfx8kglfx.png', '[\"berita\\/1755516953_WhatsApp-Image-2025-06-15-at-10.41.19_18555699-768x346 (1).jpg\",\"berita\\/1756351514_galery-sekolah3.png\",\"berita\\/1756351514_galery-sekolah4.png\",\"berita\\/1756351626_Gemini_Generated_Image_glfx8kglfx8kglfx.png\"]', 'berita', '2025-08-17 21:10:32', '2025-08-27 20:27:06'),
(38, 'SMKN 4 Payakumbuh Gelar Upacara Bendera HUT RI ke-80 dengan Khidmat', 'Payakumbuh, 17 Agustus 2025 – SMKN 4 Payakumbuh melaksanakan upacara bendera dalam rangka memperingati Hari Ulang Tahun (HUT) ke-80 Republik Indonesia. Upacara yang digelar di lapangan sekolah tersebut berlangsung khidmat dan penuh semangat kebangsaan.\r\n\r\nKepala SMKN 4 Payakumbuh bertindak sebagai pembina upacara, sementara petugas upacara adalah siswa-siswi dari berbagai jurusan. Pengibaran bendera merah putih dilakukan oleh Pasukan Pengibar Bendera (Paskibra) sekolah yang sebelumnya telah menjalani latihan intensif.\r\n\r\nDalam amanatnya, Kepala Sekolah menyampaikan bahwa peringatan HUT RI ke-80 menjadi momentum penting untuk menanamkan rasa cinta tanah air serta meningkatkan semangat belajar dan berprestasi. “Sebagai generasi penerus, kita harus mampu melanjutkan perjuangan para pahlawan dengan cara berkontribusi melalui pendidikan, keterampilan, dan sikap disiplin,” ujarnya.\r\n\r\nSeluruh majelis guru, tenaga kependidikan, serta ratusan siswa turut hadir dan mengikuti jalannya upacara dengan tertib. Nuansa nasionalisme semakin terasa dengan lantunan lagu-lagu perjuangan yang dinyanyikan oleh tim paduan suara sekolah.\r\n\r\nSetelah upacara, kegiatan dilanjutkan dengan berbagai lomba tradisional seperti tarik tambang, balap karung, dan panjat pinang. Kegiatan ini menambah semarak perayaan sekaligus mempererat kebersamaan antarwarga sekolah.\r\n\r\nDengan terlaksananya upacara bendera ini, SMKN 4 Payakumbuh berharap dapat terus menumbuhkan jiwa patriotisme, kedisiplinan, dan persatuan di kalangan siswa, sejalan dengan semangat kemerdekaan Republik Indonesia.', 'berita/1755747541_1000324175.jpg', '[\"berita\\/1755747541_1000324182.jpg\",\"berita\\/1755747541_1000324181.jpg\",\"berita\\/1755747541_1000324180.jpg\",\"berita\\/1755747541_1000324179.jpg\",\"berita\\/1755747541_1000324177.jpg\",\"berita\\/1755747541_1000324178.jpg\",\"berita\\/1755747541_1000324176.jpg\",\"berita\\/1755747541_1000324174.jpg\",\"berita\\/1755747541_1000324175.jpg\"]', 'utama', '2025-08-20 19:54:41', '2025-08-20 21:45:24'),
(39, 'SMKN 4 Payakumbuh Gelar LDK MPK dan OSIS di Kecamatan Harau Selama 3 Hari', 'Harau, 31 Mei 2025 – SMKN 4 Payakumbuh sukses melaksanakan kegiatan Latihan Dasar Kepemimpinan (LDK) bagi pengurus Majelis Perwakilan Kelas (MPK) dan Organisasi Siswa Intra Sekolah (OSIS) pada 29, 30, dan 31 Mei 2025 di Kecamatan Harau. Kegiatan yang berlangsung selama 3 hari 2 malam ini diikuti dengan penuh semangat dan antusiasme oleh para peserta.\r\n\r\nLDK dibuka secara resmi oleh Kepala SMKN 4 Payakumbuh yang dalam sambutannya menekankan pentingnya membentuk jiwa kepemimpinan, kedisiplinan, serta tanggung jawab sejak dini. “LDK ini menjadi wadah bagi siswa untuk belajar memimpin, bekerja sama, dan menumbuhkan rasa tanggung jawab, baik dalam organisasi maupun kehidupan sehari-hari,” ujarnya.\r\n\r\nSelama kegiatan, peserta mendapat berbagai materi seperti dasar kepemimpinan, manajemen organisasi, komunikasi efektif, serta wawasan kebangsaan. Selain itu, terdapat sesi outbound, simulasi kepemimpinan, dan malam keakraban yang semakin mempererat hubungan antaranggota MPK dan OSIS.\r\n\r\nBanyak peserta mengaku mendapatkan pengalaman berharga. “Saya jadi lebih percaya diri untuk memimpin dan bekerja sama dengan teman-teman. Tiga hari ini sangat berkesan,” ungkap salah seorang peserta.\r\n\r\nDengan terlaksananya LDK ini, diharapkan MPK dan OSIS SMKN 4 Payakumbuh mampu melahirkan pengurus yang disiplin, berkarakter, dan siap membawa organisasi siswa ke arah yang lebih baik.', 'berita/1755748535_1000285854.jpg', '[\"berita\\/1755748535_1000285721.jpg\",\"berita\\/1755748535_1000285702.jpg\",\"berita\\/1755748535_1000285741.jpg\",\"berita\\/1755748535_1000285766.jpg\",\"berita\\/1755748535_1000285777.jpg\",\"berita\\/1755748535_1000285852.jpg\",\"berita\\/1755748535_1000285854.jpg\",\"berita\\/1755748535_1000285890.jpg\",\"berita\\/1755748535_1000286244.jpg\"]', 'utama', '2025-08-20 20:55:35', '2025-08-20 21:45:11'),
(42, 'Test', '<div><strong>Lorem Ipsum</strong> is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.<br><br></div><div>Why do we use it?<br><br></div><div>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for \'lorem ipsum\' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).<br><br></div><div><br></div><div>Where does it come from?<br><br></div><div>Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of \"de Finibus Bonorum et Malorum\" (The Extremes of Good and Evil) by Cicero, written in 45 BC. This book is a treatise on the theory of ethics, very popular during the Renaissance. The first line of Lorem Ipsum, \"Lorem ipsum dolor sit amet..\", comes from a line in section 1.10.32.<br><br></div><div>The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from \"de Finibus Bonorum et Malorum\" by Cicero are also reproduced in their exact original form, accompanied by English versions from the 1914 translation by H. Rackham.&nbsp;<br><br></div>', 'berita/1757646366_prabowo-waskitasakti.gif', '[\"berita\\/1757646366_bruh-meme.gif\",\"berita\\/1757646366_giphy.gif\",\"berita\\/1757646366_icegif-5810.gif\",\"berita\\/1757646366_prabowo-presiden.gif\",\"berita\\/1757646366_prabowo-waskitasakti.gif\"]', 'berita', '2025-09-11 20:06:06', '2025-09-11 20:08:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `last_activities`
--

CREATE TABLE `last_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `keterangan` text NOT NULL,
  `admins` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `last_activities`
--

INSERT INTO `last_activities` (`id`, `title`, `keterangan`, `admins`, `icon`, `category`, `created_at`, `updated_at`) VALUES
(1, 'Arction: Pameran Solusi Elektroteknik Mahasiswa ITB Hadirkan Inovasi untuk Masyarakat', 'Payakumbuh, 22 May 2025—  SMKN 4 Payakumbuh kembali menegaskan komitmennya dalam transformasi digital dunia pendidikan dengan menerima kunjungan istimewa dari Bank Indonesia Perwakilan Sumatera Barat dan Balai TIK Dinas Pendidikan Provinsi Sumatera Barat. Kunjungan ini merupakan bagian dari agenda visitasi dan evaluasi kesiapan SMKN 4 Payakumbuh sebagai Kandidat Sekolah Rujukan Google (KSRG).\r\n\r\nDalam kunjungan tersebut, hadir Bapak Dandi Indarto, Wakil Kepala Bank Indonesia Perwakilan Sumatera Barat, yang turut didampingi oleh Bapak Afrizon, Kepala Bank Nagari Cabang Payakumbuh. Dari pihak pemerintah provinsi, hadir pula Ibu Nina, Kepala UPT Balai TIK Dinas Pendidikan Provinsi Sumatera Barat. Rombongan disambut hangat oleh Kepala SMKN 4 Payakumbuh, Ibu Wisnarti, M.Pd, beserta jajaran pimpinan sekolah.\r\n\r\nKegiatan diawali dengan peninjauan langsung fasilitas digital di SMKN 4 Payakumbuh, termasuk ruang kelas digital, labor komputer, serta berbagai infrastruktur IT pendukung pembelajaran. Para tamu juga berinteraksi langsung dengan guru-guru dan siswa yang telah mengimplementasikan teknologi Google Workspace dalam kegiatan belajar-mengajar sehari-hari.\r\n\r\nDalam sambutannya, Bapak Dandi Indarto mengungkapkan apresiasi mendalam terhadap langkah progresif SMKN 4 Payakumbuh.\r\n\r\n“Transformasi digital yang dilakukan sekolah ini sudah sangat komprehensif. Komitmen guru, kesiapan infrastruktur, dan sumber daya manusia yang terlatih menjadikan SMKN 4 Payakumbuh sangat layak menjadi Sekolah Rujukan Google pertama di wilayah ini. Ini adalah contoh konkret bagaimana dunia pendidikan harus beradaptasi dan terus berinovasi,” ujarnya.\r\n\r\nSenada dengan itu, Ibu Nina dari Balai TIK menyampaikan bahwa SMKN 4 Payakumbuh telah memenuhi tiga pilar utama sebagai Sekolah Rujukan Google:\r\n\r\nKomitmen guru dalam mengimplementasikan digitalisasi pendidikan secara konsisten.\r\nDukungan sumber daya manusia yang kompeten dan responsif terhadap perubahan teknologi.\r\nInfrastruktur IT yang lengkap dan mendukung ekosistem pembelajaran digital secara menyeluruh.\r\n“SMKN 4 Payakumbuh adalah satu-satunya sekolah yang paling siap saat ini. Harapan kami, sekolah ini bisa menjadi pionir dan inspirasi bagi sekolah-sekolah lain di Sumatera Barat,” ujar Ibu Nina.\r\n\r\nKepala Sekolah, Bu Wisnarti, M.Pd, menyampaikan rasa terima kasih atas dukungan dari berbagai pihak yang telah turut mendorong kemajuan sekolah,\r\n\r\n“Kami tidak bisa berjalan sendiri. Kolaborasi dengan dunia industri, perbankan, dan instansi pemerintah menjadi kunci utama agar kami bisa mewujudkan ekosistem digital yang berkelanjutan di sekolah.”\r\n\r\nKunjungan ini diakhiri dengan sesi diskusi dan penandatanganan berita acara kunjungan, sebagai bagian dari tahapan persiapan SMKN 4 Payakumbuh menuju penetapan resmi sebagai Sekolah Rujukan Google oleh Google for Education Indonesia.\r\n\r\nMenjadi Sekolah Rujukan Google (SRG) memberikan berbagai benefit strategis, baik dari sisi peningkatan kualitas pendidikan, eksistensi sekolah, maupun kolaborasi lintas sektor. Berikut adalah sejumlah manfaat (benefit) utama yang bisa diperoleh oleh sekolah yang ditetapkan sebagai SRG:\r\n\r\n1. Akses Prioritas terhadap Program Google for Education\r\n\r\nSekolah mendapatkan akses langsung ke berbagai program pelatihan, tools, dan sumber daya digital dari Google, termasuk dukungan implementasi Google Workspace for Education dan pelatihan guru secara berkala.\r\n\r\n2. Penguatan Kompetensi Digital Guru dan Siswa\r\n\r\nDengan menjadi SRG, guru-guru akan lebih terampil dalam menerapkan pembelajaran berbasis teknologi, menggunakan tools seperti Google Classroom, Docs, Sheets, Jamboard, dan lainnya secara maksimal.\r\n\r\n3. Branding dan Pengakuan Nasional/Internasional\r\n\r\nSekolah yang berstatus SRG akan lebih dikenal secara luas, baik di level regional, nasional bahkan internasional. Hal ini meningkatkan branding sekolah dan menjadi daya tarik untuk calon peserta didik baru maupun mitra industri.\r\n\r\n4. Prioritas dalam Kolaborasi dan Kemitraan\r\n\r\nSekolah SRG sering menjadi pilihan utama dalam berbagai kerja sama, baik dengan institusi pendidikan tinggi, dunia industri, maupun lembaga pemerintah dan swasta, karena telah terbukti memiliki komitmen dan kesiapan digitalisasi.\r\n\r\n5. Akses ke Fasilitator dan Komunitas Edukator Google (GEG)\r\n\r\nSekolah dapat membangun jejaring dengan komunitas pendidik dan sekolah lain yang juga SRG melalui Google Educator Groups. Ini membuka peluang berbagi praktik baik, inovasi pembelajaran, dan kolaborasi proyek.\r\n\r\n6. Insentif dalam Pengembangan Infrastruktur IT Sekolah\r\n\r\nSRG berpeluang mendapat dukungan atau insentif dari mitra eksternal, termasuk perusahaan teknologi, lembaga donor, atau pemerintah, karena dinilai siap menjadi model transformasi digital di daerah.\r\n\r\n7. Mendorong Budaya Inovasi di Lingkungan Sekolah\r\n\r\nStatus SRG menjadi pemicu budaya inovatif, kolaboratif, dan kreatif di kalangan guru dan siswa. Sekolah akan lebih terbuka pada perubahan dan pembaruan kurikulum berbasis teknologi.', 'Aditya Yondra Putra', 'fa-solid fa-newspaper', 'news', '2025-08-20 18:01:11', '2025-08-20 18:01:11'),
(2, 'Arction: Pameran Solusi Elektroteknik Mahasiswa ITB Hadirkan Inovasi untuk Masyarakat', 'Payakumbuh, 22 May 2025—  SMKN 4 Payakumbuh kembali menegaskan komitmennya dalam transformasi digital dunia pendidikan dengan menerima kunjungan istimewa dari Bank Indonesia Perwakilan Sumatera Barat dan Balai TIK Dinas Pendidikan Provinsi Sumatera Barat. Kunjungan ini merupakan bagian dari agenda visitasi dan evaluasi kesiapan SMKN 4 Payakumbuh sebagai Kandidat Sekolah Rujukan Google (KSRG).\r\n\r\nDalam kunjungan tersebut, hadir Bapak Dandi Indarto, Wakil Kepala Bank Indonesia Perwakilan Sumatera Barat, yang turut didampingi oleh Bapak Afrizon, Kepala Bank Nagari Cabang Payakumbuh. Dari pihak pemerintah provinsi, hadir pula Ibu Nina, Kepala UPT Balai TIK Dinas Pendidikan Provinsi Sumatera Barat. Rombongan disambut hangat oleh Kepala SMKN 4 Payakumbuh, Ibu Wisnarti, M.Pd, beserta jajaran pimpinan sekolah.\r\n\r\nKegiatan diawali dengan peninjauan langsung fasilitas digital di SMKN 4 Payakumbuh, termasuk ruang kelas digital, labor komputer, serta berbagai infrastruktur IT pendukung pembelajaran. Para tamu juga berinteraksi langsung dengan guru-guru dan siswa yang telah mengimplementasikan teknologi Google Workspace dalam kegiatan belajar-mengajar sehari-hari.\r\n\r\nDalam sambutannya, Bapak Dandi Indarto mengungkapkan apresiasi mendalam terhadap langkah progresif SMKN 4 Payakumbuh.\r\n\r\n“Transformasi digital yang dilakukan sekolah ini sudah sangat komprehensif. Komitmen guru, kesiapan infrastruktur, dan sumber daya manusia yang terlatih menjadikan SMKN 4 Payakumbuh sangat layak menjadi Sekolah Rujukan Google pertama di wilayah ini. Ini adalah contoh konkret bagaimana dunia pendidikan harus beradaptasi dan terus berinovasi,” ujarnya.\r\n\r\nSenada dengan itu, Ibu Nina dari Balai TIK menyampaikan bahwa SMKN 4 Payakumbuh telah memenuhi tiga pilar utama sebagai Sekolah Rujukan Google:\r\n\r\nKomitmen guru dalam mengimplementasikan digitalisasi pendidikan secara konsisten.\r\nDukungan sumber daya manusia yang kompeten dan responsif terhadap perubahan teknologi.\r\nInfrastruktur IT yang lengkap dan mendukung ekosistem pembelajaran digital secara menyeluruh.\r\n“SMKN 4 Payakumbuh adalah satu-satunya sekolah yang paling siap saat ini. Harapan kami, sekolah ini bisa menjadi pionir dan inspirasi bagi sekolah-sekolah lain di Sumatera Barat,” ujar Ibu Nina.\r\n\r\nKepala Sekolah, Bu Wisnarti, M.Pd, menyampaikan rasa terima kasih atas dukungan dari berbagai pihak yang telah turut mendorong kemajuan sekolah,\r\n\r\n“Kami tidak bisa berjalan sendiri. Kolaborasi dengan dunia industri, perbankan, dan instansi pemerintah menjadi kunci utama agar kami bisa mewujudkan ekosistem digital yang berkelanjutan di sekolah.”\r\n\r\nKunjungan ini diakhiri dengan sesi diskusi dan penandatanganan berita acara kunjungan, sebagai bagian dari tahapan persiapan SMKN 4 Payakumbuh menuju penetapan resmi sebagai Sekolah Rujukan Google oleh Google for Education Indonesia.\r\n\r\nMenjadi Sekolah Rujukan Google (SRG) memberikan berbagai benefit strategis, baik dari sisi peningkatan kualitas pendidikan, eksistensi sekolah, maupun kolaborasi lintas sektor. Berikut adalah sejumlah manfaat (benefit) utama yang bisa diperoleh oleh sekolah yang ditetapkan sebagai SRG:\r\n\r\n1. Akses Prioritas terhadap Program Google for Education\r\n\r\nSekolah mendapatkan akses langsung ke berbagai program pelatihan, tools, dan sumber daya digital dari Google, termasuk dukungan implementasi Google Workspace for Education dan pelatihan guru secara berkala.\r\n\r\n2. Penguatan Kompetensi Digital Guru dan Siswa\r\n\r\nDengan menjadi SRG, guru-guru akan lebih terampil dalam menerapkan pembelajaran berbasis teknologi, menggunakan tools seperti Google Classroom, Docs, Sheets, Jamboard, dan lainnya secara maksimal.\r\n\r\n3. Branding dan Pengakuan Nasional/Internasional\r\n\r\nSekolah yang berstatus SRG akan lebih dikenal secara luas, baik di level regional, nasional bahkan internasional. Hal ini meningkatkan branding sekolah dan menjadi daya tarik untuk calon peserta didik baru maupun mitra industri.\r\n\r\n4. Prioritas dalam Kolaborasi dan Kemitraan\r\n\r\nSekolah SRG sering menjadi pilihan utama dalam berbagai kerja sama, baik dengan institusi pendidikan tinggi, dunia industri, maupun lembaga pemerintah dan swasta, karena telah terbukti memiliki komitmen dan kesiapan digitalisasi.\r\n\r\n5. Akses ke Fasilitator dan Komunitas Edukator Google (GEG)\r\n\r\nSekolah dapat membangun jejaring dengan komunitas pendidik dan sekolah lain yang juga SRG melalui Google Educator Groups. Ini membuka peluang berbagi praktik baik, inovasi pembelajaran, dan kolaborasi proyek.\r\n\r\n6. Insentif dalam Pengembangan Infrastruktur IT Sekolah\r\n\r\nSRG berpeluang mendapat dukungan atau insentif dari mitra eksternal, termasuk perusahaan teknologi, lembaga donor, atau pemerintah, karena dinilai siap menjadi model transformasi digital di daerah.\r\n\r\n7. Mendorong Budaya Inovasi di Lingkungan Sekolah\r\n\r\nStatus SRG menjadi pemicu budaya inovatif, kolaboratif, dan kreatif di kalangan guru dan siswa. Sekolah akan lebih terbuka pada perubahan dan pembaruan kurikulum berbasis teknologi.', 'Aditya Yondra Putra', 'fa-solid fa-bullhorn', 'pengumuman', '2025-08-20 18:01:11', '2025-08-20 18:01:11'),
(3, 'Arction: Pameran Solusi Elektroteknik Mahasiswa ITB Hadirkan Inovasi untuk Masyarakat', 'Payakumbuh, 22 May 2025—  SMKN 4 Payakumbuh kembali menegaskan komitmennya dalam transformasi digital dunia pendidikan dengan menerima kunjungan istimewa dari Bank Indonesia Perwakilan Sumatera Barat dan Balai TIK Dinas Pendidikan Provinsi Sumatera Barat. Kunjungan ini merupakan bagian dari agenda visitasi dan evaluasi kesiapan SMKN 4 Payakumbuh sebagai Kandidat Sekolah Rujukan Google (KSRG).\r\n\r\nDalam kunjungan tersebut, hadir Bapak Dandi Indarto, Wakil Kepala Bank Indonesia Perwakilan Sumatera Barat, yang turut didampingi oleh Bapak Afrizon, Kepala Bank Nagari Cabang Payakumbuh. Dari pihak pemerintah provinsi, hadir pula Ibu Nina, Kepala UPT Balai TIK Dinas Pendidikan Provinsi Sumatera Barat. Rombongan disambut hangat oleh Kepala SMKN 4 Payakumbuh, Ibu Wisnarti, M.Pd, beserta jajaran pimpinan sekolah.\r\n\r\nKegiatan diawali dengan peninjauan langsung fasilitas digital di SMKN 4 Payakumbuh, termasuk ruang kelas digital, labor komputer, serta berbagai infrastruktur IT pendukung pembelajaran. Para tamu juga berinteraksi langsung dengan guru-guru dan siswa yang telah mengimplementasikan teknologi Google Workspace dalam kegiatan belajar-mengajar sehari-hari.\r\n\r\nDalam sambutannya, Bapak Dandi Indarto mengungkapkan apresiasi mendalam terhadap langkah progresif SMKN 4 Payakumbuh.\r\n\r\n“Transformasi digital yang dilakukan sekolah ini sudah sangat komprehensif. Komitmen guru, kesiapan infrastruktur, dan sumber daya manusia yang terlatih menjadikan SMKN 4 Payakumbuh sangat layak menjadi Sekolah Rujukan Google pertama di wilayah ini. Ini adalah contoh konkret bagaimana dunia pendidikan harus beradaptasi dan terus berinovasi,” ujarnya.\r\n\r\nSenada dengan itu, Ibu Nina dari Balai TIK menyampaikan bahwa SMKN 4 Payakumbuh telah memenuhi tiga pilar utama sebagai Sekolah Rujukan Google:\r\n\r\nKomitmen guru dalam mengimplementasikan digitalisasi pendidikan secara konsisten.\r\nDukungan sumber daya manusia yang kompeten dan responsif terhadap perubahan teknologi.\r\nInfrastruktur IT yang lengkap dan mendukung ekosistem pembelajaran digital secara menyeluruh.\r\n“SMKN 4 Payakumbuh adalah satu-satunya sekolah yang paling siap saat ini. Harapan kami, sekolah ini bisa menjadi pionir dan inspirasi bagi sekolah-sekolah lain di Sumatera Barat,” ujar Ibu Nina.\r\n\r\nKepala Sekolah, Bu Wisnarti, M.Pd, menyampaikan rasa terima kasih atas dukungan dari berbagai pihak yang telah turut mendorong kemajuan sekolah,\r\n\r\n“Kami tidak bisa berjalan sendiri. Kolaborasi dengan dunia industri, perbankan, dan instansi pemerintah menjadi kunci utama agar kami bisa mewujudkan ekosistem digital yang berkelanjutan di sekolah.”\r\n\r\nKunjungan ini diakhiri dengan sesi diskusi dan penandatanganan berita acara kunjungan, sebagai bagian dari tahapan persiapan SMKN 4 Payakumbuh menuju penetapan resmi sebagai Sekolah Rujukan Google oleh Google for Education Indonesia.\r\n\r\nMenjadi Sekolah Rujukan Google (SRG) memberikan berbagai benefit strategis, baik dari sisi peningkatan kualitas pendidikan, eksistensi sekolah, maupun kolaborasi lintas sektor. Berikut adalah sejumlah manfaat (benefit) utama yang bisa diperoleh oleh sekolah yang ditetapkan sebagai SRG:\r\n\r\n1. Akses Prioritas terhadap Program Google for Education\r\n\r\nSekolah mendapatkan akses langsung ke berbagai program pelatihan, tools, dan sumber daya digital dari Google, termasuk dukungan implementasi Google Workspace for Education dan pelatihan guru secara berkala.\r\n\r\n2. Penguatan Kompetensi Digital Guru dan Siswa\r\n\r\nDengan menjadi SRG, guru-guru akan lebih terampil dalam menerapkan pembelajaran berbasis teknologi, menggunakan tools seperti Google Classroom, Docs, Sheets, Jamboard, dan lainnya secara maksimal.\r\n\r\n3. Branding dan Pengakuan Nasional/Internasional\r\n\r\nSekolah yang berstatus SRG akan lebih dikenal secara luas, baik di level regional, nasional bahkan internasional. Hal ini meningkatkan branding sekolah dan menjadi daya tarik untuk calon peserta didik baru maupun mitra industri.\r\n\r\n4. Prioritas dalam Kolaborasi dan Kemitraan\r\n\r\nSekolah SRG sering menjadi pilihan utama dalam berbagai kerja sama, baik dengan institusi pendidikan tinggi, dunia industri, maupun lembaga pemerintah dan swasta, karena telah terbukti memiliki komitmen dan kesiapan digitalisasi.\r\n\r\n5. Akses ke Fasilitator dan Komunitas Edukator Google (GEG)\r\n\r\nSekolah dapat membangun jejaring dengan komunitas pendidik dan sekolah lain yang juga SRG melalui Google Educator Groups. Ini membuka peluang berbagi praktik baik, inovasi pembelajaran, dan kolaborasi proyek.\r\n\r\n6. Insentif dalam Pengembangan Infrastruktur IT Sekolah\r\n\r\nSRG berpeluang mendapat dukungan atau insentif dari mitra eksternal, termasuk perusahaan teknologi, lembaga donor, atau pemerintah, karena dinilai siap menjadi model transformasi digital di daerah.\r\n\r\n7. Mendorong Budaya Inovasi di Lingkungan Sekolah\r\n\r\nStatus SRG menjadi pemicu budaya inovatif, kolaboratif, dan kreatif di kalangan guru dan siswa. Sekolah akan lebih terbuka pada perubahan dan pembaruan kurikulum berbasis teknologi.', 'Aditya Yondra Putra', 'fa-solid fa-bullhorn', 'pengumuman', '2025-08-20 18:01:11', '2025-08-20 18:01:11'),
(4, 'Satwa liar di cagar alam 4 hilang kendali', 'seekor satwa bernama gajah kehilangan kendali setelah mainannya hilang', 'Jawaa', 'fa-solid fa-newspaper', 'news', '2025-08-20 19:47:51', '2025-08-20 19:47:51'),
(5, 'Upacara peringatan HUT RI ke-80 berjalan dengan hikmat.', 'Upacara peringatan HUT RI ke-80 berjalan dengan hikmat di SMKN 4 Payakumbuh. Semua siswa hadir dan mengikuti upacara dengan tertib', 'Jawaa', 'fa-solid fa-newspaper', 'news', '2025-08-20 19:54:41', '2025-08-20 19:54:41'),
(6, 'SMKN 4 Payakumbuh Gelar LDK MPK dan OSIS di Kecamatan Harau Selama 3 Hari', 'Harau, 31 Mei 2025 – SMKN 4 Payakumbuh sukses melaksanakan kegiatan Latihan Dasar Kepemimpinan (LDK) bagi pengurus Majelis Perwakilan Kelas (MPK) dan Organisasi Siswa Intra Sekolah (OSIS) pada 29, 30, dan 31 Mei 2025 di Kecamatan Harau. Kegiatan yang berlangsung selama 3 hari 2 malam ini diikuti dengan penuh semangat dan antusiasme oleh para peserta.\r\n\r\nLDK dibuka secara resmi oleh Kepala SMKN 4 Payakumbuh yang dalam sambutannya menekankan pentingnya membentuk jiwa kepemimpinan, kedisiplinan, serta tanggung jawab sejak dini. “LDK ini menjadi wadah bagi siswa untuk belajar memimpin, bekerja sama, dan menumbuhkan rasa tanggung jawab, baik dalam organisasi maupun kehidupan sehari-hari,” ujarnya.\r\n\r\nSelama kegiatan, peserta mendapat berbagai materi seperti dasar kepemimpinan, manajemen organisasi, komunikasi efektif, serta wawasan kebangsaan. Selain itu, terdapat sesi outbound, simulasi kepemimpinan, dan malam keakraban yang semakin mempererat hubungan antaranggota MPK dan OSIS.\r\n\r\nBanyak peserta mengaku mendapatkan pengalaman berharga. “Saya jadi lebih percaya diri untuk memimpin dan bekerja sama dengan teman-teman. Tiga hari ini sangat berkesan,” ungkap salah seorang peserta.\r\n\r\nDengan terlaksananya LDK ini, diharapkan MPK dan OSIS SMKN 4 Payakumbuh mampu melahirkan pengurus yang disiplin, berkarakter, dan siap membawa organisasi siswa ke arah yang lebih baik.', 'Jawaa', 'fa-solid fa-newspaper', 'news', '2025-08-20 20:55:35', '2025-08-20 20:55:35'),
(7, 'SMKN 4 Payakumbuh Kembali Mewakili Sumatera Barat di LKS Nasional 2025', '<div>S</div>', 'Aditya Yondra Putra', 'fa-solid fa-newspaper', 'news', '2025-09-04 06:50:41', '2025-09-04 06:50:41'),
(8, 'SMKN 4 Payakumbuh Kembali Mewakili Sumatera Barat di LKS Nasional 2025', '<div>test</div>', 'Aditya Yondra Putra', 'fa-solid fa-newspaper', 'news', '2025-09-05 20:16:34', '2025-09-05 20:16:34'),
(9, 'Test', '<div>Test</div>', 'Aditya Yondra Putra', 'fa-solid fa-newspaper', 'news', '2025-09-11 20:06:06', '2025-09-11 20:06:06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_15_073047_create_program_keahlians_table', 1),
(5, '2025_08_15_073741_create_visi_misis_table', 1),
(6, '2025_08_15_143703_create_beritas_table', 1),
(7, '2025_08_15_143742_create_agendas_table', 1),
(8, '2025_08_15_144023_create_sliders_table', 1),
(9, '2025_08_16_152150_create_beritas_table', 2),
(10, '2025_08_21_005030_create_last_activities_table', 3),
(11, '2025_09_04_004238_create_school_tables', 4);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_keahlians`
--

CREATE TABLE `program_keahlians` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_program` varchar(255) NOT NULL,
  `keterangan_program` text NOT NULL,
  `logo_program` varchar(255) NOT NULL DEFAULT 'No file chosen',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program_keahlians`
--

INSERT INTO `program_keahlians` (`id`, `nama_program`, `keterangan_program`, `logo_program`, `created_at`, `updated_at`) VALUES
(1, 'Teknik Komputer dan Jaringan (TKJ)', '<div>Paket keahlian yang mempelajari tentang cara instalasi PC, instalasi jaringan, memperbaiki PC, mecari dan memperbaiki kerusakan jaringan serta mempelajari program-program PC.<br><br>Di paket keahlian ini, siswa-siswi SMKN 4 Payakumbuh akan mempelajari:<br><br>1.Pendidikan Agama dan Budi Pekerti<br>2.Pendidikan Pancasila dan Kewarganegaraan<br>3.Bahasa Indonesia<br>4.Matematika<br>5.Sejarah Indonesia<br>6.Bahasa Inggris dan Bahasa Asing Lainnya<br>7.Seni Budaya<br>8.Pendidikan Jasmani, Olahraga, dan Kesehatan<br>9.Simulasi dan Komunikasi Digital<br>10.Fisika<br>11.Kimia<br>12.Ekonomi Bisnis<br>13.Sistem Komputer<br>14.Komputer dan Jaringan Dasar<br>15.Pemrograman Dasar<br>16.Dasar Desain Grafis<br>17.Teknologi Jaringan Berbasis Luas (WAN)<br>18.Administrasi Infrastruktur Jaringan<br>19.Administrasi Sistem Jaringan<br>20.Teknologi Layanan Jaringan<br>21.Produk Kreatif dan Kewirausahaan</div>', 'program/1755432352_TKJ-SMK-4-PAYAKUMBUH.jpg', '2025-08-21 07:44:28', '2025-08-26 05:12:07'),
(2, 'Rekayasa Perangkat Lunak (RPL)', '<div>Paket keahlian yang mendalami cara-cara pengembangan perangkat lunak termasuk pembuatan, pemeliharaan, manajemen organisasi&nbsp; dan manajemen kualitas pengembangan perangkat lunak.</div><div><br></div><div>Di paket keahlian ini, siswa-siswi SMKN 4 Payakumbuh akan mempelajari:<br><br></div><div>1.Pendidikan Agama dan Budi Pekerti<br>2.Pendidikan Pancasila dan Kewarganegaraan<br>3.Bahasa Indonesia<br>4.Matematika<br>5.Sejarah Indonesia<br>6.Bahasa Inggris dan Bahasa Asing Lainnya<br>7.Seni Budaya<br>8.Pendidikan Jasmani, Olahraga, dan Kesehatan<br>9.Simulasi dan Komunikasi Digital<br>10.Fisika<br>11.Kimia<br>12.Ekonomi Bisnis<br>13.Sistem Komputer<br>14.Komputer dan Jaringan Dasar<br>15.Pemrograman Dasar<br>16.Dasar Desain Grafis<br>17.Pemodelan Perangkat Lunak<br>18.Basis Data<br>19.Pemrograman Berorientasi Obyek<br>20.Pemrograman Web dan Perangkat Bergerak<br>21.Produk Kreatif dan Kewirausahaan</div>', 'program/1755331531_RPL-SMK-4-PAYAKUMBUH.jpg', '2025-08-21 07:44:28', '2025-09-01 06:20:48'),
(3, 'Desain Komunikasi Visual (DKV)', '<div>Paket Keahlian Desain Komunikasi Visual (DKV)<br><br>Paket keahlian ini mendalami cara-cara mengomunikasikan pesan melalui media visual, meliputi desain grafis, ilustrasi, fotografi, animasi, hingga media interaktif.<br>Di paket keahlian ini, siswa-siswi SMKN 4 Payakumbuh akan mempelajari:<br><br>Muatan Nasional &amp; Umum:<br>1.Pendidikan Agama dan Budi Pekerti<br>2.Pendidikan Pancasila dan Kewarganegaraan<br>3.Bahasa Indonesia<br>4.Matematika<br>5.Sejarah Indonesia<br>6.Bahasa Inggris dan Bahasa Asing Lainnya<br>7.Seni Budaya<br>8.Pendidikan Jasmani, Olahraga, dan Kesehatan<br>9.Simulasi dan Komunikasi Digital<br><br>Muatan Peminatan Kejuruan:<br>1.Dasar Desain Grafis<br>2.Seni Rupa Dasar<br>3.Tipografi<br>4.Fotografi<br>5.Videografi &amp; Editing Video<br>6.Ilustrasi Digital<br>7.Desain Layout &amp; Percetakan<br>8.Animasi 2D dan 3D Dasar<br>9.Multimedia Interaktif<br>10.Komunikasi Visual<br>11.Desain Branding &amp; Identitas Visual<br>12.Desain Iklan dan Media Promosi<br>13.Desain UI/UX (User Interface &amp; Experience)<br>14.Produk Kreatif dan Kewirausahaan</div>', 'program/1755582356_MULTIMEDIA-SMK-4-PAYAKUMBUH.jpg', '2025-08-16 01:10:54', '2025-08-26 05:08:10'),
(5, 'Broadcasting (BC)', '<div>Paket Keahlian Broadcasting<br><br>Paket keahlian ini mendalami proses produksi dan penyiaran audio-visual, meliputi penulisan naskah, teknik kamera, audio, editing, penyutradaraan, jurnalistik, serta penyiaran radio dan televisi.<br>Di paket keahlian ini, siswa-siswi SMKN 4 Payakumbuh akan mempelajari:<br><br>Muatan Nasional &amp; Umum:<br>1.Pendidikan Agama dan Budi Pekerti<br>2.Pendidikan Pancasila dan Kewarganegaraan<br>3.Bahasa Indonesia<br>4.Matematika<br>5.Sejarah Indonesia<br>6.Bahasa Inggris dan Bahasa Asing Lainnya<br>7.Seni Budaya<br>8.Pendidikan Jasmani, Olahraga, dan Kesehatan<br>9.Simulasi dan Komunikasi Digital<br><br>Muatan Peminatan Kejuruan:<br>1.Dasar Desain Grafis &amp; Multimedia<br>2.Dasar Seni Audio-Visual<br>3.Jurnalistik &amp; Penulisan Naskah Siaran<br>4.Teknik Kamera &amp; Tata Cahaya<br>5.Teknik Audio &amp; Tata Suara<br>6.Penyutradaraan Program Televisi<br>7.Teknik Penyiaran Radio &amp; Televisi<br>8.Fotografi &amp; Videografi<br>9.Editing Audio-Visual (Adobe Premiere, After Effects, dll.)<br>10.Animasi &amp; Motion Graphic Dasar<br>11.Manajemen Produksi &amp; Penyiaran<br>12.Public Speaking &amp; Teknik Presentasi<br>13.Desain Iklan &amp; Media Promosi<br>14.Produksi Program Kreatif (Talkshow, Dokumenter, Drama, Iklan)<br>15.Produk Kreatif dan Kewirausahaan</div>', 'program/1755582384_cropped-Logo-SMKN-4-Payakumbuh-PNG.png', '2025-08-16 20:50:20', '2025-08-26 05:08:21');

-- --------------------------------------------------------

--
-- Struktur dari tabel `school_tables`
--

CREATE TABLE `school_tables` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `students` int(11) NOT NULL DEFAULT 0,
  `sejarah` text NOT NULL,
  `language` varchar(255) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `color` varchar(255) NOT NULL,
  `font` varchar(255) NOT NULL DEFAULT 'Poppins',
  `user_register` tinyint(1) NOT NULL DEFAULT 0,
  `default_role` enum('admin','guru','kepala sekolah','wakil kepala sekolah') NOT NULL DEFAULT 'admin',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `school_tables`
--

INSERT INTO `school_tables` (`id`, `school`, `address`, `students`, `sejarah`, `language`, `logo`, `color`, `font`, `user_register`, `default_role`, `created_at`, `updated_at`) VALUES
(1, 'Binary Coding Space', 'Jl. Muchtar Latief, Padang Sikabu, Kec. Lamposi Tigo Nagori, Kota Payakumbuh, Sumatera Barat 26219', 670, '<div>Sekolah ini berdiri pada tahun 1985 atas prakarsa tokoh masyarakat dan pemerintah daerah setempat yang memiliki kepedulian tinggi terhadap pentingnya pendidikan. Pada masa awal, sekolah hanya memiliki tiga ruang kelas sederhana dengan jumlah siswa sekitar 60 orang. Meski sarana dan prasarana masih terbatas, semangat guru dan siswa dalam menjalankan kegiatan belajar mengajar sangat besar, sehingga sekolah terus berkembang dari tahun ke tahun.&nbsp;<br><br></div><div>Memasuki era 1990-an, sekolah mulai mengalami perkembangan signifikan. Dengan bantuan pemerintah dan partisipasi masyarakat, dilakukan pembangunan ruang kelas baru, perpustakaan, serta laboratorium sederhana. Jumlah siswa pun meningkat pesat karena sekolah mulai dikenal sebagai salah satu lembaga pendidikan yang berkualitas di daerah ini. Pada periode ini pula, sekolah berhasil menorehkan berbagai prestasi akademik maupun non-akademik di tingkat kecamatan dan kabupaten.&nbsp;<br><br></div><div>Seiring dengan perkembangan zaman, pada tahun 2005 sekolah melakukan berbagai pembaruan, baik dalam kurikulum maupun fasilitas. Gedung sekolah diperluas, laboratorium sains dan komputer dilengkapi, serta ruang multimedia didirikan untuk menunjang proses pembelajaran yang lebih modern. Para guru juga rutin mengikuti pelatihan dan workshop agar mampu beradaptasi dengan perkembangan teknologi dan metode pembelajaran terbaru.&nbsp;<br><br></div><div>Hingga kini, sekolah terus berkomitmen untuk mencetak generasi muda yang berkarakter, berprestasi, dan siap menghadapi tantangan global. Dengan motto <em>\"Mencerdaskan, Membimbing, dan Menginspirasi\"</em>, sekolah senantiasa berusaha meningkatkan kualitas pendidikan. Dukungan penuh dari masyarakat, orang tua, serta alumni menjadi kekuatan besar dalam mewujudkan visi dan misi sekolah sebagai pusat pendidikan unggul di wilayah ini.&nbsp;</div>', 'Indonesia', 'Jembud', 'blue', 'Poppins', 1, 'admin', '2025-09-11 02:04:30', '2025-09-16 19:50:19');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('zmaD1b58VPpddMAGgNaRzkEJmllP2hxQ1wXfgxEE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoicmVZRkVzTG1Xc2pVaHUxcERwbmI0Q2M5ME5ocGpOdTdiVlk5clREayI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjM1OiJodHRwOi8vbG9jYWxob3N0OjgwMDAvYmVyaXRhL2NyZWF0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjM7fQ==', 1758354645);

-- --------------------------------------------------------

--
-- Struktur dari tabel `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) DEFAULT NULL,
  `gambar` varchar(255) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sliders`
--

INSERT INTO `sliders` (`id`, `judul`, `gambar`, `status`, `created_at`, `updated_at`) VALUES
(18, 'https://youtu.be/oaPcRihFodw?si=HWubFhBjnzGBg_QH', 'slider/1756962675_background.jpg', 'active', '2025-08-15 22:52:57', '2025-09-11 20:19:43'),
(30, 'https://youtu.be/oaPcRihFodw?si=HWubFhBjnzGBg_QH', 'slider/1756970521_170125-BANNER-ITB.jpg', 'active', '2025-09-04 00:22:01', '2025-09-11 20:19:47');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `bio` varchar(255) DEFAULT NULL,
  `profile` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `role` enum('user','admin','','') NOT NULL DEFAULT 'user',
  `jabatan` enum('kepala sekolah','wakil kepala sekolah','admin','guru') NOT NULL DEFAULT 'guru',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `phone`, `alamat`, `bio`, `profile`, `email`, `email_verified_at`, `password`, `remember_token`, `role`, `jabatan`, `created_at`, `updated_at`) VALUES
(3, 'uYeawOn', '081371840860', 'Latina', 'Gyattt', 'profile/1758073815_icegif-190.gif', 'uyeawon@gmail.com', NULL, '$2y$12$8GaOVJJvfVJfGSYgQM7XoOOlAmXPY5R2UlbSy7YKjhNubCB8HuHCm', NULL, 'admin', 'admin', '2025-08-18 22:51:18', '2025-09-16 19:45:21'),
(4, 'Habiburrahman Al Amin', NULL, NULL, NULL, 'profile/1757664793_prabowo-waskitasakti.gif', 'sigma@gmail.com', NULL, '$2y$12$hyrHHi.g2f5KsWNIpabDfen7uvNuVHlrnhLhrJbn.VZUAeX/wVEvm', NULL, 'admin', 'kepala sekolah', '2025-08-19 18:48:42', '2025-09-12 01:13:13');

-- --------------------------------------------------------

--
-- Struktur dari tabel `visi_misis`
--

CREATE TABLE `visi_misis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `visi` text NOT NULL,
  `misi` text NOT NULL,
  `tujuan` text NOT NULL,
  `status` enum('Published','Private') NOT NULL DEFAULT 'Private',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `visi_misis`
--

INSERT INTO `visi_misis` (`id`, `visi`, `misi`, `tujuan`, `status`, `created_at`, `updated_at`) VALUES
(26, 'Terwujudnya Peserta Didik yang berahklak mulia, Cerdas, Kreatif dan Berbudaya serta mampu bersaing di Dunia Teknologi Informasi dan Komunikasi', 'Membentuk Peserta Didik Berkarakter, Beriman ,Bertaqwa dan Menjalankan Perintah Agamanya dengan baik.\r\nMembiasakan 5 S dalam kehidupan sehari – hari\r\nMenghasilkan peserta didik yang mampu mempelajari diri sendiri Alam sekitar dan mampu mengembangkan ilmu Pengetahuan\r\nMenerapkan dan mengembangkan Ilmu yang dimilikinya dengan kecerdasan Sosial Emosional\r\nMelatih kemampuan berfikir Logis dan Kritis\r\nMembentuk Peserta didik yang Inovatif , Poduiktif dan Mandiri sesuai Perkembangan Teknologi\r\nMembiasakan Peserta Didik Berpakaian , Bersikap , Bertutur Kata sesuai Norma Agama dan Adat Istiadat\r\nMelestarikan dan mengembangkan Kesenian Daerah', 'Menghasilkan lulusan yang berkualitas,berkarakter kebangsaan dan kewirausahaan,berbudaya lingkungan\r\nMewujudkan citra dan reputasi kepemimpinan dan kinerja sekolah yang baik\r\nMewujudkan kesejahteraan sosial sekolah\r\nMewujudkan sekolah sebagai benteng moralitas bangsa', 'Published', '2025-08-15 20:07:54', '2025-08-16 22:05:51');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `agendas`
--
ALTER TABLE `agendas`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `beritas`
--
ALTER TABLE `beritas`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `last_activities`
--
ALTER TABLE `last_activities`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `program_keahlians`
--
ALTER TABLE `program_keahlians`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `school_tables`
--
ALTER TABLE `school_tables`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indeks untuk tabel `visi_misis`
--
ALTER TABLE `visi_misis`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `agendas`
--
ALTER TABLE `agendas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT untuk tabel `beritas`
--
ALTER TABLE `beritas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `last_activities`
--
ALTER TABLE `last_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `program_keahlians`
--
ALTER TABLE `program_keahlians`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `school_tables`
--
ALTER TABLE `school_tables`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `visi_misis`
--
ALTER TABLE `visi_misis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
