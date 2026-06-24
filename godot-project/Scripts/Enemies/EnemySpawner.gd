extends Node2D
class_name EnemySpawner

@export var enemy_scene: PackedScene
@export var spawn_interval: float = 5.0
@export var max_enemies: int = 10
@export var spawn_radius: float = 100.0
@export var auto_spawn: bool = true

var current_enemies: Array = []
var spawn_timer: float = 0.0

func _ready():
	if auto_spawn:
		_spawn_enemy()

func _process(delta: float):
	_clean_dead_enemies()
	spawn_timer += delta
	if spawn_timer >= spawn_interval and current_enemies.size() < max_enemies:
		spawn_timer = 0.0
		_spawn_enemy()

func _spawn_enemy():
	if not enemy_scene:
		return
	var enemy = enemy_scene.instantiate()
	var offset = Vector2(randf_range(-spawn_radius, spawn_radius), randf_range(-spawn_radius, spawn_radius))
	enemy.global_position = global_position + offset
	add_child(enemy)
	current_enemies.append(enemy)
	if GameEvents:
		GameEvents.emit_signal("enemy_spawned", enemy.name, enemy.enemy_name if enemy.has_method("get_enemy_name") else "unknown", enemy.global_position)

func _clean_dead_enemies():
	current_enemies = current_enemies.filter(func(e): return is_instance_valid(e))

func clear_all():
	for enemy in current_enemies:
		if is_instance_valid(enemy):
			enemy.queue_free()
	current_enemies.clear()
