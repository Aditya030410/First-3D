extends Area3D

var done = false
var prompt_text = "[E] Collect"


func _ready():
	print(get_parent().name, " ", get_parent().is_in_group("chest_key"))
	if get_parent().is_in_group("chest_key"):
		done = true
		add_to_group("chest_key_area")
		$CollisionShape3D.set_deferred("disabled", true)


func unlock():
	done = false
	$CollisionShape3D.set_deferred("disabled", false)

func interact():
	if done:
		return
	done = true
	get_tree().call_group("hud", "add_key")
	get_tree().call_group("hud", "show_prompt", false, "")
	get_parent().queue_free()
