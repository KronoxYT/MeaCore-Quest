extends State
class_name DodgeState

var dodge_direction: Vector2 = Vector2.ZERO
var dodge_duration: float = 0.3
var dodge_speed_mult: float = 2.5
var timer: float = 0.0

func enter(msg: Dictionary = {}):
	timer = 0.0
	player.dodge_cooldown_timer = player.dodge_cooldown
	var input_dir = Vector2.ZERO
	if Input.is_action_pressed("move_right"): input_dir.x += 1
	if Input.is_action_pressed("move_left"): input_dir.x -= 1
	if Input.is_action_pressed("move_down"): input_dir.y += 1
	if Input.is_action_pressed("move_up"): input_dir.y -= 1

	dodge_direction = input_dir.normalized() if input_dir != Vector2.ZERO else Vector2.RIGHT * (1 if player.sprite.scale.x >= 0 else -1)
	player.set_collision_mask_value(1, false)
	if player.animation_player:
		player.animation_player.play("dodge")

func exit():
	player.set_collision_mask_value(1, true)

func handle_input(_event: InputEvent):
	pass

func physics_update(delta: float):
	timer += delta
	player.velocity = dodge_direction * player.move_speed * dodge_speed_mult
	player.move_and_slide()
	if timer >= dodge_duration:
		state_machine.transition_to("IdleState")
