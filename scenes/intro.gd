extends CanvasLayer

var lines = [
	"They say the Vance house never lets anyone leave.",
	"Years ago a family drove up to this gate. Only the car came back.",
	"Three keys are hidden in the house and garden.",
	"Find all three. ",
	"And whatever you do... don't let it see you take them."
]

func _ready():
	for line in lines:
		$Label.text = line
		$Label.visible_ratio = 0.0
		$AudioStreamPlayer3D.play()
		var tw = create_tween()
		tw.tween_property($Label, "visible_ratio", 1.0, 2.5)
		await tw.finished
		$AudioStreamPlayer3D.stop()
		await get_tree().create_timer(2.0).timeout
	var fade = create_tween()
	fade.tween_property($ColorRect, "modulate:a", 0.0, 2.0)
	$Label.hide()
	$AudioStreamPlayer3D.stop()
	await fade.finished
	hide()
