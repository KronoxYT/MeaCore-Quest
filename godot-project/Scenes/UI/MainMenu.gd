extends Control

@onready var play_button: Button = $MenuButtons/PlayButton
@onready var quit_button: Button = $MenuButtons/QuitButton

func _ready():
	play_button.pressed.connect(_on_play_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func _on_play_pressed():
	get_tree().change_scene_to_file("res://Scenes/UI/CharacterSelect.tscn")

func _on_quit_pressed():
	get_tree().quit()
