extends ProgressBar
class_name HealthBar

@export var bar_color: Color = Color(0.8, 0.1, 0.1)
@export var background_color: Color = Color(0.2, 0.05, 0.05)
@export var smooth_fill: bool = true
@export var smooth_speed: float = 8.0

var target_value: float = 0.0

func _ready():
	if smooth_fill:
		target_value = value

func _process(delta: float):
	if not smooth_fill:
		return
	target_value = value
	value = move_toward(value, target_value, delta * smooth_speed * 10)
