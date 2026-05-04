extends Node2D

@onready var dialog_cafe = get_node("cl_Dialog/DialogUI")
@onready var option1 = get_node("cl_Dialog/DialogUI/b_Option1")
@onready var playerTransition = get_node("TransitionScene/ani_BlackScreen")
@onready var playerButtons = get_node("cl_Dialog/DialogUI/ani_dialogButtons")
static var notDebug = true

func _ready() -> void:
	playerTransition.current_animation = "fade_out"
	option1.pressed.connect(_on_optionPressed)
	DialogLoader.dialogLoaded.connect(_on_dialogLoaded)
	DialogLoader.promptName.connect(_on_promptName)
	DialogLoader.animateButtons.connect(_on_animateButtons)
	DialogLoader.returnToTablet.connect(_on_returnToTablet)
	DialogLoader.dialogDayLoader()
	DialogLoader.cafeLoaded = true
	DialogLoader.cafeReady.emit()
		

func _input(event):
	# dialog: Input keys to go to next line/skip animation
	if event.is_action_pressed("next_line") && DialogLoader.endOfDialog == false:
		if dialog_cafe.visible:
			var _i: int = 0
			if DialogLoader.firstBox == true && _i == 0:
				_i = 1
				DialogLoader.firstBox = false
			if DialogLoader.animate_text:
				DialogLoader.skip_text_animation()
			else:
				if DialogLoader.dialog_index < len(DialogLoader.dialog_lines) - 1:
					DialogLoader.dialog_index += 1
					DialogLoader.process_current_line()
				else:
					DialogLoader.dialog_index += 1
					DialogLoader.process_current_line()
		else:
			pass
	if event.is_action_pressed("debug"):
		if notDebug:
			var t_DEBUG = %t_DEBUG
			var c_DEBUG = %c_DEBUG
			var _save: Dictionary = SaveManager.get_save_info(GameState.lastUsedSave)
			c_DEBUG.visible = true
			notDebug = false
			
			t_DEBUG.text = str(_save)
		else:
			var c_DEBUG = %c_DEBUG
			c_DEBUG.visible = false
			notDebug = true

func _on_tempsave_button_up() -> void:
	SaveManager.save_game(SaveManager.cur_slot)

func _on_optionPressed():
	OrderStringsGenerator.resetValues()
	%cl_Dialog.visible = false
	playerTransition.current_animation = "fade_in"
	await get_tree().create_timer(1.0).timeout
	DialogLoader.cafeLoaded = false
	get_tree().change_scene_to_file("res://scenes/kitchen.tscn")

func _on_le_name_edit_text_submitted(new_text: String) -> void:
	GameState.player_name = new_text
	SaveManager.save_game(SaveManager.cur_slot)
	DialogLoader.nameSubmitted.emit()
	DialogLoader.endOfDialog = false
	%cl_Dialog.visible = true
	%p_nameInput.visible = false

func _on_dialogLoaded():
	await get_tree().create_timer(1.0).timeout
	dialog_cafe.visible = true

func _on_promptName():
	%cl_Dialog.visible = false
	%p_nameInput.visible = true

func _on_animateButtons():
	print("????")
	playerButtons.current_animation = "button_appear"

func _on_returnToTablet():
	%cl_Dialog.visible = false
	GameState.day = str(GameState.day.to_int() + 1)
	SaveManager.save_game(SaveManager.cur_slot)
	playerTransition.current_animation = "fade_in"
	await get_tree().create_timer(1.0).timeout
	DialogLoader.cafeLoaded = false
	get_tree().change_scene_to_file("res://scenes/daystartmenu.tscn")