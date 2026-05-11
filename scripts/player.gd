extends CharacterBody2D

@onready var camera: Camera2D = $Camera2D
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_area: Area2D = $AttackArea
@onready var sword_sprite: Sprite2D = $AttackArea/SwordSprite

@export var speed: float = 180.0
@export var max_health: int = 5

var is_persistent: bool = false
var is_attacking: bool = false
var attack_damage: int = 1
var health: int

var last_direction: String = "down"

func _ready():
	sword_sprite.visible = false
	
	z_index = 10
	GameManager.register_player(self)
	call_deferred("make_persistent")

	attack_area.monitoring = true
	attack_area.monitorable = true
	
	health = max_health
	play_idle_animation()

func make_persistent():
	if is_persistent:
		return
	
	is_persistent = true
	
	var tree = get_tree()
	
	if get_parent() != tree.root:
		reparent(tree.root)
	
	z_index = 10
	visible = true

func _process(_delta):
	if Input.is_action_just_pressed("attack") and not is_attacking:
		attack()

func _physics_process(_delta):
	var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")

	if dialogue_ui and dialogue_ui.is_open():
		stop_player()
		return

	if GameManager.ui_open:
		stop_player()
		return
		
	var direction = Vector2.ZERO

	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

	if direction != Vector2.ZERO:
		direction = direction.normalized()
		update_last_direction(direction)
		play_walk_animation()
	else:
		play_idle_animation()

	velocity = direction * speed
	move_and_slide()

func stop_player() -> void:
	velocity = Vector2.ZERO
	move_and_slide()
	play_idle_animation()

func update_last_direction(direction: Vector2) -> void:
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			last_direction = "right"
		else:
			last_direction = "left"
	else:
		if direction.y > 0:
			last_direction = "down"
		else:
			last_direction = "up"

func play_walk_animation() -> void:
	var animation_name = "walk_" + last_direction

	if animated_sprite.animation != animation_name:
		animated_sprite.play(animation_name)

func play_idle_animation() -> void:
	var animation_name = "idle_" + last_direction

	if animated_sprite.animation != animation_name:
		animated_sprite.play(animation_name)

func update_attack_direction() -> void:
	match last_direction:
		"down":
			attack_area.position = Vector2(0, 28)
			sword_sprite.rotation_degrees = 180

		"up":
			attack_area.position = Vector2(0, -28)
			sword_sprite.rotation_degrees = 0

		"left":
			attack_area.position = Vector2(-28, 0)
			sword_sprite.rotation_degrees = -90

		"right":
			attack_area.position = Vector2(28, 0)
			sword_sprite.rotation_degrees = 90

func attack() -> void:
	if not GameManager.get_flag("sword_repaired"):
		return

	is_attacking = true

	update_attack_direction()

	sword_sprite.visible = true

	await get_tree().physics_frame

	var bodies = attack_area.get_overlapping_bodies()
	var areas = attack_area.get_overlapping_areas()

	for body in bodies:
		if body == self:
			continue

		if body.has_method("take_damage"):
			body.take_damage(attack_damage)

	for area in areas:
		var parent = area.get_parent()

		if parent == self:
			continue

		if parent and parent.has_method("take_damage"):
			parent.take_damage(attack_damage)

	await get_tree().create_timer(0.15).timeout

	sword_sprite.visible = false

	await get_tree().create_timer(0.05).timeout

	is_attacking = false

func take_damage(amount: int) -> void:
	if health <= 0:
		return

	health -= amount

	if health <= 0:
		die()

func die() -> void:
	GameManager.boss_music_active = false
	velocity = Vector2.ZERO
	GameManager.ui_open = true

	set_physics_process(false)
	set_process(false)

	var game_over_ui = get_tree().get_first_node_in_group("game_over_ui")

	if game_over_ui:
		game_over_ui.show_game_over()
		
func reset_player() -> void:
	health = max_health
	visible = true
	set_physics_process(true)
	set_process(true)
	velocity = Vector2.ZERO
	sword_sprite.visible = false
	play_idle_animation()

func set_camera_limits(left: int, top: int, right: int, bottom: int) -> void:
	camera.limit_left = left
	camera.limit_top = top
	camera.limit_right = right
	camera.limit_bottom = bottom
