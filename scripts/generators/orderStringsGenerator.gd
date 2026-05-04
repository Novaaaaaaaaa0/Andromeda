extends Control

var _singleSyrup: String = ""
var _previousSyrups: Array = ["", "", ""]
var _syrupCounter: int = 0
var _powderCounter: int = 0

var syrupSlots: Array = ["", "", "", ""]
var powderSlots: Array = ["", ""]
var drinkTitle: String

var DIALOG_DIR: String = "res://dialog/orderdialog.dlg"

func _ready() -> void:
	# Confirms the directory for order dialogs exists
	DirAccess.make_dir_recursive_absolute(DIALOG_DIR)

func generate_drinkTitle() -> String:
	var _finalTitle: String

	# Add Drink type into title
	if Ordermanager.orderDrink_type == "shot":
		_finalTitle = "Shot of Espresso"
	elif Ordermanager.orderDrink_type == "coffee":
		_finalTitle = "Coffee"
	elif Ordermanager.orderDrink_type == "latte":
		_finalTitle = "Latte"
	elif Ordermanager.orderDrink_type == "americano":
		_finalTitle = "Americano"
	elif Ordermanager.orderDrink_type == "hot_matcha" || Ordermanager.orderDrink_type == "cold_matcha":
		_finalTitle = "Matcha"

	# If all syrups in drink are the same, there's only one syrup in the drink, or there's only Cinnamon or Brown Sugar in the drink, 
	# add syrup/powder in front of the drink name. If there's both cinnamon and brown sugar, add both to title.
	if (Ordermanager.sameSyrup == true || Ordermanager.orderSyrupCount == 1):
		match _singleSyrup:
			"vanilla":
				_finalTitle = "Vanilla " + _finalTitle
			"chocolate":
				_finalTitle = "Chocolate " + _finalTitle
			"caramel":
				_finalTitle = "Caramel " + _finalTitle
			"strawberry":
				_finalTitle = "Strawberry " + _finalTitle
			"cherry":
				_finalTitle = "Cherry " + _finalTitle
			"blueberry":
				_finalTitle = "Blueberry " + _finalTitle			

		# If theres cinnamon or brown sugar in the drink, add it to the end of the title
		if Ordermanager.orderCur_powders["cinnamon"] >= 1:
			_finalTitle = _finalTitle + " with Cinnamon"
		elif Ordermanager.orderCur_powders["brown_sugar"] >= 1:
			_finalTitle = _finalTitle + " with Brown Sugar"
	elif Ordermanager.orderCur_powders["cinnamon"] >= 1 && Ordermanager.orderCur_powders["brown_sugar"] >= 1:
		_finalTitle = "Cinnamon & Brown Sugar " + _finalTitle
	elif Ordermanager.orderCur_powders["cinnamon"] >= 1:
		_finalTitle = "Cinnamon " + _finalTitle
	elif Ordermanager.orderCur_powders["brown_sugar"] >= 1:
		_finalTitle = "Brown Sugar " + _finalTitle
	else:
		_finalTitle = "Flavored " + _finalTitle			

	# If iced, lower string capitalization and then add Iced as a prefix
	if Ordermanager.orderIced == true:
		# If it has a single powder or cinnamon/brownsugar, lower string capitlization, add syrup/powder name and then add Iced
		# TEMP DEBUG: REMOVE LATER
		_finalTitle = "Iced " + _finalTitle


	return _finalTitle

func organize_syrupsAndPowders():
	if Ordermanager.sameSyrup == true:
		determineSingleSyrup()
		if _singleSyrup != "none":
			syrupSlots[0] = str(Ordermanager.orderCur_syrups[_singleSyrup]) + " pumps of " + str(_singleSyrup).capitalize()
		else:
			pass
	elif Ordermanager.orderSyrupCount == 1:
		determineSingleSyrup()
		syrupSlots[0] = "1 pump of " + str(_singleSyrup).capitalize()
	elif Ordermanager.orderSyrupCount == 2:
		determineMultipleSyrups(0)
		determineMultipleSyrups(1)
	elif Ordermanager.orderSyrupCount == 3:
		determineMultipleSyrups(0)
		determineMultipleSyrups(1)
		if _syrupCounter == 2:
			determineMultipleSyrups(2)
	elif Ordermanager.orderSyrupCount == 4:
		determineMultipleSyrups(0)
		determineMultipleSyrups(1)
		if _syrupCounter == 2:
			determineMultipleSyrups(2)
		if _syrupCounter == 3:
			determineMultipleSyrups(3)
	
	if Ordermanager.orderCur_powders["sugar"] >= 1:
		powderSlots[_powderCounter] = str(Ordermanager.orderCur_powders["sugar"]) + " scoops of Sugar"
		_powderCounter = _powderCounter + 1
	elif Ordermanager.orderCur_powders["brown_sugar"] >= 1:
		powderSlots[_powderCounter] = str(Ordermanager.orderCur_powders["brown_sugar"]) + " scoops of Brown Sugar"
		_powderCounter = _powderCounter + 1
	
	if Ordermanager.orderCur_powders["cinnamon"] >= 1:
		powderSlots[_powderCounter] = str(Ordermanager.orderCur_powders["cinnamon"]) + " scoops of Cinnamon"
		_powderCounter = _powderCounter + 1

func determineSingleSyrup():
	if Ordermanager.orderCur_syrups["vanilla"] >= 1:
		_singleSyrup = "vanilla"
	elif Ordermanager.orderCur_syrups["chocolate"] >= 1:
		_singleSyrup = "chocolate"
	elif Ordermanager.orderCur_syrups["caramel"] >= 1:
		_singleSyrup = "caramel"
	elif Ordermanager.orderCur_syrups["strawberry"] >= 1:
		_singleSyrup = "strawberry"
	elif Ordermanager.orderCur_syrups["cherry"] >= 1:
		_singleSyrup = "cherry"
	elif Ordermanager.orderCur_syrups["blueberry"] >= 1:
		_singleSyrup = "blueberry"
	else:
		_singleSyrup = "none"

func determineMultipleSyrups(slot: int):
	var _selectedSyrup: String

	if Ordermanager.orderCur_syrups["vanilla"] >= 1 && "vanilla" not in _previousSyrups:
		_selectedSyrup = "vanilla"
	elif Ordermanager.orderCur_syrups["chocolate"] >= 1  && "chocolate" not in _previousSyrups:
		_selectedSyrup = "chocolate"
	elif Ordermanager.orderCur_syrups["caramel"] >= 1  && "caramel" not in _previousSyrups:
		_selectedSyrup = "caramel"
	elif Ordermanager.orderCur_syrups["strawberry"] >= 1  && "strawberry" not in _previousSyrups:
		_selectedSyrup = "strawberry"
	elif Ordermanager.orderCur_syrups["cherry"] >= 1  && "cherry" not in _previousSyrups:
		_selectedSyrup = "cherry"
	elif Ordermanager.orderCur_syrups["blueberry"] >= 1  && "blueberry" not in _previousSyrups:
		_selectedSyrup = "blueberry"
	
	print(_selectedSyrup)
	print((Ordermanager.orderCur_syrups))
	_previousSyrups.append(_selectedSyrup)
	syrupSlots[slot] = str(Ordermanager.orderCur_syrups[_selectedSyrup]) + " pumps of " + str(_selectedSyrup).capitalize()
	_syrupCounter = _syrupCounter + Ordermanager.orderCur_syrups[_selectedSyrup]
	print(_syrupCounter)

func resetOrderContent():
	_singleSyrup = ""
	_previousSyrups  = ["", "", ""]
	_syrupCounter = 0
	
	syrupSlots = ["", "", "", ""]
	powderSlots = ["", "", ""]

func generate_orderDialog():
	if FileAccess.file_exists(DIALOG_DIR):
		var file := FileAccess.open(DIALOG_DIR, FileAccess.WRITE)
		if file:
			file.store_string(str(DialogLoader._speakerName) + ":Can I have a " + str(generate_drinkTitle()) + "?|\n;:;")
		else:
			push_error("OrderGenerator: Failed to generate Order Dialog: " + error_string(FileAccess.get_open_error()))

func resetValues():
	_singleSyrup = ""
	_previousSyrups = ["", "", ""]
	_syrupCounter = 0
	_powderCounter = 0

	syrupSlots = ["", "", "", ""]
	powderSlots = ["", ""]
	drinkTitle = ""
	
func orderSetup():
	resetOrderContent()
	Ordermanager.generateOrder()
	organize_syrupsAndPowders()
	generate_orderDialog()
