extends State
class_name ChaseState

func enter(_msg: Dictionary = {}):
	if player and player.animation_player:
		player.animation_player.play("run")

func physics_update(delta: float):
	var enemy = player as BaseEnemy
	if not enemy or not enemy.player_ref:
		state_machine.transition_to("IdleState")
		return

	var direction = (enemy.player_ref.global_position - enemy.global_position).normalized()
	enemy.velocity = direction * enemy.move_speed
	enemy.move_and_slide()

	if enemy.sprite:
		enemy.sprite.scale.x = -1 if direction.x < 0 else 1

	if enemy.can_attack():
		state_machine.transition_to("AttackState")
	elif not enemy.is_player_in_detection_range():
		state_machine.transition_to("IdleState")
