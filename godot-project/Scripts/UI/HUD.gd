extends CanvasLayer
class_name HUD

@onready var health_bar: ProgressBar = $HealthBarContainer/HealthBar
@onready var mana_bar: ProgressBar = $ManaBarContainer/ManaBar
@onready var exp_bar: ProgressBar = $ExpBarContainer/ExpBar
@onready var level_label: Label = $LevelLabel
@onready var gold_label: Label = $GoldLabel
@onready var skill_bar: Control = $SkillBar
@onready var minimap: TextureRect = $Minimap

var player_ref: Player = null

func _ready():
	var game_events = get_node_or_null("/root/GameEvents")
	if game_events:
		game_events.connect("player_leveled_up", _on_player_leveled_up)
		game_events.connect("experience_gained", _on_experience_gained)

func setup(player: Player):
	player_ref = player

func _process(_delta: float):
	if not player_ref:
		return
	health_bar.max_value = player_ref.max_health
	health_bar.value = player_ref.health
	mana_bar.max_value = player_ref.max_mana
	mana_bar.value = player_ref.mana

func update_exp(current: int, needed: int, level: int):
	exp_bar.max_value = needed
	exp_bar.value = current
	level_label.text = "Lv." + str(level)

func update_gold(amount: int):
	gold_label.text = str(amount)

func _on_player_leveled_up(_player_id, new_level):
	level_label.text = "Lv." + str(new_level)

func _on_experience_gained(_player_id, _amount):
	pass
