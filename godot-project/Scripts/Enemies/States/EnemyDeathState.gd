extends State
class_name EnemyDeathState

func enter(_msg: Dictionary = {}):
	var enemy = player as BaseEnemy
	if not enemy:
		return
	enemy.velocity = Vector2.ZERO
	enemy.set_collision_layer_value(1, false)
	enemy.set_collision_mask_value(1, false)
	if enemy.animation_player:
		enemy.animation_player.play("death")
		enemy.animation_player.animation_finished.connect(_on_death_anim_done, CONNECT_ONE_SHOT)

func _on_death_anim_done(_anim_name: String):
	if player:
		player.queue_free()

func handle_input(_event: InputEvent):
	pass

func physics_update(_delta: float):
	if player:
		player.velocity = Vector2.ZERO
