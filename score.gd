extends CanvasLayer

@export var points = 5
@export var moving : Node2D
@onready var label:Label = $ScoreLabel

var score = 0
var running = true

func _process(delta: float) -> void:
	if not running:
		return
	if moving.velocity.x > 0:
		score = score+points*delta
	label.text = "Score : "+str(int(score))
	
func stop() -> void:
	running = false
	
func get_score() -> int:
	return int(score)
