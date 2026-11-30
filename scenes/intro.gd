extends Node2D

@onready var mimrpim_studios: Sprite2D = $Player/MimrpimStudios
@onready var gamesa_logo: Sprite2D = $Player/GamesaLogo
@onready var player: CharacterBody2D = $Player
@onready var camera_2d: Camera2D = %Camera2D
@onready var label: Label = $Player/Label2
@onready var collision_shape_2d: CollisionShape2D = $Player/CollisionShape2D
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var tip: Label = $Screen/Label2

const DRUM_LOOP = preload("uid://bhwbubaca3864")
var file_path: String = "user://intro_tip.bool"
var camera = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	tip.hide()
	gamesa_logo.hide()
	mimrpim_studios.hide()
	label.hide()
	if not FileAccess.file_exists(file_path):
		var file = FileAccess.open(file_path, FileAccess.WRITE)
		file.store_string("True")
		file.close()
		tip.hide()
	else:
		show_tip()
	if global_var.intro_play:
		await get_tree().create_timer(3).timeout
		mimrpim_studios.show()
		await get_tree().create_timer(3).timeout
		mimrpim_studios.hide()
		await get_tree().create_timer(1.5).timeout
		
		player.direction = 1
		await get_tree().create_timer(2.8).timeout
		player.jump()
		await get_tree().create_timer(0.3).timeout
		player.jump_off()
		await get_tree().create_timer(0.12).timeout
		player.direction = 0
		await get_tree().create_timer(1.5).timeout
		label.show()
		await get_tree().create_timer(1.5).timeout
		label.hide()
		await get_tree().create_timer(1.5).timeout
		gamesa_logo.show()
		await get_tree().create_timer(1.5).timeout
		gamesa_logo.hide()
		await get_tree().create_timer(3).timeout
		
		player.direction = 1
		player.jump()
		await get_tree().create_timer(0.3).timeout
		player.jump_off()
		await get_tree().create_timer(2.8).timeout
		player.jump()
		await get_tree().create_timer(0.3).timeout
		player.jump_off()
		await get_tree().create_timer(0.12).timeout
		player.direction = 0
		await get_tree().create_timer(1.5).timeout
		label.set_text("By Mimrpim")
		label.show()
		await get_tree().create_timer(3).timeout
		label.hide()
		await get_tree().create_timer(1.5).timeout
		
		label.set_text("Playtested by Mikz")
		label.show()
		await get_tree().create_timer(3).timeout
		label.hide()
		await get_tree().create_timer(1.5).timeout

		collision_shape_2d.queue_free()
		camera = false
		await get_tree().create_timer(1.5).timeout
		global_var.player_health = 0
		global_var.intro_play = false
	else:
		audio_stream_player.stop()
		await get_tree().create_timer(3).timeout
		get_tree().change_scene_to_file(global_var.main_scene)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if camera:
		camera_2d.global_position = player.global_position


func _on_audio_stream_player_finished() -> void:
	audio_stream_player.stream = DRUM_LOOP
	audio_stream_player.play()

func _input(event):
	if event is InputEventKey and event.is_pressed():
		if event.physical_keycode == KEY_ESCAPE:
			await get_tree().process_frame
			get_tree().change_scene_to_file("res://scenes/main.tscn")

func show_tip() -> void:
	await get_tree().create_timer(3).timeout
	tip.show()
	await get_tree().create_timer(5).timeout
	tip.hide()
