extends Node

const SETTINGS_PATH: String = "user://settings.cfg"

# add various settings here. ex: var [NAME]: [TYPE] = [DATA]
var TestSetting1: bool = true

func _ready() -> void:
	load_settings()

# functions
func save_settings() -> void:
	var config := ConfigFile.new()

	config.set_value("testing", "TestSetting1", TestSetting1)

	var error := config.save(SETTINGS_PATH)
	if error != OK:
		push_error("SettingsManager: Failed to save settings: " + error_string(error))
	
func load_settings() -> void:
	var config := ConfigFile.new()

	var error := config.load(SETTINGS_PATH)
	if error != OK:
		return
	
	TestSetting1 = config.get_value("testing", "TestSetting1", true)