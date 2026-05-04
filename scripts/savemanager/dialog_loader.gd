extends Node

var dayAlreadyLoaded: bool = false
var cafeLoaded: bool = false
var playerButtons
var dialog_lines 
var dialog_index: int = 0
var endOfDialog: bool = false
var firstBox: bool = false
var animate_text := false
var _response: int
var _speakerName: String
var _randomCustomer: bool = true

var _saveInfo = SaveManager.get_save_info(SaveManager.cur_slot)
var DIALOG_DIR: String = "res://dialog/drink_response.dlg"

signal dialogLoaded()
signal nameSubmitted()
signal changeDialog(speaker: String, line: String)
signal skipTextAnimation()
signal promptName()
signal end()
signal animateButtons()
signal drinkSubmitted()
signal returnToTablet()
signal customerDone()
signal cafeReady()

func _ready() -> void:
	drinkSubmitted.connect(_on_drinkSubmitted)

func day1Dialog():
	CustomerGenerator.clearfiles()
	firstBox = true
	dialog_lines = load_from_dialog_file("day1/box1")
	reloadDialog()
	dialogLoaded.emit()
	await nameSubmitted
	_saveInfo = SaveManager.get_save_info(SaveManager.cur_slot)
	
	CustomerGenerator.clearfiles()
	dialog_lines = load_from_dialog_file("day1/box2")
	reloadDialog()
	dialogLoaded.emit()
	await end

	CustomerGenerator.clearfiles()
	Ordermanager.generateOrder()
	OrderStringsGenerator.orderSetup()
	dialog_lines = load_from_dialog_file("orderdialog")
	endOfDialog = false
	reloadDialog()
	dialogLoaded.emit()
	_saveInfo["day"] = "1.5"

func day1SubmissionDialog():
	CustomerGenerator.clearfiles()
	dialog_lines = load_from_dialog_file("drink_response")
	endOfDialog = false
	reloadDialog()
	await end

	CustomerGenerator.clearfiles()
	endOfDialog = false
	if _response == 2:
		dialog_lines = load_from_dialog_file("day1/box3_great")
		reloadDialog()
	elif _response == 1:
		dialog_lines = load_from_dialog_file("day1/box3_normal")
		reloadDialog()
	elif _response == 0:
		dialog_lines = load_from_dialog_file("day1/box3_bad")
		reloadDialog()
		
	await end
	returnToTablet.emit()

func normalDayDialog():
	for i in 3:
		i = i + 1
		firstBox = true
		CustomerGenerator.generateCustomer()
		dialog_lines = load_from_dialog_file("randomcustomer")
		endOfDialog = false
		reloadDialog()
		CustomerGenerator.clearfiles()
		await end

		Ordermanager.generateOrder()
		OrderStringsGenerator.orderSetup()
		dialog_lines = load_from_dialog_file("orderdialog")
		endOfDialog = false
		reloadDialog()
		CustomerGenerator.clearfiles()
		await customerDone

		firstBox = true
		dialog_lines = load_from_dialog_file("drink_response")
		endOfDialog = false
		reloadDialog()
		CustomerGenerator.clearfiles()
		await end

		firstBox = false
		if i == 3:
			_randomCustomer = false

func load_from_dialog_file(fileName: String):
	var _path = "res://dialog/" + fileName + ".dlg"

	if not FileAccess.file_exists(_path):
		push_warning("DialogLoader: No DLG file found at " + _path)
	else:
		var file = FileAccess.open(_path, FileAccess.READ)
		var _packedcontent = (file.get_as_text().replace('\\', "").replace('\n', "")).split("|")
		var content : Array[String]
		content.assign(_packedcontent)
		return content

# dialog: Sort dialog between Speaker & Line content 
func parse_line(line: String):
	var line_info = line.split(":")
	if (len(line_info) < 2):
		push_error("ERROR: Missing Speaker in a line of dialog; line_info: " + str(line_info))
		assert(len(line_info) >= 2)
	return {
			"speaker_name": line_info[0],
			"dialog_line": line_info[1]
		}

# dialog: Output to dialog_box.gd
func process_current_line():
	var line = dialog_lines[dialog_index]
	var line_info = parse_line(line)
	if line_info["dialog_line"].contains("NAME"):
		line_info["dialog_line"] = line_info["dialog_line"].format({"NAME": str(_saveInfo["player_name"])})

	print(line_info)
	if line_info["speaker_name"] == "+":
		endOfDialog = true
		end.emit()
	elif line_info["speaker_name"] == "=":
		endOfDialog = true
		promptName.emit()
	elif line_info["speaker_name"] == ";":
		endOfDialog = true
		animateButtons.emit()
	else:
		if cafeLoaded == true:
			_speakerName = line_info["speaker_name"]
			changeDialog.emit(line_info["speaker_name"], line_info["dialog_line"])
		else:
			await cafeReady
			_speakerName = line_info["speaker_name"]
			changeDialog.emit(line_info["speaker_name"], line_info["dialog_line"])

func reloadDialog():
	dialog_index = 0
	process_current_line()

func dialogDayLoader():
	if dayAlreadyLoaded:
		pass
	elif _saveInfo["day"] == "1":
		day1Dialog()
	elif _saveInfo["day"] == "1.5":
		day1SubmissionDialog()
	else:
		normalDayDialog()
	dayAlreadyLoaded = true

func skip_text_animation():
	skipTextAnimation.emit()

func _on_drinkSubmitted(response: int):
	response = _response
	if _saveInfo["day"] == "1":
		if FileAccess.file_exists(DIALOG_DIR):
			var file := FileAccess.open(DIALOG_DIR, FileAccess.WRITE)
			if file:
				if response == 2:
					file.store_string("Speaker1:Wow! This is pretty good!|\n+:+")
					end.emit()
				elif response == 1:
					file.store_string("Speaker1:This is... okay. You got it mostly right.|\n+:+")
					end.emit()
				elif response == 0:
					file.store_string("Speaker1:Wow! This is...|\nSpeaker1:absolutely horrible.|\n+:+")
					end.emit()
			else:
				push_error("DialogLoader: Failed to generate Drink Submission Dialog: " + error_string(FileAccess.get_open_error()))
			
	else:
		CustomerGenerator.generateDrinkResponse(_randomCustomer, response)
		DialogLoader.customerDone.emit()
