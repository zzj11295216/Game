extends CharacterBody2D


var Player_did:=Vector2.ZERO
var speed:=150


func _physics_process(_delta: float) -> void:
	Player_did=Input.get_vector("left","right","up","dowm")
	velocity=Player_did*speed
	move_and_slide()
	animel()

func animel():
	if Player_did:
		if Player_did.x<0:
			$PlayerSimple.animation="left"
		if Player_did.x>0:
			$PlayerSimple.animation="right"
		if Player_did.y<0:
			$PlayerSimple.animation="up"
		if Player_did.y>0:
			$PlayerSimple.animation="dowm"
	else:
		$PlayerSimple.frame=0
	
	
