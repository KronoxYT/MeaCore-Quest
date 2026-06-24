extends Node
class_name State

var state_machine: StateMachine = null
var player: CharacterBody2D = null

func setup(p: CharacterBody2D):
	player = p

func handle_input(_event: InputEvent):
	pass

func update(_delta: float):
	pass

func physics_update(_delta: float):
	pass

func enter(_msg: Dictionary = {}):
	pass

func exit():
	pass
