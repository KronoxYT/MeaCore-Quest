extends HBoxContainer
class_name SkillBarUI

var skill_slots: Array = []

func _ready():
	for child in get_children():
		if child is TextureButton:
			skill_slots.append(child)

func setup_skills(skill_icons: Array):
	for i in range(min(skill_icons.size(), skill_slots.size())):
		var slot = skill_slots[i]
		if slot is TextureButton:
			slot.texture_normal = skill_icons[i]

func update_cooldowns(cooldowns: Array):
	for i in range(min(cooldowns.size(), skill_slots.size())):
		var slot = skill_slots[i]
		if slot.has_method("set_cooldown"):
			slot.set_cooldown(cooldowns[i])
