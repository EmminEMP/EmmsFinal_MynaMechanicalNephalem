extends CharacterState

const knock = "3"
const fuckingrecoil = "25"

func _frame_6():
	var dis = float(knock)*host.get_facing_int()
	host.apply_force(str(dis * -1), "-2")

func _frame_17():
	var vel = host.get_vel()
	host.set_vel(vel.x, "0")
	
func _frame_18():
	var dis = fuckingrecoil
	host.apply_force("0", dis)
