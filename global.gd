extends Node


#Player variables
var player:CharacterBody2D
var player_health:int = 3
var player_health_max:int = 3
var player_extra_damage:int = 0
var player_class:String = "Ranger"
var player_attackzone: Area2D
var player_hitbox: Area2D
var player_alive: bool
var player_memories:int =0
var player_attack_damage:int
var player_hiding:bool = false
var player_bonus_speed:int = 0
var player_slow_fall:int=0

#generic skills for tree
var currentskill:String
var skill1cost: int = 3
var skill2cost:int=9
var forgottenweaponcost: int = 0
var skill3cost:int = 27
var healthup1claimed:bool = false
var healthup2claimed:bool = false
var healthup3claimed:bool = false
var attackskill1claimed:bool = false
var forgottenweaponclaimed:bool = false
var attackskill2claimed:bool = false
var classskill1claimed:bool = false
var classskill2claimed:bool = false
var classskill3claimed:bool = false



#Fighter Attacks/Skills
var fighterattack1:String="Fighter1"
var fighterdamage1:int = 2
var fighterattack2:String= "Fighter2"
var fighterdamage2:int = 4
var fighter2claimed:bool = false
var fighterattack3:String="Fighter3"
var fighterdamage3:int = 6
var fighter3claimed:bool = false

#Ranger Attacks/Skills
var rangerattack1:String="Ranger1"
var rangerdamage1:int = 2
var rangerattack2:String= "Ranger2"
var rangerdamage2:int = 4
var ranger2claimed:bool = false
var rangerattack3:String="Ranger3"
var rangerdamage3:int = 6
var ranger3claimed:bool = false

#Druis Attacks/Skills
var druidattack1:String="Druid1"
var druiddamage1:int = 2
var wildshapeattack1:String="Wildshape1"
var wildshapedamage1:int = 4
var druid2claimed:bool = false
var druidattack3:String="Druid3"
var druiddamage3:int = 6
var wildshapeattack2 = "Wildshape2"
var wildshapedamage2 = 6
var druid3claimed:bool = false

#Enemy Variables
var slime_attackzone:Area2D
var enemy_damage:int = 1
var bat_attackzone:Area2D
var golem_boss_attackzone:Area2D
var golem_attackzone:Area2D
var final_boss_attackzone:Area2D
var shroom_attackzone:Area2D
