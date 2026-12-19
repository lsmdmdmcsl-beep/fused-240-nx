class_name DialogueSegment extends Node3D

@export var anim_show: AnimationPlayer
@export var label: Label3D

@export var speaker: AudioStreamPlayer2D
@export var sounds_click: Array[AudioStream]
@export var is_carcube: bool

var sound_array_active = []

@export var parent: Node3D
@export var offset: Vector3
@export var label_face_camera = false
@export var cam: Camera3D

signal finished_talking

var show_id: int = 0

func _ready() -> void:
	if label:
		label.text = ""
		label.visible = false
	anim_show.play("snap hide")

func _process(delta):
	if parent == null:
		return

	if is_carcube:
		global_position = GameManager.player.carcube_movement.parent_pos.global_position + offset
	else:
		global_position = parent.global_position + offset

	if label_face_camera && cam != null:
		label.look_at(cam.global_position)

func ShowText(text: String, duration: float):
	show_id += 1
	var my_id := show_id
	if !"\n" in text:
		text = "\n" + text
	letter_index = -1
	currently_typed_text = ""
	if label:
		label.text = ""
		label.visible = true
	typing = true
	text_to_type = text
	TypeText(my_id)
	anim_show.play("show")
	await get_tree().create_timer(duration, false).timeout
	if my_id != show_id:
		return
	typing = false
	anim_show.play("hide")
	await get_tree().create_timer(0.35, false).timeout
	if my_id == show_id and label:
		label.text = ""
		label.visible = false

var typing = false
var letter_delay = 0.09
var text_to_type = ""
var currently_typed_text = ""
var letter_index = 0
var pitch_multiplier = 1.0

func TypeText(my_id: int):
	while typing and my_id == show_id:
		letter_index += 1
		if currently_typed_text != text_to_type:
			if letter_index < text_to_type.length():
				PlayRandomClick()
				currently_typed_text += text_to_type[letter_index]
		if label:
			label.text = currently_typed_text
		await get_tree().create_timer(letter_delay, false).timeout

	if my_id == show_id:
		finished_talking.emit()

func PlayRandomClick():
	if sound_array_active == []:
		sound_array_active = sounds_click.duplicate()
		sound_array_active.shuffle()
	speaker.stream = sound_array_active[0]
	sound_array_active.remove_at(0)
	if is_carcube:
		speaker.pitch_scale = 0.3 * pitch_multiplier
	else:
		speaker.pitch_scale = 0.8 * pitch_multiplier
	speaker.play()
