extends Node

@onready var music_player: AudioStreamPlayer = AudioStreamPlayer.new()

var menu_music = preload("res://audio/music/menu/main_menu_theme.wav")
var exploration_music = preload("res://audio/music/exploration/exploration3.ogg")
var boss_music = preload("res://audio/music/boss/boss_theme.mp3")

func _ready() -> void:
	add_child(music_player)
	music_player.bus = "Master"

func play_menu_music() -> void:
	play_music(menu_music)

func play_exploration_music() -> void:
	play_music(exploration_music)

func play_boss_music() -> void:
	print("Boss music requested")
	play_music(boss_music)

func stop_music() -> void:
	music_player.stop()

func play_music(stream: AudioStream) -> void:
	if stream == null:
		print("Music stream is null")
		return

	if music_player.stream == stream and music_player.playing:
		print("Music already playing")
		return

	print("Playing music: ", stream.resource_path)
	music_player.stream = stream
	music_player.play()
