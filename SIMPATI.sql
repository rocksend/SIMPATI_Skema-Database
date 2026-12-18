CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  nama_lengkap VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role VARCHAR(20) NOT NULL CHECK (role IN ('kader', 'warga')),
  no_telepon VARCHAR(20),
  alamat TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE jadwal_kegiatan (
  id SERIAL PRIMARY KEY,
  nama_kegiatan VARCHAR(150) NOT NULL,
  tanggal_kegiatan DATE NOT NULL,
  waktu_mulai VARCHAR(10) NOT NULL,
  waktu_selesai VARCHAR(10) NOT NULL,
  lokasi VARCHAR(150) NOT NULL,
  keterangan TEXT,
  status VARCHAR(20) DEFAULT 'terjadwal' CHECK (status IN ('terjadwal', 'selesai')),
  created_by INTEGER REFERENCES users(id) ON DELETE SET NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE balita (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
  nama_balita VARCHAR(100) NOT NULL,
  nama_ibu VARCHAR(100) NOT NULL,
  tanggal_lahir DATE NOT NULL,
  jenis_kelamin CHAR(1) NOT NULL CHECK (jenis_kelamin IN ('L', 'P')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pemeriksaan (
  id SERIAL PRIMARY KEY,
  balita_id INTEGER NOT NULL REFERENCES balita(id) ON DELETE CASCADE,
  jadwal_id INTEGER REFERENCES jadwal_kegiatan(id) ON DELETE SET NULL,
  tanggal_periksa DATE NOT NULL,
  usia_bulan INTEGER NOT NULL,
  posisi_ukur VARCHAR(20) NOT NULL,
  berat_badan NUMERIC(5,2) NOT NULL,
  tinggi_badan NUMERIC(5,2) NOT NULL,
  status_gizi VARCHAR(50) NOT NULL,
  catatan TEXT,
  created_by INTEGER REFERENCES users(id) ON DELETE SET NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE keluhan_warga (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
  nama_pengirim VARCHAR(100) NOT NULL,
  judul_keluhan VARCHAR(150) NOT NULL,
  isi_keluhan TEXT NOT NULL,
  status VARCHAR(20) DEFAULT 'baru' CHECK (status IN ('baru', 'diproses', 'selesai')),
  tanggapan_kader TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);