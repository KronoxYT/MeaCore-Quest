extends State
class_name HurtState

var hurt_finished: bool = false

func enter(msg: Dictionary = {}):
	hurt_finished = false
	player.velocity = Vector2.ZERO
	if player.animation_player:
		player.animation_player.play("hurt")
		player.animation_player.animation_finished.connect(_on_animation_finished, CONNECT_ONE_SHOT)

func _on_animation_finished(anim_name: String):
	if anim_name == "hurt":
		hurt_finished = true

func handle_input(_event: InputEvent):
	pass

func physics_update(delta: float):
	player.velocity = Vector2.ZERO
	player.move_and_slide()
	if hurt_finished:
		state_machine.transition_to("IdleState")
