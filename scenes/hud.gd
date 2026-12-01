extends CanvasLayer

func _ready():
	add_to_group("hud")

func update_keys(count):
	$Label.text = "Keys: " + str(count)
	

func show_prompt(value):
	var tw = create_tween()
	if value:
		$PromptLabel.visible = true
		tw.tween_property($PromptLabel, "modulate:a", 1.0, 0.2)
	else:
		tw.tween_property($PromptLabel, "modulate:a", 0.0, 0.2)
