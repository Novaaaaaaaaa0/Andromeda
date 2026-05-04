extends Control

signal animation_done

@onready var dialog_line = %te_Dialog
@onready var speaker_name = %te_Speaker
const ANIMATION_SPEED := 30
var current_characters := 0

func _ready() -> void:
	DialogLoader.changeDialog.connect(_on_changeDialog)
	DialogLoader.skipTextAnimation.connect(_on_skipTextAnimation)

func _process(delta):
	if DialogLoader.animate_text:
		if dialog_line.visible_ratio < 1:
			dialog_line.visible_ratio += (1.0/dialog_line.text.length() * ANIMATION_SPEED * delta)
			current_characters = dialog_line.visible_characters
		else:
			DialogLoader.animate_text = false
			animation_done.emit()

func _on_changeDialog(speaker: String, line: String):
	speaker_name.text = speaker
	current_characters = 0
	dialog_line.text = line
	dialog_line.visible_characters = 0
	if DialogLoader.firstBox == false:
		DialogLoader.animate_text = true
	elif DialogLoader.firstBox == true:
		await get_tree().create_timer(1.0).timeout
		DialogLoader.animate_text = true
	
func _on_skipTextAnimation():
	dialog_line.visible_ratio = 1
