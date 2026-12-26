/mob/living/carbon/human/species/human/northern/highwayman
	MAP_LABEL("HWYMAN")
	npc_archetype = /datum/npc_archetype/highwayman
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_BANDITS, FACTION_STATION)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	blood_toll_bucket = STATS_KILLED_HIGHWAYMEN

/mob/living/carbon/human/species/human/northern/highwayman/ambush
	threat_point = THREAT_HIGH
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/highwayman/mount_reaver
	MAP_LABEL("HWYMAN - MOUNT")
	npc_archetype = /datum/npc_archetype/highwayman/mount_reaver
	name = "mount reaver"
	threat_point = THREAT_TOUGH
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/highwayman/archer
	MAP_LABEL("HWYMAN - ARC")
	npc_archetype = /datum/npc_archetype/highwayman/archer
	threat_point = THREAT_HIGH
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/highwayman/crossbowman
	MAP_LABEL("HWYMAN - XBOW")
	npc_archetype = /datum/npc_archetype/highwayman/crossbowman
	threat_point = THREAT_HIGH
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/highwayman/road_knight
	MAP_LABEL("HWYMAN - KNIGHT")
	npc_archetype = /datum/npc_archetype/highwayman/road_knight
	threat_point = THREAT_DEADLY
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/highwayman/sharpshooter
	MAP_LABEL("HWYMAN - SHARP")
	npc_archetype = /datum/npc_archetype/highwayman/sharpshooter
	threat_point = THREAT_DEADLY
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/highwayman/caster
	MAP_LABEL("HWYMAN - MAGE")
	npc_archetype = /datum/npc_archetype/highwayman/caster/mixed
	threat_point = THREAT_HIGH + THREAT_CASTER_PREMIUM
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/highwayman/caster/pyromancer
	MAP_LABEL("HWYMAN - PYRO")
	npc_archetype = /datum/npc_archetype/highwayman/caster/pyromancer

/mob/living/carbon/human/species/human/northern/highwayman/caster/fulgurmancer
	MAP_LABEL("HWYMAN - FULG")
	npc_archetype = /datum/npc_archetype/highwayman/caster/fulgurmancer

/mob/living/carbon/human/species/human/northern/highwayman/caster/geomancer
	MAP_LABEL("HWYMAN - GEO")
	npc_archetype = /datum/npc_archetype/highwayman/caster/geomancer

/mob/living/carbon/human/species/human/northern/highwayman/caster/telomancer
	MAP_LABEL("HWYMAN - TELO")
	npc_archetype = /datum/npc_archetype/highwayman/caster/telomancer

/mob/living/carbon/human/species/human/northern/highwayman/caster/cryomancer
	MAP_LABEL("HWYMAN - CRYO")
	npc_archetype = /datum/npc_archetype/highwayman/caster/cryomancer

/mob/living/carbon/human/species/human/northern/highwayman/caster/ferramancer
	MAP_LABEL("HWYMAN - FERRA")
	npc_archetype = /datum/npc_archetype/highwayman/caster/ferramancer

/mob/living/carbon/human/species/human/northern/highwayman/caster/magister
	MAP_LABEL("HWYMAN - MAGSTR")
	npc_archetype = /datum/npc_archetype/highwayman/caster/magister
	threat_point = THREAT_DANGEROUS_PLUS + THREAT_CASTER_PREMIUM

/mob/living/carbon/human/species/human/northern/highwayman/caster/boss
	MAP_LABEL("HWYBOSS - MAGE")
	npc_archetype = /datum/npc_archetype/highwayman/caster/boss/mixed
	threat_point = THREAT_ELITE + THREAT_CASTER_PREMIUM

/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/pyromancer
	MAP_LABEL("HWYBOSS - PYRO")
	npc_archetype = /datum/npc_archetype/highwayman/caster/boss/pyromancer
	boss_class = BOSS_CLASS_PYROMANCER

/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/fulgurmancer
	MAP_LABEL("HWYBOSS - FULG")
	npc_archetype = /datum/npc_archetype/highwayman/caster/boss/fulgurmancer
	boss_class = BOSS_CLASS_FULGURMANCER

/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/geomancer
	MAP_LABEL("HWYBOSS - GEO")
	npc_archetype = /datum/npc_archetype/highwayman/caster/boss/geomancer
	boss_class = BOSS_CLASS_GEOMANCER

/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/telomancer
	MAP_LABEL("HWYBOSS - TELO")
	npc_archetype = /datum/npc_archetype/highwayman/caster/boss/telomancer
	boss_class = BOSS_CLASS_TELOMANCER

/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/cryomancer
	MAP_LABEL("HWYBOSS - CRYO")
	npc_archetype = /datum/npc_archetype/highwayman/caster/boss/cryomancer
	boss_class = BOSS_CLASS_CRYOMANCER

/mob/living/carbon/human/species/human/northern/highwayman/caster/boss/ferramancer
	MAP_LABEL("HWYBOSS - FERRA")
	npc_archetype = /datum/npc_archetype/highwayman/caster/boss/ferramancer
	boss_class = BOSS_CLASS_FERRAMANCER

/mob/living/carbon/human/species/human/northern/highwayman/spellblade
	MAP_LABEL("HWYMAN - SPBLD")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/mixed
	threat_point = THREAT_TOUGH + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/blade
	MAP_LABEL("HWYMAN - BLADE")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/blade

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/phalangite
	MAP_LABEL("HWYMAN - PHAL")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/phalangite

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/macebearer
	MAP_LABEL("HWYMAN - MACE")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/macebearer

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/spellfist
	MAP_LABEL("HWYMAN - FIST")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/spellfist

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/champion
	MAP_LABEL("HWYMAN - CHAMP")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/champion/mixed
	threat_point = THREAT_DANGEROUS + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss
	MAP_LABEL("HWYBOSS - SPBLD")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/boss/mixed
	threat_point = THREAT_ELITE + THREAT_CASTER_PREMIUM + THREAT_SPELLBLADE_PREMIUM

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/blade
	MAP_LABEL("HWYBOSS - BLADE")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/boss/blade
	boss_class = BOSS_CLASS_SPELLBLADE

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/phalangite
	MAP_LABEL("HWYBOSS - PHAL")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/boss/phalangite
	boss_class = BOSS_CLASS_PHALANGITE

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/macebearer
	MAP_LABEL("HWYBOSS - MACE")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/boss/macebearer
	boss_class = BOSS_CLASS_MACEBEARER

/mob/living/carbon/human/species/human/northern/highwayman/spellblade/boss/spellfist
	MAP_LABEL("HWYBOSS - FIST")
	npc_archetype = /datum/npc_archetype/highwayman/spellblade/boss/spellfist
	boss_class = BOSS_CLASS_SPELLFIST

/mob/living/carbon/human/species/human/northern/highwayman/light
	MAP_LABEL("HWYMAN - LIGHT")
	npc_archetype = /datum/npc_archetype/highwayman/light
	threat_point = THREAT_HIGH
	ambush_faction = "bandits"

/mob/living/carbon/human/species/human/northern/highwayman/bulwark
	MAP_LABEL("HWYMAN - BULWRK")
	npc_archetype = /datum/npc_archetype/highwayman/bulwark
	threat_point = THREAT_TOUGH
	ambush_faction = "bandits"
