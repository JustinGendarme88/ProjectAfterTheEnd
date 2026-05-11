extends CharacterBody2D

@export var max_health: int = 3
@export var contact_damage: int = 1
@export var damage_cooldown: float = 1.0
@export var move_speed: float = 60.0
@export var aggro_range: float = 100.0

var health: int
var can_damage_player: bool = true
var combat_started: bool = false

func _ready() -> void:
	health = max_health
	$AnimatedSprite2D.play("idle")
	print("Boss ready")

func _physics_process(_delta: float) -> void:
	if GameManager.player == null:
		return

	var distance_to_player = global_position.distance_to(GameManager.player.global_position)

	if distance_to_player <= aggro_range:
		start_combat()
		move_towards_player()
	else:
		velocity = Vector2.ZERO
		move_and_slide()

	if not can_damage_player:
		return

	if distance_to_player < 40:
		damage_player()

func start_combat() -> void:
	if combat_started:
		return

	combat_started = true
	GameManager.boss_music_active = true
	MusicManager.play_boss_music()

func move_towards_player() -> void:
	var direction = (GameManager.player.global_position - global_position).normalized()

	velocity = direction * move_speed
	move_and_slide()

func damage_player() -> void:
	if GameManager.player == null:
		return

	if GameManager.player.has_method("take_damage"):
		can_damage_player = false
		GameManager.player.take_damage(contact_damage)

		await get_tree().create_timer(damage_cooldown).timeout
		can_damage_player = true

func take_damage(amount: int) -> void:
	health -= amount
	print("Boss took damage. HP: ", health)

	if health <= 0:
		die()

func die() -> void:
	GameManager.set_flag("boss_defeated", true)
	GameManager.boss_music_active = false

	MusicManager.play_exploration_music()

	var quest_manager = get_tree().get_first_node_in_group("quest_manager")

	if quest_manager:
		quest_manager.set_current_objective("Return to Karlach.")

	queue_free()
