extends Node2D

# BUTTONS

func _on_b_vanilla_button_up() -> void:
	Drinkmanager.syrupAdded.emit("vanilla", %s_Vanilla.frame, %s_Vanilla)

func _on_b_chocolate_button_up() -> void:
	Drinkmanager.syrupAdded.emit("chocolate", %s_Chocolate.frame, %s_Chocolate)

func _on_b_caramel_button_up() -> void:
	Drinkmanager.syrupAdded.emit("caramel", %s_Caramel.frame, %s_Caramel)

func _on_b_strawberry_button_up() -> void:
	Drinkmanager.syrupAdded.emit("strawberry", %s_Strawberry.frame, %s_Strawberry)

func _on_b_cherry_button_up() -> void:
	Drinkmanager.syrupAdded.emit("cherry", %s_Cherry.frame, %s_Cherry)

func _on_b_blueberry_button_up() -> void:
	Drinkmanager.syrupAdded.emit("blueberry", %s_Blueberry.frame, %s_Blueberry)

func _on_b_sugar_button_up() -> void:
	Drinkmanager.powderAdded.emit("sugar", %s_Sugar.frame, %s_Sugar)

func _on_b_cinnamon_pressed() -> void:
	Drinkmanager.powderAdded.emit("cinnamon", %s_Cinnamon.frame, %s_Cinnamon)

func _on_b_brown_sugar_pressed() -> void:
	Drinkmanager.powderAdded.emit("brown_sugar", %s_Brown_Sugar.frame, %s_Brown_Sugar)

func _on_b_matcha_button_up() -> void:
	Drinkmanager.powderAdded.emit("matcha", %s_Matcha.frame, %s_Matcha)

func _on_b_machine_button_button_up() -> void:
	if %s_Jug.frame == 10:
		pass
	elif %s_Grounds.frame == 0:
		print("Empty grounds container")
	else:
		Drinkmanager.updateFrame(%s_Grounds)
		%s_Jug.frame = 10

func _on_b_jug_button_up() -> void:
	Drinkmanager.updateFrame(%s_Jug)
	Drinkmanager.coffeeAdded.emit(%s_Jug.frame)

func _on_b_espresso_button_up() -> void:
	Drinkmanager.espressoAdded.emit()
