extends Area3D

static var keys = 0
var near = false
@export var locked = false

func _ready():
	add_to_group("chest_key")
	body_entered.connect(func(b): if b is CharacterBody3D: _set_near(true))
	body_exited.connect(func(b): if b is CharacterBody3D: _set_near(false))

func unlock():
	locked = false
	get_parent().get_node("PromptLabel").visible = near

func _set_near(value):
	near = value
	get_parent().get_node("PromptLabel").visible = value and not locked

func _input(event):
	if near and not locked and event is InputEventKey and event.pressed and event.keycode == KEY_E:
		keys += 1
		get_tree().call_group("hud", "update_keys", keys)
		get_parent().queue_free()
