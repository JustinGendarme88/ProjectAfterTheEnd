extends CanvasLayer

@onready var health_bar: TextureProgressBar = $Control/HealthBar

func _process(_delta: float) -> void:
	var main_menu = get_tree().get_first_node_in_group("main_menu")

	if main_menu and main_menu.visible:
		visible = false
		return

	if GameManager.player == null:
		visible = false
		return

	visible = true

	var player = GameManager.player

	health_bar.max_value = player.max_health
	health_bar.value = player.health
