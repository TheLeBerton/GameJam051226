extends Node

@export var winning_score: int = 100

var scores := {"player": 0, "ai": 0}
var game_finished := false

signal score_changed(who: String, new_score: int)
signal game_over(winner: String)

func add_points(who: String, amount: int) -> void:
	if who == "":
		return
	scores[who] += amount
	#print("[SCORE] ", who, " +", amount, " -> ", scores[who])
	score_changed.emit(who, scores[who])
	if scores[who] >= winning_score:
		game_over.emit(who)

func reset() -> void:
	scores["player"] = 0
	score_changed.emit("player", 0)
	scores["ai"] = 0
	score_changed.emit("ai", 0)
