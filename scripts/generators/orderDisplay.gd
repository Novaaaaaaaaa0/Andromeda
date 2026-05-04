extends Control

@onready var playerOrderPage = %ani_orderPage

var _slotCounter: int = 0 
var addInSlots: Array = ["", "", "", "", "", ""]
var _toggled: bool = false

@onready var t_DrinkTitle = %t_DrinkTitle
@onready var t_CupType = %t_CupType
@onready var t_BaseLiquid = %t_BaseLiquid
@onready var t_AddInSlot1 = %t_AddInSlot1
@onready var t_AddInSlot2 = %t_AddInSlot2
@onready var t_AddInSlot3 = %t_AddInSlot3
@onready var t_AddInSlot4 = %t_AddInSlot4
@onready var t_AddInSlot5 = %t_AddInSlot5
@onready var t_AddInSlot6 = %t_AddInSlot6

func _ready() -> void:
	resetValues()
	kitchenLoaded()

func kitchenLoaded():
	OrderStringsGenerator.resetOrderContent()
	OrderStringsGenerator.organize_syrupsAndPowders()
	OrderStringsGenerator.drinkTitle = OrderStringsGenerator.generate_drinkTitle()
	
	# Create drink title line
	t_DrinkTitle.text = str(OrderStringsGenerator.drinkTitle)
	
	# Create cup type line
	if Ordermanager.orderCup_type == "cold":
		t_CupType.text = "Cold Cup"
	elif Ordermanager.orderCup_type == "hot":
		t_CupType.text = "Hot Cup"
	elif Ordermanager.orderCup_type == "shot":
		t_CupType.text = "Shot Glass"
	
	# Create base liquid line
	if Ordermanager.orderDrink_type == "americano":
		t_BaseLiquid.text = "Espresso"
		if Ordermanager.orderIced == true:
			t_BaseLiquid.text = t_BaseLiquid.text + ", Ice, & Cold Water"
		elif Ordermanager.orderIced == false:
			t_BaseLiquid.text = t_BaseLiquid.text + " & Hot Water"

	elif Ordermanager.orderDrink_type == "latte":
		if Ordermanager.orderIced == true:
			t_BaseLiquid.text = "Ice & Espresso"
		elif Ordermanager.orderIced == false:
			t_BaseLiquid.text = "Espresso"
		if Ordermanager.orderMilk == "whole":
			t_BaseLiquid.text = t_BaseLiquid.text + " with Whole Milk"
		elif Ordermanager.orderMilk == "2%":
			t_BaseLiquid.text = t_BaseLiquid.text + " with 2% Milk"
		elif Ordermanager.orderMilk == "almond":
			t_BaseLiquid.text = t_BaseLiquid.text + " with Almond Milk"
		elif Ordermanager.orderMilk == "oat":
			t_BaseLiquid.text = t_BaseLiquid.text + " with Oat Milk"
		elif Ordermanager.orderMilk == "skim":
			t_BaseLiquid.text = t_BaseLiquid.text + " with Skim Milk"
		elif Ordermanager.orderMilk == "coconut":
			t_BaseLiquid.text = t_BaseLiquid.text + " with Coconut Milk"
		elif Ordermanager.orderMilk == "soy":
			t_BaseLiquid.text = t_BaseLiquid.text + " with Soy Milk"

	elif Ordermanager.orderDrink_type == "cold_matcha":
		t_BaseLiquid.text = "Ice, Cold Water & Matcha Powder"

	elif Ordermanager.orderDrink_type == "hot_matcha":
		t_BaseLiquid.text = "Hot Water & Matcha Powder"

	elif Ordermanager.orderDrink_type == "coffee":
		t_BaseLiquid.text = "Coffee"

	elif Ordermanager.orderDrink_type == "shot":
		t_BaseLiquid.text = "Espresso"

	# Create Add-In Lines - Syrup
	if (OrderStringsGenerator.syrupSlots[0] != ""):
		if (Ordermanager.sameSyrup == true || Ordermanager.orderSyrupCount == 1):
			addInSlots[0] = OrderStringsGenerator.syrupSlots[0]
			_slotCounter = 0
		elif Ordermanager.orderSyrupCount == 2:
			addInSlots[0] = OrderStringsGenerator.syrupSlots[0]
			addInSlots[1] = OrderStringsGenerator.syrupSlots[1]
			_slotCounter = 1
		elif Ordermanager.orderSyrupCount == 3:
			addInSlots[0] = OrderStringsGenerator.syrupSlots[0]
			addInSlots[1] = OrderStringsGenerator.syrupSlots[1]
			_slotCounter = 1
			if OrderStringsGenerator.syrupSlots[2] != "":
				addInSlots[2] = OrderStringsGenerator.syrupSlots[2]
				_slotCounter = 2
		elif Ordermanager.orderSyrupCount == 4:
			addInSlots[0] = OrderStringsGenerator.syrupSlots[0]
			addInSlots[1] = OrderStringsGenerator.syrupSlots[1]
			_slotCounter = 1
			if OrderStringsGenerator.syrupSlots[2] != "":
				addInSlots[2] = OrderStringsGenerator.syrupSlots[2]
				_slotCounter = 2
			if OrderStringsGenerator.syrupSlots[3] != "":
				addInSlots[3] = OrderStringsGenerator.syrupSlots[3]
				_slotCounter = 3
	
	# Create Add-In Lines - Powders
	if (OrderStringsGenerator.powderSlots[0] != ""):
		addInSlots[_slotCounter] = OrderStringsGenerator.powderSlots[0]
		_slotCounter = _slotCounter + 1
	if (OrderStringsGenerator.powderSlots[1] != ""):
		addInSlots[_slotCounter] = OrderStringsGenerator.powderSlots[1]
		_slotCounter = _slotCounter + 1
	
	# Add the created lines to the page
	for i in 6:
		match i:
			0:
				t_AddInSlot1.text = addInSlots[i]
			1:
				t_AddInSlot2.text = addInSlots[i]
			2:
				t_AddInSlot3.text = addInSlots[i]
			3:
				t_AddInSlot4.text = addInSlots[i]
			4:
				t_AddInSlot5.text = addInSlots[i]
			5:
				t_AddInSlot6.text = addInSlots[i]

func _on_b_slide_up_button_up() -> void:
	if _toggled:
		playerOrderPage.current_animation = "page_slideDown"
		_toggled = false
	elif _toggled != true:
		playerOrderPage.current_animation = "page_slideUp"
		_toggled = true

func _on_b_submit_button_up() -> void:
	var _cup_matches: bool = false
	var _syrups_matches: bool = false
	var _iced_matches: bool = false
	var _powders_matches: bool = false
	var _type_matches: bool = false
	var _milk_matches: bool = false
	var _count_matches: bool = false

	var _numberWrong: int = 0

	if Drinkmanager.cup_type == Ordermanager.orderCup_type:
		_cup_matches = true
	else:
		_numberWrong = _numberWrong + 1

	if Drinkmanager.cur_syrups == Ordermanager.orderCur_syrups:
		_syrups_matches = true
	else:
		_numberWrong = _numberWrong + 1

	if Drinkmanager.iced == Ordermanager.orderIced:
		_iced_matches = true
	else:
		_numberWrong = _numberWrong + 1
		
	if Drinkmanager.cur_powders == Ordermanager.orderCur_powders:
		_powders_matches = true
	else:
		_numberWrong = _numberWrong + 1

	if Drinkmanager.drink_type == Ordermanager.orderDrink_type:
		_type_matches = true
	else:
		_numberWrong = _numberWrong + 1

	if Drinkmanager.milk == Ordermanager.orderMilk:
		_milk_matches = true
	else:
		_numberWrong = _numberWrong + 1

	if Drinkmanager.syrupCount == Ordermanager.orderSyrupCount:
		_count_matches = true
	else:
		_numberWrong = _numberWrong + 1

	if _numberWrong == 0:
		DialogLoader.drinkSubmitted.emit(2)
	elif _numberWrong == 7:
		DialogLoader.drinkSubmitted.emit(0)
	else:
		DialogLoader.drinkSubmitted.emit(1)

func resetValues():
	_slotCounter = 0
	addInSlots = ["", "", "", "", "", ""]
