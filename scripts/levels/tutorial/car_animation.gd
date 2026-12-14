extends Node

@onready var anims = {
	$"../AnimationPlayer": ["car", 5.0],
	$"../AnimationPlayer2": ["car2", 8.0],
	$"../AnimationPlayer3": ["car3", 11.0],
	$"../AnimationPlayer4": ["car4", 8.0],
	$"../AnimationPlayer5": ["car5", 0.0],
	$"../AnimationPlayer6": ["car6", 2.0],
	$"../AnimationPlayer7": ["car7", 14.0],
}


func _ready() -> void:
	for player in anims:
		var data = anims[player]
		var anim_name = data[0]
		var start_time = data[1]

		# Node check
		if player and player.has_animation(anim_name):
			var anim = player.get_animation(anim_name)

			# Force loop mode
			anim.loop_mode = Animation.LOOP_LINEAR

			# Start animation
			player.play(anim_name, -1, 1.3)

			# Calculate the correct start time
			var real_start = fmod(start_time, anim.length)

			# Update the game
			player.seek(real_start, true)
		else:
			print("Error: AnimationPlayer or animation ", anim_name, " not found!")


func _process(_delta: float) -> void:
	pass
