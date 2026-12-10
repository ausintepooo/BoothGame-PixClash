extends Node

var p1_team: Array = []
var p2_team: Array = []

var menu_bgm_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer
var cursor_sfx_player: AudioStreamPlayer
var battle_bgm_player: AudioStreamPlayer
var hurt_sfx_player: AudioStreamPlayer 
var dead_sfx_player: AudioStreamPlayer

var menu_bgm_stream: AudioStream = preload("res://assets/BgMusic-soundfx/menu_bgm.mp3")
var select_sfx_stream: AudioStream = preload("res://assets/BgMusic-soundfx/hero_select.wav")
var cursor_sfx_stream: AudioStream = preload("res://assets/BgMusic-soundfx/pick-hero.wav")
var battle_bgm_stream: AudioStream = preload("res://assets/BgMusic-soundfx/battle.mp3")
var hurt_sfx_stream: AudioStream = preload("res://assets/BgMusic-soundfx/ewan.wav")
var dead_sfx_stream: AudioStream = preload("res://assets/BgMusic-soundfx/dead.wav")

const CURSOR_START_OFFSET: float = 0.0

func _ready():
	menu_bgm_player = AudioStreamPlayer.new()
	menu_bgm_player.volume_db = -18.0
	add_child(menu_bgm_player)

	battle_bgm_player = AudioStreamPlayer.new()
	battle_bgm_player.volume_db = -18.0
	add_child(battle_bgm_player)

	sfx_player = AudioStreamPlayer.new()
	sfx_player.stream = select_sfx_stream
	sfx_player.volume_db = 2.0
	add_child(sfx_player)

	cursor_sfx_player = AudioStreamPlayer.new()
	cursor_sfx_player.stream = cursor_sfx_stream
	cursor_sfx_player.volume_db = 6.0
	add_child(cursor_sfx_player)

	# Ito yung kulang kanina kaya hindi nag-play ang hurt at dead SFX:
	hurt_sfx_player = AudioStreamPlayer.new()
	hurt_sfx_player.stream = hurt_sfx_stream
	hurt_sfx_player.volume_db = 4.0
	add_child(hurt_sfx_player)

	dead_sfx_player = AudioStreamPlayer.new()
	dead_sfx_player.stream = dead_sfx_stream
	dead_sfx_player.volume_db = 4.0
	add_child(dead_sfx_player)

func play_menu_bgm():
	stop_battle_bgm()
	menu_bgm_player.volume_db = -18.0
	if menu_bgm_stream and menu_bgm_player.stream != menu_bgm_stream:
		menu_bgm_player.stream = menu_bgm_stream
	if menu_bgm_player.stream and not menu_bgm_player.playing:
		menu_bgm_player.play()

func stop_menu_bgm():
	if menu_bgm_player and menu_bgm_player.playing:
		menu_bgm_player.stop()

func play_battle_bgm():
	stop_menu_bgm()
	if battle_bgm_stream and battle_bgm_player.stream != battle_bgm_stream:
		battle_bgm_player.stream = battle_bgm_stream
	if battle_bgm_player.stream and not battle_bgm_player.playing:
		battle_bgm_player.play()

func stop_battle_bgm():
	if battle_bgm_player and battle_bgm_player.playing:
		battle_bgm_player.stop()

func play_select_sfx():
	if sfx_player and sfx_player.stream:
		sfx_player.play()

func play_cursor_sfx():
	if cursor_sfx_player and cursor_sfx_player.stream:
		cursor_sfx_player.play(CURSOR_START_OFFSET)
		
func play_hurt_sfx():
	if hurt_sfx_player and hurt_sfx_player.stream:
		hurt_sfx_player.pitch_scale = randf_range(0.92, 1.08)
		hurt_sfx_player.play()

func play_dead_sfx():
	if dead_sfx_player and dead_sfx_player.stream:
		dead_sfx_player.play()
