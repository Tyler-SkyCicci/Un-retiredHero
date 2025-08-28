extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var player_path = "res://" + Global.player_class + ".tscn"
	var player_scene = load(player_path)
	var player = player_scene.instantiate()
	add_child(player)
	player.global_position = Vector2(-464,200)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
