extends CharacterState

const teledist = "200"
const bump = "-10"

func _frame_0():
	var vel = host.get_vel()
	
	host.set_vel(vel.x, "0")
	host.start_throw_invulnerability()
func _frame_12():
	host.start_invulnerability()
	
func _frame_20():
	var dir = xy_to_dir(data.XYPlot.x, data.XYPlot.y, teledist)
	var vel = host.get_vel()
	
	if data.Check:
		host.set_vel("0", "0")
		host.apply_force("0", bump)
	else:
		host.set_vel(vel.x, "0")
		
	host.move_directly(dir.x, dir.y)
	host.end_throw_invulnerability()
	host.end_invulnerability()
