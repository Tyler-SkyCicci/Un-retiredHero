extends Enemy

class_name ShroomEnemy

const SPEED = 10
var GRAVITY = 600
var current_health = [6,7,8].pick_random() #allows enemy to have variable health from others like it.
var is_dead:bool=false
var damage_dealt = 1
var attacking:bool=false
var chasing_player:bool=true
var hurt:bool=false
var dir : Vector2
var roam: bool=true

var player: CharacterBody2D
var attak_player: bool = false

#Moves the enemy
func _process(delta):
	if !is_on_floor():
		velocity.y += GRAVITY * delta
		velocity.x = 0
	Global.shroom_attackzone = $Attackbox
	player = Global.player
	if Global.player_alive && !Global.player_hiding:
		chasing_player = true
	else:
		chasing_player =false
	if !is_dead:
		if !chasing_player:
			if dir.x == -1 && velocity.x > 0:
				velocity.x = 0
			if dir.x == 1 && velocity.x < 0:
				velocity.x = 0
			velocity += dir * SPEED * delta
		elif(chasing_player && !hurt ):
			velocity.x =  position.direction_to(player.position).x * SPEED #DO NOT MESS WITH!!!!! game will crash, code needs to be written this way
			dir.x = abs(velocity.x)/velocity.x
		elif hurt:
			velocity.x = 0
	elif is_dead:
		velocity.x = 0
	animations()
	move_and_slide()

#Plays the animations
func animations():
	var animationPlayer = $AnimatedSprite2D
	if (!is_dead && !hurt && !attacking && velocity.x != 0):
		animationPlayer.play("Shroom Run")
		if dir.x == -1:
			animationPlayer.flip_h = false
		if dir.x == 1:
			animationPlayer.flip_h = true
	elif(!is_dead && !hurt && !attacking && velocity.x == 0):
		animationPlayer.play("Shroom Idle")
		if dir.x == -1:
			animationPlayer.flip_h = false
		if dir.x == 1:
			animationPlayer.flip_h = true
	elif(!is_dead && hurt && !attacking):
		animationPlayer.play("Shroom Hurt")
		await get_tree().create_timer(0.8).timeout
		hurt = false
	elif is_dead and roam:
		roam = false
		animationPlayer.play("Shroom Die")
		await get_tree().create_timer(1.0).timeout
		Global.player_memories += 1 #adds 1 coin to player coin count once defeated.
		self.queue_free() 
	elif !is_dead && attacking:
		animationPlayer.play("Shroom Attack")	

#Changes the direction of the enemy every 1-3 seconds
func _on_timer_timeout() -> void:
	$Timer.wait_time = [1,2,3].pick_random()
	if (!chasing_player):
		dir = [Vector2.RIGHT, Vector2.LEFT].pick_random()
		

func _on_hitbox_area_entered(area: Area2D) -> void:
	var damage = Global.player_attack_damage
	if area == Global.player_attackzone:
		current_health -= damage
		if Global.player_class == "Fighter":
			await get_tree().create_timer(0.5).timeout
		hurt = true
		if current_health <= 0:
			is_dead = true
		

func _on_attackbox_area_entered(area: Area2D) -> void:
	if area == Global.player_hitbox:
		attacking = true
		await get_tree().create_timer(1.0).timeout
		attacking = false
