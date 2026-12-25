extends StaticBody3D

func open():
	var t = create_tween()
	t.tween_property(self, "position:x",position.x + 7,5.0)
	

func _ready():
	add_to_group("floorpanel")
	
	
	
