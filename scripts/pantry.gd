extends Control

func _on_b_hot_water_pressed() -> void:
	Drinkmanager.waterAdded.emit("hot")

func _on_b_shots_button_up() -> void:
	Drinkmanager.cupAdded.emit("shot")

func _on_b_hot_cups_button_up() -> void:
	Drinkmanager.cupAdded.emit("hot")

func _on_b_cold_cups_button_up() -> void:
	Drinkmanager.cupAdded.emit("cold")
