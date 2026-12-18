extends Control

@onready var continue_game_button: TextureButton = $GameChoosePanel/ContinueGameButton
@onready var game_choose_panel: Panel = $GameChoosePanel
@onready var texture_button_play: TextureButton = $TextureButtonPlay
@onready var texture_button_exit: TextureButton = $TextureButtonExit

@onready var basement_01: Node2D = $Basement01
@onready var player: CharacterBody2D = $Basement01/Player
@onready var basement_01_chair: Sprite2D = $Basement01/Basement01Chair
@onready var basement_02: Node2D = $Basement02

@onready var _00_house_story: Node2D = $"00HouseStory"

@onready var _02_town: Node2D = $"02_town"
@onready var police_01: Node2D = $Police01
@onready var _01_house_in_end: Node2D = $"01HouseInEnd"
@onready var car: Node2D = $car

const PLAYER_ROPE_CHAIR_BROKEN = preload("uid://c3y05odf08dpn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_var.story_2 = true
	global_var.player_movement = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	print(str( global_var.load_level_story_2()))
	panel_hide()
	if global_var.load_level_story_2() == global_var.start_scene_new_game_story_2 or global_var.load_level_story_2() == "":
		continue_game_button.set_disabled(true)
	if global_var.load_level_story_2() == global_var.story_2_basement_1_scene:
		basement_01.show()
		player.hide()
	else:
		basement_01.hide()
	if global_var.load_level_story_2() == global_var.story_2_basement_1_no_chair_scene:
		basement_01.show()
		basement_01_chair.set_texture(PLAYER_ROPE_CHAIR_BROKEN)

		player.show()
	else:
		player.hide()
	if global_var.load_level_story_2() == global_var.story_2_basement_2_scene or global_var.load_level_story_2() == global_var.story_2_basement_3_scene or global_var.load_level_story_2() == global_var.story_2_basement_4_scene:
		basement_02.show()
	else:
		basement_02.hide()
	if global_var.load_level_story_2() == global_var.story_2_town_01_scene:
		_02_town.show()
	else:
		_02_town.hide()
	if global_var.load_level_story_2() == global_var.story_2_police_01_scene:
		police_01.show()
	else:
		police_01.hide()
	if global_var.load_level_story_2() == global_var.story_2_house_in_02_ending_scene:
		_01_house_in_end.show()
	else:
		_01_house_in_end.hide()
	if global_var.load_level_story_2() == global_var.story_2_in_car_scene:
		car.show()
	else:
		car.hide()

	if continue_game_button.disabled:
		_00_house_story.show()
	else:
		_00_house_story.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_texture_button_play_pressed() -> void:
	panel_show()

	# Old use
	# global_var.level = global_var.load_level()
	# print(global_var.level)
	#get_tree().change_scene_to_file(global_var.level)


func _on_texture_button_exit_pressed() -> void:
	get_tree().quit(0)


func _on_new_game_button_pressed() -> void:
	global_var.level = global_var.start_scene_new_game_story_2
	print("Going to: " + str(global_var.level))
	get_tree().change_scene_to_file(global_var.level)
	global_var.player_movement = true


func _on_continue_game_button_pressed() -> void:
	global_var.level = global_var.load_level_story_2()
	print("Going to: " + str(global_var.level))
	get_tree().change_scene_to_file(global_var.level)
	global_var.player_movement = true

func _on_back_button_pressed() -> void:
	panel_hide()


func panel_show():
	texture_button_exit.hide()
	texture_button_play.hide()
	game_choose_panel.show()


func panel_hide():
	texture_button_exit.show()
	texture_button_play.show()
	game_choose_panel.hide()
