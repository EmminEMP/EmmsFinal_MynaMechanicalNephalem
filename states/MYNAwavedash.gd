extends CharacterState

var dir = 0

func _enter():
	if data.x == 1:
		if host.get_facing_int() == 1:
			anim_name = "WavedashF"
			dir = 1
		else:
			anim_name = "WavedashB"
			dir = -1
	elif data.x == -1:
		if host.get_facing_int() == -1:
			anim_name = "WavedashF"
			dir = 1
		else:
			anim_name = "WavedashB"
			dir = -1

func _frame_0():
	host.apply_force(0,-5)
	
func _frame_3():
	host.start_throw_invulnerability()
	if dir == 1:
		host.apply_force(data.x*25, 15)
	elif dir == -1:
		host.apply_force(data.x*15, 15)
	
func _frame_5():
	host.end_throw_invulnerability()
	


