extends CanvasLayer

@onready var panel = $Panel
@onready var label = $Panel/Label

var speaker_name: String = ""
var dialogue_lines: Array = []
var current_line_index: int = 0
var can_advance: bool = false

var full_text: String = ""
var visible_characters_count: int = 0
var typing_speed: float = 0.02
var is_typing: bool = false

func _ready():
	panel.visible = false


func show_dialogue(name: String, lines: Array):
	speaker_name = name
	dialogue_lines = lines
	current_line_index = 0
	can_advance = false
	
	panel.visible = true
	start_typing(dialogue_lines[current_line_index])
	
	call_deferred("enable_advance")

func enable_advance():
	can_advance = true

func start_typing(text: String):
	full_text = text
	label.text = ""
	visible_characters_count = 0
	is_typing = true

func _process(delta):
	if panel.visible:
		if is_typing:
			type_text(delta)
		elif can_advance and Input.is_action_just_pressed("interact"):
			next_line()

func type_text(delta):
	if visible_characters_count < full_text.length():
		visible_characters_count += typing_speed * 60
		label.text = speaker_name + ":\n" + full_text.substr(0, int(visible_characters_count))
	else:
		label.text = speaker_name + ":\n" + full_text
		is_typing = false

func next_line():
	current_line_index += 1
	
	if current_line_index >= dialogue_lines.size():
		hide_dialogue()
	else:
		start_typing(dialogue_lines[current_line_index])

func hide_dialogue():
	panel.visible = false
	can_advance = false

func is_open() -> bool:
	return panel.visible
