class_name Suara
extends Node

var musik := AudioStreamPlayer.new()
var efek := AudioStreamPlayer.new()
var opsi: Dictionary

func mulai(pilihan: Dictionary) -> void:
	opsi = pilihan
	add_child(musik)
	add_child(efek)
	var lagu: AudioStreamMP3 = preload("res://audio/santai.mp3")
	lagu.loop = true
	musik.stream = lagu
	musik.volume_db = -19
	efek.volume_db = -7
	musik.play()
	atur()

func atur() -> void:
	musik.stream_paused = not opsi.Musik

func bunyi(nama: String) -> void:
	if opsi["Efek suara"]:
		efek.stream = load("res://audio/" + nama + ".ogg")
		efek.play()
	if opsi.Getaran and nama in ["tangkap", "menang", "tiba"] and OS.has_feature("android"):
		Input.vibrate_handheld(70)
