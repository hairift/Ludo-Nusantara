extends SceneTree

func _init() -> void:
	seed(2077)
	var laga := Pertandingan.new()
	laga.mulai(["A","B"],0,true,false,true)
	laga.lempar(5)
	assert(laga.pilihan().is_empty())
	laga.lewat()
	assert(laga.giliran==1)
	laga.giliran = 0
	laga.aktif().pion[0] = 24
	laga.peserta[1].pion[1] = 1
	laga.lempar(3)
	laga.jalan(0)
	assert(laga.peserta[1].pion[1]==-1 and laga.giliran==0)
	laga.aktif().pion[0] = 25
	laga.peserta[1].pion[1] = 0
	laga.lempar(1)
	laga.jalan(0)
	assert(laga.peserta[1].pion[1]==0 and laga.giliran==1)
	for i in 3:
		laga.lempar(6)
		if i < 2:
			laga.jalan(0)
		else:
			assert(laga.pilihan().is_empty())
			laga.lewat()
	assert(laga.giliran==0)
	laga.aktif().pion = [55,56,56,56]
	laga.lempar(2)
	assert(laga.pilihan().is_empty())
	var papan := Papan.new()
	var petak := {}
	for i in 52:
		petak[papan.petak(i)] = true
	assert(petak.size()==52)
	papan.free()
	for ulangan in 240:
		laga = Pertandingan.new()
		laga.mulai(["A","B","C","D"].slice(0,2+ulangan%3),ulangan%4,true,ulangan%5<2,ulangan%7<4)
		while laga.juara<0 and laga.putaran<4000:
			laga.lempar(randi_range(1,6))
			if laga.putaran%23==0:
				var salinan := Pertandingan.new()
				salinan.pulihkan(laga.simpan())
				assert(salinan.simpan()==laga.simpan())
				laga = salinan
			if laga.pilihan().is_empty():
				laga.lewat()
			else:
				laga.jalan(laga.pilih_komputer())
		assert(laga.juara>=0)
		assert(laga.aktif().pion.min()==56)
	print("Lulus 240 simulasi serta pemeriksaan aturan dan pemulihan.")
	quit()
