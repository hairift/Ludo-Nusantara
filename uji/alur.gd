extends SceneTree
func _initialize() -> void:
	jalankan.call_deferred()

func jalankan() -> void:
	if not OS.get_user_data_dir().contains("uji-ludo"):
		quit(1)
		return
	var permainan = load("res://utama.tscn").instantiate()
	root.add_child(permainan)
	permainan.arsip.rekor = {}
	permainan.mesin = false
	permainan.cepat = true
	permainan.mulai()
	permainan.laga.lempar(6)
	permainan.simpan()
	permainan.buka("main")
	await process_frame
	permainan.langkah(0)
	await create_timer(0.5).timeout
	assert(permainan.laga.aktif().pion[0]==0)
	permainan.arsip = Arsip.new()
	permainan.lanjutkan()
	assert(permainan.laga.aktif().pion[0]==0)
	permainan.laga.aktif().pion = [55,56]
	permainan.laga.lempar(1)
	permainan.buka("main")
	permainan.langkah(0)
	await create_timer(0.4).timeout
	assert(permainan.layar=="hasil")
	var data := Arsip.new()
	assert(data.laga.is_empty() and data.rekor["Pemain 1"].menang==1)
	permainan.buka("rekor")
	await process_frame
	print("Alur simpan, pulihkan, animasi, finis dan statistik lulus.")
	quit()
