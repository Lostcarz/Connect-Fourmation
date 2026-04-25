extends Node2D

@onready var board = $Board
var current_player = 1

func _input(event):
	if event is InputEventMouseButton and event.pressed:
		var local_x = event.position.x - board.position.x
		var col = int(local_x / 100)
		
		if col < 0 or col >= 7:
			return
			
		if event.button_index == MOUSE_BUTTON_LEFT:
			play_turn(col)
		
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			pop_turn(col)
		

func play_turn(col):
	var row = board.drop_piece(col, current_player)
	
	if row != -1:
		board.queue_redraw()
		
		if board.check_win(row, col, current_player):
			print("Player", current_player, "wins!")
		else:
			switch_player()

func pop_turn(col):
	var success = board.pop_out(col, current_player)
	
	if success:
		if check_any_win(current_player):
			print("Player ", current_player, " wins!")
		else:
			switch_player()

func check_any_win(player):
	for r in range(board.ROWS):
		for c in range(board.COLS):
			if board.grid[r][c] == player:
				if board.check_win(r, c, player):
					return true
	return false

func switch_player():
	current_player = 2 if current_player == 1 else 1
