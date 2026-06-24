extends Node
class_name SaveManager

const SAVE_PATH: String = "user://save_data.dat"

func save_game(data: Dictionary) -> bool:
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if not file:
		push_error("SaveManager: No se pudo abrir el archivo para escritura")
		return false
	file.store_var(data)
	file.close()
	return true

func load_game() -> Dictionary:
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not file:
		return {}
	var data = file.get_var()
	file.close()
	return data

func save_player_data(game_manager: GameManager) -> bool:
	var data = {
		"player_name": game_manager.player_data.name,
		"level": game_manager.player_data.level,
		"experience": game_manager.player_data.experience,
		"health": game_manager.player_data.health,
		"max_health": game_manager.player_data.max_health,
		"mana": game_manager.player_data.mana,
		"max_mana": game_manager.player_data.max_mana,
		"gold": game_manager.player_data.gold,
		"stats": game_manager.player_data.stats.duplicate(),
		"selected_class": game_manager.selected_class
	}
	return save_game(data)

func load_player_data(game_manager: GameManager) -> bool:
	var data = load_game()
	if data.is_empty():
		return false
	game_manager.player_data.name = data.get("player_name", "Hero")
	game_manager.player_data.level = data.get("level", 1)
	game_manager.player_data.experience = data.get("experience", 0)
	game_manager.player_data.health = data.get("health", 100)
	game_manager.player_data.max_health = data.get("max_health", 100)
	game_manager.player_data.mana = data.get("mana", 50)
	game_manager.player_data.max_mana = data.get("max_mana", 50)
	game_manager.player_data.gold = data.get("gold", 0)
	game_manager.player_data.stats = data.get("stats", game_manager.player_data.stats)
	game_manager.selected_class = data.get("selected_class", "")
	return true

func delete_save() -> void:
	DirAccess.remove_absolute(SAVE_PATH)
