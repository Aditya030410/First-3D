extends Area3D

var is_on = false
var prompt_text = "[E] Turn on"
var done = false


func _ready():
	_set_tv(false)

func interact():
	_set_tv(!is_on)
	get_tree().call_group("hud", "show_prompt", false, "")

func _set_tv(on):
	is_on = on
	prompt_text = "[E] Turn off" if on else "[E] Turn on"
	var root = get_parent()
	root.find_child("screen", true, false).visible = on
	var light = root.find_child("SpotLight3D", true, false)
	if light:
		light.visible = on
	var audio = root.find_child("TVAudio", true, false)
	if on:
		audio.play()
	else:
		audio.stop()
