extends Node

var boardX: int;
var boardY: int;
var ball: RigidBody2D;
# Determines where the ball gets launched
var p1Winner: bool;
var player1 : CharacterBody2D
var player2 : CharacterBody2D 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	boardX = $Board.size[0];
	boardY = $Board.size[1];
	$Board/Camera2D.position = Vector2(boardX / 2, boardY / 2);
	$Board/HUD.display_start_screen()

func start(isNpc=false) -> void:
	# Spawn Players
	player1 = preload("res://scenes/player.tscn").instantiate();
	player1.name = "player1";
	add_child(player1);
	player1.position = Vector2(boardX * 6 / 7, boardY / 2);
	
	player2 = preload("res://scenes/player.tscn").instantiate();
	player2.name = "npc" if isNpc else "player2";
	add_child(player2);
	player2.position = Vector2(boardX * 1 / 7, boardY / 2);
	
	$Board/HUD.display_in_game()
	$Board/HUD.start_countdown()

func _on_hud_start_1p_game() -> void:
	start(true)

func _on_hud_start_2p_game() -> void:
	start()
	
func _on_hud_countdown_over() -> void:
	ball = preload("res://scenes/ball.tscn").instantiate();
	ball.position = Vector2(boardX / 2, boardY / 2);
	add_child(ball);
	
	# Throw the ball
	ball.launch(p1Winner if p1Winner else !!randi_range(0, 1));

func _on_p_1_win_condition_body_entered(body: Node2D) -> void:
	p1Winner = true
	on_win(true)

func _on_p_2_win_condition_body_entered(body: Node2D) -> void:
	p1Winner = false
	on_win(false)
	
func on_win(isP1: bool):
	ball.delete_ball()
	if (isP1):
		$Board/HUD.add_home_score()
	else:
		$Board/HUD.add_away_score()
		

func _on_hud_next_round() -> void:
	$Board/HUD.start_countdown()

func _on_hud_winner_found(player: String) -> void:
	$Board/HUD.display_winner(player)

func _on_hud_winner_message_over() -> void:
	$Board/HUD.reset_score()
	player1.queue_free()
	player2.queue_free()
	$Board/HUD.display_start_screen()
	
