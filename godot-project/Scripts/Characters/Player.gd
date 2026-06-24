extends CharacterBody2D
class_name Player

@export var move_speed: float = 200.0
@export var max_health: int = 100
@export var max_mana: int = 50
@export var dodge_cooldown: float = 1.5

var health: int = max_health
var mana: int = max_mana
var current_class: String = ""
var dodge_cooldown_timer: float = 0.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var state_machine: StateMachine = $StateMachine
@onready var health_bar: ProgressBar = $UI/HealthBar
@onready var mana_bar: ProgressBar = $UI/ManaBar
@onready var combat_engine: Node = $CombatEngine
@onready var hitbox: Area2D = $Hitbox

func _ready():
	health = max_health
	mana = max_mana
	hitbox.area_entered.connect(_on_hitbox_area_entered)

func _process(delta: float):
	if dodge_cooldown_timer > 0:
		dodge_cooldown_timer -= delta
	if health_bar:
		health_bar.max_value = max_health
		health_bar.value = health
	if mana_bar:
		mana_bar.max_value = max_mana
		mana_bar.value = mana
	if health <= 0:
		state_machine.transition_to("DeathState")

func take_damage(amount: int, source = null):
	health = max(0, health - amount)
	if GameEvents:
		GameEvents.emit_signal("player_damaged", name, amount, source)
	if health > 0:
		state_machine.transition_to("HurtState")

func heal(amount: int):
	health = min(max_health, health + amount)
	if GameEvents:
		GameEvents.emit_signal("player_healed", name, amount)

func can_dodge() -> bool:
	return dodge_cooldown_timer <= 0.0

func _on_hitbox_area_entered(area: Area2D):
	if area.has_method("get_damage"):
		take_damage(area.get_damage())
