extends Control

func _on_b_whole_button_up() -> void:
	Drinkmanager.milkAdded.emit("whole")

func _on_b_2_percent_button_up() -> void:
	Drinkmanager.milkAdded.emit("2%")

func _on_b_almond_button_up() -> void:
	Drinkmanager.milkAdded.emit("almond")

func _on_b_oat_button_up() -> void:
	Drinkmanager.milkAdded.emit("oat")

func _on_b_skim_button_up() -> void:
	Drinkmanager.milkAdded.emit("skim")

func _on_b_coconut_button_up() -> void:
	Drinkmanager.milkAdded.emit("coconut")

func _on_b_soy_button_up() -> void:
	Drinkmanager.milkAdded.emit("soy")

func _on_b_cold_water_button_up() -> void:
	Drinkmanager.waterAdded.emit("cold")

func _on_b_ice_button_up() -> void:
	Drinkmanager.iceAdded.emit()
