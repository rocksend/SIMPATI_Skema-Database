Table users {
  id serial [pk]
  nama_lengkap varchar(100) [not null]
  email varchar(100) [unique, not null]
  password_hash text [not null]
  role varchar(20) [not null, note: "kader | warga"]
  no_telepon varchar(20)
  alamat text
  created_at timestamp [default: `CURRENT_TIMESTAMP`]
}

Table jadwal_kegiatan {
  id serial [pk]
  nama_kegiatan varchar(150) [not null]
  tanggal_kegiatan date [not null]
  waktu_mulai varchar(10) [not null]
  waktu_selesai varchar(10) [not null]
  lokasi varchar(150) [not null]
  keterangan text
  status varchar(20) [default: 'terjadwal', note: "terjadwal | selesai"]
  created_by integer [ref: > users.id]
  created_at timestamp [default: `CURRENT_TIMESTAMP`]
}

Table balita {
  id serial [pk]
  user_id integer [ref: > users.id]
  nama_balita varchar(100) [not null]
  nama_ibu varchar(100) [not null]
  tanggal_lahir date [not null]
  jenis_kelamin char(1) [not null, note: "L | P"]
  created_at timestamp [default: `CURRENT_TIMESTAMP`]
}

Table pemeriksaan {
  id serial [pk]
  balita_id integer [not null, ref: > balita.id]
  jadwal_id integer [ref: > jadwal_kegiatan.id]
  tanggal_periksa date [not null]
  usia_bulan integer [not null]
  posisi_ukur varchar(20) [not null]
  berat_badan numeric(5,2) [not null]
  tinggi_badan numeric(5,2) [not null]
  status_gizi varchar(50) [not null]
  catatan text
  created_by integer [ref: > users.id]
  created_at timestamp [default: `CURRENT_TIMESTAMP`]
}

Table keluhan_warga {
  id serial [pk]
  user_id integer [ref: > users.id]
  nama_pengirim varchar(100) [not null]
  judul_keluhan varchar(150) [not null]
  isi_keluhan text [not null]
  status varchar(20) [default: 'baru', note: "baru | diproses | selesai"]
  tanggapan_kader text
  created_at timestamp [default: `CURRENT_TIMESTAMP`]
}