extends TextureButton

@onready var confirmation_dialog: ConfirmationDialog = $ConfirmationDialog

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	confirmation_dialog.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_confirmation_dialog_canceled() -> void:
	confirmation_dialog.hide()


func _on_confirmation_dialog_confirmed() -> void:
	remove_data()

func remove_data() -> void:
	var dir := DirAccess.open("user://")
	if dir:
		dir.list_dir_begin()
		var file_name := dir.get_next()
		while file_name != "":
			if not dir.current_is_dir():
				var full_path := ProjectSettings.globalize_path("user://".path_join(file_name))
				OS.move_to_trash(full_path)
			file_name = dir.get_next()
		dir.list_dir_end()

	OS.alert("Player data removed!")
	get_tree().quit(0)

func _on_pressed() -> void:
	confirmation_dialog.show()
