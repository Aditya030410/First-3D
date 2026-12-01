extends StaticBody3D

var near = false
var opened = false

func _ready():
	$interactarea.body_entered.connect(func(b): if b is CharacterBody3D: _set_near(true))
	$interactarea.body_exited.connect(func(b): if b is CharacterBody3D: _set_near(false))

func _set_near(value):
	near = value
	$PromptLabel.visible = value and not opened

func _input(event):
	if near and not opened and event is InputEventKey and event.pressed and event.keycode == KEY_E:
		opened = true
		$PromptLabel.visible = false
		$wooden_crate_01_4k/AnimationPlayer.play("crate_open")
		await get_tree().create_timer(1.0).timeout
		get_tree().call_group("chest_key", "unlock")
