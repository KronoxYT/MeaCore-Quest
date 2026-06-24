extends State
class_name EnemyIdleState

func enter(_msg: Dictionary = {}):
	if player and player.animation_player:
		player.animation_player.play("idle")

func physics_update(delta: float):
	var enemy = player as BaseEnemy
	if not enemy:
		return
	enemy.velocity = Vector2.ZERO
	enemy.move_and_slide()

	if enemy.is_player_in_detection_range():
		state_machine.transition_to("ChaseState")
