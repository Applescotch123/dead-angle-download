extends Node
# What this version's paints are called in the engine's cache where a computer draws with OpenGL. The game lays an empty file for each of
# them before its first picture: so a Windows PC gets only those programs ready that the game really draws with. A Mac cannot make
# these names. So before a version goes out, a Linux computer draws everything once, without a screen, and writes them down.

func _ready() -> void:
	GameSettings.current = GameSettings.new()
	Record.current = Record.new()
	Router.asks = false
	_run.call_deferred()

func _run() -> void:
	await get_tree().create_timer(1.0).timeout  # The menu has begun, with the level of graphics it found.
	for level: int in 2:  # FAST has words of its own in some paints.
		var glass: SubViewport = SubViewport.new()
		glass.own_world_3d = true
		glass.size = Vector2i(2, 2)
		glass.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		add_child(glass)
		var night: Play = Play.made(OfflineMultiplayerPeer.new(), "", 2)
		night.process_mode = Node.PROCESS_MODE_DISABLED
		night.get_node(^"Screens").free()
		glass.add_child(night)
		await Paints.prepare(night, func(_part: float) -> void: pass)
		glass.free()
		await Undercoat.lay(not Undercoat._is_plain(), get_tree().root)
	await get_tree().create_timer(1.0).timeout
	var names: PackedStringArray = []
	for folder: String in DirAccess.get_directories_at(Primer.CACHE):
		for file: String in DirAccess.get_files_at(Primer.CACHE.path_join(folder)):
			if file.ends_with(".cache") and FileAccess.get_file_as_bytes(Primer.CACHE.path_join(folder).path_join(file)).size() > 28:  # 28: an empty one.
				names.append(file.get_basename())
	names.sort()
	for one: String in names:
		print("NAME ", one)
	print("NAMES %d, version %s, %s" % [names.size(), ProjectSettings.get_setting("application/config/version"), RenderingServer.get_video_adapter_api_version()])
	get_tree().quit()
