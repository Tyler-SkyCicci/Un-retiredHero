extends Enemy

class_name GolemBoss

const SPEED = 50
var GRAVITY = 600
var dir: Vector2 = Vector2.RIGHT
var attacking: bool = false



func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity.y += GRAVITY * delta
		velocity.x = 0
	
	velocity += dir * SPEED * delta
	animations()
	move_and_slide()

func animations():
	var animationPlayer = $AnimatedSprite2D
	if velocity.x != 0:
		animationPlayer.play("TheWalk")
	else:
		animationPlayer.play("Idle")

func _on_attackbox_area_entered(area: Area2D) -> void:
	if area == Global.player_hitbox:
		attacking = true
		await get_tree().create_timer(1.0).timeout
		attacking = false
