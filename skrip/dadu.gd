class_name Dadu
extends Control

var nilai := 1

func _draw() -> void:
	var alas := StyleBoxFlat.new()
	alas.bg_color = Color("fff5dd")
	alas.set_corner_radius_all(12)
	alas.set_border_width_all(3)
	alas.border_color = Color("ce9e66")
	draw_style_box(alas,Rect2(Vector2.ZERO,size))
	var titik := []
	if nilai % 2:
		titik.append(Vector2(0.5,0.5))
	if nilai >= 2:
		titik.append_array([Vector2(0.25,0.25),Vector2(0.75,0.75)])
	if nilai >= 4:
		titik.append_array([Vector2(0.25,0.75),Vector2(0.75,0.25)])
	if nilai == 6:
		titik.append_array([Vector2(0.25,0.5),Vector2(0.75,0.5)])
	for posisi in titik:
		draw_circle(posisi*size,5.6,Color("15203b"),true,-1,true)
