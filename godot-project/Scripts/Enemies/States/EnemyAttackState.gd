extends State
class_name EnemyAttackState

var attack_finished: bool = false

func enter(_msg: Dictionary = {}):
	attack_finished = false
	var enemy = player as BaseEnemy
	if not enemy:
		return
	enemy.velocity = Vector2.ZERO
	if enemy.animation_player:
		enemy.animation_player.play("attack")
		enemy.animation_player.animation_finished.connect(_on_anim_finished, CONNECT_ONE_SHOT)
	enemy.attack_timer = enemy.attack_cooldown

func _on_anim_finished(anim_name: String):
	if anim_name == "attack":
		attack_finished = true
		var enemy = player as BaseEnemy
		if enemy and enemy.player_ref:
			enemy.player_ref.take_damage(enemy.damage, enemy)

func physics_update(delta: float):
	var enemy = player as BaseEnemy
	if not enemy:
		return
	enemy.velocity = Vector2.ZERO
	enemy.move_and_slide()
	if attack_finished:
		if enemy.is_player_in_detection_range():
			state_machine.transition_to("ChaseState")
		else:
			state_machine.transition_to("IdleState")
