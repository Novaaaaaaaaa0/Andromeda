extends Node

@onready var _settings = %Settings
@onready var _load = %LoadScreen
@onready var _titlescreen = %c_TitleOptions
@onready var playerTransition = get_node("TransitionScene/ani_BlackScreen")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	playerTransition.current_animation = "fade_out"
	SaveManager.load_game(GameState.lastUsedSave)

# Start game button
func _on_b_start_button_up() -> void:
	# Checks if there's any existing save games in any slot before switching scene
	# If not, creates a save game in slot 1
	if SaveManager.has_save(0):
		SaveManager.load_game(0)
	elif SaveManager.has_save(1):
		SaveManager.load_game(1)
	elif SaveManager.has_save(2):
		SaveManager.load_game(2)
	else:
		push_warning("SaveManager: No existing save data found; Created JSON save file in slot 1.")
		GameState.reset_game_state()
		SaveManager.save_game(0)

	playerTransition.current_animation = "fade_in"
	await get_tree().create_timer(1.0).timeout
	if DialogLoader._saveInfo["day"] == "1":
		get_tree().change_scene_to_file("res://scenes/cafe.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/daystartmenu.tscn")

# Options button
func _on_b_settings_button_up() -> void:
	_settings.visible = true
	_titlescreen.visible = false

# Load save button
func _on_b_load_button_up() -> void:
	_load.visible = true
	_titlescreen.visible = false

# Back button
func _on_b_back_button_up() -> void:
	if _settings.visible:
		_settings.visible = false
		_titlescreen.visible = true
	elif _load.visible:
		_load.visible = false
		_titlescreen.visible = true
