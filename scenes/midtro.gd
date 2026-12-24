extends CanvasLayer


var lines = [
	"You took all three. Quietly. Carefully.",
	"Funny. It never looked for you.",
	"Because it didn't have to.",
	"Every key you picked up... was a step closer to the door it wanted opened.",
	"Behind you, the floor begins to breathe.",
	"Welcome to the Vance house."
	]
@onready var cam = get_tree().get_first_node_in_group("midtrocam")
func _ready():
	add_to_group("midtro")
	hide()

func start():
	show()
	$Label.text = ""
	$ColorRect.modulate.a = 0.0
	var fadeout = create_tween()
	fadeout.tween_property($ColorRect, "modulate:a", 1.0, 2.0)
	await fadeout.finished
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
	cam.make_current()
	await get_tree().process_frame
	await get_tree().process_frame
	await fade(0.0, 1.5)
	var panel = get_tree().current_scene.find_child("floorpanel",true,false)
	print("pabnel:", panel)
	panel.open()
	await get_tree().create_timer(6.0).timeout
	
	await fade(1.0,1.0)
	var player = get_tree().get_first_node_in_group("player")
	var spawn = get_tree().current_scene.find_child("playerspawn", true, false)
	if player and spawn:
		player.global_position = spawn.global_position
		var pcam = player.find_child("Camera3D", true, false)
		if pcam:
			pcam.make_current()
	await fade(0.0,1.5)
	hide()
func fade(target,time):
	var t = create_tween()
	t.tween_property($ColorRect,"modulate:a", target, time)
	await t.finished
