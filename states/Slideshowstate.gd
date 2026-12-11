extends CharacterState

const slide = "15"
const jump = "-12"

func _frame_0():
	var dis = float(slide)*host.get_facing_int()
	
	host.apply_force(str((dis/100)*data.x), "0")

func _frame_6():
	host.apply_force("0", jump)
