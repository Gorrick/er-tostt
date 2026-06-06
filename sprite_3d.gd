extends Sprite3D

func _ready() -> void:
	# Replace "SubViewport" with the exact name or path to your viewport node
	texture = $"../SubViewport".get_texture() 



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
