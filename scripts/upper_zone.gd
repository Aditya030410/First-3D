extends Area3D

@export var anim_name = ""
var done = false
var prompt_text = "[E] Open"

func interact():
	if done:
		return
	done = true
	get_tree().call_group("hud", "show_prompt", false, "")
	get_parent().find_child("AnimationPlayer", true, false).play(anim_name)
	get_parent().find_child("CabinetAudio", true, false).play(0.8)
	for c in get_children():
		if c is CollisionShape3D:
			c.set_deferred("disabled", true)
