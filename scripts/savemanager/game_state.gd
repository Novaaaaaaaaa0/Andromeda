extends Node

static var lastUsedSave: int = 1

#Should contain all the data we will be saving
var player_name: String 
var day: String

# Default Values of the game; Fallback
const DEFAULTS: Dictionary = {
	"player_name": "Basil",
	"day": "1"
}

# Resets the save to default values
func reset_game_state() -> void:
	push_warning("GameState Manager: Resetting GameState to Default!")
	player_name = DEFAULTS["player_name"]
	day = DEFAULTS["day"]

func to_dict() -> Dictionary:
	return{
		"save_version": 1,
		"player_name": player_name,
		"day": day,
		"timestamp": Time.get_datetime_dict_from_system()
	}
	
func from_dict(data: Dictionary) -> void:
	player_name = data.get("player_name", DEFAULTS["player_name"])
	day = data.get("day", DEFAULTS["day"])
