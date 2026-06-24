extends Node

enum GameState { MENU, CHARACTER_SELECT, LOADING, WORLD, COMBAT, PAUSED }

var current_state: int = GameState.MENU
var selected_class: String = ""
var player_data: Dictionary = {
	"name": "Hero",
	"level": 1,
	"experience": 0,
	"exp_to_next": 100,
	"health": 100,
	"max_health": 100,
	"mana": 50,
	"max_mana": 50,
	"gold": 0,
	"stats": {
		"strength": 5,
		"dexterity": 5,
		"intelligence": 5,
		"vitality": 5
	}
}

var class_data: Dictionary = {
	"warrior": {"display_name": "Guerrero", "base_hp": 150, "base_mp": 30, "strength": 10, "dexterity": 5, "intelligence": 2, "vitality": 8},
	"mage": {"display_name": "Mago", "base_hp": 80, "base_mp": 120, "strength": 2, "dexterity": 4, "intelligence": 12, "vitality": 3},
	"archer": {"display_name": "Arquero", "base_hp": 100, "base_mp": 60, "strength": 5, "dexterity": 10, "intelligence": 3, "vitality": 5},
	"rogue": {"display_name": "Pícaro", "base_hp": 90, "base_mp": 50, "strength": 6, "dexterity": 11, "intelligence": 3, "vitality": 4},
	"paladin": {"display_name": "Paladín", "base_hp": 140, "base_mp": 70, "strength": 8, "dexterity": 4, "intelligence": 4, "vitality": 9},
	"healer": {"display_name": "Sanador", "base_hp": 90, "base_mp": 110, "strength": 3, "dexterity": 4, "intelligence": 10, "vitality": 5}
}

var GameEvents: Node = null

func _ready():
	GameEvents = get_node("/root/GameEvents")

func select_class(class_key: String):
	if class_data.has(class_key):
		selected_class = class_key
		var cls = class_data[class_key]
		player_data.max_health = cls.base_hp
		player_data.health = cls.base_hp
		player_data.max_mana = cls.base_mp
		player_data.mana = cls.base_mp
		player_data.stats.strength = cls.strength
		player_data.stats.dexterity = cls.dexterity
		player_data.stats.intelligence = cls.intelligence
		player_data.stats.vitality = cls.vitality

func change_state(new_state: int):
	current_state = new_state
	if GameEvents:
		GameEvents.emit_signal("game_state_changed", new_state)

func add_experience(amount: int):
	player_data.experience += amount
	while player_data.experience >= player_data.exp_to_next:
		player_data.experience -= player_data.exp_to_next
		player_data.level += 1
		player_data.exp_to_next = int(player_data.exp_to_next * 1.5)
		if GameEvents:
			GameEvents.emit_signal("player_leveled_up", player_data.name, player_data.level)
	if GameEvents:
		GameEvents.emit_signal("experience_gained", player_data.name, amount)
