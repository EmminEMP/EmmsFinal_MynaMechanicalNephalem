extends CharacterState

const recoil = "5"

func _frame_14():
	var dis = float(recoil) * host.get_facing_int()
	host.apply_force(str(dis), "0")
