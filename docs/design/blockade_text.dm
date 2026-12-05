// scroll description - code/modules/roguetown/roguemachine/questing/items/quest_scroll_blockade.dm
var/blockade_scroll_desc = "A scroll to break a blockade. Travel to the blockaded region and hold against the raiders. More will join them until their leader charges. Kill the leader within fifteen minutes and the rest will flee. The Steward may recall the scroll if you take too long to get there. Hand it to someone to start the contract. Pinned to the Contract Ledger, it needs a fellowship of three. The blockade grows harder and richer with each defender past the third, up to six. If brigands hold stolen Crown coin, breaking the blockade seizes the hoard. The Crown taxes it as Recovered Spoils."

// claim and objective - code/modules/roguetown/roguemachine/questing/types/kill/quest_blockade_defense.dm
var/hand_claim_message = "You take up the blockade scroll. Travel to the marked region. The fight begins when you arrive."
var/objective_before = "Break the [faction plural] holding the road."
var/objective_fighting = "Hold against the [faction plural]. Their leader will come."
var/objective_charged = "Kill [boss name] to break the blockade."
var/hoard_objective_before = "Clear the [faction plural] and reclaim the hoard."
var/hoard_objective_fighting = "Hold against the [faction plural]. Their leader will come."
var/hoard_objective_charged = "Kill [boss name] and reclaim the hoard."

// fight chat - code/modules/roguetown/roguemachine/questing/types/kill/quest_blockade_defense.dm
// [flavor] is the existing archetype line, e.g. "breaks over you - a tide of goblins."
var/opening_announce = "<b>The blockade</b> [flavor] More will follow until their leader takes the field. You have [15] minutes."
var/reinforce_announce = "More [faction plural] join the fight."
var/final_wave_announce = "<b>[boss name]</b> charges with the last of the [faction plural]."
var/boss_killed_announce = "<b>[boss name] has fallen.</b> The [faction plural] break and flee."
var/warn_time_left = "<b>[7 minutes 30 seconds]</b> left to break the blockade."
var/payout_split = "The blockade breaks. Your share of the reward has been paid to your account. Gross: [x]m. Tax: [y]m. Net: [z]m."
var/payout_bearer = "The blockade breaks. Your reward has been paid to your account. Gross: [x]m. Tax: [y]m. Net: [z]m."
var/payout_unbanked = "The blockade breaks. You have no bank account. Your share went to the Treasury."
var/payout_request = "The blockade breaks. A Request carries no reward."

// scroll UI - tgui/packages/tgui/interfaces/QuestScroll.tsx and quest_blockade_defense.dm
var/timer_label = "Time to break the blockade"
var/armed_line = "Travel to the blockade. The fight begins when you arrive."

// guide - code/modules/crafting/recipe_books/book_entries/treasury/realm_chapters.dm
var/guide_strength = "The blockade is the same strength everywhere."
var/guide_scaling_start = "Each person in range of the blockade (14 tiles) when the fight starts beyond [3] will increase the threat..."
var/guide_timer = "A Blockade Scroll may be withdrawn from Your Postings until the fight begins. The fight begins when the holder arrives. More raiders join the fight until their leader charges. Kill the leader and the rest flee. The blockade must be broken within [15] minutes. There are warnings at [7.5 minutes], [5 minutes] and [2 minutes] left."

// guide - code/modules/crafting/recipe_books/book_entries/treasury/general_chapters.dm
var/guide_hunt_timer = "Blockade Scrolls use their own timer. See Defense and Blockades."
