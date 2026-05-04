extends Node

var randNumber: float
var _selectedSyrup: String
var syrupSlots: Array = ["", "", "", ""]

var DEFAULT_ORDER: Dictionary = {
	"orderCup_type": "",
	"orderCur_syrups": {
		"vanilla": 0,
		"chocolate": 0,
		"caramel": 0,
		"strawberry": 0,
		"cherry": 0,
		"blueberry": 0
	},
	"orderIced": false,
	"orderCur_powders": {
		"sugar": 0,
		"cinnamon": 0,
		"brown_sugar": 0,
		"matcha": 0,
	},
	"orderDrink_type": "",
	"orderMilk": "",
	"orderSyrupCount": 0,
	"sameSyrup": true
}

# Different aspects of a order
var orderCup_type: String
var orderCur_syrups: Dictionary = {
	"vanilla": 0,
	"chocolate": 0,
	"caramel": 0,
	"strawberry": 0,
	"cherry": 0,
	"blueberry": 0
}
var orderIced: bool
var orderCur_powders: Dictionary = {
	"sugar": 0,
	"cinnamon": 0,
	"brown_sugar": 0,
	"matcha": 0,
}
var orderDrink_type: String
var orderMilk: String
var orderSyrupCount: int = 0
var sameSyrup : bool 

func generateOrder():
	
	resetOrder()
	generateCupAndType()
	
	if orderCup_type != "shot":
		generateTemperature()
		generateSyrups()
		generatePowder()
		if orderDrink_type == "latte":
			generateMilkType()
		else:
			orderMilk = ""
	else:
		orderIced = false
		orderSyrupCount = 0
		sameSyrup = true

func generateCupAndType():
	randNumber = randf()
	
	# SELECT RANDOM CUP & DRINK TYPE
	if randNumber < 0.2 :
		# 20% chance it's espresso. If it is, end here.
		orderCup_type = "shot"
		orderDrink_type = "shot" 
		orderMilk = ""
	elif randNumber >= 0.2 && randNumber < 0.45:
		# 25% chance it's an Americano
		orderDrink_type = "americano" 
		orderMilk = ""
	elif randNumber >= 0.45 && randNumber < 0.7:
		# 25% chance it's a Latte.
		orderDrink_type = "latte" 
	elif randNumber >= 0.7 && randNumber < 0.9:
		# 20% chance it's a coffee.
		orderDrink_type = "coffee"
	elif randNumber >= 0.9:
		# 10% chance it's a matcha
		orderDrink_type = "matcha"

func generateTemperature():
	# HOT OR ICED
	randNumber = randf()

	if randNumber < 0.5:
		# 50% chance it's a cold drink
		orderCup_type = "cold"
		orderIced = true
		if orderDrink_type == "matcha":
			orderDrink_type = "cold_matcha"
	if randNumber >= 0.5:
		# 50% chance it's a hot drink
		orderCup_type = "hot"
		orderIced = false
		if orderDrink_type == "matcha":
			orderDrink_type = "hot_matcha"

func generateMilkType():
	randNumber = randf()
	
	# If latte, Select Random Milk from 0 - 6 (Chances are 20/20/12/12/12/12/12)
	if randNumber < 0.2:
		orderMilk = "whole"
	elif randNumber >= 0.2 && randNumber < 0.4:
		orderMilk = "2%"
	elif randNumber >= 0.4 && randNumber < 0.52:
		orderMilk = "almond"
	elif randNumber >= 0.52 && randNumber < 0.64:
		orderMilk = "oat"
	elif randNumber >= 0.64 && randNumber < 0.76:
		orderMilk = "skim"
	elif randNumber >= 0.76 && randNumber < 0.88:
		orderMilk = "coconut"
	elif randNumber >= 0.88:
		orderMilk = "soy"

func generateSyrups():
	# Select Number of Syrups from 0 - 4 (0 = 20%, 1 = 27.5%, 2 = 27.5%, 3 = 15%, 4 = 10%)	
	randNumber = randf()
	
	if randNumber < 0.2:
		orderSyrupCount = 0
	if randNumber >= 0.2 && randNumber < 0.475:
		orderSyrupCount = 1
	if randNumber >= 0.475 && randNumber < 0.75:
		orderSyrupCount = 2
	if randNumber >= 0.75 && randNumber < 0.9:
		orderSyrupCount = 3
	if randNumber >= 0.9:
		orderSyrupCount = 4

	if orderSyrupCount > 1:
		# If more than 1 syrup, 75% chance for them to be same type
		randNumber = randf()
		if randNumber < 0.75:
			sameSyrup = true
		elif randNumber >= 0.75:
			sameSyrup = false
	elif orderSyrupCount == 1:
		pickSyrup()
		orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1

	if sameSyrup == false:
		# If not same, check if its 2 and split in half. Checks if the syrups are the same, and then sets the value to true if it's true.
		if orderSyrupCount == 2:
			pickSyrup()
			orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
			syrupSlots[0] = _selectedSyrup

			pickSyrup()
			orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
			syrupSlots[1] = _selectedSyrup

			if syrupSlots[0] == syrupSlots[1]:
				sameSyrup = true

		# If not same, check if its 3. 80% chance its 2 same and 1 different, 20% all 3 different. Checks if the syrups are the same, and then sets the value to true if it's true.
		elif orderSyrupCount == 3:
			randNumber = randf()
			if randNumber < 0.8:
				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 2
				syrupSlots[0] = _selectedSyrup
				syrupSlots[1] = _selectedSyrup

				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[2] = _selectedSyrup
				
				if syrupSlots[0] == syrupSlots[2]:
					sameSyrup = true

			elif randNumber >= 0.8:
				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[0] = _selectedSyrup

				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[1] = _selectedSyrup

				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[2] = _selectedSyrup

				if (syrupSlots[0] == syrupSlots[1]) && (syrupSlots[1] == syrupSlots[2]):
					sameSyrup = true

		# If not same, check if its 4. 50% chance is split. 35% chance is 2 same, 1 dif, 1 dif. 15% chance all 4 are dif. Checks if the syrups are the same.
		elif orderSyrupCount == 4:
			randNumber = randf()
			if randNumber < 0.5:
				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 2
				syrupSlots[0] = _selectedSyrup
				syrupSlots[1] = _selectedSyrup

				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 2
				syrupSlots[2] = _selectedSyrup
				syrupSlots[3] = _selectedSyrup

				if syrupSlots[0] == syrupSlots[2]:
					sameSyrup = true

			elif randNumber >= 0.5 && randNumber < 0.85:
				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 2
				syrupSlots[0] = _selectedSyrup
				syrupSlots[1] = _selectedSyrup

				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[2] = _selectedSyrup

				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[3] = _selectedSyrup

				if (syrupSlots[0] == syrupSlots[2]) && (syrupSlots[0] == syrupSlots[3]):
					sameSyrup = true

			elif randNumber >= 0.85:
				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[0] = _selectedSyrup

				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[1] = _selectedSyrup

				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[2] = _selectedSyrup

				pickSyrup()
				orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + 1
				syrupSlots[3] = _selectedSyrup

				if (syrupSlots[0] == syrupSlots[1]) && (syrupSlots[0] == syrupSlots[2] && (syrupSlots[0] == syrupSlots[3])):
					sameSyrup = true

	elif sameSyrup == true:
		pickSyrup()
		orderCur_syrups[_selectedSyrup] = orderCur_syrups[_selectedSyrup] + int(orderSyrupCount)

func pickSyrup():
	randNumber = randf()

	# 1/6 equal chances for selected syrups
	if randNumber < 0.1667:
		_selectedSyrup = "vanilla"
	elif randNumber >= 0.1667 && randNumber < 0.3334:
		_selectedSyrup = "chocolate"
	elif randNumber >= 0.3334 && randNumber < 0.5001:
		_selectedSyrup = "caramel"
	elif randNumber >= 0.5001 && randNumber < 0.6668:
		_selectedSyrup = "strawberry"
	elif randNumber >= 0.6668 && randNumber < 0.8335:
		_selectedSyrup = "cherry"
	elif randNumber >= 0.8335:
		_selectedSyrup = "blueberry"

func generatePowder():
	randNumber = randf()

	# Add Sugar? (40% add, 60% no)
	if randNumber < 0.4:
		randNumber = randf()
		var _sugarType: String
		# If yes, brown or reg? (40% brown, 60% reg)
		if randNumber < 0.6:
			_sugarType = "sugar"
		elif randNumber >= 0.6:
			_sugarType = "brown_sugar"

		randNumber = randf()
		# 30% chance of 1 Sugar
		if randNumber < 0.3333:
			orderCur_powders[_sugarType] = orderCur_powders[_sugarType] + 1
		# 30% chance of 2 Sugar
		elif randNumber >= 0.3333 && randNumber < 0.6666:
			orderCur_powders[_sugarType] = orderCur_powders[_sugarType] + 2
		# 25% chance of 3 Sugar
		elif randNumber >= 0.6666 && randNumber < 0.85:
			orderCur_powders[_sugarType] = orderCur_powders[_sugarType] + 3
	
	if orderDrink_type == "matcha" || orderDrink_type == "cold_matcha" || orderDrink_type == "cold_matcha":
		if randNumber < 0.3333:
			orderCur_powders["matcha"] = orderCur_powders["matcha"] + 1
		elif randNumber >= 0.3333 && randNumber < 0.6666:
			orderCur_powders["matcha"] = orderCur_powders["matcha"] + 2
		elif randNumber >= 0.6666:
			orderCur_powders["matcha"] = orderCur_powders["matcha"] + 3

		randNumber = randf()
		# If it's a matcha, chances of cinnamon are lowered
		if randNumber < 0.1:
			orderCur_powders["cinnamon"] = orderCur_powders["cinnamon"] + 1
	# Add cinnamon, matcha is not added so chances are 30/70
	else:
		randNumber = randf()
		if randNumber < 0.3:
			orderCur_powders["cinnamon"] = orderCur_powders["cinnamon"] + 1

func resetOrder():
	orderCup_type = DEFAULT_ORDER["orderCup_type"]
	orderCur_syrups.clear()
	orderCur_syrups.assign(DEFAULT_ORDER["orderCur_syrups"])
	orderIced = DEFAULT_ORDER["orderIced"]
	orderDrink_type = DEFAULT_ORDER["orderDrink_type"]
	orderMilk = DEFAULT_ORDER["orderMilk"]
	orderSyrupCount = DEFAULT_ORDER["orderSyrupCount"]
	sameSyrup = DEFAULT_ORDER["orderSyrupCount"]
	orderCur_powders.clear()
	orderCur_powders.assign(DEFAULT_ORDER["orderCur_powders"])
	syrupSlots = ["", "", "", ""]