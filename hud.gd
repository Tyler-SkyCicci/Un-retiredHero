extends Control
class_name HUD

var memorycountlabel : Label

func _ready() -> void:
	memorycountlabel = $MemoryTexture/MemoryCountLabel

func memorycountlableupdate(number : int):
	memorycountlabel.text = "x" + str(number)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	memorycountlableupdate(Global.player_memories)
