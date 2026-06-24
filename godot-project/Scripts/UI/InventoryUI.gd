extends Control
class_name InventoryUI

@onready var grid_container: GridContainer = $GridContainer
@onready var gold_label: Label = $GoldLabel
@onready var item_info: RichTextLabel = $ItemInfo

var inventory: Inventory = null
var slot_scene: PackedScene = preload("res://Scenes/UI/InventorySlot.tscn")

func _ready():
	visible = false

func open(inv: Inventory):
	inventory = inv
	visible = true
	refresh()
	if inventory:
		inventory.connect("inventory_updated", refresh)

func close():
	visible = false
	if inventory:
		if inventory.is_connected("inventory_updated", refresh):
			inventory.disconnect("inventory_updated", refresh)

func refresh():
	if not inventory:
		return
	for child in grid_container.get_children():
		child.queue_free()
	for i in range(inventory.items.size()):
		var slot_data = inventory.items[i]
		var slot = slot_scene.instantiate()
		grid_container.add_child(slot)
		if slot_data:
			slot.setup(slot_data.item, slot_data.amount, i)
		else:
			slot.set_empty()
	gold_label.text = "Oro: " + str(inventory.gold)

func _unhandled_input(event):
	if event.is_action_pressed("toggle_inventory"):
		visible = not visible
		get_viewport().set_input_as_handled()
