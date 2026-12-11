extends CharacterState

const upcast = "3"

func _frame_5():
	var dis = float(upcast) * -1
	host.apply_force("0", str(dis))
