GLOBAL_LIST_INIT(new_dawn_browser_fonts, list(
	"newdawn_body.ttf" = "font-family:'New Dawn Body'",
	"newdawn_body_bold.ttf" = "font-family:'New Dawn Body';font-weight:bold",
	"newdawn_body_italic.ttf" = "font-family:'New Dawn Body';font-style:italic",
	"newdawn_text.ttf" = "font-family:'New Dawn Text'",
	"newdawn_text_bold.ttf" = "font-family:'New Dawn Text';font-weight:bold",
	"newdawn_text_italic.ttf" = "font-family:'New Dawn Text';font-style:italic",
	"newdawn_title.ttf" = "font-family:'New Dawn Title'",
	"newdawn_quill.ttf" = "font-family:'New Dawn Quill'",
	"newdawn_signature.ttf" = "font-family:'New Dawn Signature'",
	"newdawn_cant.ttf" = "font-family:'New Dawn Cant'",
))

/proc/new_dawn_font_css(target, body_font)
	var/datum/asset/fonts = get_asset_datum(/datum/asset/simple/roguefonts)
	if(target)
		fonts.send(target)

	var/list/urls = fonts.get_url_mappings()
	var/css = ""
	for(var/font_file in GLOB.new_dawn_browser_fonts)
		var/description = GLOB.new_dawn_browser_fonts[font_file]
		css += "@font-face{[description];src:url('[urls[font_file]]');}"

	if(body_font)
		css += "body{font-family:'[body_font]',Georgia,serif;}"
	return "<style>[css]</style>"
