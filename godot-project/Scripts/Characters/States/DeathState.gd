extends State
class_name DeathState

func enter(msg: Dictionary = {}):
	player.velocity = Vector2.ZERO
	player.set_process(false)
	player.set_physics_process(false)
	if player.animation_player:
		player.animation_player.play("death")

func handle_input(_event: InputEvent):
	pass

func physics_update(_delta: float):
	player.velocity = Vector2.ZERO
