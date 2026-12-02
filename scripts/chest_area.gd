extends Area3D

var done = false
var prompt_text = "[E] Open"

func interact():
	if done:
		return
	done = true
	$CollisionShape3D.set_deferred("disabled", true)
	get_tree().call_group("hud", "show_prompt", false, "")
	get_parent().get_node("wooden_crate_01_4k/AnimationPlayer").play("crate_open")
	await get_tree().create_timer(1.0).timeout
	get_tree().call_group("chest_key_area", "unlock")
