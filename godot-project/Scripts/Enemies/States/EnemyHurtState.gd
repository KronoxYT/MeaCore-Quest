extends State
class_name EnemyHurtState

var hurt_finished: bool = false

func enter(_msg: Dictionary = {}):
	hurt_finished = false
	var enemy = player as BaseEnemy
	if not enemy:
		return
	enemy.velocity = Vector2.ZERO
	if enemy.animation_player:
		enemy.animation_player.play("hurt")
		enemy.animation_player.animation_finished.connect(_on_anim_finished, CONNECT_ONE_SHOT)

func _on_anim_finished(anim_name: String):
	if anim_name == "hurt":
		hurt_finished = true

func physics_update(delta: float):
	var enemy = player as BaseEnemy
	if not enemy:
		return
	enemy.velocity = Vector2.ZERO
	enemy.move_and_slide()
	if hurt_finished:
		if enemy.is_player_in_detection_range() and enemy.player_ref:
			state_machine.transition_to("ChaseState")
		else:
			state_machine.transition_to("IdleState")
