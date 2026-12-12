extends Area2D
var car_did:=Vector2.LEFT
var speed :=150
var is_game_over:=false

func _ready() -> void:
	if position.x<0:
		car_did.x=1
		$Sprite2D.flip_h = true

func _physics_process(delta: float) -> void:
	position+=car_did*speed*delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	pass # Replace with function body.

func change():
	get_tree().change_scene_to_file("res://lose.tscn")


func _on_body_entered(_body: Node2D) -> void:
	call_deferred("change")
	pass # Replace with function body.
