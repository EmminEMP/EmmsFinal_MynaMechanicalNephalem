extends CharacterState

func _frame_0():
	host.apply_force(host.get_facing_int()*10, 0)
