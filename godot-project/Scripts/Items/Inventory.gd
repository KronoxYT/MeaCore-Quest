extends Node
class_name Inventory

signal inventory_updated

@export var max_slots: int = 40

var items: Array = []
var gold: int = 0

func _ready():
	items.resize(max_slots)

func add_item(item: ItemResource, amount: int = 1) -> bool:
	if item.stackable:
		for i in range(items.size()):
			if items[i] and items[i].item_id == item.item_id:
				var current = items[i]
				if current.has("amount"):
					current.amount = min(current.amount + amount, item.max_stack)
					emit_signal("inventory_updated")
					return true

	for i in range(items.size()):
		if not items[i]:
			items[i] = {"item": item, "amount": amount}
			emit_signal("inventory_updated")
			return true

	return false

func remove_item(item_id: String, amount: int = 1) -> bool:
	for i in range(items.size()):
		if items[i] and items[i].item.item_id == item_id:
			items[i].amount -= amount
			if items[i].amount <= 0:
				items[i] = null
			emit_signal("inventory_updated")
			return true
	return false

func has_item(item_id: String) -> bool:
	for slot in items:
		if slot and slot.item.item_id == item_id:
			return true
	return false

func get_item_count(item_id: String) -> int:
	var count = 0
	for slot in items:
		if slot and slot.item.item_id == item_id:
			count += slot.amount
	return count

func add_gold(amount: int):
	gold += amount
	emit_signal("inventory_updated")

func remove_gold(amount: int) -> bool:
	if gold >= amount:
		gold -= amount
		emit_signal("inventory_updated")
		return true
	return false

func is_full() -> bool:
	for slot in items:
		if not slot:
			return false
	return true

func clear():
	items = []
	items.resize(max_slots)
	gold = 0
	emit_signal("inventory_updated")
