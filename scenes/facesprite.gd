extends Sprite2D

@export var wobbleSpeed: float = 10
@export var rotAmt: float = 0.2
@export var strchAmt: float = 0.5
@export var bncSpd: float = 5
@export var bncAmt: float = 10

var startY: float = 0
var timeP: float = 0
var baseScale: Vector2

func _ready() -> void:
	startY = position.y
	baseScale = scale

func _process(delta: float) -> void:
	timeP += delta
	
	rotation = sin(timeP * wobbleSpeed) * rotAmt
	position.y = startY + (sin(timeP * bncSpd) * bncAmt)
	var stretch = (sin(timeP * wobbleSpeed) * strchAmt)
	scale.x = baseScale.x - stretch
	scale.y = baseScale.y + stretch
