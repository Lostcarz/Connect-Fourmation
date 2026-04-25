extends Node2D

const ROWS = 6
const COLS = 7

var grid = []

func _ready():
	initialize_grid()

func initialize_grid():
	grid.clear()
	for r in range(ROWS):
		grid.append([])
		for c in range(COLS):
			grid[r].append(0)

func drop_piece(col, player):
	for r in range(ROWS - 1, -1, -1):
		if grid[r][col] == 0:
			grid[r][col] = player
			return r
	return -1

func pop_out(col, player):
	if grid[ROWS - 1][col] != player:
		return false
	
	for r in range(ROWS - 1, 0, -1):
		grid[r][col] = grid[r - 1][col]
	
	grid[0][col] = 0
	
	queue_redraw()
	return true

func check_win(row, col, player):
	return(
		count_direction(row, col, 1, 0, player) + count_direction(row, col, -1, 0, player) > 2 or 
		count_direction(row, col, 0, 1, player) + count_direction(row, col, 0, -1, player) > 2 or
		count_direction(row, col, 1, 1, player) + count_direction(row, col, -1, -1, player) > 2 or
		count_direction(row, col, 1, -1, player) + count_direction(row, col, -1, 1, player) > 2
	)

func count_direction(r, c, dr, dc, player):
	var count = 0
	var row = r + dr
	var col = c + dc
	
	while row >= 0 and row < ROWS and col >= 0 and col < COLS:
		if grid[row][col] == player:
			count += 1
		else:
			break
		row += dr
		col += dc
	
	return count

func _draw():
	for r in range(ROWS):
		for c in range(COLS):
			var color = Color.WHITE
			if grid[r][c] == 1:
				color = Color.RED
			elif grid[r][c] == 2:
				color = Color.YELLOW
			
			draw_circle(Vector2(c * 100 + 50, r * 100 + 50), 40, color)
