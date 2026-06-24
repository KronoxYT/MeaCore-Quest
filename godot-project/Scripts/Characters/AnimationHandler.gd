extends Node
class_name AnimationHandler

@export var sprite_frames: SpriteFrames
@export var animation_speed: float = 10.0

var animation_name_map: Dictionary = {
	"idle": "idle",
	"run": "run",
	"attack": "attack",
	"hurt": "hurt",
	"death": "death",
	"dodge": "dodge",
	"skill1": "skill1",
	"skill2": "skill2",
	"skill3": "skill3",
	"skill4": "skill4"
}

func play(anim_name: String) -> void:
	if animation_name_map.has(anim_name) and sprite_frames:
		var actual_name = animation_name_map[anim_name]
		var anim_sprite = owner.find_child("AnimatedSprite2D", true, false)
		if anim_sprite and anim_sprite.has_method("play"):
			anim_sprite.play(actual_name)

func get_animation_list() -> Array:
	return animation_name_map.values()
