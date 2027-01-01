/*!
 * Copyright (c) 2020 Aleksej Komarov
 * SPDX-License-Identifier: MIT
 */

/**
 * tgui_panel datum
 * Hosts tgchat and other nice features.
 */
/datum/tgui_panel
	var/client/client
	var/datum/tgui_window/window
	var/broken = FALSE
	var/initialized_at
	/// Debounces the protected-playback notice so a failing track doesn't spam the player.
	var/protected_playback_warned = FALSE
	/// Whether this client was already told their WebView2 is outdated.
	var/outdated_browser_warned = FALSE

/datum/tgui_panel/New(client/client, id)
	src.client = client
	window = new(client, id)
	window.subscribe(src, PROC_REF(on_message))

/datum/tgui_panel/Del()
	window.unsubscribe(src)
	window.close()
	return ..()

/**
 * public
 *
 * TRUE if panel is initialized and ready to receive messages.
 */
/datum/tgui_panel/proc/is_ready()
	return !broken && window.is_ready()

/**
 * public
 *
 * Initializes tgui panel.
 */
/datum/tgui_panel/proc/initialize(force = FALSE)
	set waitfor = FALSE
	// Minimal sleep to defer initialization to after client constructor
	sleep(1 TICKS)
	initialized_at = world.time
	// Perform a clean initialization
	window.initialize(
		strict_mode = TRUE,
		assets = list(
			get_asset_datum(/datum/asset/simple/tgui_panel),
		))
	window.send_asset(get_asset_datum(/datum/asset/simple/namespaced/fontawesome))
	window.send_asset(get_asset_datum(/datum/asset/simple/namespaced/tgfont))
	window.send_asset(get_asset_datum(/datum/asset/simple/roguefonts))
	// window.send_asset(get_asset_datum(/datum/asset/spritesheet_batched/chat))
	// Other setup
	request_telemetry()
	addtimer(CALLBACK(src, PROC_REF(on_initialize_timed_out)), 5 SECONDS)
	window.send_message("testTelemetryCommand")

/**
 * private
 *
 * Called when initialization has timed out.
 */
/datum/tgui_panel/proc/on_initialize_timed_out()
	// Currently does nothing but sending a message to old chat.
	SEND_TEXT(client, span_userdanger("Failed to load fancy chat, click <a href='byond://?src=[REF(src)];reload_tguipanel=1'>HERE</a> to attempt to reload it."))

/**
 * private
 *
 * Callback for handling incoming tgui messages.
 */
/datum/tgui_panel/proc/on_message(type, payload)
	if(type == "ready")
		broken = FALSE
		window.send_message("update", list(
			"config" = list(
				"client" = list(
					"ckey" = client.ckey,
					"address" = client.address,
					"computer_id" = client.computer_id,
				),
				"window" = list(
					"locked" = FALSE,
				),
			),
		))
		if(client?.prefs)
			set_chat_theme(client.prefs.statbrowser_theme)
		if(islist(payload))
			warn_outdated_browser(payload["chromium"])
		return TRUE

	if(type == "audio/setAdminMusicVolume")
		client.admin_music_volume = payload["volume"]
		return TRUE

	if(type == "audio/protected")
		if(!protected_playback_warned)
			to_chat(client, span_warning("The music track could not be played - it returned a protected playback error, likely due to being copyrighted."))
			protected_playback_warned = TRUE
			addtimer(VARSET_CALLBACK(src, protected_playback_warned, FALSE), 10 SECONDS)
		return TRUE

	if(type == "telemetry")
		analyze_telemetry(payload)
		return TRUE

/**
 * private
 *
 * Warns the client once if their WebView2 is older than what tgui is built for.
 */
/datum/tgui_panel/proc/warn_outdated_browser(chromium_version)
	if(outdated_browser_warned || !isnum(chromium_version) || chromium_version >= TGUI_MIN_CHROMIUM_VERSION)
		return
	outdated_browser_warned = TRUE
	// Timers wait for init to finish, and the delay puts this below the MOTD.
	addtimer(CALLBACK(src, PROC_REF(send_outdated_browser_warning), chromium_version), 6 SECONDS)

/datum/tgui_panel/proc/send_outdated_browser_warning(chromium_version)
	if(!client)
		return
	var/list/message = list(
		"<span class='reallybig alertwarning'>WebView2 is out of date!</span>",
		span_big("Some windows may crash or fail to open."),
		"",
		"Your version: <b>[chromium_version]</b>",
		"Required version: <b>[TGUI_MIN_CHROMIUM_VERSION]</b> or later",
		"",
		span_big("<a href=\"https://developer.microsoft.com/en-us/microsoft-edge/webview2/\">Download the latest Evergreen Runtime from Microsoft</a>, then restart BYOND."),
	)
	to_chat(client, custom_boxed_message("red_box", jointext(message, "<br>")))

/**
 * public
 *
 * Sends a round restart notification.
 */
/datum/tgui_panel/proc/send_roundrestart()
	window.send_message("roundrestart")

/datum/tgui_panel/proc/set_chat_theme(statbrowser_theme)
	window.send_message("set_chat_theme", statbrowser_theme == "light" ? "leatherbound" : "dark")
