/// !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
/// !!!!!!!!!!HEY LISTEN!!!!!!!!!!!!!!!!!!!!!!!!
/// !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

// If you modify this file you ALSO need to modify code/modules/goonchat/browserAssets/browserOutput.css and browserOutput_white.css
// BUT you have to use PX font sizes with are on a x8 scale of these font sizes
// Sample font-size: DM: 8 CSS: 64px

/client/script = {"<style>
/* \[NEW-DAWN-EDIT\] - FONTS */
/* body					{word-wrap: break-word; overflow-x: hidden; overflow-y: scroll; color: #c9c1ba; font-size: 16px; font-family: "Pterra";} */ /* NEW-DAWN-EDIT - ORIGINAL */
body					{word-wrap: break-word; overflow-x: hidden; overflow-y: scroll; color: #c9c1ba; font-size: 16px; font-family: "New Dawn Body", Georgia, serif;}
/* \[/NEW-DAWN-EDIT\] */

/* \[NEW-DAWN-EDIT\] - FONTS */
/* h1, h2, h3, h4, h5, h6	{color: #c9c1ba;	font-family: Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
h1, h2, h3, h4, h5, h6	{color: #c9c1ba;	font-family: "New Dawn Body", Georgia, serif;}
/* \[/NEW-DAWN-EDIT\] */

/* \[NEW-DAWN-EDIT\] - FONTS */
/* em						{font-style: normal;	font-weight: bold; font-family: Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
em						{font-style: normal;	font-weight: bold; font-family: "New Dawn Body", Georgia, serif;}
/* \[/NEW-DAWN-EDIT\] */

a:link						{color: #ae83cb;	font-weight: bold;}

/* \[NEW-DAWN-EDIT\] - FONTS */
/* .motd					{color: #638500;	font-family: Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
.motd					{color: #638500;	font-family: "New Dawn Body", Georgia, serif;}
/* \[/NEW-DAWN-EDIT\] */
.motd h1, .motd h2, .motd h3, .motd h4, .motd h5, .motd h6
	{color: #638500;	text-decoration: underline;}
.motd a, .motd a:link, .motd a:visited, .motd a:active, .motd a:hover
	{color: #638500;}
/* \[NEW-DAWN-EDIT\] - FONTS */
/* h1.alert, h2.alert	{color: #c9c1ba;font-family: Pterra, TrueType;} */ /* NEW-DAWN-EDIT - ORIGINAL */
h1.alert, h2.alert	{color: #c9c1ba;font-family: "New Dawn Body", Georgia, serif;}
/* \[/NEW-DAWN-EDIT\] */
.italics				{font-style: italic;}

.bold					{font-weight: bold;}

.prefix					{font-weight: bold;}

/* \[NEW-DAWN-EDIT\] - FONTS */
/* .ooc					{color: #c5c5c5;	font-weight: bold; font-family: Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .adminobserverooc		{color: #cca300;	font-weight: bold; font-family: Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
.ooc					{color: #c5c5c5;	font-weight: bold; font-family: "New Dawn Body", Georgia, serif;}
.adminobserverooc		{color: #cca300;	font-weight: bold; font-family: "New Dawn Body", Georgia, serif;}
/* \[/NEW-DAWN-EDIT\] */
.adminooc				{color: #4972bc;	font-weight: bold;}

.adminsay				{color:	#FF4500;	font-weight: bold;}
.admin					{color: #386aff;	font-weight: bold;}

.name					{					font-weight: bold;}

/* \[NEW-DAWN-EDIT\] - FONTS */
/* .say					{font-family: Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
.say					{font-family: "New Dawn Body", Georgia, serif;}
/* \[/NEW-DAWN-EDIT\] */
.deadsay				{color: #e2c1ff;}
.binarysay				{color: #20c20e;	background-color: #000000;	display: block;}
.binarysay a			{color: #00ff00;}
.binarysay a:active, .binarysay a:visited {color: #88ff88;}
.radio					{color: #1ecc43;}
.sciradio				{color: #c68cfa;}
.comradio				{color: #5177ff;}
.secradio				{color: #dd3535;}
.medradio				{color: #57b8f0;}
.engradio				{color: #f37746;}
.suppradio				{color: #b88646;}
.servradio				{color: #6ca729;}
.syndradio				{color: #8f4a4b;}
.centcomradio			{color: #2681a5;}
.aiprivradio			{color: #d65d95;}
.redteamradio			{color: #ff4444;}
.blueteamradio			{color: #3434fd;}


.yell					{font-weight: bold;}

.alert					{color: #d82020;}

.emote					{color: #b1bb9f; font-size: 75%;}

.crit					{color: #c71d76;}
.userdanger				{color: #c71d76;	font-weight: bold;	font-size: 120%;}
.danger					{color: #b9322b;	font-weight: bold;}
.warning				{color: #bb4e28;	font-size: 75%;}
.warningbig			{color: #ad1f1a;	font-size: 110%;}
.boldwarning			{color: #bb4e28;	font-weight: bold}
.announce				{color: #c51e1e;	font-weight: bold;}
.boldannounce			{color: #c51e1e;	font-weight: bold;}
.greenannounce			{color: #059223;	font-weight: bold;}
.rose					{color: #e7bed8;}
.love					{color: #e7bed8;	font-size: 75%;}
.info					{color: #a9a5b6;						font-size: 75%;}
.biginfo				{color: #a9a5b6;}
.notice					{color: #f1d669;}
.boldnotice				{color: #f1d669;	font-weight: bold;}
.smallnotice			{color: #f1d669;	font-size: 75%;}
.hear					{color: #6685f5;	font-style: italic;}
.adminnotice			{color: #6685f5;}
.adminhelp				{color: #ff0000;	font-weight: bold;}
.unconscious			{color: #c9c1ba;	font-weight: bold;}
.suicide				{color: #ff5050;	font-style: italic;}
.green					{color: #80b077;}
.smallgreen				{color: #80b077;	font-size: 75%;}
.boldgreen				{color: #80b077;	font-weight: bold;}
.red					{color: #b84d47;}
.smallred				{color: #b84d47;	font-size: 75%;}
.boldred				{color: #b84d47;	font-weight: bold;}
.blue					{color: #6a8cb7;}
.purple					{color: #967aaf;}
.nicegreen				{color: #9bccd0;}
.cult					{color: #960000;}
.cultlarge				{color: #960000;	font-weight: bold;	font-size: 3;}
.cultsmall				{color: #960000;	font-size: 75%;}
.narsie					{color: #960000;	font-weight: bold;}
.narsiesmall			{color: #960000;	font-weight: bold;	font-size: 310%;}
.colossus				{color: #7F282A;	font-size: 310%;}
.hierophant				{color: #660099;	font-weight: bold;	font-style: italic;}
.hierophant_warning		{color: #660099;	font-style: italic;}
.purple					{color: #5e2d79;}
.holoparasite			{color: #35333a;}
.beautifulmasc			{color: #083eab;}
.beautifulfem			{color: #d70a74;}
.beautifulnb			{color: #9656c9;}

.revennotice			{color: #1d2953;	font-size: 85%;}
.revenboldnotice		{color: #1d2953;	font-weight: bold;}
.revenbignotice			{color: #1d2953;	font-weight: bold;	font-size: 185%;}
.revenminor				{color: #823abb;	font-size: 85%;}
.revenwarning			{color: #760fbb;	font-style: italic;	font-size: 85%}
.revendanger			{color: #760fbb;	font-weight: bold;	font-size: 185%;}

.deconversion_message	{color: #5000A0;	font-size: 3;	font-style: italic;}

.ghostalert				{color: #5c00e6;	font-style: italic;	font-weight: bold;}

.alien					{color: #543354;}
.noticealien			{color: #00c000;}
.alertalien				{color: #00c000;	font-weight: bold;}
.changeling				{color: #800080;	font-style: italic;}

.spider					{color: #4d004d;}

.interface				{color: #330033;}

.sans					{font-family: "Comic Sans MS", cursive, sans-serif;}
/* \[NEW-DAWN-EDIT\] - FONTS */
/* .papyrus				{font-family: "Papyrus", cursive, sans-serif;} */ /* NEW-DAWN-EDIT - ORIGINAL */
.papyrus				{font-family: "New Dawn Cant", "Papyrus", cursive;}
/* \[/NEW-DAWN-EDIT\] */
.robot					{font-family: "Courier New", cursive, sans-serif;}


/* \[NEW-DAWN-EDIT\] - FONTS */
/* .orator					{font-family: "Project Sans", Pterra; font-size: 100%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .sandwauk				{font-family: "Almalik", Pterra; font-size: 100%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .human					{font-family: "Honoka Mincho", Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .elf					{font-family: "Dauphin", cursive, Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .oldazure				{font-family: "BaggageMasterText79 ttcon", Pterra; font-size: 110%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .dwarf					{font-family: "MasonAlternate", Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .sandspeak				{font-family: "Arabolical", Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .delf					{font-family: "Dauphin", Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .hellspeak				{font-family: "Xaphan", Pterra; font-size: 110%} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .undead					{font-family: "FriskyVampire", Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .orc					{font-family: "Thief by The Riddler", Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .beast					{font-family: "Thief by The Riddler", Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .reptile				{font-family: "Kingthings Petrock", Pterra; font-size: 120%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .grenzelhoftian			{font-family: "Emperialisme", Pterra; font-size: 120%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .kazengunese			{font-family: "Yuji Boku", Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .lingyuese				{font-family: "ZCOOL XiaoWei", Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .otavan					{font-family: "ArkansasDB", "Pterra"; font-size: 120%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .etruscan				{font-family: "Feronia", "Pterra"; font-size: 100%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .gronnic				{font-family: "Jorvik Informal", "Pterra"; font-size: 100%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .aavnic					{font-family: "Romeodn", "Pterra"; font-size: 100%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
/* .undercommon			{font-family: "Evil Bible", "Pterra"; font-size: 100%;} */ /* NEW-DAWN-EDIT - ORIGINAL */
.orator					{font-family: "New Dawn Body", Georgia, serif; font-size: 100%;}
.sandwauk				{font-family: "New Dawn Body", Georgia, serif; font-size: 100%;}
.human					{font-family: "New Dawn Body", Georgia, serif;}
.elf					{font-family: "New Dawn Elf", "New Dawn Body", Georgia, serif;}
.oldazure				{font-family: "New Dawn Oldazure", "New Dawn Body", Georgia, serif; font-size: 110%;}
.dwarf					{font-family: "New Dawn Dwarf", "New Dawn Body", Georgia, serif;}
.sandspeak				{font-family: "New Dawn Raneshi", "New Dawn Body", Georgia, serif;}
.delf					{font-family: "New Dawn Elf", "New Dawn Body", Georgia, serif;}
.hellspeak				{font-family: "New Dawn Hell", "New Dawn Body", Georgia, serif; font-size: 110%}
.undead					{font-family: "New Dawn Undead", "New Dawn Body", Georgia, serif;}
.orc					{font-family: "New Dawn Orc", "New Dawn Body", Georgia, serif;}
.beast					{font-family: "New Dawn Orc", "New Dawn Body", Georgia, serif;}
.reptile				{font-family: "New Dawn Draconic", "New Dawn Body", Georgia, serif; font-size: 120%;}
.grenzelhoftian			{font-family: "New Dawn Grenzelhoftian", "New Dawn Body", Georgia, serif; font-size: 120%;}
.kazengunese			{font-family: "New Dawn Kazengunese", "New Dawn Body", Georgia, serif;}
.lingyuese				{font-family: "New Dawn Lingyuese", "New Dawn Body", Georgia, serif;}
.otavan					{font-family: "New Dawn Otavan", "New Dawn Body", Georgia, serif; font-size: 120%;}
.etruscan				{font-family: "New Dawn Etruscan", "New Dawn Body", Georgia, serif; font-size: 100%;}
.gronnic				{font-family: "New Dawn Gronnic", "New Dawn Body", Georgia, serif; font-size: 100%;}
.aavnic					{font-family: "New Dawn Aavnic", "New Dawn Body", Georgia, serif; font-size: 100%;}
.undercommon			{font-family: "New Dawn Undercommon", "New Dawn Body", Georgia, serif; font-size: 100%;}
/* \[/NEW-DAWN-EDIT\] */

.torture				{color: #42ff20}

.command_headset		{font-weight: bold;	font-size: 3;}
.small					{font-size: 50%;}
/* \[NEW-DAWN-EDIT\] - FONTS */
/* .smallyell				{font-size: 70%;font-family: Pterra;} */ /* NEW-DAWN-EDIT - ORIGINAL */
.smallyell				{font-size: 70%;font-family: "New Dawn Body", Georgia, serif;}
/* \[/NEW-DAWN-EDIT\] */
.big					{font-size: 120%;}
.reallybig				{font-size: 180%;}
.extremelybig			{font-size: 220%;}
.greentext				{color: #00FF00;}
.redtext				{color: #FF0000;}
.clown					{color: #FF69Bf;	font-size: 3;	font-family: "Comic Sans MS", cursive, sans-serif;	font-weight: bold;}
.his_grace				{color: #15D512;	font-family: "Courier New", cursive, sans-serif;	font-style: italic;}
.hypnophrase			{color: #3bb5d3;	font-weight: bold;	animation: hypnocolor 1500 ms infinite;}

.phobia					{color: #dd0000;	font-weight: bold;}

.icon					{height: 1em;	width: auto;}

.memo					{color: #638500;	text-align: center;}
.memoedit				{text-align: center;	font-size: 2;}
.abductor				{color: #800080;	font-style: italic;}
.mind_control			{color: #A00D6F;	font-size: 3;	font-weight: bold;	font-style: italic;}
.slime					{color: #00CED1;}
.drone					{color: #848482;}
.monkey					{color: #975032;}
.swarmer				{color: #2C75FF;}
.resonate				{color: #298F85;}

.monkeyhive				{color: #774704;}
.monkeylead				{color: #774704;	font-size: 2;}
.racialstatinfo			{color: #6a8cb7;	text-shadow: -1px -1px 0 #000, 1px -1px 0 #000, -1px 1px 0 #000, 1px 1px 0 #000;	font-weight: bold;}
.dead					{color: #b280df;}
.bloody					{color: #cc0f0f;}
.artery					{color: #9B5455;}
.infection				{color: #77c72b;}
.necrosis				{color: #558d20;}
.bone					{color: #e3dac9;}
.love_low					{color: #eac8de;	font-size: 75%;}
.love_mid					{color: #e9a8d1;	font-size: 75%;}
.love_high					{color: #f05ee1;	font-size: 75%;}
.love_extreme					{color: #d146f5;	font-size: 75%;}
</style>"}
