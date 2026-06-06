extends Area3D

@onready var animation_player = $yikilanbina1/AnimationPlayer

# This handles Physics Bodies (like the Player or RigidBody bullets)
func _on_body_entered(body: Node3D) -> void:
	# Optional: if you want to make sure it's actually a player or bullet group
	# if body.is_in_group("player") or body.is_in_group("bullet"):
	trigger_collapse()

# This handles Other Areas (if your bullet is an Area3D)
func _on_area_entered(area: Area3D) -> void:
	# Optional group check for area-based bullets
	# if area.is_in_group("bullet"):
	trigger_collapse()

# Centralized function so we don't repeat code
func trigger_collapse() -> void:
	if not animation_player.is_playing():
		animation_player.play("yikilanbina_001Action_001")
		print("Animation Success")
