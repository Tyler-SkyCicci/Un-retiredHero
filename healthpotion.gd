extends Node2D

class_name HealthPotion

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area == Global.player_hitbox:
		Global.player_health += 1
		self.queue_free()
