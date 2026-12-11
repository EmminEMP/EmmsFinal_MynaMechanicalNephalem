extends CharacterState

const slide = "3"
const jump = "2"
const backup = "1"

func _frame_0():
	var dis = float(slide)*host.get_facing_int()
	
	host.apply_force(str(dis), "0")
func _frame_11():
	var dis = float(jump)*host.get_facing_int()* -1
	var dir = float(backup) * -1
	
	host.apply_force(str(dir), str(dis))
