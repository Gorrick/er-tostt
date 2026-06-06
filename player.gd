extends CharacterBody3D

@export var speed: float = 15.0
@export var max_tilt_angle: float = 15.0 # Maximum lean angle in degrees
@export var tilt_speed: float = 10.0     # How fast it transitions into the tilt

# --- NEW: Drag and drop your bullet.tscn file into this slot in the Inspector ---
@export var bullet_scene: PackedScene

func _physics_process(delta: float) -> void:
	var velocity_vector = Vector3.ZERO

	# 1. Handle Movement (X-Axis only)
	var input_dir := Input.get_axis("ui_left", "ui_right")
	if input_dir:
		velocity_vector.z = input_dir * speed
	else:
		velocity_vector.z = move_toward(velocity.z, 0, speed)
	
	velocity_vector.x = 40.0
	
	velocity = velocity_vector
	move_and_slide()
# --- NEW: Handle Shooting ---
	if Input.is_action_just_pressed("ui_accept"):
		shoot()



	# 2. Handle Visual Tilt (Z-Axis rotation)
	# Target rotation is positive when going left (-X input), negative when going right (+X input)
	var target_tilt_deg: float = -input_dir * max_tilt_angle
	var target_tilt_rad := deg_to_rad(target_tilt_deg)

	# Smoothly interpolate the current Z rotation toward the target rotation
	rotation.z = lerp(rotation.z, target_tilt_rad, tilt_speed * delta)
	
	
func shoot() -> void:
	if not bullet_scene:
		print("Warning: No bullet scene assigned to the player script!")
		return

	# Create an instance of the bullet
	var bullet = bullet_scene.instantiate() as Node3D
	
	# Spawn it into the main world scene, not inside the player node
	get_tree().root.add_child(bullet)
	
	# Set the bullet's starting position to the player's current position
	bullet.global_position = global_position + Vector3 (2.0,0.0,2.7)

	# Crucial: Give the bullet a flat rotation. If you pass the player's 
	# rotation, the bullet will shoot crookedly when the player is tilting!
	bullet.global_rotation = Vector3.ZERO
