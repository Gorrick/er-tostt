extends RigidBody3D

@export var speed: float = 100.0
@export var lifetime: float = 5.0 # Safety net to delete bullet if it misses everything

func _ready() -> void:
	# 1. CRITICAL FOR RIGIDBODY COLLISIONS:
	# RigidBody3D doesn't detect collisions by default unless these are set!
	contact_monitor = true
	max_contacts_reported = 4
	
	# 2. Set the physical velocity instead of moving position manually
	# -global_transform.basis.z is standard forward in Godot 3D
	linear_velocity = global_transform.basis.x * speed
	
	# Connect the collision signal
	body_entered.connect(_on_body_entered)
	
	# Automatically destroy the bullet after 'lifetime' seconds
	await get_tree().create_timer(lifetime).timeout
	queue_free()

# NOTE: We completely removed _physics_process because setting linear_velocity 
# in _ready() lets Godot handle the physics and collisions smoothly.

func _on_body_entered(body: Node3D) -> void:
	# If the bullet hits the player who shot it, do nothing and return early
	if body.is_in_group("player"):
		return
		
	# Otherwise, it hit something valid (like the building, floor, or enemy)
	print("Hit something: ", body.name)
	
	# Delete the bullet upon valid impact
	queue_free()
