extends CanvasLayer

signal start_1p_game
signal start_2p_game
signal countdown_over
signal winner_message_over
signal winner_found
signal next_round

func display_start_screen():
	$Menu.show()
	$InGame.hide()
	$InGame/Countdown.show()

func display_in_game():
	$Menu.hide()
	$InGame.show()

func start_countdown():
	$InGame/CountdownPlayer.play("countdown");
	$CountdownSoundEffect.play()

func _on_1p_pressed() -> void:
	$ClickEffect.play()
	$Menu.hide()
	start_1p_game.emit()

func _on_2p_pressed() -> void:
	$ClickEffect.play()
	$Menu.hide()
	start_2p_game.emit()
	
func _on_countdown_player_animation_finished(anim_name: StringName) -> void:
	countdown_over.emit()
	pass # Replace with function body.

func add_away_score() -> void:
	var new_score = $InGame/AwayScore.text.to_int() + 1
	$InGame/AwayScore.text = String.num_int64(new_score)
	if new_score >= Global.MAX_POINTS:
		winner_found.emit("Player 2")
	else:
		next_round.emit()

func add_home_score() -> void:
	var new_score = $InGame/HomeScore.text.to_int() + 1
	$InGame/HomeScore.text = String.num_int64(new_score)
	if new_score >= Global.MAX_POINTS:
		winner_found.emit("Player 1")
	else:
		next_round.emit()

func reset_score() -> void:
	$InGame/AwayScore.text = "0"
	$InGame/HomeScore.text = "0"

func display_winner(winner_text: String):
	const format_text = "%s is\nYour Winner!"
	$InGame/Countdown.text = format_text % winner_text
	await get_tree().create_timer(3.0).timeout
	winner_message_over.emit()
