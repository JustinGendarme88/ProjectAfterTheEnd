extends CanvasLayer

signal dialogue_finished

@onready var panel = $Panel
@onready var label = $Panel/Label

@onready var choices_container = $Panel/ChoicesContainer
@onready var choice_button_1 = $Panel/ChoicesContainer/ChoiceButton1
@onready var choice_button_2 = $Panel/ChoicesContainer/ChoiceButton2
@onready var text_sound_player: AudioStreamPlayer = $AudioStreamPlayer

var speaker_name: String = ""
var dialogue_lines: Array = []
var current_line_index: int = 0
var can_advance: bool = false

var full_text: String = ""
var visible_characters_count: float = 0.0
var typing_speed: float = 0.02
var is_typing: bool = false
var sound_timer: float = 0.0
var sound_interval: float = 0.06

var current_choice_callback = null

func _ready():
	panel.visible = false
	choices_container.visible = false

	choice_button_1.pressed.connect(_on_choice_1_pressed)
	choice_button_2.pressed.connect(_on_choice_2_pressed)

func show_dialogue(name: String, lines: Array):
	close_other_ui()
	GameManager.ui_open = true
	
	speaker_name = name
	dialogue_lines = lines
	current_line_index = 0
	can_advance = false
	
	choices_container.visible = false
	panel.visible = true
	
	start_typing(dialogue_lines[current_line_index])
	call_deferred("enable_advance")

func enable_advance():
	can_advance = true

func start_typing(text: String):
	full_text = text
	label.text = ""
	visible_characters_count = 0.0
	is_typing = true
	sound_timer = 0.0

	if text_sound_player.playing:
		text_sound_player.stop()

func _process(delta):
	if panel.visible:
		if is_typing:
			type_text(delta)
		elif can_advance and Input.is_action_just_pressed("interact"):
			next_line()

func type_text(delta):
	if visible_characters_count < full_text.length():
		visible_characters_count += typing_speed * 60.0

		var visible_text = full_text.substr(0, int(visible_characters_count))
		label.text = speaker_name + ":\n" + visible_text

		sound_timer -= delta

		if sound_timer <= 0.0:
			play_text_sound()
			sound_timer = sound_interval
	else:
		label.text = speaker_name + ":\n" + full_text
		is_typing = false

		if text_sound_player.playing:
			text_sound_player.stop()

func next_line():
	current_line_index += 1
	
	if current_line_index >= dialogue_lines.size():
		hide_dialogue()
	else:
		start_typing(dialogue_lines[current_line_index])

func hide_dialogue():
	panel.visible = false
	can_advance = false
	is_typing = false
	GameManager.ui_open = false
	dialogue_finished.emit()

func is_open() -> bool:
	return panel.visible or choices_container.visible
	
func show_choices(choice_1_text: String, choice_2_text: String, callback):
	panel.visible = true
	label.visible = false
	choices_container.visible = true

	choice_button_1.text = choice_1_text
	choice_button_2.text = choice_2_text

	current_choice_callback = callback

func _on_choice_1_pressed():
	label.visible = true
	choices_container.visible = false

	if current_choice_callback:
		current_choice_callback.call(0)

func _on_choice_2_pressed():
	label.visible = true
	choices_container.visible = false

	if current_choice_callback:
		current_choice_callback.call(1)

func play_text_sound() -> void:
	if text_sound_player.stream == null:
		return

	text_sound_player.stop()
	text_sound_player.play()

func close_other_ui() -> void:
	var inventory_ui = get_tree().get_first_node_in_group("inventory_ui")
	
	if inventory_ui:
		inventory_ui.visible = false
		
		if "is_open" in inventory_ui:
			inventory_ui.is_open = false

	var quest_ui = get_tree().get_first_node_in_group("quest_ui")
	
	if quest_ui and quest_ui.has_method("close_journal"):
		quest_ui.close_journal()
