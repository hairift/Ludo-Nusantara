class_name Arsip
extends RefCounted

const BERKAS := "user://nusantara.cfg"
var data := ConfigFile.new()
var opsi := {"Musik": true, "Efek suara": true, "Getaran": true, "Animasi": true,
	"Tema": 0, "Pion": 0, "Otomatis": false}
var laga := {}
var riwayat: Array = []
var rekor := {}

func _init() -> void:
	if data.load(BERKAS) == OK:
		opsi.merge(data.get_value("lokal", "opsi", {}), true)
		laga = data.get_value("lokal", "laga", {})
		riwayat = data.get_value("lokal", "riwayat", [])
		rekor = data.get_value("lokal", "rekor", {})

func tulis() -> void:
	data.set_value("lokal", "opsi", opsi)
	data.set_value("lokal", "laga", laga)
	data.set_value("lokal", "riwayat", riwayat)
	data.set_value("lokal", "rekor", rekor)
	if data.save(BERKAS + ".baru") == OK:
		DirAccess.rename_absolute(BERKAS + ".baru", BERKAS)

func catat(lomba: Pertandingan) -> void:
	laga.clear()
	for orang in lomba.peserta:
		if orang.mesin:
			continue
		var nama: String = orang.nama
		if not rekor.has(nama):
			rekor[nama] = {"main": 0, "menang": 0, "tangkap": 0}
		rekor[nama].main += 1
		rekor[nama].tangkap += orang.tangkapan
		if orang == lomba.aktif():
			rekor[nama].menang += 1
	riwayat.push_front("%s   ·   %d lemparan" % [lomba.aktif().nama, lomba.putaran])
	if riwayat.size() > 10:
		riwayat.pop_back()
	tulis()
