extends Level

@export var anim_intro: AnimationPlayer
@export var anim_passer: AnimationPlayer
@export var anim_cam: AnimationPlayer
@export var confirm: AudioStreamPlayer2D
@export var label: Label
@export var music: AudioStreamPlayer2D

var checking = true
var waiting = false

func _ready():
	var credit_layer = CanvasLayer.new()
	credit_layer.layer = 10
	var lbl = Label.new()
	lbl.text = "Ported by Anton28"
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	lbl.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	lbl.offset_left = -380
	lbl.offset_right = -24
	lbl.offset_top = 18
	lbl.offset_bottom = 60
	lbl.modulate = Color(0.85, 0.85, 0.85, 0.65)
	var fnt = load("res://fonts/MonospaceTypewriter.ttf")
	if fnt:
		lbl.add_theme_font_override("font", fnt)
	lbl.add_theme_font_size_override("font_size", 22)
	credit_layer.add_child(lbl)
	add_child(credit_layer)

	add_child(credit_layer)

	await get_tree().create_timer(9.35, false).timeout
	waiting = true
	anim_passer.play("pass")
	t = true
	Traffic()

func _process(delta):

	CheckSpace()

func CheckSpace():
	if Input.is_action_just_released("Interact") && waiting && !fs:
		fs = true
		Start()

var fs = false
func Check():
	if checking:
		match num_held:
			0:
				label.text = "       "

			1:
				label.text = ".      "
			2:
				label.text = ". .    "
			3:
				label.text = ". . .  "
				checking = false
				waiting = false
	if !checking && !waiting && !fs:
		Start()
		fs = true

func Start():
	label.text = ". . .  "
	confirm.play()
	anim_intro.play("start engine")
	anim_cam.play("check", 2)
	music.stop()
	await get_tree().create_timer(15, false).timeout
	LevelManager.load_level(LevelManager.INTRO)

var num_held = 0
func _unhandled_input(event: InputEvent) -> void :
	if waiting:
		if event.is_action_pressed("Left"):
			num_held += 1
		if event.is_action_released("Left"):
			num_held -= 1

		if event.is_action_pressed("Right"):
			num_held += 1
		if event.is_action_released("Right"):
			num_held -= 1

		if event.is_action_pressed("Down"):
			num_held += 1
		if event.is_action_released("Down"):
			num_held -= 1

var t = false
func Traffic():
	while t:
		await get_tree().create_timer(randf_range(30, 60), false).timeout
		anim_passer.stop()
		anim_passer.play("pass")
