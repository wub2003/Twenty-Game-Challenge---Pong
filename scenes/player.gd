extends CharacterBody2D

const COMPUTER_TEXTURE = preload("res://assets/arts/Computer.png");


func _ready() -> void:
	if (name != 'player1'):
		$Sprite2D.texture = COMPUTER_TEXTURE
	pass



func _physics_process(delta: float) -> void:
	velocity.x = 0;
	velocity.y = 0;
	if (name == 'player1'):
		if (Input.is_action_pressed("P1Down") && Input.is_action_pressed("P1Up")):
			velocity.y = 0;
		elif (Input.is_action_pressed("P1Down")):
			velocity.y = Global.Y_VELOCITY;
		elif (Input.is_action_pressed("P1Up")):
			velocity.y = -Global.Y_VELOCITY;
	if (name == 'player2'):
		if (Input.is_action_pressed("P2Down") && Input.is_action_pressed("P2Up")):
			velocity.y = 0;
		elif (Input.is_action_pressed("P2Down")):
			velocity.y = Global.Y_VELOCITY;
		elif (Input.is_action_pressed("P2Up")):
			velocity.y = -Global.Y_VELOCITY;
	if (name == 'npc'):
		var ball: RigidBody2D = get_node_or_null("../Ball")
		if (!!ball):
			if (ball.velocity[0] < 0):
				if position[1] > ball.position[1]:
					velocity.y = -Global.Y_VELOCITY
				elif position[1]< ball.position[1]:
					velocity.y = Global.Y_VELOCITY

	
	move_and_slide();
