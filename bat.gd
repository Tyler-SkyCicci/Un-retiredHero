extends Enemy

const SPEED = 30
var GRAVITY = 600
var current_health = [1,2,3].pick_random() #allows enemy to have variable health from others like it.
var is_dead:bool
var damage_dealt = 1
var attacking:bool=false
var hurt: bool = false
var is_chasing: bool
var roam:bool
var dir : Vector2

var player: CharacterBody2D

func _ready():
	is_chasing = true
	is_dead = false

func _process(delta):
	Global.bat_attackzone = $Attackbox
	if !is_dead:
		roam = true
		if is_chasing:
			player = Global.player
			velocity = position.direction_to(player.position) * SPEED
			dir.x = abs(velocity.x)/velocity.x
		if !is_chasing:
			velocity += dir * SPEED * delta
	if is_dead:
		velocity.y = 0
		velocity.x = 0
	handle_animation()
	move_and_slide()

func handle_animation():
	var animationPlayer = $AnimatedSprite2D
	if !is_dead && attacking:
		animationPlayer.play("Bat Attack")
	elif !is_dead && !attacking && !hurt:
		animationPlayer.play("Bat Run")
		if dir.x == -1:
			animationPlayer.flip_h = false
		elif dir.x == 1:
			animationPlayer.flip_h = true
	elif !is_dead && !attacking && hurt:
		animationPlayer.play("Bat Hurt")
		await get_tree().create_timer(0.8).timeout
		hurt = false
	elif is_dead && roam:
		roam = false
		animationPlayer.play("Bat Death")
		await get_tree().create_timer(0.95).timeout
		Global.player_memories += 1 #adds 1 to the number of memories
		self.queue_free() #deletes enemy

func _on_timer_timeout() -> void:
	$Timer.wait_time = [1.0, 1.5, 2.0].pick_random()
	if roam:
		dir = [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN].pick_random()


func _on_hitbox_area_entered(area: Area2D) -> void:
	if area == Global.player_attackzone:
		current_health -= Global.player_attack_damage
		hurt = true
		if current_health <= 0:
			is_dead = true


func _on_attackbox_area_entered(area: Area2D) -> void:
	if area == Global.player_hitbox:
		attacking = true
		await get_tree().create_timer(1.0).timeout
		attacking = false
		roam = true
		is_chasing = false
		await get_tree().create_timer(3.0).timeout
		roam = false
		is_chasing = true
