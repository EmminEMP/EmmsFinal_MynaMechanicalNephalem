extends CharacterState

const adjust = "0.2"

func _frame_0():
	var dis = (float(data.x) * float(adjust)) * host.get_facing_int()
	host.apply_force(str(dis), "0")
