extends RayCast3D

func _input(event):
	if event is InputEventKey and event.pressed and event.keycode == KEY_E and is_colliding():
		var c = get_collider()
		if c and c.has_method("interact"):
			c.interact()
func _physics_process(_delta):
	var looking = is_colliding() and get_collider().has_method("interact") and not get_collider().opened
	get_tree().call_group("hud", "show_prompt", looking)
