extends Node

var randNumber: float
var customerPersonality: String
var _selectedLine: String
var _selectedName: String 
var _response: String

var DIALOG_DIR: String = "res://dialog/randomcustomer.dlg"
var DIALOG_DIR_RESPONSE: String = "res://dialog/drink_response.dlg"

# Select from 1 of 4 Personality Types
# 3 Different responses per personality type
# Peppy, Snarky, Normal, Nervous

func generateCustomer():
	selectPersonality()
	_selectedName = generateName()
	if customerPersonality == "peppy":
		peppyResponses()
	elif customerPersonality == "snarky":
		snarkyResponses()
	elif customerPersonality == "normal":
		normalResponses()
	elif customerPersonality == "nervous":
		nervousResponses()

func selectPersonality():
	randNumber = randf()

	if randNumber < 0.25:
		randNumber = randf()
		customerPersonality = "peppy"
	elif randNumber >= 0.25 && randNumber < 0.5:
		randNumber = randf()
		customerPersonality = "snarky"
	elif randNumber >= 0.5 && randNumber < 0.75:
		randNumber = randf()
		customerPersonality = "normal"
	elif randNumber >= 0.75:
		randNumber = randf()
		customerPersonality = "nervous"
	
func peppyResponses():
	if randNumber < 0.3333:
		_selectedLine = (_selectedName + ":Ohmystars! Haiii! Oh you little things are actually so cute!|\n" 
		+ _selectedName + ":I've never met a human, oh this is so cool!|" + 
		_selectedName + ":Okay, okay... What should I get....|\n" +
		"+:+")
		generateRandomDialog(_selectedLine)
	elif randNumber >= 0.3333 && randNumber < 0.6666:
		_selectedLine = (_selectedName + ":Hey hey!|\n" 
		+ _selectedName + ":How are you doing? I'm doing amazing!!! I went out with friends, and got food, and...|" + 
		_selectedName + ":Okay, wait. I shouldn't talk your ear off. You're busy! Uhhmm...|\n" +
		"+:+")
		generateRandomDialog(_selectedLine)
	elif randNumber >= 0.6666:
		_selectedLine = (_selectedName + ":HAIIIII~!|\n" 
		+ _selectedName + ":This cafe is so cute...|" + 
		_selectedName + ":Let's see, what's the cutest drink...|\n" +
		"+:+")
		generateRandomDialog(_selectedLine)

func snarkyResponses():
	if randNumber < 0.3333:
		_selectedLine = (_selectedName + ":Interesting.. a human.|\n" 
		+ _selectedName + ":Let's hope you don't mess up my order.|" +
		"+:+")
		generateRandomDialog(_selectedLine)
	elif randNumber >= 0.3333 && randNumber < 0.6666:
		_selectedLine = (_selectedName + ":Uh, helloooo?|\n" 
		+ _selectedName + ":Can't even greet a customer properly? Jeez.|" + 
		_selectedName + ":Let's not make this interaction longer it already is.|\n" +
		"+:+")
		generateRandomDialog(_selectedLine)
	elif randNumber >= 0.6666:
		_selectedLine = (_selectedName + ":[i]The customer that just walked in isn't even looking at you[/i]|\n" 
		+ _selectedName + ":[i]They seem to be talking to someone on a... phone?[/i]|" + 
		_selectedName + ":Hey, you.|\n" +
		"+:+")
		generateRandomDialog(_selectedLine)

func normalResponses():
	if randNumber < 0.3333:
		_selectedLine = (_selectedName + ":Oh, hey human.|\n" 
		+ _selectedName + ":Hm, what should I order...|" +
		"+:+")
		generateRandomDialog(_selectedLine)
	elif randNumber >= 0.3333 && randNumber < 0.6666:
		_selectedLine = (_selectedName + ":Heeeeyy!|\n" 
		+ _selectedName + ":Let's seee...|" +
		"+:+")
		generateRandomDialog(_selectedLine)
	elif randNumber >= 0.6666:
		_selectedLine = (_selectedName + ":Hey, how are you doing?|\n" +
		"+:+")
		generateRandomDialog(_selectedLine)

func nervousResponses():
	if randNumber < 0.3333:
		_selectedLine = (_selectedName + ":[i]This customer isn't making eye contact with you.[/i]|\n" 
		+ _selectedName + ":...Hi.|" +
		"+:+")
		generateRandomDialog(_selectedLine)
	elif randNumber >= 0.3333 && randNumber < 0.6666:
		_selectedLine = (_selectedName + ":[i]This customer waves at you nervously.[/i]|\n" 
		+ _selectedName + ":[i]They quickly run up to the counter and drop a note before running away just as fast.[/i]|" + 
		_selectedName + ":[i]The note says:[/i]|\n" +
		"+:+")
		generateRandomDialog(_selectedLine)
	elif randNumber >= 0.6666:
		_selectedLine = (_selectedName + ":[i]The customer who just walked in is fidgetting quietly...[/i]|\n" 
		+ _selectedName + ":Humans are so scary...|" + 
		_selectedName + ":Uhm...|\n" +
		"+:+")
		generateRandomDialog(_selectedLine)

func generateRandomDialog(line: String):
	if FileAccess.file_exists(DIALOG_DIR):
		var file := FileAccess.open(DIALOG_DIR, FileAccess.WRITE)
		if file:
			file.store_string(line + "\n+:+")
		else:
			push_error("OrderGenerator: Failed to generate Random Customer Dialog: " + error_string(FileAccess.get_open_error()))

func generateName():
	randNumber = randf()
	if randNumber < 0.05:
		return("Penny")
	elif randNumber >= 0.05 && randNumber < 0.1:
		return("Sunflower")
	elif randNumber >= 0.1 && randNumber < 0.15:
		return("Stormy")
	elif randNumber >= 0.15 && randNumber < 0.2:
		return("Fiore")
	elif randNumber >= 0.2 && randNumber < 0.25:
		return("Sierra")
	elif randNumber >= 0.25 && randNumber < 0.3:
		return("Dylan")
	elif randNumber >= 0.3 && randNumber < 0.35:
		return("Mori")
	elif randNumber >= 0.35 && randNumber < 0.4:
		return("Zevi")
	elif randNumber >= 0.4 && randNumber < 0.45:
		return("Eden")
	elif randNumber >= 0.45 && randNumber < 0.5:
		return("Orion")
	elif randNumber >= 0.5 && randNumber < 0.55:
		return("Star")
	elif randNumber >= 0.55 && randNumber < 0.6:
		return("Rowan")
	elif randNumber >= 0.6 && randNumber < 0.65:
		return("Iris")
	elif randNumber >= 0.65 && randNumber < 0.7:
		return("Theo")
	elif randNumber >= 0.7 && randNumber < 0.75:
		return("Jupiter")
	elif randNumber >= 0.75 && randNumber < 0.8:
		return("Piper")
	elif randNumber >= 0.8 && randNumber < 0.85:
		return("Min")
	elif randNumber >= 0.85 && randNumber < 0.9:
		return("Juan")
	elif randNumber >= 0.9 && randNumber < 0.95:
		return("Josefina")
	elif randNumber >= 0.95:
		return("Cosmo")

func generateDrinkResponse(random: bool, rating: int):
	if random == true:
		match customerPersonality:
			"peppy":
				match rating:
					2:
						_response = (_selectedName + ":This is perfect!|\n" +
						_selectedName + ":Thank you!!!|\n")
					1:
						_response = (_selectedName + ":This isn't half bad!|\n" +
						_selectedName + ":Thanks!|\n")
					0:
						_response = (_selectedName + ":Oh... wow! Such! Interesting... flavor...???|\n" +
						_selectedName + ":Maybe practice a bit more! I'm sure you'll get it eventually!|\n")
			"snarky":
				match rating:
					2:
						_response = (_selectedName + ":Hm. Not bad|\n" + "+:+")
					1:
						_response = (_selectedName + ":This isn't what I ordered at all.|\n" +
						_selectedName + ":Can't you humans do anything right?|\n")
					0:
						_response = (_selectedName + ":I never knew it was possible to even make a drink this bad.|\n" +
						_selectedName + ":The day this place shuts down is the day I rejoyce.|\n")
			"normal":
				match rating:
					2:
						_response = (_selectedName + ":Oh, this is amazing! Thanks!|\n")
					1:
						_response = (_selectedName + ":Could be better...|\n" +
						_selectedName + ":Probably just a one-off though, every human makes mistakes! Thanks.|\n")
					0:
						_response = (_selectedName + ":Damn, this is bad.|\n" +
						_selectedName + ":I wonder how you guys are still open...|\n")
			"nervous":
				match rating:
					2:
						_response = (_selectedName + ":[i]The customer looks amazed and gives you a bright smile before turning and leaving.[/i]|\n")
					1:
						_response = (_selectedName + ":Could be better...|\n" +
						_selectedName + ":[i]The customer nods at you before turning and leaving.[/i]|\n")
					0:
						_response = (_selectedName + ":Damn, this is bad.|\n" +
						_selectedName + ":[i]You made the customer sad. How dare you. They turn around and leave the cafe, leaving their drink behind.[/i]|\n")
		
	if FileAccess.file_exists(DIALOG_DIR_RESPONSE):
		var file := FileAccess.open(DIALOG_DIR_RESPONSE, FileAccess.WRITE)
		if file:
			file.store_string(_response + "+:+")
		else:
			push_error("CustomerGenerator: Failed to generate Random Customer Dialog, Drink Response: " + error_string(FileAccess.get_open_error()))

func clearfiles():
	if FileAccess.file_exists(DIALOG_DIR_RESPONSE):
		var file := FileAccess.open(DIALOG_DIR_RESPONSE, FileAccess.WRITE)
		if file:
			file.store_string("\n\n\n\n\n")
		else:
			push_error("CustomerGenerator: Failed to clear Dialog: " + error_string(FileAccess.get_open_error()))
	if FileAccess.file_exists(DIALOG_DIR_RESPONSE):
		var file := FileAccess.open(DIALOG_DIR, FileAccess.WRITE)
		if file:
			file.store_string("\n\n\n\n\n")
		else:
			push_error("CustomerGenerator: Failed to clear Dialog: " + error_string(FileAccess.get_open_error()))
	