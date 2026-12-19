extends CanvasLayer

@onready var left = $bar / hbox / left
@onready var right = $bar / hbox / right
@onready var down = $bar / hbox / down
@onready var up = $bar / hbox / up
@onready var interact = $bar / hbox / interact
@onready var bar = $bar

@export var hide_left: bool
@export var hide_right: bool
@export var hide_down: bool
@export var hide_up: bool
@export var hide_interact: bool

var lbl_l := "L"
var lbl_r := "R"
var lbl_d := "D"
var lbl_u := "U"
var lbl_a := "A"

func _ready():
	var sname := ""
	if get_tree().current_scene:
		sname = get_tree().current_scene.name.to_lower()
	if "move" in sname:
		lbl_l = "L:LEFT"
		lbl_r = "R:RIGHT"
		lbl_d = "D:BRAKE"
		lbl_u = "U:GAS"
		lbl_a = "A:ACT"
	elif "beans" in sname:
		lbl_l = "L:LEFT"
		lbl_r = "R:RIGHT"
		lbl_d = "D:DOWN"
		lbl_u = "U:GRAB"
		lbl_a = "A:EAT"
	elif "companion" in sname:
		lbl_l = "L:LOOK L"
		lbl_r = "R:LOOK R"
		lbl_d = "D:BACK"
		lbl_u = "U:LOOK U"
		lbl_a = "A:TALK"
	elif "dangerous" in sname:
		lbl_l = "L:LEFT"
		lbl_r = "R:RIGHT"
		lbl_d = "D:BRAKE"
		lbl_u = "U:GAS"
		lbl_a = "A:USE"
	elif "stuck" in sname:
		lbl_l = "L:LEFT"
		lbl_r = "R:RIGHT"
		lbl_d = "D:PULL"
		lbl_u = "U:PUSH"
		lbl_a = "A:ACT"

	_update_texts()
	if hide_left: left.modulate.a = 0
	if hide_right: right.modulate.a = 0
	if hide_down: down.modulate.a = 0
	if hide_up: up.modulate.a = 0
	interact.set_visible(!hide_interact)

func _update_texts():
	var p_d := Input.is_action_pressed("Down")
	down.self_modulate = Color.YELLOW if p_d else Color.WHITE
	down.text = "[center][" + lbl_d + "][/center]" if p_d else "[center]" + lbl_d + "[/center]"

	var p_u := Input.is_action_pressed("Up")
	up.self_modulate = Color.YELLOW if p_u else Color.WHITE
	up.text = "[center][" + lbl_u + "][/center]" if p_u else "[center]" + lbl_u + "[/center]"

	var p_l := Input.is_action_pressed("Left")
	left.self_modulate = Color.YELLOW if p_l else Color.WHITE
	left.text = "[center][" + lbl_l + "][/center]" if p_l else "[center]" + lbl_l + "[/center]"

	var p_r := Input.is_action_pressed("Right")
	right.self_modulate = Color.YELLOW if p_r else Color.WHITE
	right.text = "[center][" + lbl_r + "][/center]" if p_r else "[center]" + lbl_r + "[/center]"

	var p_a := Input.is_action_pressed("Interact")
	interact.self_modulate = Color.YELLOW if p_a else Color.WHITE
	interact.text = "[center][" + lbl_a + "][/center]" if p_a else "[center]" + lbl_a + "[/center]"

func _process(delta):
	if GameManager.freeze_input && !GameManager.is_paused:
		bar.modulate.a = 0.0
	else:
		bar.modulate.a = 1.0
	_update_texts()
