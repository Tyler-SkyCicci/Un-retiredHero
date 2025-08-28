extends Control

class_name HealthBar

@onready var healthbar = $ProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	healthbar.value = Global.player_health
	healthbar.max_value = Global.player_health_max


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	healthbar.value = Global.player_health
	healthbar.max_value = Global.player_health_max
