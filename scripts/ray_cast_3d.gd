extends RayCast3D

func _ready():
	collide_with_areas = true
	collide_with_bodies = false
	collision_mask = 2

func _input(event):
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_E and is_colliding():
		var c = get_collider()
		if c and c.has_method("interact"):
			c.interact()

func _physics_process(_delta):
	var looking = false
	var txt = ""
	if is_colliding():
		var c = get_collider()
		if c and c.has_method("interact") and not c.done:
			looking = true
			txt = c.prompt_text
	get_tree().call_group("hud", "show_prompt", looking, txt)
	print(looking, " ", txt)
