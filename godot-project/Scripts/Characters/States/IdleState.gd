extends State
class_name IdleState

func enter(_msg: Dictionary = {}):
	if player.animation_player:
		player.animation_player.play("idle")

func handle_input(event: InputEvent):
	if event.is_action_pressed("move_right") or event.is_action_pressed("move_left") or \
	   event.is_action_pressed("move_up") or event.is_action_pressed("move_down"):
		state_machine.transition_to("RunState")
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

func physics_update(_delta: float):
	player.velocity = Vector2.ZERO
	player.move_and_slide()
