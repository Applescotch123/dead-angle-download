extends Node
# Plays the downloaded game by itself, without a window, on a fresh computer: SNIPERS ONLY with three computers,
# then THE ESCAPE with three computers, past the sniper's windows and the trap board, then HOST A GAME, which two more copies
# of the game join as friends would: one by address (127.0.0.1), one by the code in the lobby. Every line also goes to check.txt.

const PHASES: Array[String] = ["LOBBY", "PREPARE", "CHASE", "RESULTS"]

var _file: FileAccess
var _good: bool = true

func _ready() -> void:
	if OS.get_environment("CI") != "true":  # On a person's own computer their settings and coins stay as they are.
		GameSettings.current = GameSettings.new()
		Record.current = Record.new()
	for word: String in OS.get_cmdline_user_args():
		if word.begins_with("--join-check="):
			_join.call_deferred(word.trim_prefix("--join-check="))  # A second copy: the friend who joins.
			return
		if word.begins_with("--extra"):
			return  # One of the computers: it only plays.
	_file = FileAccess.open("user://check.txt", FileAccess.WRITE)
	_run.call_deferred()

func _say(line: String) -> void:
	_file.store_line("CHECK " + line)
	_file.flush()
	printerr("CHECK ", line)

func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout

func _run() -> void:
	_say("%s, version %s, %s" % [OS.get_name(), ProjectSettings.get_setting("application/config/version"), "the finished game" if OS.has_feature("template") else "the editor"])
	for button: String in ["%Duel", "%Escape"]:
		get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
		await _wait(1.0)
		(get_tree().current_scene.get_node(button) as Button).pressed.emit()
		await _wait(2.5)
		var play: Node = get_tree().current_scene
		(play.get_node("Screens/Lobby").get_node("%Ready") as Button).pressed.emit()
		await _wait(35.0 if button == "%Duel" else 75.0)  # Snipers Only begins after 20 s, THE ESCAPE after 50.
		var game: Object = play.get("game")
		var people: Array = (play.get("session").get("players") as Dictionary).values()
		var computers: int = people.filter(func(one: Object) -> bool: return one.get("computer")).size()
		var phase: String = PHASES[game.get("phase")]
		_good = _good and phase == "CHASE" and computers >= 3
		_say("%s: %s, %d players, %d of them computers, %d s left" % [button.trim_prefix("%"), phase, people.size(), computers, roundi(game.get("left"))])
	Router.asks = OS.get_environment("CI") == "true"  # On a person's own computer this check never asks their router.
	Operator.works = true  # Without a window nobody asks for a code by themselves.
	get_tree().change_scene_to_file("res://scenes/main/main_menu.tscn")
	await _wait(1.0)
	var menu: Node = get_tree().current_scene
	(menu.get_node("%Play") as Button).pressed.emit()
	await _wait(0.5)
	(menu.get_node("%Host") as Button).pressed.emit()
	for i: int in 60:
		await _wait(0.25)
		if not Operator.asking and get_tree().current_scene.has_node("Screens/Lobby"):
			break
	for way: String in ["127.0.0.1", Operator.code]:
		if not way.is_empty():
			OS.create_process(OS.get_executable_path(), ["--headless", "--", "--join-check=" + way])
	await _wait(24.0)
	var host: Node = get_tree().current_scene
	var friends: int = (host.get("session").get("players") as Dictionary).values().filter(func(one: Object) -> bool: return not one.get("computer")).size()
	var said: String = (host.get_node("Screens/Lobby").get_node("%Address") as Label).text.replace("\n", " / ")
	_good = _good and friends >= 3
	_say("HOST A GAME: %d people in the lobby (the host, one by address, one by code); the lobby says '%s'" % [friends, said])
	_say("done" if _good else "problem")
	get_tree().quit()

func _join(way: String) -> void:
	Operator.works = true
	await _wait(1.5)
	var menu: Node = get_tree().current_scene
	(menu.get_node("%Play") as Button).pressed.emit()
	await _wait(0.5)
	(menu.get_node("%Address") as LineEdit).text = way
	(menu.get_node("%Join") as Button).pressed.emit()
	await _wait(25.0)
	get_tree().quit()
