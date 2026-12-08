extends CanvasLayer


var lines = [
	"You took all three. Quietly. Carefully.",
	"Funny. It never looked for you.",
	"Because it didn't have to.",
	"Every key you picked up... was a step closer to the door it wanted opened.",
	"Behind you, the floor begins to breathe.",
	"Welcome to the Vance house."
]

func _ready():
	add_to_group("midtro")
	hide()

func start():
	show()
	print("midtro started")
	$Label.text = ""
	$ColorRect.modulate.a = 0.0
	var fade = create_tween()
	fade.tween_property($ColorRect, "modulate:a", 1.0, 2.0)
	await fade.finished
	for line in lines:
		$Label.text = line
		$Label.visible_ratio = 0.0
		$AudioStreamPlayer3D.play()
		var tw = create_tween()
		tw.tween_property($Label, "visible_ratio", 1.0, 2.5)
		await tw.finished
		$AudioStreamPlayer3D.stop()
		await get_tree().create_timer(2.0).timeout
	$Label.hide()
	var cam = get_tree().current_scene.find_child("CutsceneCam", true, false)
	cam.make_current()
	var fade_in = create_tween()
	fade_in.tween_property($ColorRect, "modulate:a", 0.0, 2.0)
	await fade_in.finished
	get_tree().call_group("floor_panel", "open")
	await get_tree().create_timer(3.0).timeout
