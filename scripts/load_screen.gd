extends Control

@onready var _save1: Dictionary = SaveManager.get_save_info(0)
@onready var _save2: Dictionary 
@onready var _save3: Dictionary 

@onready var p1_playerName := %t1_PlayerName
@onready var p1_SaveNumber := %t1_SaveNumber
@onready var p1_DayData := %t1_DayData
@onready var p1_TimeData := %t1_TimeData

@onready var c1_Split = %c1_Split
@onready var c2_Split = %c2_Split
@onready var c3_Split = %c3_Split
@onready var t1_NewGame = %t1_NewGame
@onready var t2_NewGame = %t2_NewGame
@onready var t3_NewGame = %t3_NewGame

@onready var c_SaveOptions = %c_SaveOptions
@onready var c_SaveOptionsBg = %c_SaveOptionsBg
@onready var t_SaveOptionsTitle = %t_SaveOptionsTitle
@onready var b_SaveDelete = %b_SaveDelete
@onready var b_ExitSaveOptions = %b_ExitSaveOptions
@onready var currentSaveOptions : int

static var _confirmation := false
static var s1_Exists = false
static var s2_Exists = false
static var s3_Exists = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	c1_Split.visible = false
	c2_Split.visible = false
	c3_Split.visible = false
	t1_NewGame.visible = true
	t2_NewGame.visible = true
	t3_NewGame.visible = true
	c_SaveOptions.visible = false
	c_SaveOptionsBg.visible = false

	# Load Save 1
	var _path := SaveManager._get_path(0, "json")
	
	if not FileAccess.file_exists(_path):
		push_warning("SaveManager: No JSON save file found at " + _path)
	else:
		c1_Split.visible = true
		t1_NewGame.visible = false
		s1_Exists = true
		
		p1_playerName.text = _save1["player_name"]
		p1_SaveNumber.text = "Save #1"
		p1_DayData.text = ("Day " + str(_save1["day"]))
		p1_TimeData.text = ("Last saved on " + _timestampconverter(_save1["timestamp"]))
	
	# Load Save 2
	_path = SaveManager._get_path(1, "json")
		
	if not FileAccess.file_exists(_path):
		push_warning("SaveManager: No JSON save file found at " + _path)
	else:
		c2_Split.visible = true
		t2_NewGame.visible = false
		s2_Exists = true
		
		_save2 = SaveManager.get_save_info(1)
		var p2_playerName := %t2_PlayerName
		var p2_SaveNumber := %t2_SaveNumber
		var p2_DayData := %t2_DayData
		var p2_TimeData := %t2_TimeData
		
		p2_playerName.text = _save2["player_name"]
		p2_SaveNumber.text = "Save #2"
		p2_DayData.text = ("Day " + str(_save2["day"]))
		p2_TimeData.text = ("Last saved on " + _timestampconverter(_save2["timestamp"]))

	# Load Save 3
	_path = SaveManager._get_path(2, "json")

	if not FileAccess.file_exists(_path):
		push_warning("SaveManager: No JSON save file found at " + _path)
	else:
		c3_Split.visible = true
		t3_NewGame.visible = false
		s3_Exists = true
		
		_save3 = SaveManager.get_save_info(2)
		var p3_playerName := %t3_PlayerName
		var p3_SaveNumber := %t3_SaveNumber
		var p3_DayData := %t3_DayData
		var p3_TimeData := %t3_TimeData
		
		p3_playerName.text = _save3["player_name"]
		p3_SaveNumber.text = "Save #3"
		p3_DayData.text = ("Day " + str(_save3["day"]))
		p3_TimeData.text = ("Last saved on " + _timestampconverter(_save3["timestamp"]))

func _timestampconverter(data: Dictionary):
	# Convert day into integer, then a string, and add formal number ending
	match data["day"]:
		[1.0, 21.0, 31.0]:
			data["day"] = str(int(data["day"]))+"st"
		[2.0, 22.0]:
			data["day"] = str(int(data["day"]))+"nd"
		[3.0, 23.0]: 
			data["day"] = str(int(data["day"]))+"rd"
		_:
			data["day"] = str(int(data["day"]))+"th"

	# Convert month number into name
	match data["month"]:
		1.0:
			data["month"] = "Janurary"
		2.0:
			data["month"] = "Februrary"
		3.0:
			data["month"] = "March"
		4.0:
			data["month"] = "April"
		5.0:
			data["month"] = "May"
		6.0:
			data["month"] = "June"
		7.0:
			data["month"] = "July"
		8.0:
			data["month"] = "August"
		9.0:
			data["month"] = "September"
		10.0:
			data["month"] = "October"
		11.0:
			data["month"] = "November"
		12.0:
			data["month"] = "December"
	# Convert year into integer and then a string
	data["year"] = str(int(data["year"]))

	# Make 12-hour time, convert hour & minute into integers, then combine in a string
	if data["hour"] > 12.0:
		data["hour"] = data["hour"] - 12.0
		data["hour"] = int(data["hour"])
		data["12hour"] = "P.M."
	else:
		data["hour"] = int(data["hour"])
		data["12hour"] = "A.M."
		
	if data["minute"] < 10.0:
		data["minute"] = "0" + str(int(data["minute"]))
	else:
		data["minute"] = int(data["minute"])
		
	data["time"] = str(data["hour"]) + ":" + str(data["minute"])

	return data["month"] + " " + data["day"] + ", " + data["year"] + " at " + data["time"] + " " + data["12hour"]

func loadSaveOptions() -> void:
	c_SaveOptions.visible = true
	c_SaveOptionsBg.visible = true

func deleteSave(slot: int) -> void:
	if _confirmation == false:
		t_SaveOptionsTitle.text = "Are you sure?"
		b_SaveDelete.text = "Yes, Delete save."
		_confirmation = true
			
	elif _confirmation == true:
		SaveManager.delete_save(slot)
		if slot == 0:
			c1_Split.visible = false
			t1_NewGame.visible = true
			s1_Exists = false
		elif slot == 1:
			c2_Split.visible = false
			t2_NewGame.visible = true
			s2_Exists = false
		elif slot == 2:
			c3_Split.visible = false
			t3_NewGame.visible = true
			s3_Exists = false
		
		t_SaveOptionsTitle.text = "Save Options"
		b_SaveDelete.text = "Delete save"
		_confirmation = false
		c_SaveOptions.visible = false
		c_SaveOptionsBg.visible = false

func newSaveCheck() -> void:
	var checkSave: bool
	if GameState.lastUsedSave == 0:
		checkSave = s1_Exists
	elif GameState.lastUsedSave == 1:
		checkSave = s2_Exists
	elif GameState.lastUsedSaved == 2:
		checkSave = s3_Exists
	
	if checkSave:
		SaveManager._load_json(GameState.lastUsedSave)
		get_tree().change_scene_to_file("res://scenes/cafe.tscn")
		SaveManager.cur_slot = GameState.lastUsedSave
		print("Last used save: " + str(GameState.lastUsedSave))
	else:
		GameState.reset_game_state()
		SaveManager.save_game(GameState.lastUsedSave)
		get_tree().change_scene_to_file("res://scenes/cafe.tscn")
		print(GameState.lastUsedSave)

func _on_b_save_1_button_up() -> void:
	GameState.lastUsedSave = 0
	newSaveCheck()

func _on_b_save_2_button_up() -> void:
	GameState.lastUsedSave = 1
	newSaveCheck()

func _on_b_save_3_button_up() -> void:
	GameState.lastUsedSave = 2
	newSaveCheck()

func _on_b_1_options_button_up() -> void:
	loadSaveOptions()
	currentSaveOptions = 0

func _on_b_2_options_button_up() -> void:
	loadSaveOptions()
	currentSaveOptions = 1

func _on_b_3_options_button_up() -> void:
	loadSaveOptions()
	currentSaveOptions = 2

func _on_b_save_delete_button_up() -> void:
	if _confirmation == false:
		deleteSave(currentSaveOptions)
	elif _confirmation == true:
		deleteSave(currentSaveOptions)

func _on_b_exit_save_options_button_up() -> void:
	if _confirmation == true:
		t_SaveOptionsTitle.text = "Save Options"
		b_SaveDelete.text = "Delete save"
		_confirmation = false
	else:
		c_SaveOptions.visible = false
		c_SaveOptionsBg.visible = false
