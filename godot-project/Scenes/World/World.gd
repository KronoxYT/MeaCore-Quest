extends Node2D

var player_scene_map: Dictionary = {
	"warrior": preload("res://Scenes/Characters/Warrior.tscn"),
	"mage": preload("res://Scenes/Characters/Mage.tscn"),
	"archer": preload("res://Scenes/Characters/Archer.tscn"),
	"rogue": preload("res://Scenes/Characters/Rogue.tscn"),
	"paladin": preload("res://Scenes/Characters/Paladin.tscn"),
	"healer": preload("res://Scenes/Characters/Healer.tscn")
}

var player_instance: Player = null

@onready var spawn_point: Marker2D = $PlayerSpawn

func _ready():
	spawn_player()

func spawn_player():
	var game_manager = get_node_or_null("/root/GameManager")
	var class_key = game_manager.selected_class if game_manager else ""

	var scene = player_scene_map.get(class_key, player_scene_map.get("warrior"))
	if not scene:
		return

	player_instance = scene.instantiate()
	var spawn_pos = spawn_point.global_position if spawn_point else Vector2(400, 300)
	player_instance.global_position = spawn_pos
	add_child(player_instance)

	var hud = get_node_or_null("CanvasLayer/HUD")
	if hud and hud.has_method("setup"):
		hud.setup(player_instance)
