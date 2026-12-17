extends AutoworkTest

var _created_keys: Array[String] = []


func _after_each() -> void:
	for k in _created_keys:
		Betacade.remove(k)
	_created_keys.clear()


func _track_key(key: String) -> String:
	if not _created_keys.has(key):
		_created_keys.append(key)
	return key


func test_betacade_off_host_state_and_events() -> void:
	assert_false(Betacade.is_on_host())
	assert_false(Betacade.is_available())
	assert_false(Betacade.is_replaying())

	Betacade.set_state({"hp": 100, "stage": 1})
	Betacade.event("session.start")
	Betacade.event("level.complete", {"level": 1, "stars": 3})
	Betacade.submit_score(4250.5)
	Betacade.achieve("first-clear")
	assert_eq(Betacade.get_last_error(), "", "Betacade off-host calls should not set last_error")


func test_betacade_save_load_remove_roundtrip() -> void:
	var dict_key := _track_key("aw_betacade_dict")
	var payload := {"level": 4, "name": "hero", "flags": [true, false]}
	assert_true(Betacade.save(dict_key, payload), "Betacade.save should succeed on desktop")

	var loaded: Variant = Betacade.load(dict_key)
	assert_typeof(loaded, TYPE_DICTIONARY)
	assert_eq(int(loaded["level"]), 4)
	assert_eq(String(loaded["name"]), "hero")
	assert_eq(loaded["flags"], [true, false])

	var num_key := _track_key("aw_betacade_score")
	assert_true(Betacade.save(num_key, 99))
	var loaded_num: Variant = Betacade.load(num_key)
	assert_almost_eq(float(loaded_num), 99.0, 0.001)

	# Overwrite existing key.
	assert_true(Betacade.save(num_key, "updated"))
	assert_eq(Betacade.load(num_key), "updated")

	# Remove key and confirm default fallback.
	Betacade.remove(dict_key)
	assert_eq(Betacade.load(dict_key, "missing_default"), "missing_default")
	assert_null(Betacade.load(dict_key))

	# Removing a non-existent key must be a safe no-op.
	Betacade.remove("aw_betacade_never_existed")


func test_betacade_rejects_empty_save_key() -> void:
	assert_false(Betacade.save("", 123), "Betacade.save must reject an empty key")
	assert_eq(Betacade.load("", "fallback"), "fallback")
