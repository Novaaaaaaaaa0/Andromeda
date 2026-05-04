extends Control

@onready var playerTransition = get_node("TransitionScene/ani_BlackScreen")
@onready var nameTitle = %l_nameTitle

func _ready() -> void:
	nameTitle.text = DialogLoader._saveInfo["player_name"]
	playerTransition.current_animation = "fade_out"

func _on_b_return_button_up() -> void:
	SaveManager.save_game(SaveManager.cur_slot)
	playerTransition.current_animation = "fade_in"
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://scenes/title-screen.tscn")


func _on_b_next_day_button_up() -> void:
	SaveManager.save_game(SaveManager.cur_slot)
	playerTransition.current_animation = "fade_in"
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://scenes/cafe.tscn")
