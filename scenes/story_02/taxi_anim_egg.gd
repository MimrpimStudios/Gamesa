extends Node

var count: int = 0

func _input(event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_T):
		count = 1
	if Input.is_key_pressed(KEY_A):
		count = 2
	if Input.is_key_pressed(KEY_X):
		count = 3
	if Input.is_key_pressed(KEY_I):
		count = 4
	else:
		count = 0
	if count == 4:
		global_var.play_car = true
		print("Easter egg unlocked!")
