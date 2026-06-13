extends RigidBody2D

var velocity = Vector2(0, 0);
var initial_velocity_length = velocity.length();

func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = (velocity.bounce(collision.get_normal()) * randf_range(0.85, 1.15) + 
			collision.get_collider_velocity() * randf_range(0.85, 1.15)).normalized() * initial_velocity_length
		# Play Sound Effect
		if (!$HitEffect.playing):
			$HitEffect.play()
			

func launch(opposite: bool = false) -> void:
	# Initial launch of the ball after the countdown ends
	var random_vector = randf()
	velocity = Vector2(random_vector, 1 - random_vector) * sqrt(350 * 350 + 350 * 350) * (-1 if opposite else 1)
	initial_velocity_length = velocity.length();

func delete_ball() -> void:
	queue_free()
