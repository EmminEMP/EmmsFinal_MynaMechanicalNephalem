extends CharacterState
#-- TRINITY'S DRAG SCRIPT v2.6--


# NOTES:
#	- I have no idea why Nok's version even tries to work with floats and strings with his versions.
#		Positions are intigers...
#	- The drag weaken modifier uses division. Please do NOT add a 0 to the modifier.
#		- There is a failsafe to turn 0 into 1, and negatives into positives,
#			but PLEASE don't rely on this
#		- If a move doesn't need to drag the opponent, set the End on Tick property to 0 instead.
#	- Credit to Nok for the formatting, but if you see this Nok, detonate on the spot, home slice :3
#	- PLEASE DO NOT ADD A NEW KEY/VALUE TO THE DRAG POS DICTIONARY. I HAVE NO IDEA WHAT IT WOULD DO
#		- Technically it shouldn't do anything at all, but for the sake of safety, don't.
#	- The drag pos x and y already have player sizes accounted for, so numbers will vary quite a bit
#		compared to other drag scripts.

# CREDITS:
#	- Trinity: Creator of this drag script.
#	- Nok: Creator of the original drag script.



# == IF YOU DO NOT KNOW WHAT YOU ARE DOING. DO NOT TOUCH ANYTHING BELOW THIS NOTE. ==



# These properties can be edited through the inspector on the right ->
export var _c_Drag_Properties = 0
export var drag_on_block = false
export var drag_pos_x = 0
export var drag_pos_y = 0
#export var drag_pos = {
#	x = 0,
#	y = 0,
#}
export var end_on_tick = 0
export var drag_weaken_modifier = 2

# Internal variables.
var master_drag_mod = 0
var dragging = false
var blocked = false

# Resets the drag script on startup.
func _enter():
	dragging = false
	blocked = false

# Enables the drag script when hitting the opponent.
func _on_hit_something(obj, hitbox):
	._on_hit_something(obj, hitbox)
	if obj is Fighter:
		dragging = true

func _tick():
	# Failsafe to ensure the drag weaken modifier is both a positive number
	# and not 0. Why? Divide by 0 and see what happens.
	master_drag_mod = abs(drag_weaken_modifier) if drag_weaken_modifier != 0 else 1
	
	# The actual dragging stuff.
	if dragging == true and current_tick < end_on_tick:
		var opp_local = host.obj_local_center(host.opponent) # gets opponent's center position.
		var self_local = host.opponent.obj_local_center(host) # gets self center position.
		var opos = host.opponent.get_pos() # gets opponent's actual position.
		var pos = host.get_pos() # gets self actual position
		var base_offset = {
			x = self_local.x + opp_local.x, # aligns the the width of each player's collision.
			y = self_local.y + opp_local.y, # align the height of each player's collision.
		}
		# Sets the finalized position of where the drag script moves the opponent to.
		var final_drag = {
			x = ((pos.x - opos.x) + ((drag_pos_x + base_offset.x) * host.get_facing_int()))/drag_weaken_modifier,
			y = ((pos.y - opos.y) + ((drag_pos_y + base_offset.y)))/drag_weaken_modifier,
		}
		# moves the opponent with the calculations above.
		host.opponent.move_directly(final_drag.x * 1 if drag_pos_x >= 0 else -1, final_drag.y)
		if blocked == false:
			# Ensures the opponent can't land cancel/be put into knockdown.
			# This simple solution took me so long to figure out. I hate it here.
			host.opponent.hitlag_ticks += 1

# Enables drag script to function if the attack was blocked.
func on_got_blocked():
	.on_got_blocked()
	blocked = true
	if drag_on_block == true:
		dragging = true
