extends CharacterState

const slide = "10"
const airslide = "3"

func _frame_0():
	if host.is_grounded() == true:
		var dis = float(slide)*host.get_facing_int()
		host.apply_force(str(dis), "0")
	else:
		var dis = float(airslide)*host.get_facing_int()
		host.apply_force(str(dis), "-3")
