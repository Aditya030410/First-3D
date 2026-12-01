extends Area3D

@export var scare_image: Control
@export var sting: AudioStreamPlayer3D
@export var effect: Control

var used := false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if used or not body.is_in_group("player"):
		return
	used = true
	sting.play()
	scare_image.show()
	effect.show()
	await get_tree().create_timer(0.8).timeout
	scare_image.hide()
	effect.hide()
