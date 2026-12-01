extends Area3D

static var keys = 0
var near = false

func _ready():
	body_entered.connect(func(b): if b is CharacterBody3D: _set_near(true))
	body_exited.connect(func(b): if b is CharacterBody3D: _set_near(false))

func _set_near(value):
	near = value
	get_parent().get_node("PromptLabel").visible = value

func _input(event):
	if near and event is InputEventKey and event.pressed and event.keycode == KEY_E:
		keys += 1
		print("Keys: ", keys)
		get_parent().queue_free()
