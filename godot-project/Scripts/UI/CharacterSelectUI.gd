extends Control
class_name CharacterSelectUI

signal class_selected(class_key)

@onready var class_list: VBoxContainer = $MainContent/ClassPanel/ClassList
@onready var character_preview: TextureRect = $MainContent/PreviewPanel/CharacterPreview
@onready var preview_particles: GPUParticles2D = $MainContent/PreviewPanel/PreviewParticles
@onready var name_label: Label = $MainContent/InfoPanel/NameLabel
@onready var role_label: Label = $MainContent/InfoPanel/RoleLabel
@onready var difficulty_label: Label = $MainContent/InfoPanel/DifficultyLabel
@onready var description_label: Label = $MainContent/InfoPanel/DescriptionLabel
@onready var stats_container: VBoxContainer = $MainContent/InfoPanel/StatsContainer
@onready var skills_container: HBoxContainer = $MainContent/InfoPanel/SkillsContainer
@onready var confirm_button: Button = $BottomSection/ConfirmButton
@onready var back_button: Button = $BottomSection/BackButton

var selected_class: String = ""
var class_cards: Dictionary = {}
var card_tweens: Dictionary = {}

const SKILL_ICON_REGIONS := [
	Rect2(0.05, 0.15, 0.20, 0.30),
	Rect2(0.29, 0.15, 0.20, 0.30),
	Rect2(0.53, 0.15, 0.20, 0.30),
	Rect2(0.765, 0.15, 0.20, 0.30)
]

const SKILL_CLASS_ROWS := {
	"warrior": 0,
	"mage": 0,
	"archer": 0,
	"paladin": 1,
	"healer": 1,
	"rogue": 1
}

var class_info: Dictionary = {
	"warrior": {
		"name": "Guerrero", "role": "Tanque cuerpo a cuerpo", "difficulty": 2,
		"sprite": "res://Assets/Characters/warrior_animation_sheet.png",
		"portrait": "res://Assets/Portraits/warrior.png",
		"desc": "Maestro de las armas pesadas. Su resistencia en combate es legendaria, capaz de soportar los ataques más devastadores mientras protege a sus aliados.",
		"hp": 150, "mp": 30, "atk": 85, "def": 90, "spd": 40,
		"skills": [
			{"name": "Golpe Poderoso", "icon": null},
			{"name": "Postura Defensiva", "icon": null},
			{"name": "Grito de Guerra", "icon": null},
			{"name": "Tajo Devastador", "icon": null}
		],
		"particle_color": Color(1, 0.5, 0.1, 0.6)
	},
	"mage": {
		"name": "Mago", "role": "DPS mágico", "difficulty": 3,
		"sprite": "res://Assets/Characters/mage_animation_sheet.png",
		"portrait": "res://Assets/Portraits/mage.png",
		"desc": "Manipula las fuerzas arcanas para destruir a sus enemigos. Su poder es inmenso pero su fragilidad física lo obliga a mantener la distancia.",
		"hp": 80, "mp": 120, "atk": 95, "def": 20, "spd": 50,
		"skills": [
			{"name": "Bola de Fuego", "icon": null},
			{"name": "Explosión Arcana", "icon": null},
			{"name": "Escudo de Hielo", "icon": null},
			{"name": "Rayo", "icon": null}
		],
		"particle_color": Color(0.3, 0.5, 1, 0.6)
	},
	"archer": {
		"name": "Arquero", "role": "DPS a distancia", "difficulty": 2,
		"sprite": "res://Assets/Characters/archer_animation_sheet.png",
		"portrait": "res://Assets/Portraits/archer.png",
		"desc": "Experto en el arco, capaz de eliminar objetivos antes de que puedan acercarse. Su precisión letal lo convierte en un adversario temible.",
		"hp": 100, "mp": 60, "atk": 80, "def": 30, "spd": 90,
		"skills": [
			{"name": "Flecha Precisa", "icon": null},
			{"name": "Lluvia de Flechas", "icon": null},
			{"name": "Disparo Rápido", "icon": null},
			{"name": "Marca del Cazador", "icon": null}
		],
		"particle_color": Color(0.2, 0.9, 0.3, 0.6)
	},
	"rogue": {
		"name": "Pícaro", "role": "Asesino sigiloso", "difficulty": 3,
		"sprite": "res://Assets/Characters/rogue_animation_sheet.png",
		"portrait": "res://Assets/Portraits/rogue.png",
		"desc": "Maestro de las sombras. Ataca desde el sigilo con velocidad letal y desaparece antes de que sus enemigos puedan reaccionar.",
		"hp": 90, "mp": 50, "atk": 90, "def": 20, "spd": 100,
		"skills": [
			{"name": "Apuñalar", "icon": null},
			{"name": "Sigilo", "icon": null},
			{"name": "Golpe Veloz", "icon": null},
			{"name": "Sombra Letal", "icon": null}
		],
		"particle_color": Color(0.5, 0.1, 0.8, 0.6)
	},
	"paladin": {
		"name": "Paladín", "role": "Tanque de apoyo", "difficulty": 2,
		"sprite": "res://Assets/Characters/paladin_animation_sheet.png",
		"portrait": "res://Assets/Portraits/paladin.png",
		"desc": "Guerrero sagrado que canaliza la luz divina. Equilibrio perfecto entre defensa y apoyo, protege a su equipo mientras castiga a los enemigos.",
		"hp": 140, "mp": 70, "atk": 65, "def": 85, "spd": 35,
		"skills": [
			{"name": "Golpe Sagrado", "icon": null},
			{"name": "Escudo de Luz", "icon": null},
			{"name": "Aura Divina", "icon": null},
			{"name": "Castigo", "icon": null}
		],
		"particle_color": Color(1, 0.85, 0.2, 0.6)
	},
	"healer": {
		"name": "Sanador", "role": "Soporte", "difficulty": 1,
		"sprite": "res://Assets/Characters/healer_animation_sheet.png",
		"portrait": "res://Assets/Portraits/healer.png",
		"desc": "Experto en artes de restauración. Mantiene a su equipo con vida contra toda adversidad, canalizando energías renovadoras.",
		"hp": 90, "mp": 110, "atk": 25, "def": 35, "spd": 55,
		"skills": [
			{"name": "Curación", "icon": null},
			{"name": "Escudo Sagrado", "icon": null},
			{"name": "Purificación", "icon": null},
			{"name": "Renacimiento", "icon": null}
		],
		"particle_color": Color(0.2, 0.9, 0.6, 0.6)
	}
}

func _ready():
	confirm_button.disabled = true
	confirm_button.pressed.connect(_on_confirm_pressed)
	back_button.pressed.connect(_on_back_pressed)
	_create_class_cards()
	_on_class_button_pressed("warrior")

func _create_class_cards():
	var idx = 0
	for class_key in class_info.keys():
		var info = class_info[class_key]

		var card = Panel.new()
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		card.custom_minimum_size = Vector2(0, 55)
		card.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		card.connect("gui_input", _on_card_gui_input.bind(class_key))
		card.connect("mouse_entered", _on_card_mouse_entered.bind(class_key))
		card.connect("mouse_exited", _on_card_mouse_exited.bind(class_key))

		var hbox = HBoxContainer.new()
		hbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		card.add_child(hbox)

		var icon_label = Label.new()
		icon_label.custom_minimum_size = Vector2(40, 50)
		icon_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		icon_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		icon_label.add_theme_font_size_override("font_size", 20)
		icon_label.text = _get_class_icon(class_key)
		hbox.add_child(icon_label)

		var vbox = VBoxContainer.new()
		vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		hbox.add_child(vbox)

		var name_lbl = Label.new()
		name_lbl.add_theme_font_size_override("font_size", 15)
		name_lbl.add_theme_color_override("font_color", Color(0.95, 0.9, 0.8, 1))
		name_lbl.text = info.name
		vbox.add_child(name_lbl)

		var role_lbl = Label.new()
		role_lbl.add_theme_font_size_override("font_size", 11)
		role_lbl.add_theme_color_override("font_color", Color(0.6, 0.6, 0.7, 1))
		role_lbl.text = info.role
		vbox.add_child(role_lbl)

		card.modulate = Color(0.4, 0.4, 0.5, 0.6) if idx > 0 else Color(1, 1, 1, 1)
		card_tweens[class_key] = null
		class_cards[class_key] = card
		class_list.add_child(card)
		idx += 1

func _get_class_icon(key: String) -> String:
	match key:
		"warrior": return "⚔"
		"mage": return "🔮"
		"archer": return "🏹"
		"rogue": return "🗡"
		"paladin": return "🛡"
		"healer": return "💫"
	return "?"

func _get_skill_sheet(class_key: String) -> String:
	match class_key:
		"warrior", "paladin":
			return "res://Assets/Skills/warrior_paladin_skills.png"
		"archer", "rogue":
			return "res://Assets/Skills/archer_rogue_skills.png"
		"mage", "healer":
			return "res://Assets/Skills/mage_healer_skills.png"
	return ""

func _get_skill_icons(class_key: String) -> Array:
	var sheet_path = _get_skill_sheet(class_key)
	var sheet_texture: Texture2D = load(sheet_path) if sheet_path else null
	if not sheet_texture:
		return []

	var texture_size = sheet_texture.get_size()
	var row_offset = 0.485 if SKILL_CLASS_ROWS.get(class_key, 0) == 1 else 0.0
	var icons: Array = []

	for region in SKILL_ICON_REGIONS:
		var atlas_texture = AtlasTexture.new()
		atlas_texture.atlas = sheet_texture
		atlas_texture.region = Rect2(
			region.position.x * texture_size.x,
			(region.position.y + row_offset) * texture_size.y,
			region.size.x * texture_size.x,
			region.size.y * texture_size.y
		)
		icons.append(atlas_texture)

	return icons

func _on_card_gui_input(event: InputEvent, class_key: String):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_on_class_button_pressed(class_key)

func _on_card_mouse_entered(class_key: String):
	var card = class_cards[class_key]
	if card_tweens[class_key] and card_tweens[class_key].is_valid():
		card_tweens[class_key].kill()
	var tween = create_tween().set_ease(Tween.EASE_OUT).set_parallel(true)
	tween.tween_property(card, "scale", Vector2(1.05, 1.05), 0.15)
	tween.tween_property(card, "modulate", Color(1, 1, 1, 1), 0.15)
	card_tweens[class_key] = tween

func _on_card_mouse_exited(class_key: String):
	if selected_class == class_key:
		return
	var card = class_cards[class_key]
	if card_tweens[class_key] and card_tweens[class_key].is_valid():
		card_tweens[class_key].kill()
	var tween = create_tween().set_ease(Tween.EASE_OUT).set_parallel(true)
	tween.tween_property(card, "scale", Vector2(1, 1), 0.15)
	tween.tween_property(card, "modulate", Color(0.4, 0.4, 0.5, 0.6), 0.15)
	card_tweens[class_key] = tween

func _on_class_button_pressed(class_key: String):
	selected_class = class_key
	confirm_button.disabled = false
	var info = class_info[class_key]

	for key in class_cards.keys():
		var card = class_cards[key]
		if key == class_key:
			card.modulate = Color(1, 1, 1, 1)
			card.add_theme_stylebox_override("panel", _get_selected_style())
		else:
			card.modulate = Color(0.4, 0.4, 0.5, 0.6)
			card.remove_theme_stylebox_override("panel")

	var texture = load(info.portrait) if ResourceLoader.exists(info.portrait) else null
	if not texture and ResourceLoader.exists(info.sprite):
		texture = load(info.sprite)
	if texture:
		character_preview.texture = texture
		if character_preview.material and character_preview.material is ShaderMaterial:
			character_preview.material.set("shader_parameter/color", info.particle_color)

	_update_particles(info)
	name_label.text = info.name
	role_label.text = info.role
	var stars = ""
	for i in range(3):
		stars += "★" if i < info.difficulty else "☆"
	difficulty_label.text = "Dificultad: " + stars
	description_label.text = info.desc
	_update_stats(info)
	_update_skills(info, class_key)

func _get_selected_style():
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.15, 0.12, 0.25, 0.8)
	style.border_width_left = 2
	style.border_width_right = 2
	style.border_width_top = 2
	style.border_width_bottom = 2
	style.border_color = Color(1, 0.84, 0.2, 0.8)
	return style

func _update_particles(info: Dictionary):
	var material = ParticleProcessMaterial.new()
	material.color = info.particle_color
	material.gravity = Vector3(0.0, -20.0, 0.0)
	material.direction = Vector3(0.0, -1.0, 0.0)
	material.spread = 180.0
	material.initial_velocity_min = 10.0
	material.initial_velocity_max = 30.0
	material.scale_min = 0.5
	material.scale_max = 1.5
	material.lifetime_randomness = 0.5
	preview_particles.process_material = material
	preview_particles.restart()

func _update_stats(info: Dictionary):
	for child in stats_container.get_children():
		child.queue_free()

	var stat_list = [
		{"label": "HP", "value": info.hp, "max": 150, "color": Color(1, 0.2, 0.2)},
		{"label": "MANA", "value": info.mp, "max": 120, "color": Color(0.2, 0.4, 1)},
		{"label": "ATAQUE", "value": info.atk, "max": 100, "color": Color(1, 0.6, 0.1)},
		{"label": "DEFENSA", "value": info.def, "max": 100, "color": Color(0.3, 0.8, 1)},
		{"label": "VELOCIDAD", "value": info.spd, "max": 100, "color": Color(0.2, 1, 0.4)}
	]

	for stat in stat_list:
		var stat_row = HBoxContainer.new()
		stat_row.custom_minimum_size = Vector2(0, 18)
		stat_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL

		var lbl = Label.new()
		lbl.custom_minimum_size = Vector2(80, 0)
		lbl.add_theme_font_size_override("font_size", 11)
		lbl.add_theme_color_override("font_color", Color(0.8, 0.8, 0.85, 1))
		lbl.text = stat.label
		stat_row.add_child(lbl)

		var bar = ProgressBar.new()
		bar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		bar.custom_minimum_size = Vector2(0, 14)
		bar.max_value = stat.max
		bar.value = stat.value
		bar.show_percentage = false

		var style_filled = StyleBoxFlat.new()
		style_filled.bg_color = stat.color
		style_filled.corner_radius_top_left = 3
		style_filled.corner_radius_top_right = 3
		style_filled.corner_radius_bottom_left = 3
		style_filled.corner_radius_bottom_right = 3
		bar.add_theme_stylebox_override("fill", style_filled)

		var style_bg = StyleBoxFlat.new()
		style_bg.bg_color = Color(0.1, 0.08, 0.15, 0.8)
		style_bg.corner_radius_top_left = 3
		style_bg.corner_radius_top_right = 3
		style_bg.corner_radius_bottom_left = 3
		style_bg.corner_radius_bottom_right = 3
		bar.add_theme_stylebox_override("background", style_bg)

		stat_row.add_child(bar)

		var val_lbl = Label.new()
		val_lbl.custom_minimum_size = Vector2(30, 0)
		val_lbl.add_theme_font_size_override("font_size", 11)
		val_lbl.add_theme_color_override("font_color", Color(0.8, 0.8, 0.85, 1))
		val_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		val_lbl.text = str(stat.value)
		stat_row.add_child(val_lbl)

		stats_container.add_child(stat_row)

func _update_skills(info: Dictionary, class_key: String = ""):
	for child in skills_container.get_children():
		child.queue_free()

	var skill_icons = _get_skill_icons(class_key)
	var skill_index = 0

	for skill in info.skills:
		var vbox = VBoxContainer.new()
		vbox.custom_minimum_size = Vector2(80, 85)
		vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL

		var icon = TextureRect.new()
		icon.custom_minimum_size = Vector2(48, 48)
		icon.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.modulate = Color(0.6, 0.5, 0.8, 0.8)

		var skill_icon = skill.icon if skill.icon != null else null
		if skill_icon == null and skill_index < skill_icons.size():
			skill_icon = skill_icons[skill_index]
		if skill_icon:
			icon.texture = skill_icon
		vbox.add_child(icon)

		var name_lbl = Label.new()
		name_lbl.add_theme_font_size_override("font_size", 9)
		name_lbl.add_theme_color_override("font_color", Color(0.7, 0.7, 0.8, 1))
		name_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		name_lbl.text = skill.name
		vbox.add_child(name_lbl)

		skills_container.add_child(vbox)
		skill_index += 1

func _on_confirm_pressed():
	if selected_class != "":
		var game_manager = get_node_or_null("/root/GameManager")
		if game_manager:
			game_manager.select_class(selected_class)
		emit_signal("class_selected", selected_class)
		get_tree().change_scene_to_file("res://Scenes/World/World.tscn")

func _on_back_pressed():
	get_tree().change_scene_to_file("res://Scenes/Main/LoginScreen.tscn")
