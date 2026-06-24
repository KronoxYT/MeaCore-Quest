extends State
class_name SkillState

var skill_finished: bool = false
var skill_index: int = 0

func enter(msg: Dictionary = {}):
	skill_finished = false
	skill_index = msg.get("skill_index", 0)
	player.velocity = Vector2.ZERO

	var anim_name = "skill" + str(skill_index + 1)
	if player.animation_player and player.animation_player.has_animation(anim_name):
		player.animation_player.play(anim_name)
	else:
		skill_finished = true
		return

	player.animation_player.animation_finished.connect(_on_animation_finished, CONNECT_ONE_SHOT)

func _on_animation_finished(anim_name: String):
	if anim_name.begins_with("skill"):
		skill_finished = true

func handle_input(_event: InputEvent):
	pass

func physics_update(delta: float):
	player.velocity = Vector2.ZERO
	player.move_and_slide()
	if skill_finished:
		state_machine.transition_to("IdleState")
