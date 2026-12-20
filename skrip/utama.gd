extends Tampilan

var layar := "beranda"
var asal := "beranda"
var jumlah := 2
var warna := 0
var mesin := true
var cepat := false
var pintar := true
var nama := ["","","",""]
var laga: Pertandingan
var papan: Papan
var tahap := 0
var sibuk := false
var siap := false

func _ready() -> void:
	bangun()
	get_tree().quit_on_go_back = false
	resized.connect(ubah_ukuran)
	siap = true
	buka("beranda")

func ubah_ukuran() -> void:
	if siap:
		buka.call_deferred(layar)

func buka(tujuan: String) -> void:
	tahap += 1
	sibuk = false
	layar = tujuan
	kosong(layar)
	match layar:
		"beranda": beranda()
		"mode": mode()
		"pemain": pemain()
		"main": main()
		"jeda": jeda()
		"hasil": hasil()
		"aturan": aturan()
		"opsi": opsi()
		"koleksi": koleksi()
		"rekor": rekor()
		"ganti": konfirmasi()

func _notification(apa: int) -> void:
	if not siap:
		return
	if apa == NOTIFICATION_APPLICATION_PAUSED:
		if layar == "main":
			buka("jeda")
		suara.musik.stream_paused = true
	elif apa == NOTIFICATION_APPLICATION_RESUMED:
		suara.atur()
	elif apa == NOTIFICATION_WM_GO_BACK_REQUEST:
		match layar:
			"beranda": get_tree().quit()
			"main": buka("jeda")
			"opsi", "aturan": buka(asal)
			"jeda": buka("main")
			"pemain": buka("mode")
			"ganti": buka("pemain")
			_: buka("beranda")

func beranda() -> void:
	var ada := not arsip.laga.is_empty()
	var besar := minf(lebar*0.58,tinggi*0.29)
	var sela := maxf(40,tinggi*0.06)
	jarak(sela)
	gambar(-1,besar,kolom,lebar)
	var bawah := 104+26+170+24+48+36+(110 if ada else 0)
	jarak(tinggi-sela-besar-bawah-116)
	var panggung := baris(kolom,0)
	for nomor in [0,1,13,3,2]:
		gambar(nomor,116,panggung,136 if nomor==13 else 102)
	if ada:
		tombol("Lanjutkan",lanjutkan,kolom,true,43,104)
		jarak(18)
		tombol("Permainan baru",buka.bind("mode"),kolom,false,34,92)
	else:
		tombol("Mulai Bermain",buka.bind("mode"),kolom,true,43,104)
	jarak(26)
	var pintasan := baris()
	for i in 4:
		var tujuan: String = ["rekor","koleksi","opsi","aturan"][i]
		var kendali := tombol(["Statistik","Koleksi","Setelan","Panduan"][i],menu.bind(tujuan),pintasan,false,27,144,i+8)
		kendali.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		kendali.vertical_icon_alignment = VERTICAL_ALIGNMENT_TOP
		kendali.add_theme_constant_override("v_separation",0)
	jarak(24)
	teks("Ludo Nusantara   ·   v1.0.0",24,kolom,PUCAT)
	jarak(36)

func menu(tujuan: String) -> void:
	asal = layar
	buka(tujuan)

func mode() -> void:
	kepala("Pilih Mode",buka.bind("beranda"))
	jarak(36)
	for komputer in [true,false]:
		var wadah := panel()
		var deret := baris(wadah)
		if komputer:
			gambar(12,184,deret)
		else:
			for i in [4,5]:
				gambar(i,128,deret)
		teks("Hadapi satu hingga tiga lawan komputer." if komputer else "Bergiliran bersama teman di satu perangkat.",30,deret,PUCAT,true)
		tombol("Lawan Komputer" if komputer else "Satu Perangkat",pilih_mode.bind(komputer),wadah,komputer,37,100)
		jarak(32)

func pilih_mode(komputer: bool) -> void:
	mesin = komputer
	buka("pemain")

func pilih(apa: String, nilai: Variant) -> void:
	set(apa,nilai)
	buka("pemain")

func nama_awal(i: int) -> String:
	if mesin and i > 0:
		return "Bot %d" % i
	return nama[i].strip_edges() if nama[i].strip_edges() else ("Kamu" if mesin else "Pemain %d" % (i+1))

func ubah_nama(isi: String, i: int) -> void:
	nama[i] = isi

func pemain() -> void:
	kepala("Atur Pemain",buka.bind("mode"))
	var isi := panel()
	teks("Jumlah pemain",32,isi,EMAS)
	var deret := baris(isi)
	for i in range(2,5):
		tombol(str(i),pilih.bind("jumlah",i),deret,jumlah==i,35)
	teks("Warna pemain pertama",30,isi,PUCAT)
	deret = baris(isi)
	for i in 4:
		tombol("",pilih.bind("warna",i),deret,warna==i,30,94,i)
	for i in jumlah:
		deret = baris(isi)
		var corak := (warna+(i*2 if jumlah==2 else i))%4
		gambar(4+corak,82,deret)
		if mesin and i > 0:
			teks(nama_awal(i),32,deret)
		else:
			var masukan := LineEdit.new()
			masukan.placeholder_text = "Kamu" if mesin else "Pemain %d" % (i+1)
			masukan.text = nama[i]
			masukan.max_length = 10
			masukan.size_flags_horizontal = SIZE_EXPAND_FILL
			masukan.add_theme_stylebox_override("normal",bentuk(Color("071938"),Color("4974ac"),18,0))
			masukan.text_changed.connect(ubah_nama.bind(i))
			masukan.text_submitted.connect(func(_isi): masukan.release_focus())
			deret.add_child(masukan)
		gambar(corak,74,deret)
	jarak(22)
	deret = baris()
	tombol("Klasik · 4 pion",pilih.bind("cepat",false),deret,not cepat,30)
	tombol("Kilat · 2 pion",pilih.bind("cepat",true),deret,cepat,30)
	if mesin:
		jarak(16)
		deret = baris()
		tombol("Bot santai",pilih.bind("pintar",false),deret,not pintar)
		tombol("Bot cermat",pilih.bind("pintar",true),deret,pintar)
	jarak(26)
	tombol("Mulai Permainan",mulai if arsip.laga.is_empty() else buka.bind("ganti"),kolom,true,39,102)

func konfirmasi() -> void:
	var isi := panel()
	teks("Ganti permainan?",44,isi,EMAS)
	teks("Permainan yang tersimpan akan diganti. Statistik sebelumnya tetap ada.",32,isi,PUCAT,true)
	tombol("Mulai dari awal",mulai,isi,true)
	tombol("Batal",buka.bind("pemain"),isi)

func mulai() -> void:
	var daftar := []
	for i in jumlah:
		var sebutan := nama_awal(i)
		if sebutan in daftar or (mesin and sebutan in ["Bot 1","Bot 2","Bot 3"] and i==0):
			sebutan += "·%d" % (i+1)
		daftar.append(sebutan)
	laga = Pertandingan.new()
	laga.mulai(daftar,warna,mesin,cepat,pintar)
	simpan()
	buka("main")

func simpan() -> void:
	arsip.laga = laga.simpan()
	arsip.tulis()

func lanjutkan() -> void:
	laga = Pertandingan.new()
	laga.pulihkan(arsip.laga)
	mesin = laga.peserta[1].mesin
	jumlah = laga.peserta.size()
	warna = laga.peserta[0].warna
	pintar = laga.cerdas
	cepat = laga.peserta[0].pion.size()==2
	for i in jumlah:
		if not laga.peserta[i].mesin:
			nama[i] = laga.peserta[i].nama
	buka("main")

func deret_pemain(urutan: Array) -> void:
	var deret := baris()
	for corak in urutan:
		for orang in laga.peserta:
			if orang.warna != corak:
				continue
			var alas := PanelContainer.new()
			var garis: Color = EMAS if orang == laga.aktif() else Papan.CAT[corak]
			var gaya := bentuk(LAUT.lerp(Papan.CAT[corak],0.36),garis,24,3)
			gaya.set_border_width_all(5 if orang == laga.aktif() else 2)
			alas.add_theme_stylebox_override("panel",gaya)
			alas.size_flags_horizontal = SIZE_EXPAND_FILL
			deret.add_child(alas)
			var isi := baris(alas,3)
			gambar(corak+4,82,isi)
			var rincian := VBoxContainer.new()
			rincian.size_flags_horizontal = SIZE_EXPAND_FILL
			rincian.add_theme_constant_override("separation",-8)
			isi.add_child(rincian)
			teks(orang.nama,29,rincian)
			teks("%s   %d/%d" % [Pertandingan.WARNA[corak],orang.pion.count(56),orang.pion.size()],24,rincian,PUCAT)

func main() -> void:
	var atas := baris()
	var jeda_main := tombol("II",buka.bind("jeda"),atas,false,36,84)
	jeda_main.custom_minimum_size.x = 94
	jeda_main.size_flags_horizontal = SIZE_SHRINK_CENTER
	var orang := laga.aktif()
	teks("Giliran " + Pertandingan.WARNA[orang.warna],39,atas)
	gambar(orang.warna,82,atas)
	var sisi := maxf(400,minf(lebar-20,tinggi-536))
	var sela := maxf((tinggi-sisi-494)/6,10)
	jarak(sela)
	deret_pemain([0,1])
	jarak(sela)
	var tengah := baris()
	papan = Papan.new()
	papan.custom_minimum_size = Vector2.ONE*sisi
	papan.laga = laga
	papan.ikon = ikon
	papan.tema = arsip.opsi.Tema
	papan.gaya = arsip.opsi.Pion
	papan.dipilih.connect(langkah,CONNECT_DEFERRED)
	tengah.add_child(papan)
	jarak(sela+6)
	deret_pemain([3,2])
	jarak(sela)
	var pesan := laga.pesan
	var sah := laga.pilihan()
	if laga.dadu:
		pesan = "Dadu %d   ·   " % laga.dadu
		if not sah:
			pesan += "Tiga kali enam!" if laga.enam==3 else "Tak ada langkah"
		else:
			pesan += "Memilih pion" if orang.mesin else "Pilih pion bercahaya"
	elif pesan.is_empty():
		pesan = "%s melempar dadu" % orang.nama if orang.mesin else "Ketuk dadu untuk bermain"
	var status := baris()
	if laga.dadu:
		var wajah := Dadu.new()
		wajah.nilai = laga.dadu
		wajah.custom_minimum_size = Vector2(60,60)
		status.add_child(wajah)
		if arsip.opsi.Animasi:
			wajah.pivot_offset = Vector2(30,30)
			wajah.rotation = -PI
			wajah.create_tween().tween_property(wajah,"rotation",0.0,0.28).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	teks(pesan,32,status,Color("fff3ca"))
	jarak(12)
	if laga.dadu and sah and not orang.mesin:
		var bar := baris()
		for i in sah:
			tombol("Pion %d" % (i+1),langkah.bind(i),bar,true,31,102)
	else:
		var judul := "Lempar Dadu"
		if laga.dadu:
			judul = "Dadu   %d" % laga.dadu
		elif orang.mesin:
			judul = "Giliran komputer"
		var aksi := Callable() if orang.mesin or laga.dadu else lempar
		tombol(judul,aksi,kolom,not orang.mesin,38,104,13)
	otomatis(tahap)

func otomatis(urutan: int) -> void:
	var bot: bool = laga.aktif().mesin
	var sah := laga.pilihan()
	if not bot and (not laga.dadu or (sah and (not arsip.opsi.Otomatis or sah.size()>1))):
		return
	await get_tree().create_timer(0.75 if arsip.opsi.Animasi else 0.38).timeout
	if urutan != tahap or sibuk:
		return
	if not laga.dadu:
		lempar()
	elif not sah:
		laga.lewat()
		simpan()
		buka("main")
	else:
		langkah(laga.pilih_komputer() if bot else sah[0])

func lempar() -> void:
	if layar != "main" or sibuk or laga.dadu:
		return
	suara.bunyi("dadu")
	laga.lempar(randi_range(1,6))
	simpan()
	buka("main")

func langkah(i: int) -> void:
	if sibuk or layar != "main" or i not in laga.pilihan():
		return
	sibuk = true
	var urutan := tahap
	var akhir := laga.tujuan(i)
	var kena := not laga.sasaran(akhir).is_empty()
	suara.bunyi("langkah")
	if arsip.opsi.Animasi:
		await papan.pindah(i)
		if tahap != urutan:
			return
	laga.jalan(i)
	if laga.juara >= 0:
		arsip.catat(laga)
		suara.bunyi("kalah" if laga.aktif().mesin else "menang")
		buka("hasil")
	else:
		if kena or akhir == 56:
			suara.bunyi("tangkap" if kena else "tiba")
		simpan()
		buka("main")

func jeda() -> void:
	gambar(13,170)
	var isi := panel()
	teks("Permainan Dijeda",48,isi,EMAS)
	teks("Progres tersimpan di perangkat",28,isi,PUCAT)
	tombol("Lanjutkan",buka.bind("main"),isi,true,37,100)
	tombol("Pengaturan",menu.bind("opsi"),isi,false,32,90,10)
	tombol("Cara bermain",menu.bind("aturan"),isi,false,32,90,11)
	tombol("Main dari awal",buka.bind("ganti"),isi)
	tombol("Menu utama",buka.bind("beranda"),isi,false,32,90,15)

func hasil() -> void:
	var pemenang := laga.aktif()
	gambar(14,164)
	teks("Coba Lagi!" if pemenang.mesin else "Kemenangan!",65,kolom,EMAS)
	gambar(4+pemenang.warna,260)
	var isi := panel()
	teks("%s menang!" % pemenang.nama,43,isi)
	teks("%d lemparan dalam pertandingan" % laga.putaran,29,isi,PUCAT)
	for orang in laga.peserta:
		teks("%s   ·   %d tiba   ·   %d tangkapan" % [orang.nama,orang.pion.count(56),orang.tangkapan],28,isi,Color.WHITE,true)
	jarak(28)
	tombol("Main Lagi",mulai,kolom,true,38,102)
	jarak(18)
	tombol("Menu Utama",buka.bind("beranda"),kolom,false,34,94,15)

func opsi() -> void:
	kepala("Pengaturan",buka.bind(asal))
	var isi := panel()
	for kunci in ["Musik","Efek suara","Getaran","Animasi","Otomatis"]:
		var deret := baris(isi)
		teks("Satu pilihan otomatis" if kunci=="Otomatis" else kunci,30,deret).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		var aktif: bool = arsip.opsi[kunci]
		var sakelar := tombol("Aktif" if aktif else "Mati",atur.bind(kunci,not aktif),deret,aktif,29)
		sakelar.custom_minimum_size.x = 160
		sakelar.size_flags_horizontal = SIZE_SHRINK_CENTER
	jarak(26)
	teks("Jika hanya ada satu pion yang bisa maju, opsi otomatis akan menjalankannya.",28,kolom,PUCAT,true)
	jarak(24)
	tombol("Kembali",buka.bind(asal),kolom,true)

func atur(kunci: String, nilai: Variant) -> void:
	arsip.opsi[kunci] = nilai
	arsip.tulis()
	suara.atur()
	buka(layar)

func koleksi() -> void:
	kepala("Koleksi",buka.bind("beranda"))
	var deret := baris()
	for i in 4:
		var wadah := Control.new()
		wadah.custom_minimum_size = Vector2(138,212)
		deret.add_child(wadah)
		gambar(i,138,wadah).position.y = 62
		if arsip.opsi.Pion==1:
			gambar(14,88,wadah).position = Vector2(25,24)
		elif arsip.opsi.Pion==2:
			teks("★",41,wadah,EMAS).position = Vector2(51,62)
	var isi := panel()
	teks("Hiasan pion",35,isi,EMAS)
	deret = baris(isi)
	for i in 3:
		tombol(["Polos","Raja","Bintang"][i],atur.bind("Pion",i),deret,arsip.opsi.Pion==i,29)
	jarak(24)
	isi = panel()
	teks("Nuansa papan",35,isi,EMAS)
	for i in 3:
		tombol(["Senja Joglo","Kabut Biru","Cahaya Jingga"][i],atur.bind("Tema",i),isi,arsip.opsi.Tema==i)
	jarak(26)
	teks("Semua pilihan bisa langsung dipakai.",28,kolom,PUCAT)

func rekor() -> void:
	kepala("Statistik",buka.bind("beranda"))
	gambar(8,180)
	var isi := panel()
	teks("Peringkat lokal",39,isi,EMAS)
	if not arsip.rekor:
		teks("Selesaikan satu permainan untuk melihat peringkat di perangkat ini.",31,isi,PUCAT,true)
	else:
		var urutan := arsip.rekor.keys()
		urutan.sort_custom(func(a,b): return arsip.rekor[a].menang > arsip.rekor[b].menang)
		var judul := baris(isi,0)
		for kata in ["Nama","Menang","Main","Tangkap"]:
			teks(kata,26,judul,PUCAT)
		for orang in urutan:
			var catatan: Dictionary = arsip.rekor[orang]
			var deret := baris(isi,0)
			for nilai in [orang,catatan.menang,catatan.main,catatan.tangkap]:
				teks(str(nilai),26,deret,Color.WHITE,true)
		jarak(24)
		isi = panel()
		teks("Pemenang terakhir",34,isi,EMAS)
		for catatan in arsip.riwayat:
			teks(catatan,29,isi)
	jarak(22)
	teks("Peringkat dihitung dari kemenangan pemain manusia dengan nama yang sama.",27,kolom,PUCAT,true)

func aturan() -> void:
	kepala("Cara Bermain",buka.bind(asal))
	var isi := panel()
	for bagian in [
		["1   Keluar dari rumah","Lempar enam untuk mengeluarkan pion. Pilih pion bercahaya atau tombol nomornya."],
		["2   Kelilingi papan","Bergerak searah jarum jam. Mendarat di pion lawan mengirim semua pion lawan di sana ke rumah. Bintang melindungi setiap pion."],
		["3   Ambil bonus","Lempar lagi setelah mendapat enam, menangkap lawan, atau tiba di finis. Enam ketiga berturut-turut mengakhiri giliran tanpa langkah."],
		["4   Sampai di tengah","Masuk jalur warna sendiri dan capai tengah dengan angka tepat. Pemenang pertama membawa semua pion ke finis."],
		["Tentang permainan","Ludo Nusantara 1.0.0 dibuat dengan Godot. Permainan dan statistik disimpan di perangkat ini."],
		["Musik dan suara","Carefree — Kevin MacLeod (incompetech.com), CC BY 4.0. Efek suara Kenney, CC0. Huruf Baloo 2, SIL OFL."]]:
		teks(bagian[0],34,isi,EMAS)
		teks(bagian[1],29,isi,PUCAT,true)
		jarak(10,isi)
	tombol("Kembali",buka.bind(asal),isi,true)
