extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_pressed() -> void:
	Global.player_memories = 0
	Global.player_health = 3
	Global.player_health_max = 3
	
	Global.player_bonus_speed = 0
	Global.player_slow_fall = 0
	Global.player_extra_damage = 0
	
	Global.healthup1claimed = false
	Global.healthup2claimed = false
	Global.healthup3claimed = false
	
	Global.attackskill1claimed = false
	Global.forgottenweaponclaimed = false
	Global.attackskill2claimed = false
	
	Global.classskill1claimed = false
	Global.classskill2claimed = false
	Global.classskill3claimed = false
	
	Global.fighter2claimed = false
	Global.fighter3claimed = false

	Global.ranger2claimed = false
	Global.ranger3claimed = false

	Global.druid2claimed = false
	Global.druid3claimed = false
	
	get_tree().change_scene_to_file("res://tutorial.tscn")
