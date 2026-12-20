class_name Papan
extends Control

signal dipilih(indeks: int)
const CAT := [Color("ed3846"), Color("0cb573"), Color("197bf2"), Color("ffbc15")]
const SISI := [Vector2(1,6),Vector2(2,6),Vector2(3,6),Vector2(4,6),Vector2(5,6),
	Vector2(6,5),Vector2(6,4),Vector2(6,3),Vector2(6,2),Vector2(6,1),Vector2(6,0),
	Vector2(7,0),Vector2(8,0)]
var laga: Pertandingan
var ikon: Array
var gaya: int
var tema: int
var titik := {}
var bergerak := -1
var lokasi := Vector2.ZERO
var langkah: float

func putar(titik_awal: Vector2, warna: int) -> Vector2:
	var hasil := titik_awal
	for ulang in warna:
		hasil = Vector2(14 - hasil.y, hasil.x)
	return hasil

func petak(nomor: int) -> Vector2:
	return putar(SISI[nomor % 13], floori(nomor / 13.0))

func tempat(warna: int, indeks: int, jarak: int) -> Vector2:
	if jarak < 0:
		return putar(Vector2(1.35 + (indeks % 2) * 2.3, 1.35 + floori(indeks / 2.0) * 2.3), warna)
	if jarak > 50:
		return putar(Vector2(jarak - 50, 7), warna)
	return petak(Pertandingan.petak(warna, jarak))

func pusat(pos: Vector2) -> Vector2:
	return (pos + Vector2.ONE * 0.5) * langkah

func kotak(batas: Rect2, warna: Color, radius: int, tepi: Color, tebal := 2) -> void:
	var bentuk := StyleBoxFlat.new()
	bentuk.bg_color = warna
	bentuk.set_corner_radius_all(radius)
	bentuk.set_border_width_all(tebal)
	bentuk.border_color = tepi
	draw_style_box(bentuk, batas)

func bintang(pos: Vector2, besar: float, warna: Color) -> void:
	var ujung := PackedVector2Array()
	for i in 10:
		ujung.append(pos + Vector2.UP.rotated(i * PI / 5) * besar * (1.0 if i % 2 == 0 else 0.49))
	draw_colored_polygon(ujung, warna)

func _draw() -> void:
	langkah = size.x / 15
	var sel := Vector2.ONE * langkah
	var kertas: Color = [Color("fff2d8"), Color("e0f8ff"), Color("ffedd6")][tema]
	kotak(Rect2(0,5,size.x,size.x).grow(8), Color("552d21"), 23, Color("54242a"), 5)
	kotak(Rect2(Vector2.ZERO,size).grow(6), Color("b57947"), 20, Color("ffdd84"), 5)
	for warna in 4:
		var cat: Color = CAT[warna]
		var tengah := pusat(putar(Vector2(2.5,2.5),warna))
		kotak(Rect2(tengah-sel*3,sel*6), cat.darkened(0.16), 14, cat.lightened(0.3), 4)
		kotak(Rect2(tengah-sel*2.74,sel*5.48), cat, 42, Color("fff1b098"))
		for i in 4:
			var titik_asal := pusat(tempat(warna,i,-1))
			draw_circle(titik_asal, langkah*0.94, cat.darkened(0.28), true,-1,true)
			draw_circle(titik_asal, langkah*0.86, cat.lightened(0.64), true,-1,true)
		bintang(tengah, langkah*0.52, Color("ffffffb0"))
		for i in 13:
			var nomor: int = warna*13+i
			var pos := petak(nomor)
			var isi := kertas
			if i == 0:
				isi = cat
			kotak(Rect2(pos*langkah,sel).grow(-0.7),isi,4,isi.darkened(0.14))
			if Pertandingan.aman(nomor):
				bintang(pusat(pos),langkah*0.46,Color("a66321"))
				bintang(pusat(pos),langkah*0.35,Color("ffdc56") if i else Color.WHITE)
		for i in range(1,6):
			var pos := putar(Vector2(i,7),warna)
			kotak(Rect2(pos*langkah,sel).grow(-0.7),cat.lightened(0.12),4,cat.darkened(0.14))
			draw_circle(pusat(pos),langkah*0.09,Color("ffffff88"))
		var segitiga := PackedVector2Array([size/2,pusat(putar(Vector2(5.5,5.5),warna)),
			pusat(putar(Vector2(5.5,8.5),warna)),size/2])
		draw_colored_polygon(segitiga,cat)
		draw_polyline(segitiga,Color("ffebac"),3,true)
	titik.clear()
	var kelompok := {}
	for orang in laga.peserta:
		for i in orang.pion.size():
			if orang.pion[i] == Pertandingan.FINIS:
				continue
			var pos := tempat(orang.warna,i,orang.pion[i])
			if not kelompok.has(pos):
				kelompok[pos] = []
			kelompok[pos].append([orang,i])
	for pos in kelompok:
		var daftar: Array = kelompok[pos]
		for urut in daftar.size():
			var orang: Dictionary = daftar[urut][0]
			var i: int = daftar[urut][1]
			var letak := pusat(pos)
			var besar := langkah * (1.95 if orang.pion[i] < 0 else 1.28)
			if daftar.size() > 1:
				besar = langkah * (0.85 if daftar.size() < 5 else 0.58)
				letak += Vector2.RIGHT.rotated(TAU*urut/daftar.size()) * langkah * 0.32
			if orang == laga.aktif():
				if bergerak == i:
					continue
				if i in laga.pilihan() and not orang.mesin and bergerak < 0:
					titik[i] = letak
					draw_circle(letak,besar*0.57,Color("ffdc31"),true,-1,true)
					draw_arc(letak,besar*0.57,0,TAU,48,Color.WHITE,5,true)
			gambar_pion(letak,besar,orang.warna)
	if bergerak >= 0:
		gambar_pion(pusat(lokasi),langkah*1.45,laga.aktif().warna)

	for i in titik:
		var posisi: Vector2 = titik[i] + Vector2(langkah*0.42,-langkah*0.43)
		draw_circle(posisi,15,Color("102650"),true,-1,true)
		draw_string(get_theme_default_font(),posisi+Vector2(-15,8),str(i+1),HORIZONTAL_ALIGNMENT_CENTER,30,23,Color.WHITE)

func gambar_pion(pos: Vector2, besar: float, warna: int) -> void:
	draw_texture_rect(ikon[warna],Rect2(pos-Vector2(0.5,0.59)*besar,Vector2.ONE*besar),false)
	if gaya == 1:
		draw_texture_rect(ikon[14],Rect2(pos-Vector2(0.26,0.82)*besar,Vector2.ONE*besar*0.52),false)
	elif gaya == 2:
		bintang(pos+Vector2.UP*besar*0.31,besar*0.13,Color("fff5af"))

func _gui_input(peristiwa: InputEvent) -> void:
	if peristiwa is InputEventMouseButton and peristiwa.pressed and peristiwa.button_index == MOUSE_BUTTON_LEFT:
		var dekat := langkah * 1.15
		var pilihan := -1
		for i in titik:
			var jarak: float = titik[i].distance_to(peristiwa.position)
			if jarak < dekat:
				dekat = jarak
				pilihan = i
		if pilihan >= 0:
			dipilih.emit(pilihan)

func pindah(i: int) -> void:
	bergerak = i
	var warna: int = laga.aktif().warna
	var awal: int = laga.aktif().pion[i]
	lokasi = tempat(warna,i,awal)
	var gerak := create_tween()
	for j in range(awal+1,laga.tujuan(i)+1):
		gerak.tween_property(self,"lokasi",tempat(warna,i,j),0.16 if awal < 0 else 0.085)
	gerak.parallel().tween_callback(queue_redraw)
	set_process(true)
	await gerak.finished
	set_process(false)

func _ready() -> void:
	set_process(false)

func _process(_waktu: float) -> void:
	queue_redraw()
