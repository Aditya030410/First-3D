extends Area3D

@export var anim_name = ""
var opened = false

func interact():
	if opened:
		return
	opened = true
	get_tree().call_group("hud", "show_prompt", false)
	get_parent().find_child("AnimationPlayer", true, false).play(anim_name)
