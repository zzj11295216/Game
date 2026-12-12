extends Node2D


var car_red_scene:PackedScene=preload("res://car_red.tscn")
var car_green_scene:PackedScene=preload("res://car_green.tscn")
var car_yellow_scene:PackedScene=preload("res://car_yellow.tscn")
@onready var Player=$duixiang/Player
@onready var Player_pos=$PlayerStart
var run_timer:int


#设置玩家出身点
func _ready() -> void:
	Player.global_position=Player_pos.global_position
	





#将汽车实例
func _on_timer_timeout() -> void:
	var car_yellow=car_yellow_scene.instantiate() as Area2D
	var car_green=car_green_scene.instantiate()as Area2D
	var car_red= car_red_scene.instantiate() as Area2D
	var zuobiao_maker_yellow=$zuobiao.get_children().pick_random() as Marker2D
	var zuobiao_maker_red=$zuobiao.get_children().pick_random() as Marker2D
	var zuobiao_maker_green=$zuobiao.get_children().pick_random() as Marker2D
	car_yellow.position=zuobiao_maker_yellow.position
	car_green.position=zuobiao_maker_green.position
	car_red.position = zuobiao_maker_red.position
	$duixiang.add_child(car_yellow)
	$duixiang.add_child(car_green)
	$duixiang.add_child(car_red)
	car_red.connect("body_entered",go_to_title)
	car_green.connect("body_entered",go_to_title)
	car_yellow.connect("body_entered",go_to_title)
	
func go_to_title(_body):
	print("玩家撞到了汽车")


func _on_yunxing_timer_timeout() -> void:
	run_timer +=1
	$CanvasLayer/Label.text="Time:"+" "+str(run_timer)
	if run_timer>Global.score:
		Global.score=run_timer
	
	pass # Replace with function body.
