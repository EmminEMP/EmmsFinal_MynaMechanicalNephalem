extends CharacterState

const backpedal = "10"
const dash = "20"

func _frame_0():
	var dis = float(backpedal)*host.get_facing_int()
	host.apply_force(str(dis * -1), "0")
	
func _frame_8():
	var dis = float(dash)*host.get_facing_int()
	host.apply_force(str(dis), "0")
