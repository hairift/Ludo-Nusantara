class_name Tampilan
extends Control

const EMAS := Color("ffdc71")
const PUCAT := Color("cde6ff")
const LAUT := Color("102f68")
var ikon: Array = []
var kolom: VBoxContainer
var gulir: ScrollContainer
var latar: TextureRect
var redup: ColorRect
var lebar: float
var tinggi: float
var suara := Suara.new()
var arsip := Arsip.new()

var sentuhan := -1
var awal_usap := 0.0
var posisi_awal := 0
var menggeser := false

# Tangani usapan sebelum panel dan tombol mengambil peristiwa sentuh.
func _input(peristiwa: InputEvent) -> void:
	if peristiwa is InputEventScreenTouch:
		if peristiwa.pressed and sentuhan == -1:
			sentuhan = peristiwa.index
			awal_usap = peristiwa.position.y
			posisi_awal = gulir.scroll_vertical
			menggeser = false
		elif not peristiwa.pressed and peristiwa.index == sentuhan:
			sentuhan = -1
	elif peristiwa is InputEventScreenDrag and peristiwa.index == sentuhan:
		var selisih: float = awal_usap - peristiwa.position.y
		if kolom.size.y > gulir.size.y + 1 and (menggeser or absf(selisih) > 12):
			menggeser = true
			gulir.scroll_vertical = posisi_awal + roundi(selisih)

func jalankan(aksi: Callable, kendali: Button) -> void:
	if not menggeser and kendali.is_inside_tree():
		suara.bunyi("ketuk")
		aksi.call_deferred()

func bangun() -> void:
	for i in 16:
		ikon.append(load("res://aset/%d-ikon.png" % i))
	var huruf := FontVariation.new()
	huruf.base_font = preload("res://aset/Baloo.ttf")
	huruf.variation_opentype = {TextServerManager.get_primary_interface().name_to_tag("wght"): 730}
	theme = Theme.new()
	theme.default_font = huruf
	theme.default_font_size = 32
	add_child(suara)
	suara.mulai(arsip.opsi)
	latar = TextureRect.new()
	add_child(latar)
	latar.texture = preload("res://aset/senja.webp")
	latar.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	latar.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	latar.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	redup = ColorRect.new()
	add_child(redup)
	redup.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	gulir = ScrollContainer.new()
	add_child(gulir)
	gulir.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	gulir.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_SHOW_NEVER
	gulir.follow_focus = true
	gulir.scroll_deadzone = 100000 if OS.has_feature("mobile") else 16

func kosong(halaman: String) -> void:
	if kolom:
		gulir.remove_child(kolom)
		kolom.queue_free()
	var batas := Rect2(Vector2.ZERO,size)
	if OS.has_feature("android"):
		var aman := DisplayServer.get_display_safe_area()
		var skala := size / Vector2(DisplayServer.window_get_size())
		if aman.has_area():
			batas = batas.intersection(Rect2(Vector2(aman.position)*skala,Vector2(aman.size)*skala))
	tinggi = batas.size.y - 36
	lebar = minf(batas.size.x-40, tinggi*0.68)
	gulir.position = batas.position + Vector2((batas.size.x-lebar)/2,18)
	gulir.size = Vector2(lebar,tinggi)
	gulir.scroll_vertical = 0
	kolom = VBoxContainer.new()
	kolom.add_theme_constant_override("separation",0)
	kolom.size_flags_horizontal = SIZE_EXPAND_FILL
	kolom.size_flags_vertical = SIZE_EXPAND_FILL
	kolom.alignment = BoxContainer.ALIGNMENT_CENTER
	gulir.add_child(kolom)
	redup.color = Color("091940",0.0 if halaman=="beranda" else (0.24 if halaman=="main" else 0.56))
	latar.modulate = [Color.WHITE,Color("87d7ff"),Color("ffc895")][arsip.opsi.Tema]

func bentuk(warna: Color, tepi: Color, radius := 28, dalam := 5) -> StyleBoxFlat:
	var gaya := StyleBoxFlat.new()
	gaya.bg_color = warna
	gaya.set_corner_radius_all(radius)
	gaya.set_border_width_all(2)
	gaya.border_color = tepi
	gaya.shadow_color = Color("021134a3")
	gaya.shadow_size = dalam
	gaya.shadow_offset = Vector2(0,dalam)
	gaya.content_margin_left = 10
	gaya.content_margin_right = 10
	return gaya

func jarak(nilai: float, induk: Control = kolom) -> void:
	var ruang := Control.new()
	ruang.custom_minimum_size.y = maxf(nilai,0)
	induk.add_child(ruang)

func baris(induk: Control = kolom, sela := 14) -> HBoxContainer:
	var wadah := HBoxContainer.new()
	wadah.add_theme_constant_override("separation",sela)
	wadah.alignment = BoxContainer.ALIGNMENT_CENTER
	induk.add_child(wadah)
	return wadah

func panel(induk: Control = kolom) -> VBoxContainer:
	var alas := PanelContainer.new()
	alas.mouse_filter = MOUSE_FILTER_PASS
	alas.add_theme_stylebox_override("panel",bentuk(Color("0c2452ee"),Color("749bd0")))
	induk.add_child(alas)
	alas.size_flags_horizontal = SIZE_EXPAND_FILL
	var pinggir := MarginContainer.new()
	alas.add_child(pinggir)
	for sisi in ["left","right","top","bottom"]:
		pinggir.add_theme_constant_override("margin_"+sisi,16)
	var isi := VBoxContainer.new()
	isi.add_theme_constant_override("separation",9)
	pinggir.add_child(isi)
	return isi

func teks(tulisan: String, ukuran := 32, induk: Control = kolom, warna := Color.WHITE, lipat := false) -> Label:
	var label := Label.new()
	label.text = tulisan
	label.add_theme_font_size_override("font_size",ukuran)
	label.add_theme_color_override("font_color",warna)
	label.add_theme_color_override("font_outline_color", Color("071e48"))
	label.add_theme_constant_override("outline_size",5)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.size_flags_horizontal = SIZE_EXPAND_FILL
	if lipat:
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	else:
		label.clip_text = true
	induk.add_child(label)
	return label

func gambar(nomor: int, besar: float, induk: Control = kolom, panjang := 0.0) -> TextureRect:
	var lukisan := TextureRect.new()
	lukisan.texture = ikon[nomor] if nomor >= 0 else preload("res://aset/logo.png")
	lukisan.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	lukisan.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	lukisan.custom_minimum_size = Vector2(panjang if panjang else besar,besar)
	lukisan.mouse_filter = MOUSE_FILTER_IGNORE
	induk.add_child(lukisan)
	return lukisan

func tombol(judul: String, aksi: Callable, induk: Control = kolom, utama := false, ukuran := 32, besar := 90, simbol := -1) -> Button:
	var kendali := Button.new()
	kendali.text = judul
	kendali.size_flags_horizontal = SIZE_EXPAND_FILL
	kendali.custom_minimum_size.y = besar
	kendali.focus_mode = FOCUS_NONE
	kendali.add_theme_font_size_override("font_size",ukuran)
	var dasar := Color("ffb52a") if utama else Color("164995")
	var garis := Color("fff19f") if utama else Color("72b7fa")
	var tinta := Color("402007") if utama else Color.WHITE
	for keadaan in ["normal","hover","pressed","disabled"]:
		var isi := dasar
		if keadaan == "pressed":
			isi = dasar.darkened(0.14)
		if keadaan == "hover":
			isi = dasar.lightened(0.08)
		var gaya := bentuk(isi,garis,mini(36,floori(besar/3.0)))
		gaya.border_width_top = 4
		gaya.border_width_bottom = 7
		kendali.add_theme_stylebox_override(keadaan,gaya)
	for jenis in ["font_color","font_hover_color","font_pressed_color","font_disabled_color"]:
		kendali.add_theme_color_override(jenis,tinta)
	if simbol >= 0:
		kendali.icon = ikon[simbol]
		kendali.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER if judul.is_empty() else HORIZONTAL_ALIGNMENT_LEFT
		kendali.add_theme_constant_override("icon_max_width",mini(besar-18,78))
		kendali.add_theme_constant_override("h_separation",12)
	if aksi.is_valid():
		kendali.pressed.connect(jalankan.bind(aksi,kendali))
	else:
		kendali.disabled = true
	induk.add_child(kendali)
	return kendali

func kepala(judul: String, kembali: Callable) -> void:
	var atas := baris()
	var mundur := tombol("‹",kembali,atas,false,56,88)
	mundur.custom_minimum_size.x = 88
	mundur.size_flags_horizontal = SIZE_SHRINK_CENTER
	teks(judul,46,atas)
	var ruang := Control.new()
	ruang.custom_minimum_size.x = 88
	atas.add_child(ruang)
	jarak(30)
