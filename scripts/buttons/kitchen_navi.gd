extends Node2D

@onready var playerFridge := %ani_Fridge
@onready var playerPantry := %ani_Pantry
@onready var timer := %time_Animations
@onready var playerTransition = get_node("TransitionScene/ani_BlackScreen")
@onready var submitButton = get_node("order/p_Texture/b_Submit")

var pantryOpen : bool = false
var fridgeOpen : bool = false
var allowButtonPress : bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	playerFridge.current_animation = "RESET"
	playerPantry.current_animation = "RESET"
	timer.timeout.connect(_on_Timeout)
	playerTransition.current_animation = "fade_out"
	await get_tree().create_timer(1.0).timeout
	
	submitButton.button_up.connect(_submit_fade)
func _input(event):
	# DEBUG. REMOVE LATER
	
	if event.is_action_pressed("debug_outputOrder"):
		print("IN CURRENT DRINK\ncup_type: " + str(Drinkmanager.cup_type) + 
		"\ncur_syrups: " + str(Drinkmanager.cur_syrups) + 
		"\niced: " + str(Drinkmanager.iced) + 
		"\ncur_powders: " + str(Drinkmanager.cur_powders) +
		"\ndrink_type: " + str(Drinkmanager.drink_type) + 
		"\nmilk: " + str(Drinkmanager.milk) + 
		"\nsyrupCount: 	" + str(Drinkmanager.syrupCount) + "\n")		
	elif event.is_action_pressed("debug_generateOrder"):
		Ordermanager.generateOrder()
		print("CURRENT ORDER\ncup_type: " + str(Ordermanager.orderCup_type) + 
		"\ncur_syrups: " + str(Ordermanager.orderCur_syrups) + 
		"\niced: " + str(Ordermanager.orderIced) + 
		"\ncur_powders: " + str(Ordermanager.orderCur_powders) +
		"\ndrink_type: " + str(Ordermanager.orderDrink_type) + 
		"\nmilk: " + str(Ordermanager.orderMilk) + 
		"\nsyrupCount: 	" + str(Ordermanager.orderSyrupCount) + "\n")

# MAIN KITCHEN NAVIGATION BUTTONS
func _on_b_kitchen_left_pressed() -> void:
		if pantryOpen:
			playerPantry.current_animation = "pantry/pantrySlide_close"
			pantryOpen = false
			runTimer(2.9)
		else:
			playerPantry.current_animation = "pantry/pantrySlide_open"
			pantryOpen = true
			runTimer(2.3334)

func _on_b_kitchen_right_pressed() -> void:
		if fridgeOpen:
			playerFridge.current_animation = "fridge/fridgeSlide_close"
			fridgeOpen = false
			runTimer(2.9)
		else:
			playerFridge.current_animation = "fridge/fridgeSlide_open"
			fridgeOpen = true
			runTimer(2.3334)

func runTimer(amount: float):
	allowButtonPress = false
	timer.one_shot = true
	timer.wait_time = amount
	timer.start(amount)

func _on_Timeout():
	allowButtonPress = true

func _submit_fade():
	playerTransition.current_animation = "fade_in"
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://scenes/cafe.tscn")
