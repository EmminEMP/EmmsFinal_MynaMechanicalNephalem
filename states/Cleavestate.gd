extends CharacterState

const slide = "8"
const airslide = "8"

func _frame_0():
	if host.is_grounded() == true:
		var dis = float(slide)*host.get_facing_int()
		host.apply_force(str(dis), "0")
	else:
		var dis = float(airslide)*host.get_facing_int()
		host.apply_force(str(dis), "0")
