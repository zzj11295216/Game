extends Area2D
var car_did:=Vector2.LEFT
var speed:=150
var is_game_over:=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if position.x<0:
		car_did.x=1
		$Red.flip_h = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not is_game_over:
		position+=car_did*speed*delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	


func _on_body_entered(body: Node2D) -> void:
	call_deferred("change")
func change():
	get_tree().change_scene_to_file("res://lose.tscn")
