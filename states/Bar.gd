extends CharacterState

const swingdist = "10"

func _frame_0():
	host.reset_momentum()
	
func _frame_20():
	host.apply_force(str(int(swingdist)*host.get_facing_int()), "-10")
