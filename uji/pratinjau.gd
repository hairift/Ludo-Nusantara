extends SceneTree

var aplikasi
var awalan := ""

func _initialize() -> void:
	jalankan.call_deferred()

func foto(nama: String) -> void:
	for i in 5:
		await process_frame
	await RenderingServer.frame_post_draw
	var gambar := root.get_texture().get_image()
	print(nama, " ", gambar.get_size()," ",aplikasi.kolom.size," ",aplikasi.gulir.size)
	gambar.save_png("res://dokumen/"+awalan+nama+".png")

func jalankan() -> void:
	aplikasi = load("res://utama.tscn").instantiate()
	root.add_child(aplikasi)
	aplikasi.arsip.laga = {}
	aplikasi.arsip.rekor = {}
	aplikasi.arsip.riwayat = []
	aplikasi.arsip.opsi.Animasi = true
	aplikasi.suara.musik.stop()
	if OS.get_cmdline_user_args():
		awalan = OS.get_cmdline_user_args()[0]
	for halaman in ["beranda","mode","pemain","opsi","koleksi","aturan","rekor"]:
		aplikasi.buka(halaman)
		await foto(halaman)
	aplikasi.mesin = false
	aplikasi.jumlah = 4
	aplikasi.buka("pemain")
	await foto("empat")
	aplikasi.laga = Pertandingan.new()
	aplikasi.laga.mulai(["Arum","Bayu","Citra","Damar"],0,false,false,true)
	aplikasi.buka("main")
	await foto("papan")
	aplikasi.laga.peserta[0].pion = [12,18,0,-1]
	aplikasi.laga.peserta[1].pion = [9,15,-1,-1]
	aplikasi.laga.peserta[2].pion = [3,19,7,-1]
	aplikasi.laga.peserta[3].pion = [1,-1,33,-1]
	aplikasi.laga.lempar(6)
	aplikasi.buka("main")
	await foto("langkah")
	aplikasi.buka("jeda")
	await foto("jeda")
	aplikasi.laga.aktif().pion = [50,56,56,56]
	aplikasi.laga.putaran = 267
	aplikasi.laga.jalan(0)
	aplikasi.buka("hasil")
	await foto("hasil")
	quit()
