extends Resource
class_name ItemResource

enum ItemType { WEAPON, ARMOR, POTION, QUEST, MATERIAL, SKILL, ACCESSORY }

@export var item_id: String = ""
@export var item_name: String = ""
@export var item_type: ItemType = ItemType.MATERIAL
@export var description: String = ""
@export var icon_path: String = ""
@export var value: int = 0
@export var stackable: bool = true
@export var max_stack: int = 99
@export var effects: Dictionary = {}
