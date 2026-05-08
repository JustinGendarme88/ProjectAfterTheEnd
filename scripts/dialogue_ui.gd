extends CanvasLayer

@onready var panel = $Panel
@onready var label = $Panel/Label

func _ready():
	panel.visible = false

func show_dialogue(text: String):
	panel.visible = true
	label.text = text

func hide_dialogue():
	panel.visible = false

func is_open() -> bool:
	return panel.visible
