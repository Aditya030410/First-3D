extends CanvasLayer

func _ready():
	add_to_group("hud")

func update_keys(count):
	$Label.text = "Keys: " + str(count)
	

func show_prompt(value, text = "[E] Open"):
	$PromptLabel.visible = value
	$PromptLabel.text = text
	
var keys = 0

func add_key():
	keys += 1
	$Label.text = "Keys: " + str(keys)
	if keys == 3:
		all_keys_found()

func all_keys_found():
	$Narrator.text = "You found them all... but something heard you. Don't get caught."
	$Narrator.visible = true
	await get_tree().create_timer(5.0).timeout
	$Narrator.visible = false
