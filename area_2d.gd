extends Area2D





func _on_body_entered(_body: Node2D) -> void:
	call_deferred("change")
	print("you are win")

	pass # Replace with function body.
func change():
	get_tree().change_scene_to_file("res://win.tscn")
