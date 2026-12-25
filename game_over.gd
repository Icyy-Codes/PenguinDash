extends CanvasLayer

@export var player : Node2D
@export var score : CanvasLayer
@export var dy = 800
@onready var button1 : Button = $PlayAgain
@onready var button2 : Button = $MainMenu

const save = "user://highscore.cfg"
var tri = false

func play1() -> void:
	get_tree().change_scene_to_file("res://main.tscn")

func play2() -> void:
	get_tree().change_scene_to_file("res://Main_Menu.tscn")

func high_score() -> int:
	var cfg = ConfigFile.new()
	if cfg.load(save) == OK:
		return cfg.get_value("game","high_score",0)
	return 0
	
func save_high_score(value:int) -> void:
	var cfg = ConfigFile.new()
	cfg.set_value("game","high_score",value)
	cfg.save(save)

func _ready() -> void:
	hide()
	button1.pressed.connect(play1)
	button2.pressed.connect(play2)
	
func _process(delta: float) -> void:
	if tri or player == null:
		return
	if player.global_position.y > dy:
		tri = true
		score.stop()
		var sc:int = score.get_score()
		var highest = high_score()
		if sc>highest:
			highest = sc
			save_high_score(highest)
		$CurrentScore.text = "Score : "+str(sc)
		$HighScore.text = "Highest score : "+str(highest)
		show()
