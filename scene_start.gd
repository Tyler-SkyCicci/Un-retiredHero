extends Node2D

@onready var skill_menu = $CanvasLayer/SkillTreeMenu
var menu_open = false
@onready var pause_menu = $CanvasLayer/PauseMenu
var paused = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var player_path = "res://" + Global.player_class.to_lower() + ".tscn"
	var player_scene = load(player_path)
	var player = player_scene.instantiate()
	add_child(player)
	player.global_position = Vector2(-464,200)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("SkillTree"):
		skillMenu()
	if Input.is_action_just_pressed("escape"):
		pauseMenu()
	
func skillMenu():
	if menu_open:
		skill_menu.hide()
		Engine.time_scale = 1
	else:
		skill_menu.show()
		Engine.time_scale = 0
	
	menu_open = !menu_open
	
func pauseMenu():
	if paused:
		pause_menu.hide()
		Engine.time_scale = 1
	else:
		pause_menu.show()
		Engine.time_scale = 0
	
	paused = !paused
	
