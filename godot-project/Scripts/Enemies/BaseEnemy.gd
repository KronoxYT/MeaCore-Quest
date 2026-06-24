extends CharacterBody2D
class_name BaseEnemy

@export var enemy_name: String = "Enemy"
@export var max_health: int = 50
@export var damage: int = 10
@export var move_speed: float = 80.0
@export var experience_reward: int = 25
@export var gold_reward: int = 5
@export var detection_range: float = 200.0
@export var attack_range: float = 30.0
@export var attack_cooldown: float = 1.5

var health: int
var attack_timer: float = 0.0
var player_ref: Player = null

@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var state_machine: StateMachine = $StateMachine
@onready var health_bar: ProgressBar = $UI/HealthBar
@onready var hitbox: Area2D = $Hitbox

func _ready():
	health = max_health
	hitbox.area_entered.connect(_on_hit_area_entered)

func _process(delta: float):
	if attack_timer > 0:
		attack_timer -= delta
	if health <= 0:
		state_machine.transition_to("DeathState")
	if health_bar:
		health_bar.max_value = max_health
		health_bar.value = health

func take_damage(amount: int, source = null):
	health = max(0, health - amount)
	if GameEvents:
		GameEvents.emit_signal("enemy_damaged", name, amount)
	player_ref = source if source is Player else null
	if health > 0:
		state_machine.transition_to("HurtState")
	else:
		_die(source)

func _die(source):
	if GameEvents:
		GameEvents.emit_signal("enemy_died", name, source.name if source else "unknown")
	if source and source.has_method("add_experience"):
		source.add_experience(experience_reward)
	queue_free()

func _on_hit_area_entered(area: Area2D):
	if area.get_parent() is Player:
		player_ref = area.get_parent()

func is_player_in_detection_range() -> bool:
	if not player_ref:
		return false
	return global_position.distance_to(player_ref.global_position) <= detection_range

func is_player_in_attack_range() -> bool:
	if not player_ref:
		return false
	return global_position.distance_to(player_ref.global_position) <= attack_range

func can_attack() -> bool:
	return attack_timer <= 0.0 and is_player_in_attack_range()

func get_damage() -> int:
	return damage
