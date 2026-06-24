extends State
class_name RunState

func enter(_msg: Dictionary = {}):
	if player.animation_player:
		player.animation_player.play("run")

func handle_input(event: InputEvent):
	if event.is_action_pressed("attack"):
		state_machine.transition_to("AttackState")
	if event.is_action_pressed("skill1") or event.is_action_pressed("skill2") or \
	   event.is_action_pressed("skill3") or event.is_action_pressed("skill4"):
		state_machine.transition_to("SkillState", {"skill_index": _get_skill_index(event)})
	if event.is_action_pressed("dodge"):
		state_machine.transition_to("DodgeState")

func _get_skill_index(event: InputEvent) -> int:
	if event.is_action_pressed("skill1"): return 0
	if event.is_action_pressed("skill2"): return 1
	if event.is_action_pressed("skill3"): return 2
	if event.is_action_pressed("skill4"): return 3
	return 0

func physics_update(delta: float):
	var input_dir = Vector2.ZERO
	if Input.is_action_pressed("move_right"): input_dir.x += 1
	if Input.is_action_pressed("move_left"): input_dir.x -= 1
	if Input.is_action_pressed("move_down"): input_dir.y += 1
	if Input.is_action_pressed("move_up"): input_dir.y -= 1

	input_dir = input_dir.normalized()
	player.velocity = input_dir * player.move_speed
	player.move_and_slide()

	if input_dir == Vector2.ZERO:
		state_machine.transition_to("IdleState")
	else:
		if player.sprite:
			if input_dir.x != 0:
				player.sprite.scale.x = -1 if input_dir.x < 0 else 1
