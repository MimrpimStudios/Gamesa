extends CanvasLayer

var is_open: bool = false

var commands = [
	"help",
	"clear",
	"speed",
	"god",
	"level",
	"exit",
	"crash",
	"timescale",
	"taxi"
]
var syntax = [
	" - Shows all available commands",
	" - Clears the console",
	" <set|reset> <float> - Sets the player speed",
	" - Enables god mode (cannot be disabled, except by instant-kill hazards like spikes, etc.)",
	" <level name|help> - Changes the current level",
	" - Exits the game cleanly with code 0",
	" <error message> - Crashes the game",
	" <scale> - Changes the engine time scale to <scale>",
	" - Toggles the animation of police car in story 2 (or in main menu 2 type 'taxi')"
]

@onready var root: CanvasLayer = $"."
@onready var label: Label = $UI_Container/Panel/Label
@onready var rich_text_label: RichTextLabel = $UI_Container/Panel/RichTextLabel
@onready var line_edit: LineEdit = $UI_Container/Panel/LineEdit
@onready var ui_container: Control = $UI_Container
@onready var panel: Panel = $UI_Container/Panel

var player = null
# Proměnná pro uložení původního režimu myši před otevřením konzole
var PREVIOUS_MOUSE_MODE = Input.MOUSE_MODE_CAPTURED 

func _ready() -> void:
	root.hide() # Na začátku hru startujeme se skrytou konzolí

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("console"):
		is_open = !is_open # Prohodí true/false
		
		if is_open:
			# OTEVŘENÍ KONZOLE
			PREVIOUS_MOUSE_MODE = Input.mouse_mode # Uložíme si, jak to měl hráč předtím
			root.show()
			line_edit.clear()
			await get_tree().create_timer(0.1).timeout
			line_edit.grab_focus()
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			global_var.player_movement = false
		else:
			# ZAVŘENÍ KONZOLE
			root.hide()
			Input.mouse_mode = PREVIOUS_MOUSE_MODE # Vrátíme myš do původního stavu
			global_var.player_movement = true

func _on_line_edit_text_submitted(text: String) -> void:
	text = text.strip_edges() # Odstraní nechtěné mezery na začátku/konci
	if text == "":
		return
		
	var command = text.get_slice(" ", 0)
	var arg1 = text.get_slice(" ", 1)
	var arg2 = text.get_slice(" ", 2)

	if not command in commands:
		rich_text_label.append_text("Invalid command: " + command + "\n")
		rich_text_label.append_text("Type 'help' for a list of commands.\n")
	elif command == "help":
		rich_text_label.append_text("Available commands: \n")
		for i in range(commands.size()):
			rich_text_label.append_text(commands[i] + syntax[i] + "\n")
			
	elif command == "clear":
		rich_text_label.clear()
		
	elif command == "speed":
		player = get_tree().get_first_node_in_group("player") as CharacterBody2D
		
		if not player:
			rich_text_label.append_text("Player does not exist\n")
		elif arg1 == "reset":
			player.SPEED = 150.0
			rich_text_label.append_text("Player speed is now " + str(player.SPEED) + "\n")
		elif arg1 == "set" and arg2.is_valid_float():
			player.SPEED = float(arg2)
			rich_text_label.append_text("Player speed is now " + str(player.SPEED) + "\n")
		else:
			rich_text_label.append_text("Syntax: " + commands[2] + syntax[2] + "\n")
			
	elif command == "god":
		global_var.player_max_health = 999
		global_var.player_health = 999
		rich_text_label.append_text("God mode enabled\n")
	elif command == "level":
		# KONTROLA: arg1 nesmí být null a zároveň nesmí být prázdný string
		if arg1 and arg1 != "":
			var konstanty = global_var.get_script().get_script_constant_map()
			
			if arg1 == "help":
				rich_text_label.append_text("Available levels:" + "\n")
				for klic in konstanty.keys():
					var nazev_konstanty : String = str(klic)
					
					if nazev_konstanty.ends_with("_scene") and not "main_menu" in nazev_konstanty:
						var cisty_nazev = nazev_konstanty.replace("_scene", "")
						rich_text_label.append_text("- " + cisty_nazev + "\n")
			else:
				var hledana_konstanta = (arg1 + "_scene").to_lower()
				
				if hledana_konstanta in konstanty:
					var scene = konstanty[hledana_konstanta]
					rich_text_label.append_text("Changing level to " + str(scene) + "\n")
					SewersMusic.stop()
					get_tree().change_scene_to_file(scene)
				else:
					rich_text_label.append_text("Error: This level does not exist\n")
	elif command == "exit":
		get_tree().quit(0)
	elif command == "crash":
		if arg1 == "crash":
			OS.alert("User asked for crash!", "Error!")
			OS.crash("User asked for crash!")
		OS.alert(arg1, "Error!")
		OS.crash(arg1)
	elif command == "timescale":
		Engine.time_scale = float(arg1)
		rich_text_label.append_text("Engine time scale changed to " + arg1 + "\n")
	elif command == "taxi":
		global_var.play_car = not global_var.play_car
		if global_var.play_car:
			rich_text_label.append_text("Turned on!\n")
		else:
			rich_text_label.append_text("Turned off...\n")
	line_edit.clear()
	line_edit.release_focus()
	await get_tree().create_timer(0.1).timeout
	line_edit.grab_focus()
