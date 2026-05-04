extends Node

# Emitted when the game is successfully saved/loaded, with a slot number attached
signal game_saved(slot: int)
signal game_loaded(slot: int)

const SAVE_DIR: String = "user://saves/"
const MAX_SLOTS: int = 3
const CURRENT_SAVE_VERSION: int = 1
var cur_slot: int

func _ready() -> void:
	# Confirms the directory for saves exists
	DirAccess.make_dir_recursive_absolute(SAVE_DIR)
	
func save_game(slot: int) -> void:
	_save_json(slot)
	game_saved.emit(slot)

func load_game(slot: int) -> bool:
	var success: bool = false
	success = _load_json(slot)
	if success:
		game_loaded.emit(slot)
		cur_slot = slot
		GameState.lastUsedSave = (slot)

	return success
	
func has_save(slot: int) -> bool:
	return FileAccess.file_exists(_get_path(slot, "json"))

func get_save_info(slot: int) -> Dictionary:
	var path := _get_path(slot, "json")
	if FileAccess.file_exists(path):
		var file := FileAccess.open(path, FileAccess.READ)
		if file:
			var data = JSON.parse_string(file.get_as_text())
			if data is Dictionary:
				return{"player_name": data.get("player_name", ""), "day": data.get("day", ""), "timestamp": data.get("timestamp", "")}
			else:
				return(GameState.DEFAULTS)
		else:
			return(GameState.DEFAULTS)
	else:
		return(GameState.DEFAULTS)

func delete_save(slot: int) -> void:
	var path := _get_path(slot, "json")
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)

func _get_path(slot: int, extension: String) -> String:
	return SAVE_DIR + "slot_%d.%s" % [slot, extension]

func _save_json(slot: int) -> void:
	var data: Dictionary = GameState.to_dict()
	var json_string: String = JSON.stringify(data, " ")
	
	var file := FileAccess.open(_get_path(slot, "json"), FileAccess.WRITE)
	if file == null:
		push_error("SaveManager: Failed to open JSON file for writing: " + error_string(FileAccess.get_open_error()))
		return
	
	file.store_string(json_string)

func _load_json(slot: int) -> bool:
	var path := _get_path(slot, "json")

	if not FileAccess.file_exists(path):
		push_warning("SaveManager: No JSON save file found at " + path)
		return false

	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("SaveManager: Failed to open JSON file for reading: " + error_string(FileAccess.get_open_error()))
		return false

	var json_string: String = file.get_as_text()
	var data = JSON.parse_string(json_string)

	if data == null or not data is Dictionary:
		push_error("SaveManager: Failed to parse JSON save file")
		return false

	GameState.from_dict(data)
	return true
