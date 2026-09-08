extends Sprite2D




func _ready() -> void:
	visible = false
	var o = owner
	if o is Enemy:
		o.direction_changed.connect(_on_direction_changed)
	pass 


func _on_direction_changed(new_dir: float) -> void:
	if new_dir < 0:
		flip_h = true
		position.x = -24
	if new_dir > 0:
		flip_h = true
		position.x = 24
	pass
