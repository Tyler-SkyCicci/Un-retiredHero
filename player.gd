
extends CharacterBody2D

const SPEED = 100.0
const ACCELERATION = 600.0
const FRICTION = 1000.0
const JUMP_VELOCITY = -300.0
var is_attacking:bool
var is_dead: bool
var hittable: bool
var attacktype:String

func _ready():
	Global.player = self
	is_attacking = false
	Global.player_alive = true
	hittable = true
	is_dead = false
	Global.player_hitbox = $PlayerHitBox
	
	
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_zone:Area2D = $AttackBox

func hitbox_hit():
	var hitbox = $PlayerHitBox.get_overlapping_areas()
	var damage_taken:int
	if hitbox:
		var box = hitbox.front()
		if box.get_parent() is Enemy && !box.get_parent().is_dead:
			damage_taken = Global.enemy_damage
	if damage_taken != 0:
		if Global.player_health > 0 && hittable:
			Global.player_health -= damage_taken
			if Global.player_health <= 0:
				Global.player_alive = false
				animated_sprite_2d.play("death")
				await get_tree().create_timer(3.0).timeout
				self.queue_free()
				get_tree().change_scene_to_file("res://title.tscn")
			else:
				hittable = false
				await get_tree().create_timer(3.0).timeout
				hittable = true

#Inputs for attacks and skills
func _input(event: InputEvent) -> void:
	if !is_attacking && !is_dead:
		if (event is InputEventKey and event.is_pressed()): #Handles attacks with the buttons 1,2, and 3
				if event.keycode == KEY_A|| event.keycode == KEY_S || event.keycode == KEY_D:
					is_attacking = true
					if event.keycode == KEY_A && !Global.player_class.is_empty():
						match Global.player_class: #Differentiate between attacks depending on the class of the player
							"Fighter":
								attacktype = Global.fighterattack1
								Global.player_attack_damage = Global.fighterdamage1 + Global.player_extra_damage
							"Ranger":
								if (Global.player_hiding):
									Global.player_hiding = false
								attacktype = Global.rangerattack1
								Global.player_attack_damage = Global.rangerdamage1 + Global.player_extra_damage
							"Druid":
								attacktype = Global.druidattack1
								Global.player_attack_damage = Global.druiddamage1 + Global.player_extra_damage
							"Wildshape":
								attacktype = Global.wildshapeattack1
								Global.player_attack_damage = Global.wildshapedamage1 + Global.player_extra_damage
					elif event.keycode == KEY_S && !Global.player_class.is_empty() && (Global.fighter2claimed || Global.ranger2claimed || Global.druid2claimed):
						match Global.player_class: #Differentiate between attacks of type 2 depending on the class of the player
							"Fighter":
								attacktype = Global.fighterattack2
								Global.player_attack_damage = Global.fighterdamage2 + Global.player_extra_damage
							"Ranger":
								if (Global.player_hiding):
									Global.player_hiding = false
									is_attacking = false
								else:
									Global.player_hiding = true
									is_attacking = false
							"Druid","Wildshape":
								is_attacking = false
								wildshape()
								
					elif event.keycode == KEY_D && !Global.player_class.is_empty() && (Global.fighter3claimed || Global.ranger3claimed || Global.druid3claimed):
						match Global.player_class: #Differentiate between attacks of type 3 depending on the class of the player
							"Fighter":
								attacktype = Global.fighterattack3
								Global.player_attack_damage = Global.fighterdamage3 + Global.player_extra_damage
							"Ranger":
								if (Global.player_hiding):
									Global.player_hiding = false
								attacktype = Global.rangerattack3
								Global.player_attack_damage = Global.rangerdamage3 + Global.player_extra_damage
							"Druid":
								attacktype = Global.druidattack3
								Global.player_attack_damage = Global.druiddamage3 + Global.player_extra_damage
							"Wildshape":
								attacktype = Global.wildshapeattack2
								Global.player_attack_damage = Global.wildshapedamage2 + Global.player_extra_damage
					else:
						is_attacking = false
		if (is_attacking):
			update_attack_animation(attacktype)

func _physics_process(delta: float) -> void:
	Global.player_attackzone = attack_zone
	apply_gravity(delta)
	if Global.player_health > Global.player_health_max:
		Global.player_health = Global.player_health_max
	if Global.player_alive:
		if global_position.y > 300:
			hittable = true
			Global.player_health -= 100
			is_dead = true
		handle_jump()
		var direction := Input.get_axis("ui_left", "ui_right")
		apply_acceleration(direction, delta)
		apply_friction(direction, delta)
		update_animations(direction)
		hitbox_hit()
		move_and_slide()
	
func apply_gravity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

func handle_jump():
	if is_on_floor(): #if you get rid of and is on floor, the guy flies
		if Input.is_action_just_pressed("jump"): 
			velocity.y = JUMP_VELOCITY
	else:
		if Input.is_action_just_released("jump") and velocity.y < JUMP_VELOCITY / 2:
			velocity.y = (JUMP_VELOCITY / 2) - Global.player_slow_fall

func apply_acceleration(direction, delta):
	if direction != 0:
		velocity.x = move_toward(velocity.x, SPEED * direction, ACCELERATION * delta) + (Global.player_bonus_speed * direction)

func apply_friction(direction, delta):
	if direction ==0:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)

func update_animations(direction):
	if direction != 0:
		animated_sprite_2d.flip_h = (direction < 0)
		if direction == -1:
			attack_zone.scale.x = -1
		if direction == 1:
			attack_zone.scale.x = 1
	if direction != 0 && !is_attacking:
		animated_sprite_2d.flip_h = (direction < 0)
		if direction == -1:
			attack_zone.scale.x = -1
		if direction == 1:
			attack_zone.scale.x = 1
			
		if (!Global.player_hiding):
			animated_sprite_2d.play("run")
		else:
			animated_sprite_2d.play("runhidden")
		
		
	elif !is_attacking:
		if (!Global.player_hiding):
			animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("idlehidden")
	
	if not is_on_floor() && !is_attacking:
		if (Global.player_hiding):
			Global.player_hiding = false
		animated_sprite_2d.play("jump")
		

func update_attack_animation(attack:String):
	if is_attacking:
		animated_sprite_2d.play(attack)
		damage_zone(attack)

#toggles the Collision for the attack box
func damage_zone(attack):
	var attack_zone_collision = attack_zone.get_node("CollisionShape2D")
	var wait_time: float
	wait_time = 0.78
	match attack:
		"Fighter3":
			wait_time = 0.8
	attack_zone_collision.disabled = false
	await get_tree().create_timer(wait_time).timeout
	attack_zone_collision.disabled = true

func _on_animated_sprite_2d_animation_finished() -> void:
	is_attacking = false
	
#used to switch between Druid and wildshape
func wildshape():
	match Global.player_class:
		"Druid":
			Global.player_class = "Wildshape"
			var playerNode = load("res://wildshape.tscn").instantiate()
			var parent = self.get_parent()
			var position_data = global_position
			parent.add_child(playerNode) 
			playerNode.global_position = position_data
			call_deferred("queue_free")
		"Wildshape":
			Global.player_class = "Druid"
			var playerNode = load("res://druid.tscn").instantiate()
			var parent = self.get_parent()
			var position_data = global_position
			parent.add_child(playerNode) 
			playerNode.global_position = position_data
			call_deferred("queue_free")
