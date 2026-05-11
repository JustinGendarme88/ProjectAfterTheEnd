extends CanvasLayer

@onready var restart_button = $ColorRect/CenterContainer/VBoxContainer/RestartButton
@onready var quit_button = $ColorRect/CenterContainer/VBoxContainer/QuitButton

func _ready() -> void:
	visible = false
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func show_game_over() -> void:
	visible = true
	GameManager.ui_open = true
	
func _on_restart_pressed() -> void:
	visible = false
	GameManager.reset_demo()
	await get_tree().process_frame
	GameManager.change_world("res://scenes/world01.tscn", "StartSpawn")

func _on_quit_pressed() -> void:
	get_tree().quit()
