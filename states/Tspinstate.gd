extends CharacterState

const slide = "4"

func _frame_0():
	var dis = float(slide)*host.get_facing_int()
	host.apply_force(str(dis), "0")
