extends Node3D

@export var map_scenes: Array[PackedScene] = [] # Your 3 horizontal map segments
@export var segment_length: float = 50.0       # Width of your map blocks in meters (along X axis)
@export var initial_segments: int = 5          # Number of segments spawned ahead
@export var player_path: NodePath             # Assign your Player node here

var player: Node3D
var active_segments: Array[Node3D] = []
var next_spawn_x: float = 0.0                  # Track where the next block goes along X

func _ready() -> void:
	if map_scenes.is_empty():
		push_error("Map Manager: Please assign your map scenes in the Inspector!")
		return
		
	if player_path:
		player = get_node(player_path) as Node3D

	# Spawn the initial track segments
	for i in range(initial_segments):
		spawn_segment(i == 0)

func _process(_delta: float) -> void:
	if not player:
		return

	# Assuming the endless runner is moving toward the positive X direction (+X).
	# When the player passes the end of the oldest segment, cycle them.
	if player.global_position.x > active_segments[0].global_position.x + segment_length:
		cycle_segments()

func spawn_segment(force_first_type: bool = false) -> void:
	var random_index := 0
	if not force_first_type:
		random_index = randi() % map_scenes.size()
	
	# Instantiate the map segment
	var segment_instance = map_scenes[random_index].instantiate() as Node3D
	add_child(segment_instance)
	
	# Position it perfectly along the X axis, keeping Y and Z at 0
	segment_instance.global_position = Vector3(next_spawn_x, 0, 0)
	active_segments.append(segment_instance)
	
	# Update the spawn anchor for the NEXT segment (moving right along +X)
	next_spawn_x += segment_length

func cycle_segments() -> void:
	# 1. Spawn a brand new segment way ahead of the player on the right
	spawn_segment()
	
	# 2. Grab the oldest segment left behind on the left
	var old_segment = active_segments.pop_front()
	
	# 3. Clean up memory
	old_segment.queue_free()
