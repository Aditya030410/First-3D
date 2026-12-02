extends CanvasLayer

func _ready():
	add_to_group("hud")

func update_keys(count):
	$Label.text = "Keys: " + str(count)
	

func show_prompt(value, text = "[E] Open"):
	print("HUD got ", value, " ", text)
	$PromptLabel.visible = value
	$PromptLabel.text = text
	
var keys = 0

func add_key():
	keys += 1
	$Label.text = "Keys: " + str(keys)
