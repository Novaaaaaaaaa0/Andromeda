extends Node

signal syrupAdded()
signal powderAdded()
signal coffeeAdded()
signal espressoAdded()
signal iceAdded()
signal milkAdded(milkType: String)
signal waterAdded(type: String)
signal cupAdded(type: String)

# DEBUG: REMOVE LATER
@onready var TEMP_CUP = %TEMP_CUP

# Different aspects of a drink
var cup_type: String
var cur_syrups: Dictionary = {
	"vanilla": 0,
	"chocolate": 0,
	"caramel": 0,
	"strawberry": 0,
	"cherry": 0,
	"blueberry": 0
}
var iced: bool
var cur_powders: Dictionary = {
	"sugar": 0,
	"cinnamon": 0,
	"brown_sugar": 0,
	"matcha": 0,
}
var drink_type: String
var milk: String
var syrupCount: int

var DEFAULT_DRINK: Dictionary = {
	"cup_type": "",
	"syrups": {
		"vanilla": 0,
		"chocolate": 0,
		"caramel": 0,
		"strawberry": 0,
		"cherry": 0,
		"blueberry": 0
	},
	"iced": "",
	"powders": {
		"sugar": 0,
		"cinnamon": 0,
		"brown_sugar": 0,
		"matcha": 0
	}
}

func _ready() -> void:
	syrupAdded.connect(_on_syrupAdded)
	powderAdded.connect(_on_powderAdded)
	coffeeAdded.connect(_on_coffeeAdded)
	espressoAdded.connect(_on_espressoAdded)
	milkAdded.connect(_on_milkAdded)
	waterAdded.connect(_on_waterAdded)
	cupAdded.connect(_on_cupAdded)
	iceAdded.connect(_on_iceAdded)

func _on_syrupAdded(syrup: String, frame: int, uniqueName):
	if frame == 0:
		pass
	elif drink_type != "shot":  
		updateFrame(uniqueName)
		cur_syrups[syrup] = cur_syrups[syrup] + 1
		syrupCount = syrupCount + 1

func _on_powderAdded(powder: String, frame: int, uniqueName):
	if frame == 0:
		pass
	elif drink_type != "shot":  
		if powder == "matcha" && drink_type == "cup_of_hot_water":
			updateFrame(%s_matcha) 
			drink_type = "hot_matcha"
		elif powder == "matcha" && drink_type == "cup_of_cold_water":
			updateFrame(%s_matcha)
			drink_type = "cold_matcha"
		else:
			updateFrame(uniqueName) 
		cur_powders[powder] = cur_powders[powder] + 1

func _on_coffeeAdded(frame: int):
	if frame == 0:
		print("Empty Coffee Jug")
	else:
		drink_type = "coffee"

func _on_espressoAdded():
	drink_type = "shot"

func _on_milkAdded(milkType: String):
	if drink_type == "shot":
		drink_type = "latte"
		milk = milkType
	elif drink_type == "":
		drink_type = "milk_cup"
		milk = milkType
	elif drink_type == "coffee":
		drink_type = "coffee_with_milk"
		milk = milkType

func _on_iceAdded():
	if drink_type != "shot":
		iced = true

func _on_waterAdded(type: String):
	if type == "hot":
		if drink_type == "shot":
			drink_type = "americano"
		elif drink_type == "latte":
			drink_type = "watered_down_latte"
		elif cur_powders["matcha"] >= 1:
			drink_type = "hot_matcha"
		elif drink_type == "":
			drink_type = "cup_of_hot_water"
	elif type == "cold":
		if drink_type == "shot":
			drink_type = "americano"
		elif drink_type == "latte":
			drink_type = "watered_down_latte"
		elif cur_powders["matcha"] >= 1:
			drink_type = "cold_matcha"
		elif drink_type == "":
			drink_type = "cup_of_cold_water"

func _on_cupAdded(type: String):
	if type == "cold":
		cup_type = "cold"
	elif type == "hot":
		cup_type = "hot"	
	elif type == "shot":
		cup_type = "shot"

func updateFrame(item):
	if item.frame == 0:
		pass
	else:
		item.frame = item.frame - 1	
