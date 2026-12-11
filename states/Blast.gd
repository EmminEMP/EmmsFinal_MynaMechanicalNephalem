extends CharacterState

const blastdist = "15"
const bump = "-5"

func _frame_0():
	host.reset_momentum()
	host.apply_force("0", bump)

func _frame_4():
	var dir = xy_to_dir(data.x*-1, data.y*-1, blastdist)
	if int(dir.x) <= 0:
		anim_name = "BlastB"
	host.apply_force(dir.x, dir.y)
