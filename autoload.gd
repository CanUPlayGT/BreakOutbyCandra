extends Node

var score : int 
var saved_score : int = 0
var current_level : int = 1
enum State {NOT_STARTED, PLAYING, GAME_OVER, GAME_WIN, GAME_END}
var current_state : State = State.NOT_STARTED

var dumblevel_grid : Array =   [0, 0, 0, 0, 0, 0, 0,
								0, 0, 0, 0, 0, 0, 1,
								0, 0, 0, 0, 0, 0, 0,
								0, 0, 0, 0, 0, 0, 0]
var level1_grid : Array =  [1, 1, 1, 1, 1, 1, 1,
							1, 1, 1, 1, 1, 1, 1,
							0, 0, 0, 0, 0, 0, 0,
							0, 0, 0, 0, 0, 0, 0]
var level2_grid : Array =  [1, 1, 1, 1, 1, 1, 1,
							1, 1, 1, 1, 1, 1, 1,
							1, 1, 1, 1, 1, 1, 1,
							0, 0, 1, 1, 1, 0, 0]
var level3_grid : Array =  [1, 1, 1, 1, 1, 1, 1,
							1, 1, 1, 1, 1, 1, 1,
							1, 1, 1, 1, 1, 1, 1,
							2, 2, 2, 2, 2, 2, 2]
