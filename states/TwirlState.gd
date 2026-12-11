extends "res://_MYNA/characters/myna/Drag_Script_TRIN_v2.6.gd"

const shmovement = "3"
const fall = "3"

func _frame_0():
	var dis = float(shmovement)*host.get_facing_int()
	host.apply_force(str(dis), fall)
