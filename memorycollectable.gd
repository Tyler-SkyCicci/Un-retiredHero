extends Node2D

class_name MemoryCollectable

var animator

func _process(_delta: float) -> void:
	animator = $AnimatedSprite2D
	animator.play("default")

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area == Global.player_hitbox:
		Global.player_memories += 1
		self.queue_free()
