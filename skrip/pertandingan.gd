class_name Pertandingan
extends RefCounted

const WARNA := ["Merah", "Hijau", "Biru", "Kuning"]
const FINIS := 56
var peserta: Array = []
var giliran := 0
var dadu := 0
var enam := 0
var juara := -1
var putaran := 0
var cerdas := true
var pesan := ""

func mulai(nama: Array, warna: int, lawan: bool, cepat: bool, pintar: bool) -> void:
	cerdas = pintar
	for urut in nama.size():
		var corak := (warna + (urut * 2 if nama.size() == 2 else urut)) % 4
		peserta.append({"nama": nama[urut], "warna": corak, "mesin": lawan and urut > 0,
			"pion": [-1, -1] if cepat else [-1, -1, -1, -1], "tangkapan": 0})

func aktif() -> Dictionary:
	return peserta[giliran]

func simpan() -> Dictionary:
	return {"peserta": peserta.duplicate(true), "giliran": giliran, "dadu": dadu,
		"enam": enam, "putaran": putaran, "cerdas": cerdas, "pesan": pesan}

func pulihkan(data: Dictionary) -> void:
	peserta = data.peserta.duplicate(true)
	giliran = int(data.giliran)
	dadu = int(data.dadu)
	enam = int(data.enam)
	putaran = int(data.putaran)
	cerdas = data.cerdas
	pesan = data.pesan
	for orang in peserta:
		orang.warna = int(orang.warna)
		orang.tangkapan = int(orang.tangkapan)
		for i in orang.pion.size():
			orang.pion[i] = int(orang.pion[i])

static func petak(warna: int, jarak: int) -> int:
	return (warna * 13 + jarak) % 52

static func aman(nomor: int) -> bool:
	return nomor % 13 in [0, 8]

func pilihan() -> Array[int]:
	var sah: Array[int] = []
	if dadu == 0 or juara >= 0 or enam == 3:
		return sah
	for i in aktif().pion.size():
		var jarak: int = aktif().pion[i]
		if (jarak == -1 and dadu == 6) or (jarak >= 0 and jarak + dadu <= FINIS):
			sah.append(i)
	return sah

func lempar(angka: int) -> void:
	if dadu != 0 or juara >= 0 or angka < 1 or angka > 6:
		return
	dadu = angka
	putaran += 1
	enam = enam + 1 if angka == 6 else 0
	pesan = ""

func lanjut(bonus: bool) -> void:
	if not bonus:
		giliran = (giliran + 1) % peserta.size()
		enam = 0
	dadu = 0

func lewat() -> void:
	if dadu > 0 and pilihan().is_empty() and juara < 0:
		pesan = "Tiga kali enam" if enam == 3 else "%s mendapat %d" % [aktif().nama, dadu]
		lanjut(dadu == 6 and enam < 3)

func tujuan(i: int) -> int:
	return 0 if aktif().pion[i] == -1 else aktif().pion[i] + dadu

# Jalur pribadi mulai dari jarak 51. Hanya jalur bersama yang bisa diserang.
func sasaran(jarak: int) -> Array:
	var hasil := []
	var nomor := petak(aktif().warna, jarak)
	if jarak > 50 or aman(nomor):
		return hasil
	for lawan in peserta:
		if lawan.warna == aktif().warna:
			continue
		for i in lawan.pion.size():
			var posisi: int = lawan.pion[i]
			if posisi >= 0 and posisi <= 50 and petak(lawan.warna, posisi) == nomor:
				hasil.append([lawan, i])
	return hasil

func pilih_komputer() -> int:
	var sah := pilihan()
	if not cerdas:
		return sah.pick_random()
	var terbaik := -1
	var nilai := -1
	for i in sah:
		var akhir := tujuan(i)
		var skor := akhir + sasaran(akhir).size() * 120
		if akhir == FINIS:
			skor += 200
		elif akhir == 0:
			skor += 65
		elif akhir <= 50 and aman(akhir):
			skor += 32
		if skor > nilai:
			nilai = skor
			terbaik = i
	return terbaik

func jalan(i: int) -> void:
	if i not in pilihan():
		return
	var akhir := tujuan(i)
	var kena := sasaran(akhir)
	for korban in kena:
		korban[0].pion[korban[1]] = -1
	aktif().tangkapan += kena.size()
	aktif().pion[i] = akhir
	if aktif().pion.count(FINIS) == aktif().pion.size():
		juara = giliran
		return
	if kena:
		pesan = "Menangkap %d pion" % kena.size()
	elif akhir == FINIS:
		pesan = "Pion tiba!"
	elif dadu == 6:
		pesan = "Bonus enam"
	lanjut(dadu == 6 or akhir == FINIS or not kena.is_empty())
