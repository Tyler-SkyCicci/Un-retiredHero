extends Control

func resume():
	get_tree().paused = false

func paused():
	get_tree().paused = true
	

func _ready() -> void:
	$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/HealthSkill1.disabled = Global.healthup1claimed
	$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/HealthSkill2.disabled = Global.healthup2claimed
	$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/HealthSkill3.disabled = Global.healthup3claimed

	$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer2/AttackSkill1.disabled = Global.attackskill1claimed
	$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer2/ForgottenWeapon.disabled = Global.forgottenweaponclaimed
	$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer2/AttackSkill2.disabled = Global.attackskill2claimed
	
	$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer3/ClassSkill1.disabled = Global.classskill1claimed
	$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer3/ClassSkill2.disabled = Global.classskill2claimed
	$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer3/ClassSkill3.disabled = Global.classskill3claimed

func opentree():
	if Input.is_action_just_pressed("SkillTree") && get_tree().paused == false:
		paused()
	elif (Input.is_action_just_pressed("escape") || Input.is_action_just_pressed("SkillTree")) && get_tree().paused == true:
		resume()


func _on_health_skill_1_pressed() -> void:
	Global.currentskill = "H1"
	$MarginContainer/VBoxContainer/Purchase.disabled = !(Global.player_memories >= Global.skill1cost)


func _on_health_skill_2_pressed() -> void:
	Global.currentskill = "H2"
	$MarginContainer/VBoxContainer/Purchase.disabled = !(Global.player_memories >= Global.skill2cost)


func _on_health_skill_3_pressed() -> void:
	Global.currentskill = "H3"
	$MarginContainer/VBoxContainer/Purchase.disabled = !(Global.player_memories >= Global.skill3cost)


func _on_attack_skill_1_pressed() -> void:
	Global.currentskill = "A1"
	$MarginContainer/VBoxContainer/Purchase.disabled = !(Global.player_memories >= Global.skill1cost)


func _on_forgotten_weapon_pressed() -> void:
	Global.currentskill = "FW"
	$MarginContainer/VBoxContainer/Purchase.disabled = !(Global.player_memories >= Global.forgottenweaponcost)


func _on_attack_skill_2_pressed() -> void:
	Global.currentskill = "A2"
	$MarginContainer/VBoxContainer/Purchase.disabled = !(Global.player_memories >= Global.skill3cost)


func _on_class_skill_1_pressed() -> void:
	Global.currentskill = "C1"
	$MarginContainer/VBoxContainer/Purchase.disabled = !(Global.player_memories >= Global.skill1cost)


func _on_class_skill_2_pressed() -> void:
	Global.currentskill = "C2"
	$MarginContainer/VBoxContainer/Purchase.disabled = !(Global.player_memories >= Global.skill2cost)


func _on_class_skill_3_pressed() -> void:
	Global.currentskill = "C3"
	$MarginContainer/VBoxContainer/Purchase.disabled = !(Global.player_memories >= Global.skill3cost)


func _on_purchase_pressed() -> void:
	$MarginContainer/VBoxContainer/Purchase.disabled = true
	match Global.currentskill:
		"H1":
			Global.player_memories -= Global.skill1cost
			Global.player_health_max += 1
			Global.player_health += 1
			Global.healthup1claimed = true
			$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/HealthSkill1.disabled = true
		"H2":
			Global.player_memories -= Global.skill2cost
			Global.player_health_max += 1
			Global.player_health += 1
			Global.healthup2claimed = true
			$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/HealthSkill2.disabled = true
		"H3":
			Global.player_memories -= Global.skill3cost
			Global.player_health_max += 1
			Global.player_health += 1
			Global.healthup3claimed = true
			$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/HealthSkill3.disabled = true
		"A1":
			Global.player_memories -= Global.skill1cost
			Global.player_extra_damage += 2
			Global.attackskill1claimed= true
			$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer2/AttackSkill1.disabled = true
		"FW":
			Global.forgottenweaponclaimed = true
			$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer2/ForgottenWeapon.disabled = true
		"A2":
			Global.player_memories -= Global.skill1cost
			Global.player_extra_damage += 3
			Global.attackskill2claimed= true
			$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer2/AttackSkill2.disabled = true
		"C1":
			Global.classskill1claimed = true
			Global.player_memories -= Global.skill1cost
			$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer3/ClassSkill1.disabled = true
			match Global.player_class:
				"Fighter":
					Global.player_extra_damage += 2
				"Ranger":
					Global.player_bonus_speed += 10
				"Druid","Wildshape":
					Global.player_slow_fall += 10
		"C2":
			Global.classskill2claimed = true
			Global.player_memories -= Global.skill2cost
			$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer3/ClassSkill2.disabled = true
			match Global.player_class:
				"Fighter":
					Global.fighter2claimed = true
				"Ranger":
					Global.ranger2claimed = true
				"Druid", "Wildshape":
					Global.druid2claimed = true
		"C3":
			Global.classskill3claimed = true
			Global.player_memories -= Global.skill3cost
			$MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer3/ClassSkill3.disabled = true
			match Global.player_class:
				"Fighter":
					Global.fighter3claimed = true
				"Ranger":
					Global.ranger3claimed = true
				"Druid","Wildshape":
					Global.druid3claimed = true
	Global.currentskill = ""
		
