@tool
extends Node2D
class_name LevelEditor

# LevelEditor.gd
# Herramienta de Editor de Niveles Integrada para Godot 4.7
# Usa @tool para funcionar dentro del editor y acelerar el flujo de trabajo.

enum PlacementMode { TILES, OBJECTS, NPCS, SPAWNS }

@export var placement_mode: PlacementMode = PlacementMode.TILES
@export var current_tile_id: int = 0
@export var object_scene: PackedScene
@export var npc_scene: PackedScene

# Asigna un TileMap o TileMapLayer (Godot 4.3+) en el inspector
@export var environment_map: Node

# Ejecuta logica en el editor cuando hay entradas
func _input(event):
	if not Engine.is_editor_hint(): return # Solo ejecutar en el editor
	
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var pos = get_global_mouse_position()
		_place_element(pos)

func _place_element(pos: Vector2):
	match placement_mode:
		PlacementMode.TILES:
			# Si usas TileMapLayer en Godot 4.7+
			if environment_map and environment_map.has_method("set_cell"):
				var cell_pos = environment_map.local_to_map(environment_map.to_local(pos))
				environment_map.set_cell(cell_pos, current_tile_id, Vector2i(0, 0))
				print("[LevelEditor] Tile placed at: ", cell_pos)
		PlacementMode.OBJECTS:
			if object_scene:
				var obj = object_scene.instantiate() as Node2D
				obj.global_position = pos
				add_child(obj)
				# Cambia el owner para que se guarde en la escena
				obj.owner = get_tree().edited_scene_root
				print("[LevelEditor] Object placed at: ", pos)
		PlacementMode.NPCS:
			if npc_scene:
				var npc = npc_scene.instantiate() as Node2D
				npc.global_position = pos
				add_child(npc)
				npc.owner = get_tree().edited_scene_root
				print("[LevelEditor] NPC placed at: ", pos)
		PlacementMode.SPAWNS:
			var marker = Marker2D.new()
			marker.global_position = pos
			marker.name = "SpawnPoint"
			add_child(marker)
			marker.owner = get_tree().edited_scene_root
			print("[LevelEditor] SpawnPoint placed at: ", pos)
