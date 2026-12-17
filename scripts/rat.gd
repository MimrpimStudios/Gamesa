extends CharacterBody2D

@onready var animated_sprite_2d_body: AnimatedSprite2D = $AnimatedSprite2DBody
@onready var animated_sprite_2d_head: AnimatedSprite2D = $AnimatedSprite2DHead
@onready var animated_sprite_2_dtail: AnimatedSprite2D = $AnimatedSprite2Dtail
@onready var ray_cast_2d: RayCast2D = $RayCast2D

const SPEED = 100
var direction = 1 # Right


func _ready() -> void:
	update_direction_visuals()


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Wall detection
	if ray_cast_2d.is_colliding():
		direction *= -1 # Flip direciton
		update_direction_visuals()

	velocity.x = direction * SPEED

	move_and_slide()


func update_direction_visuals():
	var is_left = direction == 1

	# Sprite flip
	animated_sprite_2d_body.flip_h = is_left
	animated_sprite_2d_head.flip_h = is_left
	animated_sprite_2_dtail.flip_h = is_left

	# Raycast flip
	ray_cast_2d.target_position.x = abs(ray_cast_2d.target_position.x) * direction
