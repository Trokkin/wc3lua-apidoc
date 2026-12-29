--[[
	Attached to https://www.hiveworkshop.com/threads/a-comprehensive-guide-to-mapping-in-lua.341880/
	Compiled from blizzard.j of Warcraft 3.0.1 by tools/update_api.py
]]

---@meta
---@diagnostic disable


-- -----------------------------------------------------------------------
--  Constants
--

--  Misc constants

bj_PI = 3.14159 ---@type number
bj_E = 2.71828 ---@type number
--- 'Cell width (128)'.
---
--- Spatial size of map cells. For example, it can be used as a radius in search.
---
---@see IssueHauntOrderAtLocBJ its comment says: "Search for a gold mine within a 1-cell radius of the specified location.".
bj_CELLWIDTH = 128.0 ---@type number
--- **Patch:** 1.07.
bj_CLIFFHEIGHT = 128.0 ---@type number
--- 'Default building facing (270)'.
---
--- Specifies the default unit rotation for BJ functions. Set to 270° meaning facing south.
---
--- * 0   = East
--- * 90  = North
--- * 180 = West
--- * 270 = South
--- * -90 = South (wraps around)
bj_UNIT_FACING = 270.0 ---@type number
bj_RADTODEG = 180.0 / bj_PI ---@type number
bj_DEGTORAD = bj_PI / 180.0 ---@type number
bj_TEXT_DELAY_QUEST = 20.00 ---@type number
bj_TEXT_DELAY_QUESTUPDATE = 20.00 ---@type number
bj_TEXT_DELAY_QUESTDONE = 20.00 ---@type number
bj_TEXT_DELAY_QUESTFAILED = 20.00 ---@type number
bj_TEXT_DELAY_QUESTREQUIREMENT = 20.00 ---@type number
bj_TEXT_DELAY_MISSIONFAILED = 20.00 ---@type number
bj_TEXT_DELAY_ALWAYSHINT = 12.00 ---@type number
bj_TEXT_DELAY_HINT = 12.00 ---@type number
bj_TEXT_DELAY_SECRET = 10.00 ---@type number
bj_TEXT_DELAY_UNITACQUIRED = 15.00 ---@type number
bj_TEXT_DELAY_UNITAVAILABLE = 10.00 ---@type number
bj_TEXT_DELAY_ITEMACQUIRED = 10.00 ---@type number
--- **Patch:** 1.07.
bj_TEXT_DELAY_WARNING = 12.00 ---@type number
--- 'Campaign quest delay (5 seconds)'.
bj_QUEUE_DELAY_QUEST = 5.00 ---@type number
--- 'Campaign hint delay (5 seconds)'.
bj_QUEUE_DELAY_HINT = 5.00 ---@type number
--- 'Campaign secret delay (3 seconds)'.
bj_QUEUE_DELAY_SECRET = 3.00 ---@type number
--- 'Campaign easy handicap (60%)'.
bj_HANDICAP_EASY = 60.00 ---@type number
--- 'Campaign normal handicap (90%)'.
---
--- **Patch:** 1.32.0.14411.
bj_HANDICAP_NORMAL = 90.00 ---@type number
--- 'Campaign easy damage handicap (50%)'.
---
--- **Patch:** 1.32.0.13369.
bj_HANDICAPDAMAGE_EASY = 50.00 ---@type number
--- 'Campaign normal damage handicap (90%)'.
---
--- **Patch:** 1.32.0.14411.
bj_HANDICAPDAMAGE_NORMAL = 90.00 ---@type number
--- 'Campaign easy/normal hero revive time rate (50%)'.
---
--- **Patch:** 1.32.0.13369.
bj_HANDICAPREVIVE_NOTHARD = 50.00 ---@type number
bj_GAME_STARTED_THRESHOLD = 0.01 ---@type number
--- **Patch:** 1.07.
bj_WAIT_FOR_COND_MIN_INTERVAL = 0.10 ---@type number
--- **Patch:** 1.07.
bj_POLLED_WAIT_INTERVAL = 0.10 ---@type number
--- **Patch:** 1.07.
bj_POLLED_WAIT_SKIP_THRESHOLD = 2.00 ---@type number

--  Game constants

bj_MAX_INVENTORY = 6 ---@type integer
--- **Patch:** 3.0.0.24268.
bj_MAX_EXTENDED_INVENTORY = 30 ---@type integer
--- **Patch:** 3.0.0.24268.
bj_MAX_EQUIPMENT_INVENTORY = 9 ---@type integer
--- Stores the maximum number of playable player slots regardless of map options.
---
---@see GetBJMaxPlayers
---@see GetBJMaxPlayerSlots
bj_MAX_PLAYERS = GetBJMaxPlayers() ---@type integer
--- Stores the zero-based ID of neutral victim player.
---
---@see GetBJPlayerNeutralVictim
---@see GetPlayerNeutralAggressive
---@see GetBJPlayerNeutralExtra
---@see GetPlayerNeutralPassive
bj_PLAYER_NEUTRAL_VICTIM = GetBJPlayerNeutralVictim() ---@type integer
--- Stores the zero-based ID of neutral extra player.
---
--- **Patch:** 1.07.
---
---@see GetBJPlayerNeutralExtra
---@see GetPlayerNeutralAggressive
---@see GetPlayerNeutralPassive
---@see GetBJPlayerNeutralVictim
bj_PLAYER_NEUTRAL_EXTRA = GetBJPlayerNeutralExtra() ---@type integer
--- Stores the maximum number of internal player slots regardless of map options.
---
---@see GetBJMaxPlayerSlots
---@see GetBJMaxPlayers
bj_MAX_PLAYER_SLOTS = GetBJMaxPlayerSlots() ---@type integer
bj_MAX_SKELETONS = 25 ---@type integer
--- **Patch:** 1.07.
bj_MAX_STOCK_ITEM_SLOTS = 11 ---@type integer
--- **Patch:** 1.07.
bj_MAX_STOCK_UNIT_SLOTS = 11 ---@type integer
--- **Patch:** 1.07.
bj_MAX_ITEM_LEVEL = 10 ---@type integer

--  Auto Save constants

--- **Patch:** 1.32.0.13369.
bj_MAX_CHECKPOINTS = 5 ---@type integer

--  Ideally these would be looked up from Units/MiscData.txt,
--  but there is currently no script functionality exposed to do that

bj_TOD_DAWN = 6.00 ---@type number
bj_TOD_DUSK = 18.00 ---@type number

--  Melee game settings:
--    - Starting Time of Day (TOD)
--    - Starting Gold
--    - Starting Lumber
--    - Starting Hero Tokens (free heroes)
--    - Max heroes allowed per player
--    - Max heroes allowed per hero type
--    - Distance from start loc to search for nearby mines

bj_MELEE_STARTING_TOD = 8.00 ---@type number
--- **Patch:** 1.07.
bj_MELEE_STARTING_GOLD_V0 = 750 ---@type integer
--- **Patch:** 1.07.
bj_MELEE_STARTING_GOLD_V1 = 500 ---@type integer
--- **Patch:** 1.07.
bj_MELEE_STARTING_LUMBER_V0 = 200 ---@type integer
--- **Patch:** 1.07.
bj_MELEE_STARTING_LUMBER_V1 = 150 ---@type integer
bj_MELEE_STARTING_HERO_TOKENS = 1 ---@type integer
bj_MELEE_HERO_LIMIT = 3 ---@type integer
bj_MELEE_HERO_TYPE_LIMIT = 1 ---@type integer
bj_MELEE_MINE_SEARCH_RADIUS = 2000 ---@type number
--- **Patch:** 1.07.
bj_MELEE_CLEAR_UNITS_RADIUS = 1500 ---@type number
--- **Patch:** 1.07.
bj_MELEE_CRIPPLE_TIMEOUT = 120.00 ---@type number
--- **Patch:** 1.07.
bj_MELEE_CRIPPLE_MSG_DURATION = 20.00 ---@type number
--- **Patch:** 1.07.
bj_MELEE_MAX_TWINKED_HEROES_V0 = 3 ---@type integer
--- **Patch:** 1.07.
bj_MELEE_MAX_TWINKED_HEROES_V1 = 1 ---@type integer

--  Delay between a creep's death and the time it may drop an item.

bj_CREEP_ITEM_DELAY = 0.50 ---@type number

--  Timing settings for Marketplace inventories.

--- **Patch:** 1.07.
bj_STOCK_RESTOCK_INITIAL_DELAY = 120 ---@type number
--- **Patch:** 1.07.
bj_STOCK_RESTOCK_INTERVAL = 30 ---@type number
--- **Patch:** 1.07.
bj_STOCK_MAX_ITERATIONS = 20 ---@type integer

--  Max events registered by a single "dest dies in region" event.

--- **Patch:** 1.07.
bj_MAX_DEST_IN_REGION_EVENTS = 64 ---@type integer

--  Camera settings

bj_CAMERA_MIN_FARZ = 100 ---@type integer
--- 'Default camera distance (1650)'.
bj_CAMERA_DEFAULT_DISTANCE = 1650 ---@type integer
--- 'Default camera far Z (5000)'.
bj_CAMERA_DEFAULT_FARZ = 5000 ---@type integer
--- 'Default camera angle of attack (304)'.
bj_CAMERA_DEFAULT_AOA = 304 ---@type integer
--- 'Default camera field of view (70)'.
bj_CAMERA_DEFAULT_FOV = 70 ---@type integer
--- 'Default camera roll (0)'.
bj_CAMERA_DEFAULT_ROLL = 0 ---@type integer
--- 'Default camera rotation (90)'.
bj_CAMERA_DEFAULT_ROTATION = 90 ---@type integer

--  Rescue

bj_RESCUE_PING_TIME = 2.00 ---@type number

--  Transmission behavior settings

bj_NOTHING_SOUND_DURATION = 5.00 ---@type number
bj_TRANSMISSION_PING_TIME = 1.00 ---@type number
bj_TRANSMISSION_IND_RED = 255 ---@type integer
bj_TRANSMISSION_IND_BLUE = 255 ---@type integer
bj_TRANSMISSION_IND_GREEN = 255 ---@type integer
bj_TRANSMISSION_IND_ALPHA = 255 ---@type integer
bj_TRANSMISSION_PORT_HANGTIME = 1.50 ---@type number

--  Cinematic mode settings

bj_CINEMODE_INTERFACEFADE = 0.50 ---@type number
bj_CINEMODE_GAMESPEED = MAP_SPEED_NORMAL ---@type gameSpeed

--  Cinematic mode volume levels

bj_CINEMODE_VOLUME_UNITMOVEMENT = 0.40 ---@type number
bj_CINEMODE_VOLUME_UNITSOUNDS = 0.00 ---@type number
bj_CINEMODE_VOLUME_COMBAT = 0.40 ---@type number
bj_CINEMODE_VOLUME_SPELLS = 0.40 ---@type number
bj_CINEMODE_VOLUME_UI = 0.00 ---@type number
bj_CINEMODE_VOLUME_MUSIC = 0.55 ---@type number
bj_CINEMODE_VOLUME_AMBIENTSOUNDS = 1.00 ---@type number
bj_CINEMODE_VOLUME_FIRE = 0.60 ---@type number

--  Speech mode volume levels

bj_SPEECH_VOLUME_UNITMOVEMENT = 0.25 ---@type number
bj_SPEECH_VOLUME_UNITSOUNDS = 0.00 ---@type number
bj_SPEECH_VOLUME_COMBAT = 0.25 ---@type number
bj_SPEECH_VOLUME_SPELLS = 0.25 ---@type number
bj_SPEECH_VOLUME_UI = 0.00 ---@type number
bj_SPEECH_VOLUME_MUSIC = 0.55 ---@type number
bj_SPEECH_VOLUME_AMBIENTSOUNDS = 1.00 ---@type number
bj_SPEECH_VOLUME_FIRE = 0.60 ---@type number

--  Smart pan settings

bj_SMARTPAN_TRESHOLD_PAN = 500 ---@type number
bj_SMARTPAN_TRESHOLD_SNAP = 3500 ---@type number

--  QueuedTriggerExecute settings

bj_MAX_QUEUED_TRIGGERS = 100 ---@type integer
bj_QUEUED_TRIGGER_TIMEOUT = 180.00 ---@type number

--  Campaign indexing constants

--- 'Tutorial Campaign'.
bj_CAMPAIGN_INDEX_T = 0 ---@type integer
--- 'Human Campaign'.
bj_CAMPAIGN_INDEX_H = 1 ---@type integer
--- 'Undead Campaign'.
bj_CAMPAIGN_INDEX_U = 2 ---@type integer
--- 'Orc Campaign'.
bj_CAMPAIGN_INDEX_O = 3 ---@type integer
--- 'Night Elf Campaign'.
bj_CAMPAIGN_INDEX_N = 4 ---@type integer
--- 'Expansion Night Elf Campaign'.
---
--- **Patch:** 1.07.
bj_CAMPAIGN_INDEX_XN = 5 ---@type integer
--- 'Expansion Human Campaign'.
---
--- **Patch:** 1.07.
bj_CAMPAIGN_INDEX_XH = 6 ---@type integer
--- 'Expansion Undead Campaign'.
---
--- **Patch:** 1.07.
bj_CAMPAIGN_INDEX_XU = 7 ---@type integer
--- 'Expansion Orc Campaign'.
---
--- **Patch:** 1.07.
bj_CAMPAIGN_INDEX_XO = 8 ---@type integer
--- 'Forsaken Kingdom Human Campaign'.
---
--- **Patch:** 3.0.0.24268.
bj_CAMPAIGN_INDEX_RH = 9 ---@type integer
--- 'Forsaken Kingdom Undead Campaign'.
---
--- **Patch:** 3.0.0.24268.
bj_CAMPAIGN_INDEX_RU = 10 ---@type integer
---@alias campIndex
---| 0 # bj_CAMPAIGN_INDEX_T
---| 1 # bj_CAMPAIGN_INDEX_H
---| 2 # bj_CAMPAIGN_INDEX_U
---| 3 # bj_CAMPAIGN_INDEX_O
---| 4 # bj_CAMPAIGN_INDEX_N
---| 5 # bj_CAMPAIGN_INDEX_XN
---| 6 # bj_CAMPAIGN_INDEX_XH
---| 7 # bj_CAMPAIGN_INDEX_XU
---| 8 # bj_CAMPAIGN_INDEX_XO
---| 9 # bj_CAMPAIGN_INDEX_RH
---| 10 # bj_CAMPAIGN_INDEX_RU

--  Campaign offset constants (for mission indexing)

--- **Patch:** 1.07.
bj_CAMPAIGN_OFFSET_T = 0 ---@type integer
--- **Patch:** 1.07.
bj_CAMPAIGN_OFFSET_H = 1 ---@type integer
--- **Patch:** 1.07.
bj_CAMPAIGN_OFFSET_U = 2 ---@type integer
--- **Patch:** 1.07.
bj_CAMPAIGN_OFFSET_O = 3 ---@type integer
--- **Patch:** 1.07.
bj_CAMPAIGN_OFFSET_N = 4 ---@type integer
--- **Patch:** 1.07.
bj_CAMPAIGN_OFFSET_XN = 5 ---@type integer
--- **Patch:** 1.07.
bj_CAMPAIGN_OFFSET_XH = 6 ---@type integer
--- **Patch:** 1.07.
bj_CAMPAIGN_OFFSET_XU = 7 ---@type integer
--- **Patch:** 1.07.
bj_CAMPAIGN_OFFSET_XO = 8 ---@type integer
--- **Patch:** 3.0.0.24268.
bj_CAMPAIGN_OFFSET_RH = 0 ---@type integer
--- **Patch:** 3.0.0.24268.
bj_CAMPAIGN_OFFSET_RU = 1 ---@type integer

--  Mission indexing constants
--  Tutorial

--- 'Tutorial 01'.
bj_MISSION_INDEX_T00 = bj_CAMPAIGN_OFFSET_T * 1000 + 0 ---@type integer
--- 'Tutorial 02'.
bj_MISSION_INDEX_T01 = bj_CAMPAIGN_OFFSET_T * 1000 + 1 ---@type integer
--- 'Tutorial 03'.
---
--- **Patch:** 1.32.0.13369.
bj_MISSION_INDEX_T02 = bj_CAMPAIGN_OFFSET_T * 1000 + 2 ---@type integer
--- 'Tutorial 04'.
---
--- **Patch:** 1.32.0.13369.
bj_MISSION_INDEX_T03 = bj_CAMPAIGN_OFFSET_T * 1000 + 3 ---@type integer
--- 'Tutorial 05'.
---
--- **Patch:** 1.32.0.13369.
bj_MISSION_INDEX_T04 = bj_CAMPAIGN_OFFSET_T * 1000 + 4 ---@type integer
--  Human

--- 'Human 01'.
bj_MISSION_INDEX_H00 = bj_CAMPAIGN_OFFSET_H * 1000 + 0 ---@type integer
--- 'Human 02'.
bj_MISSION_INDEX_H01 = bj_CAMPAIGN_OFFSET_H * 1000 + 1 ---@type integer
--- 'Human 02 Interlude'.
bj_MISSION_INDEX_H02 = bj_CAMPAIGN_OFFSET_H * 1000 + 2 ---@type integer
--- 'Human 03'.
bj_MISSION_INDEX_H03 = bj_CAMPAIGN_OFFSET_H * 1000 + 3 ---@type integer
--- 'Human 04'.
bj_MISSION_INDEX_H04 = bj_CAMPAIGN_OFFSET_H * 1000 + 4 ---@type integer
--- 'Human 05'.
bj_MISSION_INDEX_H05 = bj_CAMPAIGN_OFFSET_H * 1000 + 5 ---@type integer
--- 'Human 05 Interlude'.
bj_MISSION_INDEX_H06 = bj_CAMPAIGN_OFFSET_H * 1000 + 6 ---@type integer
--- 'Human 06'.
bj_MISSION_INDEX_H07 = bj_CAMPAIGN_OFFSET_H * 1000 + 7 ---@type integer
--- 'Human 06 Interlude'.
bj_MISSION_INDEX_H08 = bj_CAMPAIGN_OFFSET_H * 1000 + 8 ---@type integer
--- 'Human 07'.
bj_MISSION_INDEX_H09 = bj_CAMPAIGN_OFFSET_H * 1000 + 9 ---@type integer
--- 'Human 08'.
bj_MISSION_INDEX_H10 = bj_CAMPAIGN_OFFSET_H * 1000 + 10 ---@type integer
--- 'Human 09'.
bj_MISSION_INDEX_H11 = bj_CAMPAIGN_OFFSET_H * 1000 + 11 ---@type integer
--  Undead

--- 'Undead 01'.
bj_MISSION_INDEX_U00 = bj_CAMPAIGN_OFFSET_U * 1000 + 0 ---@type integer
--- 'Undead 02'.
bj_MISSION_INDEX_U01 = bj_CAMPAIGN_OFFSET_U * 1000 + 1 ---@type integer
--- 'Undead 02 Interlude'.
bj_MISSION_INDEX_U02 = bj_CAMPAIGN_OFFSET_U * 1000 + 2 ---@type integer
--- 'Undead 03'.
bj_MISSION_INDEX_U03 = bj_CAMPAIGN_OFFSET_U * 1000 + 3 ---@type integer
--- 'Undead 04'.
bj_MISSION_INDEX_U05 = bj_CAMPAIGN_OFFSET_U * 1000 + 4 ---@type integer
--- 'Undead 05'.
bj_MISSION_INDEX_U07 = bj_CAMPAIGN_OFFSET_U * 1000 + 5 ---@type integer
--- 'Undead 05 Interlude'.
bj_MISSION_INDEX_U08 = bj_CAMPAIGN_OFFSET_U * 1000 + 6 ---@type integer
--- 'Undead 06'.
bj_MISSION_INDEX_U09 = bj_CAMPAIGN_OFFSET_U * 1000 + 7 ---@type integer
--- 'Undead 07'.
bj_MISSION_INDEX_U10 = bj_CAMPAIGN_OFFSET_U * 1000 + 8 ---@type integer
--- 'Undead 08'.
bj_MISSION_INDEX_U11 = bj_CAMPAIGN_OFFSET_U * 1000 + 9 ---@type integer
--  Orc

--- 'Orc 01'.
bj_MISSION_INDEX_O00 = bj_CAMPAIGN_OFFSET_O * 1000 + 0 ---@type integer
--- 'Orc 02'.
bj_MISSION_INDEX_O01 = bj_CAMPAIGN_OFFSET_O * 1000 + 1 ---@type integer
--- 'Orc 02 Interlude'.
bj_MISSION_INDEX_O02 = bj_CAMPAIGN_OFFSET_O * 1000 + 2 ---@type integer
--- 'Orc 03'.
bj_MISSION_INDEX_O03 = bj_CAMPAIGN_OFFSET_O * 1000 + 3 ---@type integer
--- 'Orc 04'.
bj_MISSION_INDEX_O04 = bj_CAMPAIGN_OFFSET_O * 1000 + 4 ---@type integer
--- 'Orc 04 Interlude'.
bj_MISSION_INDEX_O05 = bj_CAMPAIGN_OFFSET_O * 1000 + 5 ---@type integer
--- 'Orc 05'.
bj_MISSION_INDEX_O06 = bj_CAMPAIGN_OFFSET_O * 1000 + 6 ---@type integer
--- 'Orc 06'.
bj_MISSION_INDEX_O07 = bj_CAMPAIGN_OFFSET_O * 1000 + 7 ---@type integer
--- 'Orc 07'.
bj_MISSION_INDEX_O08 = bj_CAMPAIGN_OFFSET_O * 1000 + 8 ---@type integer
--- 'Orc 07 Interlude'.
bj_MISSION_INDEX_O09 = bj_CAMPAIGN_OFFSET_O * 1000 + 9 ---@type integer
--- 'Orc 08'.
bj_MISSION_INDEX_O10 = bj_CAMPAIGN_OFFSET_O * 1000 + 10 ---@type integer
--  Night Elf

--- 'Night Elf 01'.
bj_MISSION_INDEX_N00 = bj_CAMPAIGN_OFFSET_N * 1000 + 0 ---@type integer
--- 'Night Elf 02'.
bj_MISSION_INDEX_N01 = bj_CAMPAIGN_OFFSET_N * 1000 + 1 ---@type integer
--- 'Night Elf 03'.
bj_MISSION_INDEX_N02 = bj_CAMPAIGN_OFFSET_N * 1000 + 2 ---@type integer
--- 'Night Elf 04'.
bj_MISSION_INDEX_N03 = bj_CAMPAIGN_OFFSET_N * 1000 + 3 ---@type integer
--- 'Night Elf 05'.
bj_MISSION_INDEX_N04 = bj_CAMPAIGN_OFFSET_N * 1000 + 4 ---@type integer
--- 'Night Elf 06'.
bj_MISSION_INDEX_N05 = bj_CAMPAIGN_OFFSET_N * 1000 + 5 ---@type integer
--- 'Night Elf 06 Interlude'.
bj_MISSION_INDEX_N06 = bj_CAMPAIGN_OFFSET_N * 1000 + 6 ---@type integer
--- 'Night Elf 07'.
bj_MISSION_INDEX_N07 = bj_CAMPAIGN_OFFSET_N * 1000 + 7 ---@type integer
bj_MISSION_INDEX_N08 = bj_CAMPAIGN_OFFSET_N * 1000 + 8 ---@type integer
bj_MISSION_INDEX_N09 = bj_CAMPAIGN_OFFSET_N * 1000 + 9 ---@type integer
--  Expansion Night Elf

--- 'Night Elf X01'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN00 = bj_CAMPAIGN_OFFSET_XN * 1000 + 0 ---@type integer
--- 'Night Elf X02'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN01 = bj_CAMPAIGN_OFFSET_XN * 1000 + 1 ---@type integer
--- 'Night Elf X03'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN02 = bj_CAMPAIGN_OFFSET_XN * 1000 + 2 ---@type integer
--- 'Night Elf X04'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN03 = bj_CAMPAIGN_OFFSET_XN * 1000 + 3 ---@type integer
--- 'Night Elf X04 Interlude'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN04 = bj_CAMPAIGN_OFFSET_XN * 1000 + 4 ---@type integer
--- 'Night Elf X05'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN05 = bj_CAMPAIGN_OFFSET_XN * 1000 + 5 ---@type integer
--- 'Night Elf X06'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN06 = bj_CAMPAIGN_OFFSET_XN * 1000 + 6 ---@type integer
--- 'Night Elf X06 Interlude'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN07 = bj_CAMPAIGN_OFFSET_XN * 1000 + 7 ---@type integer
--- 'Night Elf X07'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN08 = bj_CAMPAIGN_OFFSET_XN * 1000 + 8 ---@type integer
--- 'Night Elf X08'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN09 = bj_CAMPAIGN_OFFSET_XN * 1000 + 9 ---@type integer
--- 'Night Elf X08 Finale'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XN10 = bj_CAMPAIGN_OFFSET_XN * 1000 + 10 ---@type integer
--  Expansion Human

--- 'Human X01'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH00 = bj_CAMPAIGN_OFFSET_XH * 1000 + 0 ---@type integer
--- 'Human X02'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH01 = bj_CAMPAIGN_OFFSET_XH * 1000 + 1 ---@type integer
--- 'Human X03'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH02 = bj_CAMPAIGN_OFFSET_XH * 1000 + 2 ---@type integer
--- 'Human X03 Secret'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH03 = bj_CAMPAIGN_OFFSET_XH * 1000 + 3 ---@type integer
--- 'Human X03 Interlude'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH04 = bj_CAMPAIGN_OFFSET_XH * 1000 + 4 ---@type integer
--- 'Human X04'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH05 = bj_CAMPAIGN_OFFSET_XH * 1000 + 5 ---@type integer
--- 'Human X04 Interlude'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH06 = bj_CAMPAIGN_OFFSET_XH * 1000 + 6 ---@type integer
--- 'Human X05'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH07 = bj_CAMPAIGN_OFFSET_XH * 1000 + 7 ---@type integer
--- 'Human X06'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH08 = bj_CAMPAIGN_OFFSET_XH * 1000 + 8 ---@type integer
--- 'Human X06 Finale'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XH09 = bj_CAMPAIGN_OFFSET_XH * 1000 + 9 ---@type integer
--  Expansion Undead

--- 'Undead X01'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU00 = bj_CAMPAIGN_OFFSET_XU * 1000 + 0 ---@type integer
--- 'Undead X01 Interlude'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU01 = bj_CAMPAIGN_OFFSET_XU * 1000 + 1 ---@type integer
--- 'Undead X02'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU02 = bj_CAMPAIGN_OFFSET_XU * 1000 + 2 ---@type integer
--- 'Undead X02 Interlude'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU03 = bj_CAMPAIGN_OFFSET_XU * 1000 + 3 ---@type integer
--- 'Undead X03'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU04 = bj_CAMPAIGN_OFFSET_XU * 1000 + 4 ---@type integer
--- 'Undead X04'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU05 = bj_CAMPAIGN_OFFSET_XU * 1000 + 5 ---@type integer
--- 'Undead X05'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU06 = bj_CAMPAIGN_OFFSET_XU * 1000 + 6 ---@type integer
--- 'Undead X06'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU07 = bj_CAMPAIGN_OFFSET_XU * 1000 + 7 ---@type integer
--- 'Undead X07a'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU08 = bj_CAMPAIGN_OFFSET_XU * 1000 + 8 ---@type integer
--- 'Undead X07b'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU09 = bj_CAMPAIGN_OFFSET_XU * 1000 + 9 ---@type integer
--- 'Undead X07c'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU10 = bj_CAMPAIGN_OFFSET_XU * 1000 + 10 ---@type integer
--- 'Undead X07 Interlude'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU11 = bj_CAMPAIGN_OFFSET_XU * 1000 + 11 ---@type integer
--- 'Undead X08'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU12 = bj_CAMPAIGN_OFFSET_XU * 1000 + 12 ---@type integer
--- 'Undead X08 Finale'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XU13 = bj_CAMPAIGN_OFFSET_XU * 1000 + 13 ---@type integer
--  Expansion Orc

--- 'Orc X01'.
---
--- **Patch:** 1.07.
bj_MISSION_INDEX_XO00 = bj_CAMPAIGN_OFFSET_XO * 1000 + 0 ---@type integer
--- 'Orc X02'.
---
--- **Patch:** 1.30.0.9655.
bj_MISSION_INDEX_XO01 = bj_CAMPAIGN_OFFSET_XO * 1000 + 1 ---@type integer
--- 'Orc X03a'.
---
--- **Patch:** 1.30.0.9655.
bj_MISSION_INDEX_XO02 = bj_CAMPAIGN_OFFSET_XO * 1000 + 2 ---@type integer
--- 'Orc X03b'.
---
--- **Patch:** 1.30.0.9655.
bj_MISSION_INDEX_XO03 = bj_CAMPAIGN_OFFSET_XO * 1000 + 3 ---@type integer
--  Rebirth Human

--- 'Human RE01'.
---
--- **Patch:** 3.0.0.24268.
bj_MISSION_INDEX_RH00 = bj_CAMPAIGN_OFFSET_RH * 1000 + 0 ---@type integer
--- 'Human RE02'.
---
--- **Patch:** 3.0.0.24268.
bj_MISSION_INDEX_RH01 = bj_CAMPAIGN_OFFSET_RH * 1000 + 1 ---@type integer
--- 'Human RE02 Interlude'.
---
--- **Patch:** 3.0.0.24268.
bj_MISSION_INDEX_RH02 = bj_CAMPAIGN_OFFSET_RH * 1000 + 2 ---@type integer
--- 'Human RE03'.
---
--- **Patch:** 3.0.0.24268.
bj_MISSION_INDEX_RH03 = bj_CAMPAIGN_OFFSET_RH * 1000 + 3 ---@type integer
--- 'Human RE04'.
---
--- **Patch:** 3.0.0.24268.
bj_MISSION_INDEX_RH04 = bj_CAMPAIGN_OFFSET_RH * 1000 + 4 ---@type integer
--  Rebirth Undead

--- 'Undead RE01'.
---
--- **Patch:** 3.0.0.24268.
bj_MISSION_INDEX_RU00 = bj_CAMPAIGN_OFFSET_RU * 1000 + 0 ---@type integer
--- 'Undead RE02'.
---
--- **Patch:** 3.0.0.24268.
bj_MISSION_INDEX_RU01 = bj_CAMPAIGN_OFFSET_RU * 1000 + 1 ---@type integer
--- 'Undead RE03 Interlude'.
---
--- **Patch:** 3.0.0.24268.
bj_MISSION_INDEX_RU02 = bj_CAMPAIGN_OFFSET_RU * 1000 + 2 ---@type integer
--- 'Undead RE03'.
---
--- **Patch:** 3.0.0.24268.
bj_MISSION_INDEX_RU03 = bj_CAMPAIGN_OFFSET_RU * 1000 + 3 ---@type integer
--  Cinematic indexing constants

--- 'Tutorial Opening Cinematic'.
bj_CINEMATICINDEX_TOP = 0 ---@type integer
--- 'Human Opening Cinematic'.
bj_CINEMATICINDEX_HOP = 1 ---@type integer
--- 'Human Ending Cinematic'.
bj_CINEMATICINDEX_HED = 2 ---@type integer
bj_CINEMATICINDEX_OOP = 3 ---@type integer
--- 'Orc Ending Cinematic'.
bj_CINEMATICINDEX_OED = 4 ---@type integer
bj_CINEMATICINDEX_UOP = 5 ---@type integer
--- 'Undead Ending Cinematic'.
bj_CINEMATICINDEX_UED = 6 ---@type integer
bj_CINEMATICINDEX_NOP = 7 ---@type integer
--- 'Night Elf Ending Cinematic'.
bj_CINEMATICINDEX_NED = 8 ---@type integer
--- 'Expansion Opening Cinematic'.
---
--- **Patch:** 1.07.
bj_CINEMATICINDEX_XOP = 9 ---@type integer
--- 'Expansion Ending Cinematic'.
---
--- **Patch:** 1.07.
bj_CINEMATICINDEX_XED = 10 ---@type integer
--- 'Human FK Opening Cinematic'.
---
--- **Patch:** 3.0.0.24268.
bj_CINEMATICINDEX_HFO = 11 ---@type integer
--- 'Undead FK Ending Cinematic'.
---
--- **Patch:** 3.0.0.24268.
bj_CINEMATICINDEX_UFE = 12 ---@type integer
---@alias cineIndex
---| 0 # bj_CINEMATICINDEX_TOP
---| 1 # bj_CINEMATICINDEX_HOP
---| 2 # bj_CINEMATICINDEX_HED
---| 3 # bj_CINEMATICINDEX_OOP
---| 4 # bj_CINEMATICINDEX_OED
---| 5 # bj_CINEMATICINDEX_UOP
---| 6 # bj_CINEMATICINDEX_UED
---| 7 # bj_CINEMATICINDEX_NOP
---| 8 # bj_CINEMATICINDEX_NED
---| 9 # bj_CINEMATICINDEX_XOP
---| 10 # bj_CINEMATICINDEX_XED
---| 11 # bj_CINEMATICINDEX_HFO
---| 12 # bj_CINEMATICINDEX_UFE

--  Alliance settings

--- 'Enemy'.
bj_ALLIANCE_UNALLIED = 0 ---@type integer
--- 'Enemy with shared vision'.
bj_ALLIANCE_UNALLIED_VISION = 1 ---@type integer
--- 'Ally'.
bj_ALLIANCE_ALLIED = 2 ---@type integer
--- 'Ally with shared vision'.
bj_ALLIANCE_ALLIED_VISION = 3 ---@type integer
--- 'Ally with shared vision and shared units'.
bj_ALLIANCE_ALLIED_UNITS = 4 ---@type integer
--- 'Ally with shared vision and full shared units'.
bj_ALLIANCE_ALLIED_ADVUNITS = 5 ---@type integer
bj_ALLIANCE_NEUTRAL = 6 ---@type integer
--- 'Neutral with shared vision'.
---
--- **Patch:** 1.07.
bj_ALLIANCE_NEUTRAL_VISION = 7 ---@type integer
---@alias allianceState
---| 0 # bj_ALLIANCE_UNALLIED
---| 1 # bj_ALLIANCE_UNALLIED_VISION
---| 2 # bj_ALLIANCE_ALLIED
---| 3 # bj_ALLIANCE_ALLIED_VISION
---| 4 # bj_ALLIANCE_ALLIED_UNITS
---| 5 # bj_ALLIANCE_ALLIED_ADVUNITS
---| 6 # bj_ALLIANCE_NEUTRAL
---| 7 # bj_ALLIANCE_NEUTRAL_VISION

--  Keyboard Event Types

--- 'Presses'.
---
--- **Patch:** 1.07.
bj_KEYEVENTTYPE_DEPRESS = 0 ---@type integer
--- **Patch:** 1.07.
bj_KEYEVENTTYPE_RELEASE = 1 ---@type integer
---@alias keyEventType
---| 0 # bj_KEYEVENTTYPE_DEPRESS
---| 1 # bj_KEYEVENTTYPE_RELEASE

--  Keyboard Event Keys

--- 'Left Arrow'.
---
--- **Patch:** 1.07.
bj_KEYEVENTKEY_LEFT = 0 ---@type integer
--- 'Right Arrow'.
---
--- **Patch:** 1.07.
bj_KEYEVENTKEY_RIGHT = 1 ---@type integer
--- 'Down Arrow'.
---
--- **Patch:** 1.07.
bj_KEYEVENTKEY_DOWN = 2 ---@type integer
--- 'Up Arrow'.
---
--- **Patch:** 1.07.
bj_KEYEVENTKEY_UP = 3 ---@type integer
--- **Patch:** 3.0.0.24268.
bj_KEYEVENTKEY_A = 4 ---@type integer
---@alias keyEventKey
---| 0 # bj_KEYEVENTKEY_LEFT
---| 1 # bj_KEYEVENTKEY_RIGHT
---| 2 # bj_KEYEVENTKEY_DOWN
---| 3 # bj_KEYEVENTKEY_UP
---| 4 # bj_KEYEVENTKEY_A

--  Mouse Event Types

--- **Bug:** (confirmed v2.0.3.23175) Mouse events crash
--- when registered and used during map initialization.
---
--- **Patch:** 1.29.0.8803.
bj_MOUSEEVENTTYPE_DOWN = 0 ---@type integer
--- **Bug:** (confirmed v2.0.3.23175) Mouse events crash
--- when registered and used during map initialization.
---
--- **Patch:** 1.29.0.8803.
bj_MOUSEEVENTTYPE_UP = 1 ---@type integer
--- **Bug:** (confirmed v2.0.3.23175) Mouse events crash
--- when registered and used during map initialization.
---
--- **Patch:** 1.29.0.8803.
bj_MOUSEEVENTTYPE_MOVE = 2 ---@type integer
---@alias mouseEvent
---| 0 # bj_MOUSEEVENTTYPE_DOWN
---| 1 # bj_MOUSEEVENTTYPE_UP
---| 2 # bj_MOUSEEVENTTYPE_MOVE

--  Transmission timing methods

bj_TIMETYPE_ADD = 0 ---@type integer
bj_TIMETYPE_SET = 1 ---@type integer
--- 'Subtract'.
bj_TIMETYPE_SUB = 2 ---@type integer
---@alias timeType
---| 0 # bj_TIMETYPE_ADD
---| 1 # bj_TIMETYPE_SET
---| 2 # bj_TIMETYPE_SUB

--  Camera bounds adjustment methods

--- 'Extend'.
bj_CAMERABOUNDS_ADJUST_ADD = 0 ---@type integer
--- 'Shrink'.
bj_CAMERABOUNDS_ADJUST_SUB = 1 ---@type integer
---@alias boundsAdjust
---| 0 # bj_CAMERABOUNDS_ADJUST_ADD
---| 1 # bj_CAMERABOUNDS_ADJUST_SUB

--  Quest creation states

--- 'Required'.
bj_QUESTTYPE_REQ_DISCOVERED = 0 ---@type integer
--- 'Required, undiscovered'.
bj_QUESTTYPE_REQ_UNDISCOVERED = 1 ---@type integer
--- 'Optional'.
bj_QUESTTYPE_OPT_DISCOVERED = 2 ---@type integer
--- 'Optional, undiscovered'.
bj_QUESTTYPE_OPT_UNDISCOVERED = 3 ---@type integer
---@alias questState
---| 0 # bj_QUESTTYPE_REQ_DISCOVERED
---| 1 # bj_QUESTTYPE_REQ_UNDISCOVERED
---| 2 # bj_QUESTTYPE_OPT_DISCOVERED
---| 3 # bj_QUESTTYPE_OPT_UNDISCOVERED

--  Quest message types

bj_QUESTMESSAGE_DISCOVERED = 0 ---@type integer
bj_QUESTMESSAGE_UPDATED = 1 ---@type integer
bj_QUESTMESSAGE_COMPLETED = 2 ---@type integer
bj_QUESTMESSAGE_FAILED = 3 ---@type integer
bj_QUESTMESSAGE_REQUIREMENT = 4 ---@type integer
bj_QUESTMESSAGE_MISSIONFAILED = 5 ---@type integer
bj_QUESTMESSAGE_ALWAYSHINT = 6 ---@type integer
--- 'Simple Hint'.
bj_QUESTMESSAGE_HINT = 7 ---@type integer
bj_QUESTMESSAGE_SECRET = 8 ---@type integer
--- 'New Unit Acquired'.
bj_QUESTMESSAGE_UNITACQUIRED = 9 ---@type integer
--- 'New Unit Available'.
bj_QUESTMESSAGE_UNITAVAILABLE = 10 ---@type integer
--- 'New Item Received'.
bj_QUESTMESSAGE_ITEMACQUIRED = 11 ---@type integer
--- **Patch:** 1.07.
bj_QUESTMESSAGE_WARNING = 12 ---@type integer
---@alias questMsgType
---| 0 # bj_QUESTMESSAGE_DISCOVERED
---| 1 # bj_QUESTMESSAGE_UPDATED
---| 2 # bj_QUESTMESSAGE_COMPLETED
---| 3 # bj_QUESTMESSAGE_FAILED
---| 4 # bj_QUESTMESSAGE_REQUIREMENT
---| 5 # bj_QUESTMESSAGE_MISSIONFAILED
---| 6 # bj_QUESTMESSAGE_ALWAYSHINT
---| 7 # bj_QUESTMESSAGE_HINT
---| 8 # bj_QUESTMESSAGE_SECRET
---| 9 # bj_QUESTMESSAGE_UNITACQUIRED
---| 10 # bj_QUESTMESSAGE_UNITAVAILABLE
---| 11 # bj_QUESTMESSAGE_ITEMACQUIRED
---| 12 # bj_QUESTMESSAGE_WARNING

--  Leaderboard sorting methods

bj_SORTTYPE_SORTBYVALUE = 0 ---@type integer
bj_SORTTYPE_SORTBYPLAYER = 1 ---@type integer
bj_SORTTYPE_SORTBYLABEL = 2 ---@type integer
---@alias sortType
---| 0 # bj_SORTTYPE_SORTBYVALUE
---| 1 # bj_SORTTYPE_SORTBYPLAYER
---| 2 # bj_SORTTYPE_SORTBYLABEL

--  Cinematic fade filter methods

bj_CINEFADETYPE_FADEIN = 0 ---@type integer
bj_CINEFADETYPE_FADEOUT = 1 ---@type integer
--- 'Fade out and back in'.
bj_CINEFADETYPE_FADEOUTIN = 2 ---@type integer
---@alias fadeType
---| 0 # bj_CINEFADETYPE_FADEIN
---| 1 # bj_CINEFADETYPE_FADEOUT
---| 2 # bj_CINEFADETYPE_FADEOUTIN

--  Buff removal methods

bj_REMOVEBUFFS_POSITIVE = 0 ---@type integer
bj_REMOVEBUFFS_NEGATIVE = 1 ---@type integer
bj_REMOVEBUFFS_ALL = 2 ---@type integer
--- 'All except expiration timer'.
---
--- **Patch:** 1.07.
bj_REMOVEBUFFS_NONTLIFE = 3 ---@type integer
---@alias removeBuffs
---| 0 # bj_REMOVEBUFFS_POSITIVE
---| 1 # bj_REMOVEBUFFS_NEGATIVE
---| 2 # bj_REMOVEBUFFS_ALL
---| 3 # bj_REMOVEBUFFS_NONTLIFE

--  Buff properties - polarity

--- **Patch:** 1.07.
bj_BUFF_POLARITY_POSITIVE = 0 ---@type integer
--- **Patch:** 1.07.
bj_BUFF_POLARITY_NEGATIVE = 1 ---@type integer
--- 'All'.
---
--- **Patch:** 1.07.
bj_BUFF_POLARITY_EITHER = 2 ---@type integer
---@alias buffPolarity
---| 0 # bj_BUFF_POLARITY_POSITIVE
---| 1 # bj_BUFF_POLARITY_NEGATIVE
---| 2 # bj_BUFF_POLARITY_EITHER

--  Buff properties - resist type

--- **Patch:** 1.07.
bj_BUFF_RESIST_MAGIC = 0 ---@type integer
--- **Patch:** 1.07.
bj_BUFF_RESIST_PHYSICAL = 1 ---@type integer
--- 'Magic or physical'.
---
--- **Patch:** 1.07.
bj_BUFF_RESIST_EITHER = 2 ---@type integer
--- 'Magic and physical'.
---
--- **Patch:** 1.07.
bj_BUFF_RESIST_BOTH = 3 ---@type integer
---@alias buffResist
---| 0 # bj_BUFF_RESIST_MAGIC
---| 1 # bj_BUFF_RESIST_PHYSICAL
---| 2 # bj_BUFF_RESIST_EITHER
---| 3 # bj_BUFF_RESIST_BOTH

--  Hero stats

--- 'Strength'.
---
--- **Patch:** 1.07.
bj_HEROSTAT_STR = 0 ---@type integer
--- 'Agility'.
---
--- **Patch:** 1.07.
bj_HEROSTAT_AGI = 1 ---@type integer
--- 'Intelligence'.
---
--- **Patch:** 1.07.
bj_HEROSTAT_INT = 2 ---@type integer
---@alias heroStat
---| 0 # bj_HEROSTAT_STR
---| 1 # bj_HEROSTAT_AGI
---| 2 # bj_HEROSTAT_INT

--  Hero skill point modification methods

--- **Patch:** 1.07.
bj_MODIFYMETHOD_ADD = 0 ---@type integer
--- 'Subtract'.
---
--- **Patch:** 1.07.
bj_MODIFYMETHOD_SUB = 1 ---@type integer
--- **Patch:** 1.07.
bj_MODIFYMETHOD_SET = 2 ---@type integer
---@alias modifyMethod
---| 0 # bj_MODIFYMETHOD_ADD
---| 1 # bj_MODIFYMETHOD_SUB
---| 2 # bj_MODIFYMETHOD_SET

--  Unit state adjustment methods (for replaced units)

--- 'The old unit's'.
bj_UNIT_STATE_METHOD_ABSOLUTE = 0 ---@type integer
--- 'The old unit's relative'.
bj_UNIT_STATE_METHOD_RELATIVE = 1 ---@type integer
--- 'The new unit's default'.
bj_UNIT_STATE_METHOD_DEFAULTS = 2 ---@type integer
--- 'The new unit's max'.
bj_UNIT_STATE_METHOD_MAXIMUM = 3 ---@type integer
---@alias unitStateAdjMethod
---| 0 # bj_UNIT_STATE_METHOD_ABSOLUTE
---| 1 # bj_UNIT_STATE_METHOD_RELATIVE
---| 2 # bj_UNIT_STATE_METHOD_DEFAULTS
---| 3 # bj_UNIT_STATE_METHOD_MAXIMUM

--  Gate operations

bj_GATEOPERATION_CLOSE = 0 ---@type integer
bj_GATEOPERATION_OPEN = 1 ---@type integer
bj_GATEOPERATION_DESTROY = 2 ---@type integer
---@alias gateOp
---| 0 # bj_GATEOPERATION_CLOSE
---| 1 # bj_GATEOPERATION_OPEN
---| 2 # bj_GATEOPERATION_DESTROY

--  Game cache value types

--- **Patch:** 1.07.
bj_GAMECACHE_BOOLEAN = 0 ---@type integer
--- **Patch:** 1.07.
bj_GAMECACHE_INTEGER = 1 ---@type integer
--- **Patch:** 1.07.
bj_GAMECACHE_REAL = 2 ---@type integer
--- **Patch:** 1.07.
bj_GAMECACHE_UNIT = 3 ---@type integer
--- **Patch:** 1.07.
bj_GAMECACHE_STRING = 4 ---@type integer
---@alias cacheType
---| 0 # bj_GAMECACHE_BOOLEAN
---| 1 # bj_GAMECACHE_INTEGER
---| 2 # bj_GAMECACHE_REAL
---| 3 # bj_GAMECACHE_UNIT
---| 4 # bj_GAMECACHE_STRING

--  Hashtable value types

--- **Patch:** 1.24a.
bj_HASHTABLE_BOOLEAN = 0 ---@type integer
--- **Patch:** 1.24a.
bj_HASHTABLE_INTEGER = 1 ---@type integer
--- **Patch:** 1.24a.
bj_HASHTABLE_REAL = 2 ---@type integer
--- **Patch:** 1.24a.
bj_HASHTABLE_STRING = 3 ---@type integer
--- **Patch:** 1.24a.
bj_HASHTABLE_HANDLE = 4 ---@type integer
---@alias htType
---| 0 # bj_HASHTABLE_BOOLEAN
---| 1 # bj_HASHTABLE_INTEGER
---| 2 # bj_HASHTABLE_REAL
---| 3 # bj_HASHTABLE_STRING
---| 4 # bj_HASHTABLE_HANDLE

--  Item status types

--- **Patch:** 1.07.
bj_ITEM_STATUS_HIDDEN = 0 ---@type integer
--- **Patch:** 1.07.
bj_ITEM_STATUS_OWNED = 1 ---@type integer
--- **Patch:** 1.07.
bj_ITEM_STATUS_INVULNERABLE = 2 ---@type integer
--- **Patch:** 1.07.
bj_ITEM_STATUS_POWERUP = 3 ---@type integer
--- **Patch:** 1.07.
bj_ITEM_STATUS_SELLABLE = 4 ---@type integer
--- **Patch:** 1.07.
bj_ITEM_STATUS_PAWNABLE = 5 ---@type integer
---@alias itemStatus
---| 0 # bj_ITEM_STATUS_HIDDEN
---| 1 # bj_ITEM_STATUS_OWNED
---| 2 # bj_ITEM_STATUS_INVULNERABLE
---| 3 # bj_ITEM_STATUS_POWERUP
---| 4 # bj_ITEM_STATUS_SELLABLE
---| 5 # bj_ITEM_STATUS_PAWNABLE

--  Itemcode status types

--- **Patch:** 1.07.
bj_ITEMCODE_STATUS_POWERUP = 0 ---@type integer
--- **Patch:** 1.07.
bj_ITEMCODE_STATUS_SELLABLE = 1 ---@type integer
--- **Patch:** 1.07.
bj_ITEMCODE_STATUS_PAWNABLE = 2 ---@type integer
---@alias itemCodeStatus
---| 0 # bj_ITEMCODE_STATUS_POWERUP
---| 1 # bj_ITEMCODE_STATUS_SELLABLE
---| 2 # bj_ITEMCODE_STATUS_PAWNABLE

--  Minimap ping styles

--- **Patch:** 1.07.
bj_MINIMAPPINGSTYLE_SIMPLE = 0 ---@type integer
--- **Patch:** 1.07.
bj_MINIMAPPINGSTYLE_FLASHY = 1 ---@type integer
--- 'Warning'.
---
--- **Patch:** 1.07.
bj_MINIMAPPINGSTYLE_ATTACK = 2 ---@type integer
---@alias pingStyle
---| 0 # bj_MINIMAPPINGSTYLE_SIMPLE
---| 1 # bj_MINIMAPPINGSTYLE_FLASHY
---| 2 # bj_MINIMAPPINGSTYLE_ATTACK

--  Campaign Minimap icon styles

--- 'Primary (Default)'.
---
--- **Patch:** 1.32.0.13369.
bj_CAMPPINGSTYLE_PRIMARY = 0 ---@type integer
--- **Patch:** 1.32.0.14411.
bj_CAMPPINGSTYLE_PRIMARY_GREEN = 1 ---@type integer
--- **Patch:** 1.32.0.14411.
bj_CAMPPINGSTYLE_PRIMARY_RED = 2 ---@type integer
--- **Patch:** 1.32.0.13369.
bj_CAMPPINGSTYLE_BONUS = 3 ---@type integer
--- **Patch:** 1.32.0.13369.
bj_CAMPPINGSTYLE_TURNIN = 4 ---@type integer
--- **Patch:** 1.32.0.13369.
bj_CAMPPINGSTYLE_BOSS = 5 ---@type integer
--- 'Control Point Ally'.
---
--- **Patch:** 1.32.0.13369.
bj_CAMPPINGSTYLE_CONTROL_ALLY = 6 ---@type integer
--- 'Control Point Neutral'.
---
--- **Patch:** 1.32.0.13369.
bj_CAMPPINGSTYLE_CONTROL_NEUTRAL = 7 ---@type integer
--- 'Control Point Enemy'.
---
--- **Patch:** 1.32.0.13369.
bj_CAMPPINGSTYLE_CONTROL_ENEMY = 8 ---@type integer
---@alias campIconStyle
---| 0 # bj_CAMPPINGSTYLE_PRIMARY
---| 1 # bj_CAMPPINGSTYLE_PRIMARY_GREEN
---| 2 # bj_CAMPPINGSTYLE_PRIMARY_RED
---| 3 # bj_CAMPPINGSTYLE_BONUS
---| 4 # bj_CAMPPINGSTYLE_TURNIN
---| 5 # bj_CAMPPINGSTYLE_BOSS
---| 6 # bj_CAMPPINGSTYLE_CONTROL_ALLY
---| 7 # bj_CAMPPINGSTYLE_CONTROL_NEUTRAL
---| 8 # bj_CAMPPINGSTYLE_CONTROL_ENEMY

--  Corpse creation settings

--- **Patch:** 1.07.
bj_CORPSE_MAX_DEATH_TIME = 8.00 ---@type number

--  Corpse creation styles

--- 'Fleshy'.
---
--- **Patch:** 1.07.
bj_CORPSETYPE_FLESH = 0 ---@type integer
--- 'Skeletal'.
---
--- **Patch:** 1.07.
bj_CORPSETYPE_BONE = 1 ---@type integer
---@alias corpseCreation
---| 0 # bj_CORPSETYPE_FLESH
---| 1 # bj_CORPSETYPE_BONE

--  Elevator pathing-blocker destructable code

--- **Patch:** 1.07.
bj_ELEVATOR_BLOCKER_CODE = FourCC('DTep') ---@type integer
--- **Patch:** 1.07.
bj_ELEVATOR_CODE01 = FourCC('DTrf') ---@type integer
--- **Patch:** 1.07.
bj_ELEVATOR_CODE02 = FourCC('DTrx') ---@type integer

--  Elevator wall codes

--- **Patch:** 1.07.
bj_ELEVATOR_WALL_TYPE_ALL = 0 ---@type integer
--- **Patch:** 1.07.
bj_ELEVATOR_WALL_TYPE_EAST = 1 ---@type integer
--- **Patch:** 1.07.
bj_ELEVATOR_WALL_TYPE_NORTH = 2 ---@type integer
--- **Patch:** 1.07.
bj_ELEVATOR_WALL_TYPE_SOUTH = 3 ---@type integer
--- **Patch:** 1.07.
bj_ELEVATOR_WALL_TYPE_WEST = 4 ---@type integer
---@alias elevatorWall
---| 0 # bj_ELEVATOR_WALL_TYPE_ALL
---| 1 # bj_ELEVATOR_WALL_TYPE_EAST
---| 2 # bj_ELEVATOR_WALL_TYPE_NORTH
---| 3 # bj_ELEVATOR_WALL_TYPE_SOUTH
---| 4 # bj_ELEVATOR_WALL_TYPE_WEST

-- -----------------------------------------------------------------------
--  Variables
--

--  Force predefs

bj_FORCE_ALL_PLAYERS = nil ---@type force
bj_FORCE_PLAYER = {} ---@type { [integer]: force }

--- **Patch:** 1.07.
bj_MELEE_MAX_TWINKED_HEROES = 0 ---@type integer

--  Map area rects

bj_mapInitialPlayableArea = nil ---@type rect
bj_mapInitialCameraBounds = nil ---@type rect

--  Utility function vars

bj_forLoopAIndex = 0 ---@type integer
bj_forLoopBIndex = 0 ---@type integer
bj_forLoopAIndexEnd = 0 ---@type integer
bj_forLoopBIndexEnd = 0 ---@type integer

bj_slotControlReady = false ---@type boolean
bj_slotControlUsed = {} ---@type { [integer]: boolean }
bj_slotControl = {} ---@type { [integer]: mapControl }

--  Game started detection vars

bj_gameStartedTimer = nil ---@type timer
bj_gameStarted = false ---@type boolean
bj_volumeGroupsTimer = CreateTimer() ---@type timer

--  Singleplayer check

bj_isSinglePlayer = false ---@type boolean

--  Day/Night Cycle vars

bj_dncSoundsDay = nil ---@type trigger
bj_dncSoundsNight = nil ---@type trigger
bj_dayAmbientSound = nil ---@type sound
bj_nightAmbientSound = nil ---@type sound
bj_dncSoundsDawn = nil ---@type trigger
bj_dncSoundsDusk = nil ---@type trigger
bj_dawnSound = nil ---@type sound
bj_duskSound = nil ---@type sound
bj_useDawnDuskSounds = true ---@type boolean
bj_dncIsDaytime = false ---@type boolean

--  Triggered sounds
-- sound              bj_pingMinimapSound         = null

bj_rescueSound = nil ---@type sound
bj_questDiscoveredSound = nil ---@type sound
bj_questUpdatedSound = nil ---@type sound
bj_questCompletedSound = nil ---@type sound
bj_questFailedSound = nil ---@type sound
bj_questHintSound = nil ---@type sound
bj_questSecretSound = nil ---@type sound
bj_questItemAcquiredSound = nil ---@type sound
--- **Patch:** 1.07.
bj_questWarningSound = nil ---@type sound
bj_victoryDialogSound = nil ---@type sound
bj_defeatDialogSound = nil ---@type sound

--  Marketplace vars

--- **Patch:** 1.07.
bj_stockItemPurchased = nil ---@type trigger
--- **Patch:** 1.07.
bj_stockUpdateTimer = nil ---@type timer
--- **Patch:** 1.07.
bj_stockAllowedPermanent = {} ---@type { [integer]: boolean }
--- **Patch:** 1.07.
bj_stockAllowedCharged = {} ---@type { [integer]: boolean }
--- **Patch:** 1.07.
bj_stockAllowedArtifact = {} ---@type { [integer]: boolean }
--- **Patch:** 1.07.
bj_stockPickedItemLevel = 0 ---@type integer
--- **Patch:** 1.07.
-- bj_stockPickedItemType	---@type itemType

--  Melee vars

bj_meleeVisibilityTrained = nil ---@type trigger
bj_meleeVisibilityIsDay = true ---@type boolean
bj_meleeGrantHeroItems = false ---@type boolean
bj_meleeNearestMineToLoc = nil ---@type location
bj_meleeNearestMine = nil ---@type unit
bj_meleeNearestMineDist = 0.00 ---@type number
bj_meleeGameOver = false ---@type boolean
bj_meleeDefeated = {} ---@type { [integer]: boolean }
bj_meleeVictoried = {} ---@type { [integer]: boolean }
bj_ghoul = {} ---@type { [integer]: unit }
--- **Patch:** 1.07.
bj_crippledTimer = {} ---@type { [integer]: timer }
--- **Patch:** 1.07.
bj_crippledTimerWindows = {} ---@type { [integer]: timerdialog }
--- **Patch:** 1.07.
bj_playerIsCrippled = {} ---@type { [integer]: boolean }
--- **Patch:** 1.07.
bj_playerIsExposed = {} ---@type { [integer]: boolean }
--- **Patch:** 1.07.
bj_finishSoonAllExposed = false ---@type boolean
--- **Patch:** 1.07.
bj_finishSoonTimerDialog = nil ---@type timerdialog
--- **Patch:** 1.07.
bj_meleeTwinkedHeroes = {} ---@type { [integer]: integer }

--  Rescue behavior vars

bj_rescueUnitBehavior = nil ---@type trigger
bj_rescueChangeColorUnit = true ---@type boolean
bj_rescueChangeColorBldg = true ---@type boolean

--  Transmission vars

bj_cineSceneEndingTimer = nil ---@type timer
bj_cineSceneLastSound = nil ---@type sound
bj_cineSceneBeingSkipped = nil ---@type trigger

--  Cinematic mode vars

bj_cineModePriorSpeed = MAP_SPEED_NORMAL ---@type gameSpeed
bj_cineModePriorFogSetting = false ---@type boolean
bj_cineModePriorMaskSetting = false ---@type boolean
bj_cineModeAlreadyIn = false ---@type boolean
--- **Patch:** 1.07.
bj_cineModePriorDawnDusk = false ---@type boolean
--- **Patch:** 1.07.
bj_cineModeSavedSeed = 0 ---@type integer

--  Cinematic fade vars

bj_cineFadeFinishTimer = nil ---@type timer
bj_cineFadeContinueTimer = nil ---@type timer
bj_cineFadeContinueRed = 0 ---@type number
bj_cineFadeContinueGreen = 0 ---@type number
bj_cineFadeContinueBlue = 0 ---@type number
bj_cineFadeContinueTrans = 0 ---@type number
bj_cineFadeContinueDuration = 0 ---@type number
bj_cineFadeContinueTex = "" ---@type string

--  QueuedTriggerExecute vars

bj_queuedExecTotal = 0 ---@type integer
bj_queuedExecTriggers = {} ---@type { [integer]: trigger }
bj_queuedExecUseConds = {} ---@type { [integer]: boolean }
bj_queuedExecTimeoutTimer = CreateTimer() ---@type timer
bj_queuedExecTimeout = nil ---@type trigger

--  Helper vars (for Filter and Enum funcs)

--- **Patch:** 1.07.
bj_destInRegionDiesCount = 0 ---@type integer
--- **Patch:** 1.07.
bj_destInRegionDiesTrig = nil ---@type trigger
bj_groupCountUnits = 0 ---@type integer
bj_forceCountPlayers = 0 ---@type integer
bj_groupEnumTypeId = 0 ---@type integer
bj_groupEnumOwningPlayer = nil ---@type player
bj_groupAddGroupDest = nil ---@type group
bj_groupRemoveGroupDest = nil ---@type group
bj_groupRandomConsidered = 0 ---@type integer
bj_groupRandomCurrentPick = nil ---@type unit
--- **Patch:** 1.07.
bj_groupLastCreatedDest = nil ---@type group
--- **Patch:** 1.07.
bj_randomSubGroupGroup = nil ---@type group
--- **Patch:** 1.07.
bj_randomSubGroupWant = 0 ---@type integer
--- **Patch:** 1.07.
bj_randomSubGroupTotal = 0 ---@type integer
--- **Patch:** 1.07.
bj_randomSubGroupChance = 0 ---@type number
bj_destRandomConsidered = 0 ---@type integer
bj_destRandomCurrentPick = nil ---@type destructable
--- **Patch:** 1.07.
bj_elevatorWallBlocker = nil ---@type destructable
--- **Patch:** 1.07.
bj_elevatorNeighbor = nil ---@type destructable
--- **Patch:** 1.07.
bj_itemRandomConsidered = 0 ---@type integer
--- **Patch:** 1.07.
bj_itemRandomCurrentPick = nil ---@type item
bj_forceRandomConsidered = 0 ---@type integer
bj_forceRandomCurrentPick = nil ---@type player
bj_makeUnitRescuableUnit = nil ---@type unit
bj_makeUnitRescuableFlag = true ---@type boolean
bj_pauseAllUnitsFlag = true ---@type boolean
bj_enumDestructableCenter = nil ---@type location
bj_enumDestructableRadius = 0 ---@type number
bj_setPlayerTargetColor = nil ---@type playerColor
bj_isUnitGroupDeadResult = true ---@type boolean
bj_isUnitGroupEmptyResult = true ---@type boolean
bj_isUnitGroupInRectResult = true ---@type boolean
bj_isUnitGroupInRectRect = nil ---@type rect
bj_changeLevelShowScores = false ---@type boolean
bj_changeLevelMapName = nil ---@type string
--- **Patch:** 1.07.
bj_suspendDecayFleshGroup = CreateGroup() ---@type group
--- **Patch:** 1.07.
bj_suspendDecayBoneGroup = CreateGroup() ---@type group
--- **Patch:** 1.07.
bj_delayedSuspendDecayTimer = CreateTimer() ---@type timer
--- **Patch:** 1.07.
bj_delayedSuspendDecayTrig = nil ---@type trigger
--- **Patch:** 1.07.
bj_livingPlayerUnitsTypeId = 0 ---@type integer
--- **Patch:** 1.07.
bj_lastDyingWidget = nil ---@type widget
--- **Patch:** 3.0.0.24268.
bj_HeroGlowAllUnitsFlag = true ---@type boolean
--- **Patch:** 3.0.0.24268.
bj_enableAurasAllUnits = true ---@type boolean
--- **Patch:** 3.0.0.24268.
bj_affectsUIAurasAllUnits = true ---@type boolean

--  Random distribution vars

bj_randDistCount = 0 ---@type integer
bj_randDistID = {} ---@type { [integer]: integer }
bj_randDistChance = {} ---@type { [integer]: integer }

--  Last X'd vars

bj_lastCreatedUnit = nil ---@type unit
bj_lastCreatedItem = nil ---@type item
bj_lastRemovedItem = nil ---@type item
bj_lastHauntedGoldMine = nil ---@type unit
bj_lastCreatedDestructable = nil ---@type destructable
bj_lastCreatedGroup = CreateGroup() ---@type group
bj_lastCreatedFogModifier = nil ---@type fogmodifier
bj_lastCreatedEffect = nil ---@type effect
bj_lastCreatedWeatherEffect = nil ---@type weathereffect
--- **Patch:** 1.07.
bj_lastCreatedTerrainDeformation = nil ---@type terraindeformation
bj_lastCreatedQuest = nil ---@type quest
bj_lastCreatedQuestItem = nil ---@type questitem
bj_lastCreatedDefeatCondition = nil ---@type defeatcondition
bj_lastStartedTimer = CreateTimer() ---@type timer
bj_lastCreatedTimerDialog = nil ---@type timerdialog
bj_lastCreatedLeaderboard = nil ---@type leaderboard
--- **Patch:** 1.13.
bj_lastCreatedMultiboard = nil ---@type multiboard
bj_lastPlayedSound = nil ---@type sound
bj_lastPlayedMusic = "" ---@type string
bj_lastTransmissionDuration = 0 ---@type number
bj_lastCreatedGameCache = nil ---@type gamecache
--- **Patch:** 1.24a.
bj_lastCreatedHashtable = nil ---@type hashtable
bj_lastLoadedUnit = nil ---@type unit
bj_lastCreatedButton = nil ---@type button
bj_lastReplacedUnit = nil ---@type unit
--- **Patch:** 1.07.
bj_lastCreatedTextTag = nil ---@type texttag
--- **Patch:** 1.17a.
bj_lastCreatedLightning = nil ---@type lightning
--- **Patch:** 1.18a.
bj_lastCreatedImage = nil ---@type image
--- **Patch:** 1.18a.
bj_lastCreatedUbersplat = nil ---@type ubersplat
--- **Patch:** 1.32.0.13369.
bj_lastCreatedMinimapIcon = nil ---@type minimapicon
--- **Patch:** 1.32.0.13369.
bj_lastCreatedCommandButtonEffect = nil ---@type commandbuttoneffect
--- **Patch:** 3.0.0.24268.
bj_lastEquippedItem = nil ---@type item
--- **Patch:** 3.0.0.24268.
bj_lastUnequippedItem = nil ---@type item

--  Filter function vars

filterIssueHauntOrderAtLocBJ = nil ---@type boolexpr
filterEnumDestructablesInCircleBJ = nil ---@type boolexpr
filterGetUnitsInRectOfPlayer = nil ---@type boolexpr
filterGetUnitsOfTypeIdAll = nil ---@type boolexpr
filterGetUnitsOfPlayerAndTypeId = nil ---@type boolexpr
filterMeleeTrainedUnitIsHeroBJ = nil ---@type boolexpr
--- **Patch:** 1.07.
filterLivingPlayerUnitsOfTypeId = nil ---@type boolexpr

--  Memory cleanup vars

--- **Patch:** 1.07.
bj_wantDestroyGroup = false ---@type boolean
--- **Patch:** 3.0.0.24288.
bj_destroyOrRemoveEffectAsyncEffect = nil ---@type effect
--- **Patch:** 3.0.0.24288.
bj_destroyOrRemoveEffectAsyncTime = 0 ---@type number

--  Instanced Operation Results

--- **Patch:** 1.31.0.11889.
bj_lastInstObjFuncSuccessful = true ---@type boolean

-- ***************************************************************************
-- *
-- *  Debugging Functions
-- *
-- ***************************************************************************

-- ===========================================================================

---@param msg string text (supports color codes).
function BJDebugMsg(msg)
    local i = 0
    while true do
        DisplayTimedTextToPlayer(Player(i), 0, 0, 60, msg)
        i = i + 1
        if i == bj_MAX_PLAYERS then break end
    end
end

-- ***************************************************************************
-- *
-- *  Memory Cleanup Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Set Destroy Next' - Destroy the next group that is referenced in specific action/functions.
---
--- Check the various actions/functions to see which one is affected. This behavior only applies to
--- the next reference, then it's cleared automatically.
---
--- **Patch:** 3.0.0.24268.
function SetWantDestroyGroupBJ()
    bj_wantDestroyGroup = true
end

-- ===========================================================================

--- 'Clear Destroy Next' - Clears the behaviour set by Set Destroy Next action.
---
--- Remember that if a group is destroyed using the Set Destroy Next action the state is
--- automatically cleared. Use this after you have used an action affected to make sure Set Destroy
--- Next doesn't affect any unwanted group by mistake.
---
--- **Patch:** 3.0.0.24268.
function ClearWantDestroyGroupBJ()
    bj_wantDestroyGroup = false
end

-- ===========================================================================

--- 'Set Destroy Next Is Set.' - Set Destroy Next is set.
---
--- **Patch:** 3.0.0.24268.
---@return boolean
function GetWantDestroyGroupBJ()
    return bj_wantDestroyGroup
end

-- ***************************************************************************
-- *
-- *  Math Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Min' - Min(`Value 1`, `Value 2`).
---@param a number Value 1.
---@param b number Value 2.
---@return number
function RMinBJ(a, b)
    if (a < b) then
        return a
    else
        return b
    end
end

-- ===========================================================================

--- 'Max' - Max(`Value 1`, `Value 2`).
---@param a number Value 1.
---@param b number Value 2.
---@return number
function RMaxBJ(a, b)
    if (a < b) then
        return b
    else
        return a
    end
end

-- ===========================================================================

--- 'Abs' - Abs(`Value`).
---
--- Calculates the absolute value of a number.
---@param a number Value.
---@return number
function RAbsBJ(a)
    if (a >= 0) then
        return a
    else
        return -a
    end
end

-- ===========================================================================

--- 'Sign' - Sign(`Value`).
---
--- Calculates the sign of a number. The sign of a negative
--- number is -1. The sign of a nonnegative number is 1.
---@param a number Value.
---@return number
function RSignBJ(a)
    if (a >= 0.0) then
        return 1.0
    else
        return -1.0
    end
end

-- ===========================================================================

--- 'Min' - Min(`Value 1`, `Value 2`).
---@param a integer Value 1.
---@param b integer Value 2.
---@return integer
function IMinBJ(a, b)
    if (a < b) then
        return a
    else
        return b
    end
end

-- ===========================================================================

--- 'Max' - Max(`Value 1`, `Value 2`).
---@param a integer Value 1.
---@param b integer Value 2.
---@return integer
function IMaxBJ(a, b)
    if (a < b) then
        return b
    else
        return a
    end
end

-- ===========================================================================

--- 'Abs' - Abs(`Value`).
---
--- Calculates the absolute value of a number.
---@param a integer Value.
---@return integer
function IAbsBJ(a)
    if (a >= 0) then
        return a
    else
        return -a
    end
end

-- ===========================================================================

--- 'Sign' - Sign(`Value`).
---
--- Calculates the sign of a number. The sign of a negative
--- number is -1. The sign of a nonnegative number is 1.
---@param a integer Value.
---@return integer
function ISignBJ(a)
    if (a >= 0) then
        return 1
    else
        return -1
    end
end

-- ===========================================================================

--- 'Sine' - Sin(`Angle`).
---
--- The angle specified is expected to be in degrees.
---
---@see Sin
---@param degrees number = `GetUnitFacing`. Angle.
---@return number
function SinBJ(degrees)
    return Sin(degrees * bj_DEGTORAD)
end

-- ===========================================================================

--- 'Cosine' - Cos(`Angle`).
---
--- The angle specified is expected to be in degrees.
---
---@see Cos
---@param degrees number = `GetUnitFacing`. Angle.
---@return number
function CosBJ(degrees)
    return Cos(degrees * bj_DEGTORAD)
end

-- ===========================================================================

--- 'Tangent' - Tan(`Angle`).
---
--- The angle specified is expected to be in degrees.
---
---@see Tan
---@param degrees number = `GetUnitFacing`. Angle.
---@return number
function TanBJ(degrees)
    return Tan(degrees * bj_DEGTORAD)
end

-- ===========================================================================

--- 'Arcsine' - Asin(`Value`).
---
--- The angle returned is in degrees.
---
---@see Asin
---@param degrees number lim: `[-1,1]`. A value between -1 and 1.
---@return number
function AsinBJ(degrees)
    return Asin(degrees) * bj_RADTODEG
end

-- ===========================================================================

--- 'Arccosine' - Acos(`Value`).
---
--- The angle returned is in degrees.
---
---@see Acos
---@param degrees number lim: `[-1,1]`. A value between -1 and 1.
---@return number
function AcosBJ(degrees)
    return Acos(degrees) * bj_RADTODEG
end

-- ===========================================================================

--- 'Arctangent (From Angle)' - Atan(`Value`).
---
--- The angle returned is in degrees.
---
---@see Atan
---@param degrees number A value between -1 and 1.
---@return number
function AtanBJ(degrees)
    return Atan(degrees) * bj_RADTODEG
end

-- ===========================================================================

--- 'Arctangent (From Deltas)' - Atan2(`Y`, `X`).
---
--- The angle returned is in degrees.
---
---@see Atan2
---@param y number
---@param x number
---@return number
function Atan2BJ(y, x)
    return Atan2(y, x) * bj_RADTODEG
end

-- ===========================================================================

--- 'Angle Between Points' - Angle from `Point` to `Point`.
---
--- Returns the angle of a line from one point to another.
---@param locA location = `GetUnitLoc`. Point.
---@param locB location = `GetUnitLoc`. Point.
---@return number
function AngleBetweenPoints(locA, locB)
    return bj_RADTODEG * Atan2(GetLocationY(locB) - GetLocationY(locA), GetLocationX(locB) - GetLocationX(locA))
end

-- ===========================================================================

--- 'Distance Between Points' - Distance between `Point` and `Point`.
---
--- Returns the Euclidean distance between two points, ignoring height.
---@param locA location = `GetUnitLoc`. Point.
---@param locB location = `GetUnitLoc`. Point.
---@return number
function DistanceBetweenPoints(locA, locB)
    local dx = GetLocationX(locB) - GetLocationX(locA)
    local dy = GetLocationY(locB) - GetLocationY(locA)
    return SquareRoot(dx * dx + dy * dy)
end

-- ===========================================================================

--- 'Point With Polar Offset' - `Point` offset by `Distance` towards `Angle` degrees.
---@param source location = `GetRectCenter`. Point.
---@param dist number = `256`. Distance.
---@param angle number = `0`.
---@return location
function PolarProjectionBJ(source, dist, angle)
    local x = GetLocationX(source) + dist * Cos(angle * bj_DEGTORAD)
    local y = GetLocationY(source) + dist * Sin(angle * bj_DEGTORAD)
    return Location(x, y)
end

-- ===========================================================================

--- 'Random Angle' - Random angle.
---
--- This is a random real number in the range of 0 to 360, for use as an angle or a unit facing.
---@return number
function GetRandomDirectionDeg()
    return GetRandomReal(0, 360)
end

-- ===========================================================================

--- 'Random Percentage' - Random percentage.
---
--- This is a random real number in the range of 0 to 100, for use as a percentage.
---
--- **Note:** **Desyncs!** The random number generator is a global, shared
--- resource. Do not change its state in local blocks asynchronously.
---
--- **Note:** The bounds for generated values can be calculated with these formulas:
---
--- ```lua
--- function bounds(low, high)
---     local min = low
---     local delta = (low > high) and (low - high) or (high - low)
---     local mid = low + delta / 2
---     local max = low + delta
---
---     return min, mid, max
--- end
--- ```
---
---@see GetRandomReal
---@return number
function GetRandomPercentageBJ()
    return GetRandomReal(0, 100)
end

-- ===========================================================================

--- 'Random Point In Region' - Random point in `Region`.
---@param whichRect rect = `GetPlayableMapRect()`. Region.
---@return location
function GetRandomLocInRect(whichRect)
    return Location(GetRandomReal(GetRectMinX(whichRect), GetRectMaxX(whichRect)),
        GetRandomReal(GetRectMinY(whichRect), GetRectMaxY(whichRect)))
end

-- ===========================================================================

--- 'Modulo' - `Dividend` mod `Divisor`.
---
--- Calculates the remainder of a division. Example: 12 mod 5 = 2.
---
--- Calculate the modulus/remainder of (dividend) divided by
--- (divisor). Examples:  18 mod 5 = 3.  15 mod 5 = 0.  -8 mod 5 = 2.
---
--- Calculate the modulus/remainder of (dividend) divided by (divisor) such that
--- `(dividend / divisor) * divisor + ModuloInteger(dividend, divisor) == dividend` with `/`
--- rounding towards negative infinity. Examples:  18 mod 5 = 3.  15 mod 5 = 0.  -8 mod 5 = 2.
---
--- **Bug:** The commented law doesn't hold. For example
--- `ModuloInteger(-7, -3) == -4` while `-7 % -3 == -1`.
---
--- **Note:** Use the `%`-operator as it's probably faster but also correct.
---@param dividend integer
---@param divisor integer
---@return integer
function ModuloInteger(dividend, divisor)
    local modulus = dividend - (dividend / divisor) * divisor

    --  If the dividend was negative, the above modulus calculation will
    --  be negative, but within (-divisor..0).  We can add (divisor) to
    --  shift this result into the desired range of (0..divisor).
    if (modulus < 0) then
        modulus = modulus + divisor
    end

    return modulus
end

-- ===========================================================================

--- 'Modulo' - `Dividend` mod `Divisor`.
---
--- Calculates the remainder of a division. Example: 9.0 mod 2.5 = 1.5.
---
--- Calculate the modulus/remainder of (dividend) divided by (divisor).
--- Examples:  13.000 mod 2.500 = 0.500.  -6.000 mod 2.500 = 1.500.
---@param dividend number
---@param divisor number
---@return number
function ModuloReal(dividend, divisor)
    local modulus = dividend - I2R(R2I(dividend / divisor)) * divisor

    --  If the dividend was negative, the above modulus calculation will
    --  be negative, but within (-divisor..0).  We can add (divisor) to
    --  shift this result into the desired range of (0..divisor).
    if (modulus < 0) then
        modulus = modulus + divisor
    end

    return modulus
end

-- ===========================================================================

--- 'Point With Offset' - `Point` offset by (`X`, `Y`).
---
--- The offset values are (X, Y).
---@param loc location = `GetRectCenter`. Point.
---@param dx number = `0`. X.
---@param dy number = `0`. Y.
---@return location
function OffsetLocation(loc, dx, dy)
    return Location(GetLocationX(loc) + dx, GetLocationY(loc) + dy)
end

-- ===========================================================================

--- 'Region With Offset' - `Region` offset by (`X`, `Y`).
---
--- The offset values are (X, Y).
---@param r rect = `GetPlayableMapRect()`. Region.
---@param dx number = `0`. X.
---@param dy number = `0`. Y.
---@return rect
function OffsetRectBJ(r, dx, dy)
    return Rect(GetRectMinX(r) + dx, GetRectMinY(r) + dy, GetRectMaxX(r) + dx, GetRectMaxY(r) + dy)
end

-- ===========================================================================

--- 'Convert Point With Size To Region' - Region centered at `Point` with size (`Width`, `Height`).
---
--- The size values are (Width, Height).
---@param center location = `GetUnitLoc`. Point.
---@param width number
---@param height number
---@return rect
function RectFromCenterSizeBJ(center, width, height)
    local x = GetLocationX(center)
    local y = GetLocationY(center)
    return Rect(x - width * 0.5, y - height * 0.5, x + width * 0.5, y + height * 0.5)
end

-- ===========================================================================

---@see GetRectMinX
---@see GetRectMaxX
---@param r rect = `GetPlayableMapRect()`. Region.
---@param x number = `GetLocationX(GetRectCenter)`.
---@param y number = `GetLocationY(GetRectCenter)`.
---@return boolean
function RectContainsCoords(r, x, y)
    return (GetRectMinX(r) <= x) and (x <= GetRectMaxX(r)) and (GetRectMinY(r) <= y) and (y <= GetRectMaxY(r))
end

-- ===========================================================================

--- 'Region Contains Point' - `Region` contains `Point`.
---@param r rect = `GetPlayableMapRect()`. Region.
---@param loc location = `GetRectCenter`. Point.
---@return boolean
function RectContainsLoc(r, loc)
    return RectContainsCoords(r, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

--- 'Unit In Region' - `Region` contains `Unit`.
---@param r rect = `GetPlayableMapRect()`. Region.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function RectContainsUnit(r, whichUnit)
    return RectContainsCoords(r, GetUnitX(whichUnit), GetUnitY(whichUnit))
end

-- ===========================================================================

--- 'Item In Region' - `Item` is in `Region`.
---
--- An owned item is not considered to be in any regions.
---
--- **Patch:** 1.07.
---@param whichItem item? = `GetLastCreatedItem()`. Item.
---@param r rect = `GetRectCenter`. Region.
---@return boolean
function RectContainsItem(whichItem, r)
    if (whichItem == nil) then
        return false
    end

    if (IsItemOwned(whichItem)) then
        return false
    end

    return RectContainsCoords(r, GetItemX(whichItem), GetItemY(whichItem))
end

-- ***************************************************************************
-- *
-- *  Utility Constructs
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Run (Checking Conditions)' - Run `Trigger` (checking conditions).
---
--- Runs the trigger's actions if its conditions are true.
---
--- Runs the trigger's actions if the trigger's conditions evaluate to true.
---@param trig trigger Trigger.
function ConditionalTriggerExecute(trig)
    if TriggerEvaluate(trig) then
        TriggerExecute(trig)
    end
end

-- ===========================================================================

--- Runs the trigger's actions if the trigger's conditions evaluate to true.
---
---@see TriggerExecute
---@param trig trigger Trigger.
---@param checkConditions boolean
---@return boolean
function TriggerExecuteBJ(trig, checkConditions)
    if checkConditions then
        if not (TriggerEvaluate(trig)) then
            return false
        end
    end
    TriggerExecute(trig)
    return true
end

-- ===========================================================================

--- Arranges for a trigger to fire almost immediately, except that the calling
--- trigger is not interrupted as is the case with a TriggerExecute call.
--- Since the trigger executes normally, its conditions are still evaluated.
---
--- Adds trigger to execution queue by setting it up with a zero-delay timer,
--- so it is executed almost immediately. Unlike calling another trigger with
--- `TriggerExecute`, this does not interrupt the currently running trigger.
---@param trig trigger Target trigger to execute.
---@param checkConditions boolean If `true`, check if trigger conditions are met and only then queue the trigger. If `false`, ignores conditions and always queues the trigger. Returns: - `true`, if trigger will be executed - `false`, if conditions were not met.
---@return boolean
function PostTriggerExecuteBJ(trig, checkConditions)
    if checkConditions then
        if not (TriggerEvaluate(trig)) then
            return false
        end
    end
    TriggerRegisterTimerEvent(trig, 0, false)
    return true
end

-- ===========================================================================

--- Debug - Display the contents of the trigger queue (as either null or "x" for each entry).
function QueuedTriggerCheck()
    local s = "TrigQueue Check "
    local i

    i = 0
    while true do
        if i >= bj_queuedExecTotal then break end
        s = s .. "q[" .. I2S(i) .. "]="
        if (bj_queuedExecTriggers[i] == nil) then
            s = s .. "null "
        else
            s = s .. "x "
        end
        i = i + 1
    end
    s = s .. "(" .. I2S(bj_queuedExecTotal) .. " total)"
    DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, 600, s)
end

-- ===========================================================================

--- Searches the queue for a given trigger, returning the index of the
--- trigger within the queue if it is found, or -1 if it is not found.
---@param trig trigger = `GetTriggeringTrigger()`. Trigger.
---@return integer
function QueuedTriggerGetIndex(trig)
    --  Determine which, if any, of the queued triggers is being removed.
    local index = 0
    while true do
        if index >= bj_queuedExecTotal then break end
        if (bj_queuedExecTriggers[index] == trig) then
            return index
        end
        index = index + 1
    end
    return -1
end

-- ===========================================================================

--- Removes a trigger from the trigger queue, shifting other triggers down
--- to fill the unused space.  If the currently running trigger is removed
--- in this manner, this function does NOT attempt to run the next trigger.
---@param trigIndex integer = `0`.
---@return boolean
function QueuedTriggerRemoveByIndex(trigIndex)
    local index

    --  If the to-be-removed index is out of range, fail.
    if (trigIndex >= bj_queuedExecTotal) then
        return false
    end

    --  Shift all queue entries down to fill in the gap.
    bj_queuedExecTotal = bj_queuedExecTotal - 1
    index = trigIndex
    while true do
        if index >= bj_queuedExecTotal then break end
        bj_queuedExecTriggers[index] = bj_queuedExecTriggers[index + 1]
        bj_queuedExecUseConds[index] = bj_queuedExecUseConds[index + 1]
        index = index + 1
    end
    return true
end

-- ===========================================================================

--- Attempt to execute the first trigger in the queue.  If it fails, remove it and execute the next
--- one.  Continue this cycle until a trigger runs, or until the queue is empty.
---@return boolean
function QueuedTriggerAttemptExec()
    while true do
        if bj_queuedExecTotal == 0 then break end

        if TriggerExecuteBJ(bj_queuedExecTriggers[0], bj_queuedExecUseConds[0]) then
            --  Timeout the queue if it sits at the front of the queue for too long.
            TimerStart(bj_queuedExecTimeoutTimer, bj_QUEUED_TRIGGER_TIMEOUT, false, nil)
            return true
        end

        QueuedTriggerRemoveByIndex(0)
    end
    return false
end

-- ===========================================================================

--- 'Add To Trigger Queue' - Add `Trigger` to the trigger queue (`Checking/Ignoring` conditions).
---
--- Triggers added to the trigger queue are executed one at a time, in turn. Triggers added in this
--- manner should remove themselves using 'Trigger - Remove From Queue'.
---
--- Queues a trigger to be executed, assuring that such triggers are not executed at the same time.
---@param trig trigger Trigger.
---@param checkConditions boolean = `true`. Checking/Ignoring.
---@return boolean
function QueuedTriggerAddBJ(trig, checkConditions)
    --  Make sure our queue isn't full.  If it is, return failure.
    if (bj_queuedExecTotal >= bj_MAX_QUEUED_TRIGGERS) then
        return false
    end

    --  Add the trigger to an array of to-be-executed triggers.
    bj_queuedExecTriggers[bj_queuedExecTotal] = trig
    bj_queuedExecUseConds[bj_queuedExecTotal] = checkConditions
    bj_queuedExecTotal = bj_queuedExecTotal + 1

    --  If this is the only trigger in the queue, run it.
    if (bj_queuedExecTotal == 1) then
        QueuedTriggerAttemptExec()
    end
    return true
end

-- ===========================================================================

--- 'Remove From Trigger Queue' - Remove `Trigger` from the trigger queue.
---
--- If a trigger is already running via the trigger queue, removing it will allow the next trigger
--- in the trigger queue to run, but will not stop the trigger itself from finishing its execution.
---
--- Denotes the end of a queued trigger. Be sure to call this only once per
--- queued trigger, or risk stepping on the toes of other queued triggers.
---@param trig trigger = `GetTriggeringTrigger()`. Trigger.
function QueuedTriggerRemoveBJ(trig)
    local index
    local trigIndex
    local trigExecuted

    --  Find the trigger's index.
    trigIndex = QueuedTriggerGetIndex(trig)
    if (trigIndex == -1) then
        return
    end

    --  Shuffle the other trigger entries down to fill in the gap.
    QueuedTriggerRemoveByIndex(trigIndex)

    --  If we just axed the currently running trigger, run the next one.
    if (trigIndex == 0) then
        PauseTimer(bj_queuedExecTimeoutTimer)
        QueuedTriggerAttemptExec()
    end
end

-- ===========================================================================

--- Denotes the end of a queued trigger. Be sure to call this only once per
--- queued trigger, lest you step on the toes of other queued triggers.
function QueuedTriggerDoneBJ()
    local index

    --  Make sure there's something on the queue to remove.
    if (bj_queuedExecTotal <= 0) then
        return
    end

    --  Remove the currently running trigger from the array.
    QueuedTriggerRemoveByIndex(0)

    --  If other triggers are waiting to run, run one of them.
    PauseTimer(bj_queuedExecTimeoutTimer)
    QueuedTriggerAttemptExec()
end

-- ===========================================================================

--- 'Clear Trigger Queue' - Clear the trigger queue.
---
--- This will remove all triggers from the trigger queue.
---
--- Empty the trigger queue.
function QueuedTriggerClearBJ()
    PauseTimer(bj_queuedExecTimeoutTimer)
    bj_queuedExecTotal = 0
end

-- ===========================================================================

--- 'Clear Trigger Queue Of Pending Triggers' - Clear all pending triggers from the trigger queue.
---
--- This will remove all pending triggers from the trigger queue. If a
--- trigger is currently running in the queue, it will not be removed.
---
--- Remove all but the currently executing trigger from the trigger queue.
function QueuedTriggerClearInactiveBJ()
    bj_queuedExecTotal = IMinBJ(bj_queuedExecTotal, 1)
end

-- ===========================================================================

--- 'Count Triggers In Trigger Queue' - Number of triggers in the trigger queue.
---
--- Use 'Trigger - Add To Trigger Queue' and 'Trigger - Remove
--- From Trigger Queue' to manipulate the trigger queue.
---@return integer
function QueuedTriggerCountBJ()
    return bj_queuedExecTotal
end

-- ===========================================================================

--- 'Trigger Queue Is Empty' - The trigger queue is empty.
---
--- Use 'Trigger - Add To Trigger Queue' and 'Trigger - Remove
--- From Trigger Queue' to manipulate the trigger queue.
---@return boolean
function IsTriggerQueueEmptyBJ()
    return bj_queuedExecTotal <= 0
end

-- ===========================================================================

--- 'Trigger Is Queued' - `Trigger` is queued.
---
--- Use 'Trigger - Add To Trigger Queue' and 'Trigger - Remove
--- From Trigger Queue' to manipulate the trigger queue.
---@param trig trigger = `GetTriggeringTrigger()`. Trigger.
---@return boolean
function IsTriggerQueuedBJ(trig)
    return QueuedTriggerGetIndex(trig) ~= -1
end

-- ===========================================================================

--- 'For Loop Integer A' - Integer A.
---@return integer
function GetForLoopIndexA()
    return bj_forLoopAIndex
end

-- ===========================================================================

---@param newIndex integer
function SetForLoopIndexA(newIndex)
    bj_forLoopAIndex = newIndex
end

-- ===========================================================================

--- 'For Loop Integer B' - Integer B.
---@return integer
function GetForLoopIndexB()
    return bj_forLoopBIndex
end

-- ===========================================================================

---@param newIndex integer
function SetForLoopIndexB(newIndex)
    bj_forLoopBIndex = newIndex
end

-- ===========================================================================

--- 'Wait (Game-Time)' - Wait `Time` game-time seconds.
---
--- The duration of this wait is specified in game-time seconds. This
--- is a polled wait, so it may last slightly longer than requested.
---
--- We can't do game-time waits, so this simulates one by
--- starting a timer and polling until the timer expires.
---
--- **Patch:** 1.07.
---@param duration number = `2`, lim: `[0,)`. Delay in seconds.
function PolledWait(duration)
    local t
    local timeRemaining

    if (duration > 0) then
        t = CreateTimer()
        TimerStart(t, duration, false, nil)
        while true do
            timeRemaining = TimerGetRemaining(t)
            if timeRemaining <= 0 then break end

            --  If we have a bit of time left, skip past 10% of the remaining
            --  duration instead of checking every interval, to minimize the
            --  polling on long waits.
            if (timeRemaining > bj_POLLED_WAIT_SKIP_THRESHOLD) then
                TriggerSleepAction(0.1 * timeRemaining)
            else
                TriggerSleepAction(bj_POLLED_WAIT_INTERVAL)
            end
        end
        DestroyTimer(t)
    end
end

-- ===========================================================================

---@param flag boolean
---@param valueA integer
---@param valueB integer
---@return integer
function IntegerTertiaryOp(flag, valueA, valueB)
    if flag then
        return valueA
    else
        return valueB
    end
end

-- ***************************************************************************
-- *
-- *  General Utility Functions
-- *  These functions exist purely to make the trigger dialogs cleaner and
-- *  more comprehensible.
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Do Nothing' - Do nothing.
function DoNothing()
end

-- ===========================================================================

--- 'Comment' - -------- `Comment Text` --------.
---
--- This function does nothing.  WorldEdit should should eventually ignore CommentString triggers
--- during script generation, but until such a time, this function will serve as a stub.
---@param commentString string Comment Text.
function CommentString(commentString)
end

-- ===========================================================================

--- 'Convert Externalized String' - Externalized string(`String`).
---
--- Use this to make sure the given string will be
--- externalized in the map string file (war3map.wts).
---
--- This function returns the input string, converting it from the localized text, if necessary.
---
--- **Patch:** 1.07.
---
---@see GetLocalizedString use native instead.
---@param theString string String.
---@return string
function StringIdentity(theString)
    return GetLocalizedString(theString)
end

-- ===========================================================================

--- 'And' - `Condition 1` and `Condition 2`.
---@param valueA boolean Condition 1.
---@param valueB boolean Condition 2.
---@return boolean
function GetBooleanAnd(valueA, valueB)
    return valueA and valueB
end

-- ===========================================================================

--- 'Or' - `Condition 1` or `Condition 2`.
---@param valueA boolean Condition 1.
---@param valueB boolean Condition 2.
---@return boolean
function GetBooleanOr(valueA, valueB)
    return valueA or valueB
end

-- ===========================================================================

--- Converts a percentage (real, 0..100) into a scaled integer (0..max),
--- clipping the result to 0..max in case the input is invalid.
---
---@see PercentTo255
---@param percentage number = `100`, lim: `[0,100]`. Volume.
---@param max integer
---@return integer
function PercentToInt(percentage, max)
    local realpercent = percentage * I2R(max) * 0.01
    local result = MathRound(realpercent)

    if (result < 0) then
        result = 0
    elseif (result > max) then
        result = max
    end

    return result
end

-- ===========================================================================

---@see PercentToInt
---@param percentage number = `100`, lim: `[0,100]`. Red.
---@return integer
function PercentTo255(percentage)
    return PercentToInt(percentage, 255)
end

-- ===========================================================================

--- 'Time Of Day' - In-game time of day.
---
--- This is in game time, not real time.
---
---@see GetFloatGameState
---@return number
function GetTimeOfDay()
    return GetFloatGameState(GAME_STATE_TIME_OF_DAY)
end

-- ===========================================================================

--- 'Set Time Of Day' - Set the time of day to `Time`.
---
--- A game day is 24 hours long. Six a.m. is 6.00, and six p.m. is 18.00.
---
---@see SetFloatGameState
---@param whatTime number = `12`, lim: `[0,24]`. Time.
function SetTimeOfDay(whatTime)
    SetFloatGameState(GAME_STATE_TIME_OF_DAY, whatTime)
end

-- ===========================================================================

--- 'Set Time Of Day Speed' - Set time of day speed to `Percent`% of the default speed.
---
--- Use 100% to revert the speed to normal.
---
--- **Bug:** A negative scaling factor is applied and the time ticks backwards until 00:00 is
--- reached. Then the time freezes at 00:00, the day does not progress backwards.
---
---@see SetTimeOfDayScale
---@param scalePercent number = `100`, lim: `[0,)`. Percent.
function SetTimeOfDayScalePercentBJ(scalePercent)
    SetTimeOfDayScale(scalePercent * 0.01)
end

-- ===========================================================================

--- 'Time Of Day Speed' - Current time of day speed.
---
--- This returns the time of day speed as a percentage of the default time of day speed.
---
---@see GetTimeOfDayScale
---@return number
function GetTimeOfDayScalePercentBJ()
    return GetTimeOfDayScale() * 100
end

-- ===========================================================================

---@see PlaySoundBJ
---@param soundName string The path to the file.
function PlaySound(soundName)
    local soundHandle = CreateSound(soundName, false, false, true, 12700, 12700, "")
    StartSound(soundHandle)
    KillSoundWhenDone(soundHandle)
end

-- ===========================================================================

---@see GetLocationX
---@param A location = `GetRectCenter`. Point.
---@param B location = `GetRectCenter`. Point.
---@return boolean
function CompareLocationsBJ(A, B)
    return GetLocationX(A) == GetLocationX(B) and GetLocationY(A) == GetLocationY(B)
end

-- ===========================================================================

---@see GetRectMinX
---@see GetRectMaxX
---@param A rect = `GetPlayableMapRect()`. Region.
---@param B rect = `GetPlayableMapRect()`. Region.
---@return boolean
function CompareRectsBJ(A, B)
    return GetRectMinX(A) == GetRectMinX(B) and GetRectMinY(A) == GetRectMinY(B) and GetRectMaxX(A) == GetRectMaxX(B) and GetRectMaxY(A) == GetRectMaxY(B)
end

-- ===========================================================================

--- Returns a square rect that exactly encompasses the specified circle.
---
--- Returns a new, centered rectangle with the dimensions to encompass the circle.
---
--- **Note:** It does not touch the passed `center`
--- location, you must remove it manually to avoid leaks.
---@param center location = `GetRectCenter`. Point.
---@param radius number = `256`.
---@return rect
function GetRectFromCircleBJ(center, radius)
    local centerX = GetLocationX(center)
    local centerY = GetLocationY(center)
    return Rect(centerX - radius, centerY - radius, centerX + radius, centerY + radius)
end

-- ***************************************************************************
-- *
-- *  Camera Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Current Camera' - Current camera.
---@return camerasetup
function GetCurrentCameraSetup()
    local theCam = CreateCameraSetup()
    local duration = 0
    CameraSetupSetField(theCam, CAMERA_FIELD_TARGET_DISTANCE, GetCameraField(CAMERA_FIELD_TARGET_DISTANCE), duration)
    CameraSetupSetField(theCam, CAMERA_FIELD_FARZ, GetCameraField(CAMERA_FIELD_FARZ), duration)
    CameraSetupSetField(theCam, CAMERA_FIELD_ZOFFSET, GetCameraField(CAMERA_FIELD_ZOFFSET), duration)
    CameraSetupSetField(theCam, CAMERA_FIELD_ANGLE_OF_ATTACK,
        bj_RADTODEG * GetCameraField(CAMERA_FIELD_ANGLE_OF_ATTACK), duration)
    CameraSetupSetField(theCam, CAMERA_FIELD_FIELD_OF_VIEW, bj_RADTODEG * GetCameraField(CAMERA_FIELD_FIELD_OF_VIEW),
        duration)
    CameraSetupSetField(theCam, CAMERA_FIELD_ROLL, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ROLL), duration)
    CameraSetupSetField(theCam, CAMERA_FIELD_ROTATION, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ROTATION), duration)
    CameraSetupSetField(theCam, CAMERA_FIELD_LOCAL_PITCH, bj_RADTODEG * GetCameraField(CAMERA_FIELD_LOCAL_PITCH),
        duration)
    CameraSetupSetField(theCam, CAMERA_FIELD_LOCAL_YAW, bj_RADTODEG * GetCameraField(CAMERA_FIELD_LOCAL_YAW), duration)
    CameraSetupSetField(theCam, CAMERA_FIELD_LOCAL_ROLL, bj_RADTODEG * GetCameraField(CAMERA_FIELD_LOCAL_ROLL),
        duration)
    CameraSetupSetDestPosition(theCam, GetCameraTargetPositionX(), GetCameraTargetPositionY(), duration)
    return theCam
end

-- ===========================================================================

--- 'Apply Camera Object (Timed)' - `Apply Method` `Camera Object` for `Player` over `Time` seconds.
---
---@see CameraSetupApplyForceDuration
---@param doPan boolean = `true`. If set to true, it will move the current camera's target coordinates to the camera setup's target coordinates. If false, the camera will not move coordinates, but will still apply the other fields.
---@param whichSetup camerasetup The camerasetup to apply.
---@param whichPlayer player = `Player(0)`. Player.
---@param duration number = `0`, lim: `[0,)`. The duration it will take to apply all the camera fields. It will ignore the times set by CameraSetupSetField.
function CameraSetupApplyForPlayer(doPan, whichSetup, whichPlayer, duration)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        CameraSetupApplyForceDuration(whichSetup, doPan, duration)
    end
end

-- ===========================================================================

--- 'Apply Camera Object (Timed with Ease in/out)' - `Apply Method` `Camera Object`
--- for `Player` over `Time` seconds with ease in time: `Ease In Time` seconds,
--- ease out time: `Ease Out Time` seconds, and smooth factor: `Smooth Factor`.
---
--- Camera will accelerate over the specified ease in time, and decelerate
--- over the specified ease out time, smooth factor is the ratio between the
--- Primary coefficient and quadratic coefficient in the velocity equation.
---
--- **Patch:** 1.32.0.13369.
---
---@see BlzCameraSetupApplyForceDurationSmooth
---@param doPan boolean = `true`. Apply Method.
---@param whichSetup camerasetup Camera Object.
---@param whichPlayer player = `Player(0)`. Player.
---@param forcedDuration number = `0`, lim: `[0,)`. Time.
---@param easeInDuration number = `0`, lim: `[0,)`. Ease In Time.
---@param easeOutDuration number = `0`, lim: `[0,)`. Ease Out Time.
---@param smoothFactor number = `0`, lim: `[-1,)`. Smooth Factor.
function CameraSetupApplyForPlayerSmooth(doPan, whichSetup, whichPlayer, forcedDuration, easeInDuration, easeOutDuration, smoothFactor)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        BlzCameraSetupApplyForceDurationSmooth(whichSetup, doPan, forcedDuration, easeInDuration, easeOutDuration,
            smoothFactor)
    end
end

-- ===========================================================================

--- 'Camera Field Of Camera Object' - `Camera Field` of `Camera Object`.
---
--- Swapped arguments of `CameraSetupGetField` for WE usage.
---
---@see CameraSetupGetField use native instead.
---@param whichField cameraField = `CAMERA_FIELD_TARGET_DISTANCE`. Camera Field.
---@param whichSetup camerasetup Camera Object.
---@return number
function CameraSetupGetFieldSwap(whichField, whichSetup)
    return CameraSetupGetField(whichSetup, whichField)
end

-- ===========================================================================

--- 'Set Camera Field (Timed)' - Set `Player`'s camera `Field` to `Value` over `Time` seconds.
---
---@see SetCameraField
---@param whichPlayer player = `Player(0)`. Player.
---@param whichField cameraField = `CAMERA_FIELD_TARGET_DISTANCE`. Field.
---@param value number = `CameraSetupGetFieldSwap`.
---@param duration number = `0`, lim: `[0,)`. Time.
function SetCameraFieldForPlayer(whichPlayer, whichField, value, duration)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraField(whichField, value, duration)
    end
end

-- ===========================================================================

--- 'Set Camera Field Controlled By Input' - Set `Player`'s camera
--- `Field` to update when any input is received to `On-Off`.
---
--- **Patch:** 3.0.0.24268.
---
---@see SetCameraFieldControlledByInput
---@param whichPlayer player = `Player(0)`. Player.
---@param whichField cameraField = `CAMERA_FIELD_TARGET_DISTANCE`. Field.
---@param controlled boolean = `false`. On-Off.
function SetCameraFieldControlledByInputForPlayer(whichPlayer, whichField, controlled)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraFieldControlledByInput(whichField, controlled)
    end
end

-- ===========================================================================

--- 'Lock Camera Target To Unit' - Lock camera target for `Player`
--- to `Unit`, offset by (`X`, `Y`) using `Rotation Source`.
---
--- The camera target is offset by (X, Y) from the center of the unit's feet.
---
---@see SetCameraTargetController
---@param whichPlayer player = `Player(0)`. Player.
---@param whichUnit unit? = `GetTriggerUnit()`. Unit.
---@param xoffset number = `0`. X.
---@param yoffset number = `0`. Y.
---@param inheritOrientation boolean = `false`. Rotation Source.
function SetCameraTargetControllerNoZForPlayer(whichPlayer, whichUnit, xoffset, yoffset, inheritOrientation)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraTargetController(whichUnit, xoffset, yoffset, inheritOrientation)
        if (whichUnit == nil) then
            BlzSetCameraAllowsHotkeyTargetLock(true)
        else
            BlzSetCameraAllowsHotkeyTargetLock(false)
        end
    end
end

-- ===========================================================================

---@see SetCameraPosition
---@param whichPlayer player = `Player(0)`. Player.
---@param x number = `GetLocationX(GetRectCenter)`.
---@param y number = `GetLocationY(GetRectCenter)`.
function SetCameraPositionForPlayer(whichPlayer, x, y)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraPosition(x, y)
    end
end

-- ===========================================================================

---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Point.
function SetCameraPositionLocForPlayer(whichPlayer, loc)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraPosition(GetLocationX(loc), GetLocationY(loc))
    end
end

-- ===========================================================================

--- 'Rotate Camera Around Point' - Rotate camera `Angle`
--- degrees around `Point` for `Player` over `Time` seconds.
---
--- **Patch:** 1.07.
---
---@see SetCameraRotateMode
---@param degrees number = `90`. Angle.
---@param loc location = `GetRectCenter`. Point.
---@param whichPlayer player = `Player(0)`. Player.
---@param duration number = `2`, lim: `[0,)`. Time.
function RotateCameraAroundLocBJ(degrees, loc, whichPlayer, duration)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraRotateMode(GetLocationX(loc), GetLocationY(loc), bj_DEGTORAD * degrees, duration)
    end
end

-- ===========================================================================

---@see PanCameraTo
---@param whichPlayer player
---@param x number = `GetLocationX(GetRectCenter)`.
---@param y number = `GetLocationY(GetRectCenter)`.
function PanCameraToForPlayer(whichPlayer, x, y)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        PanCameraTo(x, y)
    end
end

-- ===========================================================================

---@param whichPlayer player
---@param loc location = `GetRectCenter`. Point.
function PanCameraToLocForPlayer(whichPlayer, loc)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        PanCameraTo(GetLocationX(loc), GetLocationY(loc))
    end
end

-- ===========================================================================

---@see PanCameraToTimed
---@param whichPlayer player
---@param x number = `GetLocationX(GetRectCenter)`.
---@param y number = `GetLocationY(GetRectCenter)`.
---@param duration number = `0`, lim: `[0,)`.
function PanCameraToTimedForPlayer(whichPlayer, x, y, duration)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        PanCameraToTimed(x, y, duration)
    end
end

-- ===========================================================================

--- 'Pan Camera (Timed)' - Pan camera for `Player` to `Point` over `Time` seconds.
---
---@see PanCameraToTimed
---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Point.
---@param duration number = `0`, lim: `[0,)`. Time.
function PanCameraToTimedLocForPlayer(whichPlayer, loc, duration)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        PanCameraToTimed(GetLocationX(loc), GetLocationY(loc), duration)
    end
end

-- ===========================================================================

--- 'Pan Camera With Interpolated Height (Timed)' - Pan camera for `Player`
--- to `Point` with height `Z` above the terrain over `Time` seconds.
---
--- The camera will not drop below the terrain height during its camera path.
---
---@see PanCameraToTimedWithZ
---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Point.
---@param zOffset number = `0`. Z.
---@param duration number = `0`, lim: `[0,)`. Time.
function PanCameraToTimedLocWithZForPlayer(whichPlayer, loc, zOffset, duration)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        PanCameraToTimedWithZ(GetLocationX(loc), GetLocationY(loc), zOffset, duration)
    end
end

-- ===========================================================================

--- 'Pan Camera As Necessary (Timed)' - Pan camera as
--- necessary for `Player` to `Point` over `Time` seconds.
---
--- If the camera is very far from the destination, it will snap instead of pan. If the camera is
--- very close to the destination, the pan request will be skipped.
---
--- **Bug:** Fixed in 1.31: Caused a desync in multiplayer by creating a `location` inside the local
--- block. It was known as "Camera - Pan Camera as necessary (timed)" in GUI.
--- [Explanation](https://www.hiveworkshop.com/threads/fixing-smartcamerapanbj-desync.243334/).
---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Point.
---@param duration number = `0.5`, lim: `[0,)`. Time.
function SmartCameraPanBJ(whichPlayer, loc, duration)
    local dist
    local cameraLoc = GetCameraTargetPositionLoc()
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.

        dist = DistanceBetweenPoints(loc, cameraLoc)
        if (dist >= bj_SMARTPAN_TRESHOLD_SNAP) then
            --  If the user is too far away, snap the camera.
            PanCameraToTimed(GetLocationX(loc), GetLocationY(loc), 0)
        elseif (dist >= bj_SMARTPAN_TRESHOLD_PAN) then
            --  If the user is moderately close, pan the camera.
            PanCameraToTimed(GetLocationX(loc), GetLocationY(loc), duration)
        else
            --  User is close enough, so don't touch the camera.
        end
    end
    RemoveLocation(cameraLoc)
end

-- ===========================================================================

--- 'Play Cinematic Camera' - Run camera for `Player` through `Camera File` cinematic camera.
---
---@see SetCinematicCamera
---@param whichPlayer player = `Player(0)`. Player.
---@param cameraModelFile string = `"cinematic.mdl"`. Camera File.
function SetCinematicCameraForPlayer(whichPlayer, cameraModelFile)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCinematicCamera(cameraModelFile)
    end
end

-- ===========================================================================

--- 'Reset Game Camera' - Reset camera for `Player` to standard game-view over `Time` seconds.
---
---@see ResetToGameCamera
---@param whichPlayer player = `Player(0)`. Player.
---@param duration number = `0`, lim: `[0,)`. Time.
function ResetToGameCameraForPlayer(whichPlayer, duration)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        ResetToGameCamera(duration)
        BlzSetCameraAllowsHotkeyTargetLock(true)
    end
end

-- ===========================================================================

--- 'Sway Camera Source' - Sway the camera source for `Player`
--- with magnitude `Magnitude` and velocity `Velocity`.
---
--- This constantly sways the camera source until it is reset with
--- 'Camera - Reset Game Camera' or 'Camera - Stop Swaying Camera'.
---
---@see CameraSetSourceNoise
---@param whichPlayer player = `Player(0)`. Player.
---@param magnitude number = `10`. The magnitude of the swaying.
---@param velocity number = `0.1`. The speed of the swaying.
function CameraSetSourceNoiseForPlayer(whichPlayer, magnitude, velocity)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        CameraSetSourceNoise(magnitude, velocity)
    end
end

-- ===========================================================================

--- 'Sway Camera Target' - Sway the camera target for `Player`
--- with magnitude `Magnitude` and velocity `Velocity`.
---
--- This constantly sways the camera target until it is reset with
--- 'Camera - Reset Game Camera' or 'Camera - Stop Swaying Camera'.
---
---@see CameraSetTargetNoise
---@param whichPlayer player = `Player(0)`. Player.
---@param magnitude number = `10`. The magnitude of the swaying.
---@param velocity number = `0.1`. The speed of the swaying.
function CameraSetTargetNoiseForPlayer(whichPlayer, magnitude, velocity)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        CameraSetTargetNoise(magnitude, velocity)
    end
end

-- ===========================================================================

--- 'Shake Camera' - Shake the camera for `Player` with magnitude `Magnitude`.
---
--- This constantly shakes the camera until it is reset with 'Camera
--- - Reset Game Camera' or 'Camera - Stop Swaying/Shaking Camera'.
---
--- **Patch:** 1.07.
---
---@see CameraSetSourceNoiseEx
---@param whichPlayer player = `Player(0)`. Player.
---@param magnitude number = `3`, lim: `[0,)`.
function CameraSetEQNoiseForPlayer(whichPlayer, magnitude)
    local richter = magnitude
    if (richter > 5.0) then
        richter = 5.0
    end
    if (richter < 2.0) then
        richter = 2.0
    end
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        CameraSetTargetNoiseEx(magnitude * 2.0, magnitude * Pow(10, richter), true)
        CameraSetSourceNoiseEx(magnitude * 2.0, magnitude * Pow(10, richter), true)
    end
end

-- ===========================================================================

--- 'Stop Swaying/Shaking Camera' - Stop swaying/shaking the camera for `Player`.
---
--- This stops the camera from swaying after a 'Camera -
--- Sway Camera' or 'Camera - Shake Camera' action is used.
---@param whichPlayer player = `Player(0)`. Player.
function CameraClearNoiseForPlayer(whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        CameraSetSourceNoise(0, 0)
        CameraSetTargetNoise(0, 0)
    end
end

-- ===========================================================================

--- 'Current Camera Bounds' - Current camera bounds.
---
--- This is the area to which the camera target is currently restricted.
---
--- Query the current camera bounds.
---@return rect
function GetCurrentCameraBoundsMapRectBJ()
    return Rect(GetCameraBoundMinX(), GetCameraBoundMinY(), GetCameraBoundMaxX(), GetCameraBoundMaxY())
end

-- ===========================================================================

--- 'Initial Camera Bounds' - Initial camera bounds.
---
--- This is the area to which the camera target is restricted at map initialization.
---
--- Query the initial camera bounds, as defined at map init.
---@return rect
function GetCameraBoundsMapRect()
    return bj_mapInitialCameraBounds
end

-- ===========================================================================

--- 'Playable Map Area' - Playable map area.
---
--- This is the area to which units are restricted. This
--- area typically extends just beyond the camera bounds.
---
--- Query the playable map area, as defined at map init.
---@return rect
function GetPlayableMapRect()
    return bj_mapInitialPlayableArea
end

-- ===========================================================================

--- 'Entire Map' - Entire map.
---
--- This is the entire map, including areas which cannot normally be reached by units.
---
--- Query the entire map area, as defined at map init.
---
---@see GetWorldBounds use native instead.
---@return rect
function GetEntireMapRect()
    return GetWorldBounds()
end

-- ===========================================================================

---@see SetCameraBoundsToRectForPlayerBJ
---@param r rect = `GetPlayableMapRect()`. Region.
function SetCameraBoundsToRect(r)
    local minX = GetRectMinX(r)
    local minY = GetRectMinY(r)
    local maxX = GetRectMaxX(r)
    local maxY = GetRectMaxY(r)
    SetCameraBounds(minX, minY, minX, maxY, maxX, maxY, maxX, minY)
end

-- ===========================================================================

--- 'Set Camera Bounds' - Set the camera bounds for `Player` to `Region`.
---
--- This restricts the game camera to the specified region. Changing the camera bounds does not
--- change the scale of the minimap. This should only be called while the camera is facing north.
---
---@see SetCameraBounds
---@see SetCameraBoundsToRect
---@param whichPlayer player = `Player(0)`. Player.
---@param r rect = `GetPlayableMapRect()`. Region.
function SetCameraBoundsToRectForPlayerBJ(whichPlayer, r)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraBoundsToRect(r)
    end
end

-- ===========================================================================

---@param adjustMethod boundsAdjust = `bj_CAMERABOUNDS_ADJUST_ADD`. Extend/Shrink.
---@param dxWest number = `0`. West.
---@param dxEast number = `0`. East.
---@param dyNorth number = `0`. North.
---@param dySouth number = `0`. South.
function AdjustCameraBoundsBJ(adjustMethod, dxWest, dxEast, dyNorth, dySouth)
    local minX = 0
    local minY = 0
    local maxX = 0
    local maxY = 0
    local scale = 0

    if (adjustMethod == bj_CAMERABOUNDS_ADJUST_ADD) then
        scale = 1
    elseif (adjustMethod == bj_CAMERABOUNDS_ADJUST_SUB) then
        scale = -1
    else
        --  Unrecognized adjustment method - ignore the request.
        return
    end

    --  Adjust the actual camera values
    minX = GetCameraBoundMinX() - scale * dxWest
    maxX = GetCameraBoundMaxX() + scale * dxEast
    minY = GetCameraBoundMinY() - scale * dySouth
    maxY = GetCameraBoundMaxY() + scale * dyNorth

    --  Make sure the camera bounds are still valid.
    if (maxX < minX) then
        minX = (minX + maxX) * 0.5
        maxX = minX
    end
    if (maxY < minY) then
        minY = (minY + maxY) * 0.5
        maxY = minY
    end

    --  Apply the new camera values.
    SetCameraBounds(minX, minY, minX, maxY, maxX, maxY, maxX, minY)
end

-- ===========================================================================

--- 'Extend/Shrink Camera Bounds' - `Extend/Shrink` the camera bounds for `Player` west by `West`,
--- east by `East`, north by `North`, and south by `South`.
---@param adjustMethod boundsAdjust = `bj_CAMERABOUNDS_ADJUST_ADD`. Extend/Shrink.
---@param whichPlayer player = `Player(0)`. Player.
---@param dxWest number = `0`. West.
---@param dxEast number = `0`. East.
---@param dyNorth number = `0`. North.
---@param dySouth number = `0`. South.
function AdjustCameraBoundsForPlayerBJ(adjustMethod, whichPlayer, dxWest, dxEast, dyNorth, dySouth)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        AdjustCameraBoundsBJ(adjustMethod, dxWest, dxEast, dyNorth, dySouth)
    end
end

-- ===========================================================================

---@see SetCameraQuickPosition
---@param whichPlayer player = `Player(0)`. Player.
---@param x number = `GetLocationX(GetRectCenter)`.
---@param y number = `GetLocationY(GetRectCenter)`.
function SetCameraQuickPositionForPlayer(whichPlayer, x, y)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraQuickPosition(x, y)
    end
end

-- ===========================================================================

--- 'Set Spacebar-Point' - Set a spacebar-point for `Player` at `Point`.
---
--- A spacebar-point is a location that the game camera
--- jumps to when the player presses the spacebar.
---
---@see SetCameraQuickPosition
---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Point.
function SetCameraQuickPositionLocForPlayer(whichPlayer, loc)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraQuickPosition(GetLocationX(loc), GetLocationY(loc))
    end
end

-- ===========================================================================

---@see SetCameraQuickPosition
---@param loc location = `GetRectCenter`. Point.
function SetCameraQuickPositionLoc(loc)
    SetCameraQuickPosition(GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

--- 'Stop Camera' - Stop the camera for `Player`.
---
---@see StopCamera
---@param whichPlayer player = `Player(0)`. Player.
function StopCameraForPlayerBJ(whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        StopCamera()
    end
end

-- ===========================================================================

--- 'Lock Camera Orientation To Unit' - Lock camera
--- orientation for `Player` to `Unit`, offset by (`X`, `Y`).
---
---@see SetCameraOrientController
---@param whichPlayer player = `Player(0)`. Player.
---@param whichUnit unit? = `GetTriggerUnit()`. Unit.
---@param xoffset number = `0`. X.
---@param yoffset number = `0`. Y.
function SetCameraOrientControllerForPlayerBJ(whichPlayer, whichUnit, xoffset, yoffset)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetCameraOrientController(whichUnit, xoffset, yoffset)
        if (whichUnit == nil) then
            BlzSetCameraAllowsHotkeyTargetLock(true)
        else
            BlzSetCameraAllowsHotkeyTargetLock(false)
        end
    end
end

-- ===========================================================================

--- 'Change Camera Smoothing Factor' - Change camera smoothing factor to `Factor`.
---
---@see CameraSetSmoothingFactor use native instead.
---@param factor number = `1`, lim: `[0,)`.
function CameraSetSmoothingFactorBJ(factor)
    CameraSetSmoothingFactor(factor)
end

-- ===========================================================================

--- 'Reset Camera Smoothing Factor' - Reset camera smoothing factor.
function CameraResetSmoothingFactorBJ()
    CameraSetSmoothingFactor(0)
end

-- ***************************************************************************
-- *
-- *  Text Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Text Message (Auto-Timed)' - Display to `Player Group` the text: `Text`.
---
--- The text is shown for an amount of time that automatically increases with the text length.
---
---@see DisplayTextToPlayer
---@param toForce force = `GetPlayersAll()`. Player Group.
---@param message string text (supports color codes).
function DisplayTextToForce(toForce, message)
    if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        DisplayTextToPlayer(GetLocalPlayer(), 0, 0, message)
    end
end

-- ===========================================================================

--- 'Text Message (Explicitly Timed)' - Display to
--- `Player Group` for `Time` seconds the text: `Text`.
---
---@see DisplayTimedTextToPlayer
---@param toForce force = `GetPlayersAll()`. Player Group.
---@param duration number = `30`, lim: `[0,)`. text lifetime in seconds.
---@param message string text (supports color codes).
function DisplayTimedTextToForce(toForce, duration, message)
    if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, duration, message)
    end
end

-- ===========================================================================

--- 'Clear Text Messages' - Clear the screen of text messages for `Player Group`.
---
--- Clears text messages for all players in specified force.
---
---@see ClearTextMessages
---@param toForce force = `GetPlayersAll()`. Target players who are part of this force.
function ClearTextMessagesBJ(toForce)
    if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        ClearTextMessages()
    end
end

-- ===========================================================================

--- 'Substring' - Substring(`String`, `Start`, `End`).
---
--- Example: Substring(''Grunts stink'', 2, 4) = ''run''.
---
--- The parameters for the API Substring function are unintuitive,
--- so this merely performs a translation for the starting index.
---
--- **Note:** Reforged 2.0.4: `start` and `end` are UTF-8 byte offsets, matching
--- `StringLength`. A slice can split a multi-byte character. The partial bytes
--- are retained without an error or adjustment to a character boundary, and
--- adjacent slices concatenate back to the original string exactly:
---
--- ```lua
--- SubString("дä", 0, 1) .. SubString("дä", 1, 4) == "дä"
--- SubString("дä", 0, 2) == "д"
--- ```
---
---@see SubString
---@param source string Text string.
---@param start integer = `1`.
---@param end_ integer = `5`. Ending byte position, zero-indexed, exclusive.
---@return string
function SubStringBJ(source, start, end_)
    return SubString(source, start - 1, end_)
end

-- ===========================================================================

--- 'Get Handle ID' - Key `Handle`.
---
--- Creates a key from a handle for use in the hashtable.
---
--- Equivalent to `GetHandleId`.
---
--- **Patch:** 1.24a.
---
---@see GetHandleId use native instead.
---@param h handle? Handle.
---@return integer
function GetHandleIdBJ(h)
    return GetHandleId(h)
end

-- ===========================================================================

--- 'Get String ID' - Key `String`.
---
--- Creates a key from a string for use in the hashtable.
---
--- Equivalent to `StringHash`.
---
--- **Patch:** 1.24a.
---
---@see StringHash use native instead.
---@param s string String.
---@return integer
function StringHashBJ(s)
    return StringHash(s)
end

-- ***************************************************************************
-- *
-- *  Event Registration Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Periodic Event' - Every `Time` seconds of game time.
---@param trig trigger
---@param timeout number = `2`, lim: `[0,)`. Time.
---@return event
function TriggerRegisterTimerEventPeriodic(trig, timeout)
    return TriggerRegisterTimerEvent(trig, timeout, true)
end

-- ===========================================================================

--- 'Time Elapsed' - Elapsed game time is `Time` seconds.
---
--- **Note:** The table below shows how often `TriggerRegisterTimerEvent` aka
--- `TriggerRegisterTimerEventPeriodic` is executed per second with different timeout values set.
--- This is in comparison with a 1ms and 0ms `timer`.
---
---@see TriggerRegisterTimerEvent
---@param trig trigger
---@param timeout number = `5`, lim: `[0,)`. Time.
---@return event
function TriggerRegisterTimerEventSingle(trig, timeout)
    return TriggerRegisterTimerEvent(trig, timeout, false)
end

-- ===========================================================================

--- 'Timer Expires' - `Timer` expires.
---
--- A timer expires when it reaches 0. Repeating timers expire every time they reach 0. Use 'Event
--- Response - Expiring Timer' to refer to the timer that is expiring.
---
---@see TriggerRegisterTimerExpireEvent use native instead.
---@param trig trigger
---@param t timer Timer.
---@return event
function TriggerRegisterTimerExpireEventBJ(trig, t)
    return TriggerRegisterTimerExpireEvent(trig, t)
end

-- ===========================================================================

--- 'Player-Owned Unit Event' - A unit owned by `Player` `Event`.
---
---@see TriggerRegisterPlayerUnitEvent
---@param trig trigger
---@param whichPlayer player = `Player(0)`. Player.
---@param whichEvent playerUnitEvent = `EVENT_PLAYER_UNIT_DEATH`. Event.
---@return event
function TriggerRegisterPlayerUnitEventSimple(trig, whichPlayer, whichEvent)
    return TriggerRegisterPlayerUnitEvent(trig, whichPlayer, whichEvent, nil)
end

-- ===========================================================================

--- 'Generic Unit Event' - A unit `Event`.
---
--- Registers per-player unit events for every single player slot, including
--- neutrals; therefore it will fire events for every unit on map.
---
--- **Patch:** 1.07.
---@param trig trigger
---@param whichEvent playerUnitEvent = `EVENT_PLAYER_UNIT_DEATH`. Event.
function TriggerRegisterAnyUnitEventBJ(trig, whichEvent)
    local index

    index = 0
    while true do
        TriggerRegisterPlayerUnitEvent(trig, Player(index), whichEvent, nil)

        index = index + 1
        if index == bj_MAX_PLAYER_SLOTS then break end
    end
end

-- ===========================================================================

--- 'Selection Event' - `Player` `Selects/Deselects` a unit.
---
--- Use 'Event Response - Triggering Unit' to refer to the unit being selected or deselected.
---@param trig trigger
---@param whichPlayer player = `Player(0)`. Player.
---@param selected boolean = `true`. Selects/Deselects.
---@return event
function TriggerRegisterPlayerSelectionEventBJ(trig, whichPlayer, selected)
    if selected then
        return TriggerRegisterPlayerUnitEvent(trig, whichPlayer, EVENT_PLAYER_UNIT_SELECTED, nil)
    else
        return TriggerRegisterPlayerUnitEvent(trig, whichPlayer, EVENT_PLAYER_UNIT_DESELECTED, nil)
    end
end

-- ===========================================================================

--- 'Keyboard Event' - `Player` `Presses/Releases` the `Key` key.
---
--- **Patch:** 1.07.
---
---@see BlzTriggerRegisterPlayerKeyEvent
---@param trig trigger
---@param whichPlayer player = `Player(0)`. Player.
---@param keType keyEventType = `bj_KEYEVENTTYPE_DEPRESS`. Presses/Releases.
---@param keKey keyEventKey = `bj_KEYEVENTKEY_LEFT`. Key.
---@return event?
function TriggerRegisterPlayerKeyEventBJ(trig, whichPlayer, keType, keKey)
    if (keType == bj_KEYEVENTTYPE_DEPRESS) then
        --  Depress event - find out what key
        if (keKey == bj_KEYEVENTKEY_LEFT) then
            return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ARROW_LEFT_DOWN)
        elseif (keKey == bj_KEYEVENTKEY_RIGHT) then
            return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ARROW_RIGHT_DOWN)
        elseif (keKey == bj_KEYEVENTKEY_DOWN) then
            return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ARROW_DOWN_DOWN)
        elseif (keKey == bj_KEYEVENTKEY_UP) then
            return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ARROW_UP_DOWN)
        else
            --  Unrecognized key - ignore the request and return failure.
            return nil
        end
    elseif (keType == bj_KEYEVENTTYPE_RELEASE) then
        --  Release event - find out what key
        if (keKey == bj_KEYEVENTKEY_LEFT) then
            return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ARROW_LEFT_UP)
        elseif (keKey == bj_KEYEVENTKEY_RIGHT) then
            return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ARROW_RIGHT_UP)
        elseif (keKey == bj_KEYEVENTKEY_DOWN) then
            return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ARROW_DOWN_UP)
        elseif (keKey == bj_KEYEVENTKEY_UP) then
            return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ARROW_UP_UP)
        else
            --  Unrecognized key - ignore the request and return failure.
            return nil
        end
    else
        --  Unrecognized type - ignore the request and return failure.
        return nil
    end
end

-- ===========================================================================

--- 'Mouse Event' - `Player` issues `MouseDown/Up/Move` event.
---
--- **Bug:** (confirmed v2.0.3.23175) Mouse events crash when registered and used
--- during map initialization. The crash is highly irregular, happens after loading
--- screen finishes and takes many attempts to reproduce with 8 people in a lobby.
--- *Recommendation:* Delay all mouse event registration until after the game starts.
---
--- **Patch:** 1.29.0.8803.
---@param trig trigger
---@param whichPlayer player = `Player(0)`. Player.
---@param meType mouseEvent = `bj_MOUSEEVENTTYPE_DOWN`. MouseDown/Up/Move.
---@return event?
function TriggerRegisterPlayerMouseEventBJ(trig, whichPlayer, meType)
    if (meType == bj_MOUSEEVENTTYPE_DOWN) then
        --  Mouse down event
        return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_MOUSE_DOWN)
    elseif (meType == bj_MOUSEEVENTTYPE_UP) then
        --  Mouse up event
        return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_MOUSE_UP)
    elseif (meType == bj_MOUSEEVENTTYPE_MOVE) then
        --  Mouse move event
        return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_MOUSE_MOVE)
    else
        --  Unrecognized type - ignore the request and return failure.
        return nil
    end
end

-- ===========================================================================

--- 'Is Mouse Button Pressed Async' - `Value` Is Pressed.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzIsMouseButtonPressed use native instead.
---@param mouseButtonType mouseButtonType Value.
---@return boolean
function IsMouseButtonPressedBJ(mouseButtonType)
    return BlzIsMouseButtonPressed(mouseButtonType)
end

-- ===========================================================================

--- 'Is Meta Key Pressed Async' - `Value` Is Pressed.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzIsMetaKeyPressed use native instead.
---@param metakey metaKey Value.
---@return boolean
function IsMetaKeyPressedBJ(metakey)
    return BlzIsMetaKeyPressed(metakey)
end

-- ===========================================================================

--- 'Is Key Pressed Async' - `Value` Is Pressed.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzIsKeyPressed use native instead.
---@param key osKeyType Value.
---@return boolean
function IsKeyPressedBJ(key)
    return BlzIsKeyPressed(key)
end

-- ===========================================================================

--- 'Victory' - `Player` leaves the game with a victory.
---
---@see TriggerRegisterPlayerEvent
---@param trig trigger
---@param whichPlayer player = `Player(0)`. Player.
---@return event
function TriggerRegisterPlayerEventVictory(trig, whichPlayer)
    return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_VICTORY)
end

-- ===========================================================================

--- 'Defeat' - `Player` leaves the game with a defeat.
---
---@see TriggerRegisterPlayerEvent
---@param trig trigger
---@param whichPlayer player = `Player(0)`. Player.
---@return event
function TriggerRegisterPlayerEventDefeat(trig, whichPlayer)
    return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_DEFEAT)
end

-- ===========================================================================

--- 'Leaves Game' - `Player` leaves the game.
---
--- This event occurs regardless of how the player left the game.
---
--- **Patch:** 1.13.
---@param trig trigger
---@param whichPlayer player = `Player(0)`. Player.
---@return event
function TriggerRegisterPlayerEventLeave(trig, whichPlayer)
    return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_LEAVE)
end

-- ===========================================================================

--- 'Alliance Change (Any)' - `Player` changes alliance settings.
---
---@see TriggerRegisterPlayerAllianceChange
---@param trig trigger
---@param whichPlayer player = `Player(0)`. Player.
---@return event
function TriggerRegisterPlayerEventAllianceChanged(trig, whichPlayer)
    return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ALLIANCE_CHANGED)
end

-- ===========================================================================

--- 'Cinematic Skipped' - `Player` skips a cinematic sequence.
---
--- This event occurs whenever the player presses the 'Escape' key
--- (regardless of whether or not they are viewing a cinematic).
---@param trig trigger
---@param whichPlayer player = `Player(0)`. Player.
---@return event
function TriggerRegisterPlayerEventEndCinematic(trig, whichPlayer)
    return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_END_CINEMATIC)
end

-- ===========================================================================

--- 'Time Of Day' - The in-game time of day becomes `Operation` `Time`.
---
--- A game day is 24 hours long. Six a.m. is 6.00, and six p.m. is 18.00.
---
---@see TriggerRegisterGameStateEvent
---@param trig trigger
---@param opcode limitOp = `EQUAL`. Operation.
---@param limitval number = `12`, lim: `[0,24]`. Time.
---@return event
function TriggerRegisterGameStateEventTimeOfDay(trig, opcode, limitval)
    return TriggerRegisterGameStateEvent(trig, GAME_STATE_TIME_OF_DAY, opcode, limitval)
end

-- ===========================================================================

--- **Note:** Only reacts to the origin of units. Their collision sizes are not considered.
---
--- **Note:** Units can enter a region by walking, being dispositioned by other game
--- mechanisms, or programmatically (`SetUnitX`, `SetUnitY`, `SetUnitPosition`), or
--- when they are created. Hidden, dead, and locust units can enter as well.
---
--- **Note:** The filter can be `null` to allow any unit to fire the trigger. If
--- there is a filter, the filter will be fired when a unit enters the region. In
--- this case, the trigger will only be fired if the filter returns `true` (a truthy
--- value in Lua) and `GetFilterUnit` can be used to refer to the unit in this scope.
---
--- **Note:** When moving a unit by trigger and causing the unit to enter the region,
--- the filter will be fired instantly but the trigger will be fired in a deferred
--- fashion (using a 0-timer). The trigger will not fire if the trigger, region, or
--- unit have been destroyed in the meantime. Due to the deferment, it may be good to
--- use `IsUnitInRegion` when the trigger fires to check if the unit is actually still
--- inside the region at this point in time, in case that is a wanted assumption.
---
--- **Note:** Adding cells to the region so that units that were previously outside
--- are now inside does not fire the trigger nor the filter. But those units will
--- then be considered inside and can fire leave events (see
--- `TriggerRegisterLeaveRegion`) again when they cross the boundaries of the region.
---
--- **Note:** When the region is destroyed, the filter and trigger will not be fired anymore.
---
---@see TriggerRegisterEnterRegion
---@param trig trigger The trigger to add the event to.
---@param whichRegion region The region of the event.
---@return event
function TriggerRegisterEnterRegionSimple(trig, whichRegion)
    return TriggerRegisterEnterRegion(trig, whichRegion, nil)
end

-- ===========================================================================

--- **Note:** Only reacts to the origin of units. Their collision sizes are not considered.
---
--- **Note:** Units can leave a region by walking, being dispositioned by other game mechanisms, or
--- programmatically (`SetUnitX`, `SetUnitY`, `SetUnitPosition`). Hidden, dead, and locust units can
--- leave as well. Removing a unit will not fire the trigger nor the filter.
---
--- **Note:** The filter can be `null` to allow any unit to fire the trigger. If
--- there is a filter, the filter will be fired when a unit leaves the region. In
--- this case, the trigger will only be fired if the filter returns `true` (a truthy
--- value in Lua) and `GetFilterUnit` can be used to refer to the unit in this scope.
---
--- **Note:** When moving a unit by trigger and causing the unit to leave the region,
--- the filter will be fired instantly but the trigger will be fired in a deferred
--- fashion (using a 0-timer). The trigger will not fire if the trigger, region, or
--- unit have been destroyed in the meantime. Due to the deferment, it may be good to
--- use `IsUnitInRegion` when the trigger fires to check if the unit is actually still
--- outside the region at this point in time, in case that is a wanted assumption.
---
--- **Note:** Removing cells from the region so that units that were previously
--- inside are now outside does not fire the trigger nor the filter. But those units
--- will then be considered outside and can fire leave events (see
--- `TriggerRegisterEnterRegion`) again when they cross the boundaries of the region.
---
--- **Note:** When the region is destroyed, the filter and trigger will not be fired anymore.
---
---@see TriggerRegisterLeaveRegion
---@param trig trigger The trigger to add the event to.
---@param whichRegion region The region of the event.
---@return event
function TriggerRegisterLeaveRegionSimple(trig, whichRegion)
    return TriggerRegisterLeaveRegion(trig, whichRegion, nil)
end

-- ===========================================================================

--- 'Unit Enters Region' - A unit enters `Region`.
---
--- Use 'Event Response - Entering Unit' to refer to the unit entering the region.
---@param trig trigger The trigger to add the event to.
---@param r rect Region.
---@return event
function TriggerRegisterEnterRectSimple(trig, r)
    local rectRegion = CreateRegion()
    RegionAddRect(rectRegion, r)
    return TriggerRegisterEnterRegion(trig, rectRegion, nil)
end

-- ===========================================================================

--- 'Unit Leaves Region' - A unit leaves `Region`.
---
--- Use 'Event Response - Leaving Unit' to refer to the unit leaving the region.
---@param trig trigger The trigger to add the event to.
---@param r rect Region.
---@return event
function TriggerRegisterLeaveRectSimple(trig, r)
    local rectRegion = CreateRegion()
    RegionAddRect(rectRegion, r)
    return TriggerRegisterLeaveRegion(trig, rectRegion, nil)
end

-- ===========================================================================

---@see TriggerRegisterUnitInRange use native instead.
---@param trig trigger
---@param whichUnit unit
---@param condition boolexpr? = `nil`.
---@param range number = `256`, lim: `[0,)`.
---@return event
function TriggerRegisterDistanceBetweenUnits(trig, whichUnit, condition, range)
    return TriggerRegisterUnitInRange(trig, whichUnit, range, condition)
end

-- ===========================================================================

--- 'Unit Within Range' - A unit comes within `Range` of `Unit`.
---
--- Use 'Event Response - Triggering Unit' to refer to the unit that is entering within range.
---
---@see TriggerRegisterUnitInRange
---@param trig trigger
---@param range number = `256`, lim: `[0,)`.
---@param whichUnit unit Unit.
---@return event
function TriggerRegisterUnitInRangeSimple(trig, range, whichUnit)
    return TriggerRegisterUnitInRange(trig, whichUnit, range, nil)
end

-- ===========================================================================

--- 'Life' - `Unit`'s life becomes `Operation` `Value`.
---
--- **Bug:** These events leak 1 internal object every time this event is dispatched.
---
---@see TriggerRegisterUnitStateEvent
---@param trig trigger
---@param whichUnit unit Unit.
---@param opcode limitOp = `LESS_THAN`. Operation.
---@param limitval number = `50`. Value.
---@return event
function TriggerRegisterUnitLifeEvent(trig, whichUnit, opcode, limitval)
    return TriggerRegisterUnitStateEvent(trig, whichUnit, UNIT_STATE_LIFE, opcode, limitval)
end

-- ===========================================================================

--- 'Mana' - `Unit`'s mana becomes `Operation` `Value`.
---@param trig trigger
---@param whichUnit unit Unit.
---@param opcode limitOp = `LESS_THAN`. Operation.
---@param limitval number = `50`. Value.
---@return event
function TriggerRegisterUnitManaEvent(trig, whichUnit, opcode, limitval)
    return TriggerRegisterUnitStateEvent(trig, whichUnit, UNIT_STATE_MANA, opcode, limitval)
end

-- ===========================================================================

--- 'Dialog Button Click' - A dialog button is clicked for `Dialog`.
---
---@see TriggerRegisterDialogEvent use native instead.
---@param trig trigger
---@param whichDialog dialog Dialog.
---@return event
function TriggerRegisterDialogEventBJ(trig, whichDialog)
    return TriggerRegisterDialogEvent(trig, whichDialog)
end

-- ===========================================================================

--- 'Hero Abilities Button Clicked' - The 'Hero Abilities' button is clicked.
---
--- This event should only be used in single-player maps.
---@param trig trigger
---@return event
function TriggerRegisterShowSkillEventBJ(trig)
    return TriggerRegisterGameEvent(trig, EVENT_GAME_SHOW_SKILL)
end

-- ===========================================================================

--- 'Build Structure Button Clicked' - The 'Build Structure' button is clicked.
---
--- This event should only be used in single-player maps.
---@param trig trigger
---@return event
function TriggerRegisterBuildSubmenuEventBJ(trig)
    return TriggerRegisterGameEvent(trig, EVENT_GAME_BUILD_SUBMENU)
end

-- ===========================================================================

--- 'Build Button Pressed' - Button for build `unitcode` pressed.
---
--- Triggers when a specific build command is issued.
---
--- **Patch:** 1.32.0.13369.
---@param trig trigger
---@param unitId integer = `GetUnitTypeId`. unitcode.
---@return event
function TriggerRegisterBuildCommandEventBJ(trig, unitId)
    TriggerRegisterCommandEvent(trig, FourCC('ANbu'), UnitId2String(unitId))
    TriggerRegisterCommandEvent(trig, FourCC('AHbu'), UnitId2String(unitId))
    TriggerRegisterCommandEvent(trig, FourCC('AEbu'), UnitId2String(unitId))
    TriggerRegisterCommandEvent(trig, FourCC('AObu'), UnitId2String(unitId))
    TriggerRegisterCommandEvent(trig, FourCC('AUbu'), UnitId2String(unitId))
    return TriggerRegisterCommandEvent(trig, FourCC('AGbu'), UnitId2String(unitId))
end

-- ===========================================================================

--- 'Train Button Pressed' - Button for train `unitcode` pressed.
---
--- Triggers when a specific train command is issued.
---
--- **Patch:** 1.32.0.13369.
---@param trig trigger
---@param unitId integer = `GetUnitTypeId`. unitcode.
---@return event
function TriggerRegisterTrainCommandEventBJ(trig, unitId)
    return TriggerRegisterCommandEvent(trig, FourCC('Aque'), UnitId2String(unitId))
end

-- ===========================================================================

--- 'Research Button Pressed' - Button for Research `techcode` pressed.
---
--- Triggers when a specific research command is issued.
---
--- **Patch:** 1.32.0.13369.
---
---@see TriggerRegisterUpgradeCommandEvent use native instead.
---@param trig trigger
---@param techId integer techcode.
---@return event
function TriggerRegisterUpgradeCommandEventBJ(trig, techId)
    return TriggerRegisterUpgradeCommandEvent(trig, techId)
end

-- ===========================================================================

--- Triggers when a specific generic command is issued.
---
--- **Patch:** 1.32.0.14411.
---
---@see TriggerRegisterCommandEvent
---@param trig trigger
---@param order string
---@return event
function TriggerRegisterCommonCommandEventBJ(trig, order)
    return TriggerRegisterCommandEvent(trig, 0, order)
end

-- ===========================================================================

--- 'Game Load' - A saved game is loaded.
---
--- This fires immediately after the saved game is finished loading.
---
--- **Bug:** Registered events cannot be destroyed as an object.
---
--- **Patch:** 1.07.
---
---@see TriggerRegisterGameEvent
---@param trig trigger
---@return event
function TriggerRegisterGameLoadedEventBJ(trig)
    return TriggerRegisterGameEvent(trig, EVENT_GAME_LOADED)
end

-- ===========================================================================

--- 'Game Save' - The game is about to be saved.
---
--- This fires immediately before the game is saved.
---
--- **Patch:** 1.07.
---@param trig trigger
---@return event
function TriggerRegisterGameSavedEventBJ(trig)
    return TriggerRegisterGameEvent(trig, EVENT_GAME_SAVE)
end

-- ===========================================================================

--- **Patch:** 1.07.
function RegisterDestDeathInRegionEnum()
    bj_destInRegionDiesCount = bj_destInRegionDiesCount + 1
    if (bj_destInRegionDiesCount <= bj_MAX_DEST_IN_REGION_EVENTS) then
        TriggerRegisterDeathEvent(bj_destInRegionDiesTrig, GetEnumDestructable())
    end
end

-- ===========================================================================

--- 'Destructible Within Region Dies' - A destructible within `Region` dies.
---
--- Only the first 64 destructibles within the region when this event is registered are monitored
--- for death. It is best to use this event for regions containing only a few destructibles.
---
--- **Patch:** 1.07.
---
---@see TriggerRegisterDeathEvent
---@param trig trigger
---@param r rect = `GetPlayableMapRect()`. Region.
function TriggerRegisterDestDeathInRegionEvent(trig, r)
    bj_destInRegionDiesTrig = trig
    bj_destInRegionDiesCount = 0
    EnumDestructablesInRect(r, nil, RegisterDestDeathInRegionEnum)
end

-- ***************************************************************************
-- *
-- *  Environment Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Create Weather Effect' - Create at `Region` the weather effect `Weather Id`.
---
---@see AddWeatherEffect use native instead.
---@param where rect = `GetPlayableMapRect()`. Region.
---@param effectID weathereffectId = `FourCC 'RAhr'`. Weather Id.
---@return weathereffect
function AddWeatherEffectSaveLast(where, effectID)
    bj_lastCreatedWeatherEffect = AddWeatherEffect(where, effectID)
    return bj_lastCreatedWeatherEffect
end

-- ===========================================================================

--- 'Last Created Weather Effect' - Last created weather effect.
---
--- This is the last weather effect created via an
--- 'Environment - Create Weather Effect' trigger action.
---@return weathereffect
function GetLastCreatedWeatherEffect()
    return bj_lastCreatedWeatherEffect
end

-- ===========================================================================

--- 'Remove Weather Effect' - Remove `Weather Effect`.
---
---@see RemoveWeatherEffect use native instead.
---@param whichWeatherEffect weathereffect = `GetLastCreatedWeatherEffect()`. Weather Effect.
function RemoveWeatherEffectBJ(whichWeatherEffect)
    RemoveWeatherEffect(whichWeatherEffect)
end

-- ===========================================================================

--- 'Create Terrain Deformation: Crater' - Create a `Duration` second `Type`
--- crater deformation at `Point` with radius `Radius` and depth `Depth`.
---
--- Use 'Last Created Terrain Deformation' to refer to this terrain deformation. Depth may be
--- negative for bumps. Permanent deformations are not preserved in saved game files.
---
--- **Patch:** 1.07.
---
---@see TerrainDeformCrater
---@param duration number = `0.5`, lim: `[0.01,)`.
---@param permanent boolean = `false`. Make the deformation permanent.
---@param where location = `GetRectCenter`. Point.
---@param radius number = `512`, lim: `[1,)`. The radius of the crater.
---@param depth number = `64`. The depth of the crater.
---@return terraindeformation
function TerrainDeformationCraterBJ(duration, permanent, where, radius, depth)
    bj_lastCreatedTerrainDeformation = TerrainDeformCrater(GetLocationX(where), GetLocationY(where), radius, depth,
        R2I(duration * 1000), permanent)
    return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

--- 'Create Terrain Deformation: Ripple' - Create a `Duration` second `Type` ripple
--- deformation at `Point` with starting radius `Radius`, ending radius `Radius`,
--- and depth `Depth`, using `Time` second ripples spaced `Distance` apart.
---
--- Use 'Last Created Terrain Deformation' to refer to this terrain deformation.
---
--- **Patch:** 1.07.
---
---@see TerrainDeformRipple
---@param duration number = `4`, lim: `[0.01,)`.
---@param limitNeg boolean = `false`. Type.
---@param where location = `GetRectCenter`. Point.
---@param startRadius number = `1024`, lim: `[0,)`. Radius.
---@param endRadius number = `1024`, lim: `[1,)`. Radius.
---@param depth number = `64`.
---@param wavePeriod number = `1`, lim: `[0.01,)`. Time.
---@param waveWidth number = `512`, lim: `[1,)`. Distance.
---@return terraindeformation?
function TerrainDeformationRippleBJ(duration, limitNeg, where, startRadius, endRadius, depth, wavePeriod, waveWidth)
    local spaceWave
    local timeWave
    local radiusRatio

    if (endRadius <= 0 or waveWidth <= 0 or wavePeriod <= 0) then
        return nil
    end

    timeWave = 2.0 * duration / wavePeriod
    spaceWave = 2.0 * endRadius / waveWidth
    radiusRatio = startRadius / endRadius

    bj_lastCreatedTerrainDeformation = TerrainDeformRipple(GetLocationX(where), GetLocationY(where), endRadius, depth,
        R2I(duration * 1000), 1, spaceWave, timeWave, radiusRatio, limitNeg)
    return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

--- 'Create Terrain Deformation: Wave' - Create a `Duration` second wave deformation from `Source`
--- to `Target` with radius `Radius`, depth `Depth`, and a `Delay` second trailing delay.
---
--- Use 'Last Created Terrain Deformation' to refer to this
--- terrain deformation. Depth may be negative for bumps.
---
--- **Patch:** 1.07.
---
---@see TerrainDeformWave
---@param duration number = `0.5`, lim: `[0.01,)`.
---@param source location = `GetRectCenter`.
---@param target location = `GetRectCenter`.
---@param radius number = `256`, lim: `[0,)`.
---@param depth number = `96`.
---@param trailDelay number = `0`, lim: `[0,)`. Delay.
---@return terraindeformation?
function TerrainDeformationWaveBJ(duration, source, target, radius, depth, trailDelay)
    local distance
    local dirX
    local dirY
    local speed

    distance = DistanceBetweenPoints(source, target)
    if (distance == 0 or duration <= 0) then
        return nil
    end

    dirX = (GetLocationX(target) - GetLocationX(source)) / distance
    dirY = (GetLocationY(target) - GetLocationY(source)) / distance
    speed = distance / duration

    bj_lastCreatedTerrainDeformation = TerrainDeformWave(GetLocationX(source), GetLocationY(source), dirX, dirY,
        distance, speed, radius, depth, R2I(trailDelay * 1000), 1)
    return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

--- 'Create Terrain Deformation: Random' - Create a `Duration` second random
--- deformation at `Point` with radius `Radius`, using depths between
--- `Minimum` and `Maximum`, updating every `Update Interval` seconds.
---
--- Use 'Last Created Terrain Deformation' to refer to this terrain deformation.
---
--- **Patch:** 1.07.
---
---@see TerrainDeformRandom
---@param duration number = `4`, lim: `[0.01,)`.
---@param where location = `GetRectCenter`. Point.
---@param radius number = `512`, lim: `[0,)`.
---@param minDelta number = `-32`. Minimum.
---@param maxDelta number = `32`. Maximum.
---@param updateInterval number = `0.1`, lim: `[0.01,)`. Update Interval.
---@return terraindeformation
function TerrainDeformationRandomBJ(duration, where, radius, minDelta, maxDelta, updateInterval)
    bj_lastCreatedTerrainDeformation = TerrainDeformRandom(GetLocationX(where), GetLocationY(where), radius, minDelta,
        maxDelta, R2I(duration * 1000), R2I(updateInterval * 1000))
    return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

--- 'Stop Terrain Deformation' - Stop `Terrain Deformation` over `Duration` seconds.
---
--- The deformation will smoothly reduce to nothing over the duration.
---
--- **Patch:** 1.07.
---
---@see TerrainDeformStop
---@param deformation terraindeformation = `GetLastCreatedTerrainDeformation()`. Terrain Deformation.
---@param duration number = `0`, lim: `[0,)`.
function TerrainDeformationStopBJ(deformation, duration)
    TerrainDeformStop(deformation, R2I(duration * 1000))
end

-- ===========================================================================

--- 'Last Created Terrain Deformation' - Last created terrain deformation.
---
--- This is the last terrain deformation created via any of the
--- 'Environment - Create Terrain Deformation' trigger actions.
---
--- **Patch:** 1.07.
---@return terraindeformation
function GetLastCreatedTerrainDeformation()
    return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

--- 'Create Lightning Effect' - Create a `Type` lightning
--- effect from source `Point` to target `Point`.
---
--- **Patch:** 1.17a.
---
---@see AddLightningEx
---@param codeName lightningCode = `"CLPB"`. 4 letter id from the LightningData.slk.
---@param where1 location = `GetUnitLoc`. Point.
---@param where2 location = `GetRectCenter`. Point.
---@return lightning
function AddLightningLoc(codeName, where1, where2)
    bj_lastCreatedLightning = AddLightningEx(codeName, true, GetLocationX(where1), GetLocationY(where1),
        GetLocationZ(where1), GetLocationX(where2), GetLocationY(where2), GetLocationZ(where2))
    return bj_lastCreatedLightning
end

-- ===========================================================================

--- 'Destroy Lightning Effect' - Destroy `Lightning`.
---
--- **Patch:** 1.17a.
---
---@see DestroyLightning use native instead.
---@param whichBolt lightning = `GetLastCreatedLightningBJ()`. Lightning.
---@return boolean
function DestroyLightningBJ(whichBolt)
    return DestroyLightning(whichBolt)
end

-- ===========================================================================

--- 'Move Lightning Effect' - Move `Lightning` to source `Point` and target `Point`.
---
--- **Patch:** 1.17a.
---
---@see MoveLightningEx
---@param whichBolt lightning = `GetLastCreatedLightningBJ()`. The lightning to be moved.
---@param where1 location = `GetUnitLoc`. Point.
---@param where2 location = `GetRectCenter`. Point.
---@return boolean
function MoveLightningLoc(whichBolt, where1, where2)
    return MoveLightningEx(whichBolt, true, GetLocationX(where1), GetLocationY(where1), GetLocationZ(where1),
        GetLocationX(where2), GetLocationY(where2), GetLocationZ(where2))
end

-- ===========================================================================

--- 'Alpha Value of Lightning' - Alpha value of `Lightning`.
---
--- This returns a value between 0 and 1. A value of 0 corresponds to a
--- completely invisible lightning effect. Use 'Lightning - Set Lightning
--- Effect Color' to change the alpha value of a Lightning Effect.
---
--- **Patch:** 1.17a.
---
---@see GetLightningColorA use native instead.
---@param whichBolt lightning = `GetLastCreatedLightningBJ()`. Lightning.
---@return number
function GetLightningColorABJ(whichBolt)
    return GetLightningColorA(whichBolt)
end

-- ===========================================================================

--- 'Red Color of Lightning' - Red color of `Lightning`.
---
--- This returns a value between 0 and 1. Use 'Lightning - Set
--- Lightning Effect Color' to change the color of a Lightning Effect.
---
--- **Patch:** 1.17a.
---
---@see GetLightningColorR use native instead.
---@param whichBolt lightning = `GetLastCreatedLightningBJ()`. Lightning.
---@return number
function GetLightningColorRBJ(whichBolt)
    return GetLightningColorR(whichBolt)
end

-- ===========================================================================

--- 'Green Color of Lightning' - Green color of `Lightning`.
---
--- This returns a value between 0 and 1. Use 'Lightning - Set
--- Lightning Effect Color' to change the color of a Lightning Effect.
---
--- **Patch:** 1.17a.
---
---@see GetLightningColorG use native instead.
---@param whichBolt lightning = `GetLastCreatedLightningBJ()`. Lightning.
---@return number
function GetLightningColorGBJ(whichBolt)
    return GetLightningColorG(whichBolt)
end

-- ===========================================================================

--- 'Blue Color of Lightning' - Blue color of `Lightning`.
---
--- This returns a value between 0 and 1. Use 'Lightning - Set
--- Lightning Effect Color' to change the color of a Lightning Effect.
---
--- **Patch:** 1.17a.
---
---@see GetLightningColorB use native instead.
---@param whichBolt lightning = `GetLastCreatedLightningBJ()`. Lightning.
---@return number
function GetLightningColorBBJ(whichBolt)
    return GetLightningColorB(whichBolt)
end

-- ===========================================================================

--- 'Set Lightning Effect Color' - Change color of
--- `Lightning` to (`Red` `Green` `Blue`) with `Alpha` alpha.
---
--- The color values are (Red, Green, Blue). Color and alpha values are expected in the range of 0
--- to 1. A lightning effect with 0 alpha is completely invisible.
---
--- **Patch:** 1.17a.
---
---@see SetLightningColor use native instead.
---@param whichBolt lightning = `GetLastCreatedLightningBJ()`. Lightning.
---@param r number = `1`. Red.
---@param g number = `1`. Green.
---@param b number = `1`. Blue.
---@param a number = `1`. Alpha.
---@return boolean
function SetLightningColorBJ(whichBolt, r, g, b, a)
    return SetLightningColor(whichBolt, r, g, b, a)
end

-- ===========================================================================

--- 'Last Created Lightning Effect' - Last created lightning effect.
---
--- **Patch:** 1.17a.
---@return lightning
function GetLastCreatedLightningBJ()
    return bj_lastCreatedLightning
end

-- ===========================================================================

--- 'Ability Effect Art Path' - Art path of `Ability`.`EffectType` (index `Index`).
---
--- This returns the model file path of an ability's effect art.
---
--- **Patch:** 1.17a.
---
---@see GetAbilityEffectById use native instead.
---@see GetAbilityEffect
---@param abilcode integer Ability.
---@param t effectType = `EFFECT_TYPE_EFFECT`. EffectType.
---@param index integer = `0`.
---@return string
function GetAbilityEffectBJ(abilcode, t, index)
    return GetAbilityEffectById(abilcode, t, index)
end

-- ===========================================================================

--- 'Ability Effect Sound Name' - Name of `Ability`.`SoundType`.
---
--- **Patch:** 1.17a.
---
---@see GetAbilitySoundById use native instead.
---@see GetAbilitySound
---@param abilcode integer Ability.
---@param t soundType = `SOUND_TYPE_EFFECT`. SoundType.
---@return string
function GetAbilitySoundBJ(abilcode, t)
    return GetAbilitySoundById(abilcode, t)
end

-- ===========================================================================

--- 'Terrain Cliff Level' - Terrain cliff level at `Location`.
---
--- Cliff level values start at zero.
---
--- **Note:** Walkable destructables add their effective cliff level to the terrain across their
--- pathing maps, i.e., if the terrain at some point without destructables has a cliff height of a
--- and the destructable covering that point has an effective cliff height of b, this function
--- returns a + b. If there are multiple walkable destructables intersecting at the requested point,
--- the function returns a + max(b1, b2, ...). If the declared cliff height of a destructable is
--- negative, it will have an effective cliff height of 0.
---
--- **Patch:** 1.07.
---
---@see GetTerrainCliffLevel
---@param where location = `GetRectCenter`. Location.
---@return integer
function GetTerrainCliffLevelBJ(where)
    return GetTerrainCliffLevel(GetLocationX(where), GetLocationY(where))
end

-- ===========================================================================

--- 'Terrain Type' - Terrain type at `Location`.
---
--- **Patch:** 1.18a.
---
---@see GetTerrainType
---@param where location = `GetRectCenter`. Location.
---@return integer
function GetTerrainTypeBJ(where)
    return GetTerrainType(GetLocationX(where), GetLocationY(where))
end

-- ===========================================================================

--- 'Terrain Variance' - Terrain variance at `Location`.
---
--- **Patch:** 1.18a.
---
---@see GetTerrainVariance
---@param where location = `GetRectCenter`. Location.
---@return integer
function GetTerrainVarianceBJ(where)
    return GetTerrainVariance(GetLocationX(where), GetLocationY(where))
end

-- ===========================================================================

--- 'Change Terrain Type' - Change terrain type at `Location` to `Terrain Type` using variation
--- `Variation` in an area of size `Area` and shape `Shape`.
---
--- Use a variation of -1 to generate random variations across the area.
---
--- **Patch:** 1.18a.
---
---@see SetTerrainType
---@param where location = `GetRectCenter`. Location.
---@param terrainType integer = `FourCC 'Ldrt'`. Terrain Type.
---@param variation integer = `-1`.
---@param area integer = `1`.
---@param shape integer = `0`.
function SetTerrainTypeBJ(where, terrainType, variation, area, shape)
    SetTerrainType(GetLocationX(where), GetLocationY(where), terrainType, variation, area, shape)
end

-- ===========================================================================

--- 'Terrain Pathing Is Off' - Terrain pathing at `Location` of type `Pathing Type` is off.
---
--- Terrain pathing is off if it is not pathable to the given pathing type.
--- For example, 'Buildability' is off if the pathing cell is unbuildable. Use
--- 'Environment - Turn Terrain Pathing On/Off' to change terrain pathing.
---
--- **Note:** Returns true if the pathingtype is *not* set, false if it *is* set.
---
--- **Patch:** 1.18a.
---
---@see IsTerrainPathable
---@param where location = `GetRectCenter`. Location.
---@param t pathingType = `PATHING_TYPE_WALKABILITY`. Pathing Type.
---@return boolean
function IsTerrainPathableBJ(where, t)
    return IsTerrainPathable(GetLocationX(where), GetLocationY(where), t)
end

-- ===========================================================================

--- 'Turn Terrain Pathing On/Off' - Set terrain pathing at `Location` of type `Pathing` to `On/Off`.
---
--- Turning pathing on causes the pathing cell to become pathable to the given type. For example,
--- turning 'Buildability' on makes the pathing cell buildable. This only affects pathing
--- restrictions caused by terrain (not doodads, units, etc.).
---
--- **Patch:** 1.18a.
---
---@see SetTerrainPathable
---@param where location = `GetRectCenter`. Location.
---@param t pathingType = `PATHING_TYPE_WALKABILITY`. Pathing.
---@param flag boolean = `true`. On/Off.
function SetTerrainPathableBJ(where, t, flag)
    SetTerrainPathable(GetLocationX(where), GetLocationY(where), t, flag)
end

-- ===========================================================================

--- 'Set Water Tinting Color' - Change water tinting color to
--- (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). 100% transparent water
--- is completely invisible. Use this for SD water, it also works on
--- HD and DE water but the override option is preferrable there.
---
--- **Bug:** In HD, the alpha setting seems to only affect the water surface.
---
--- **Note:** The default is 255 for all parameters.
---
--- **Patch:** 1.07.
---
---@see SetWaterBaseColor
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function SetWaterBaseColorBJ(red, green, blue, transparency)
    SetWaterBaseColor(PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Set HD Water Parameters' - Change HD water parameters override color to (`Red`%,
--- `Green`%, `Blue`%) with override `Override`. Change waves vertex displacement to
--- `Waves-Vertex-Displacement`, minimum opacity to `Min-Opacity`, maximum opacity to
--- `Max-Opacity`, reflectivity to `Reflectivity`, emissivity to `Emissivity`, edge
--- softness to `Edge-Softness`, waves normal map strength to `Wave-Normal-Map-Strength`
--- and environment map reflectivity to to `Environment-Map-Reflectivity`.
---
--- The color values are (Red, Green, Blue). Override set to off will disable the color behavior.
--- This only works on HD and DE water. To further update single parameters use the other actions.
---
--- **Patch:** 3.0.0.24268.
---
---@see SetHDWaterParamsEx
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
---@param override boolean = `true`.
---@param vertexDisplacement integer = `20`, lim: `[0,100]`. Waves-Vertex-Displacement.
---@param minOpacity integer = `0`, lim: `[0,100]`. Min-Opacity.
---@param maxOpacity integer = `100`, lim: `[0,100]`. Max-Opacity.
---@param reflectivity integer = `10`, lim: `[0,100]`.
---@param emissivity integer = `0`, lim: `[0,100]`.
---@param edgeSoftness integer = `50`, lim: `[0,100]`. Edge-Softness.
---@param waveStrength integer = `100`, lim: `[0,100]`. Wave-Normal-Map-Strength.
---@param envMapStrength integer = `100`, lim: `[0,100]`. Environment-Map-Reflectivity.
function SetHDWaterParamsExBJ(red, green, blue, override, vertexDisplacement, minOpacity, maxOpacity, reflectivity, emissivity, edgeSoftness, waveStrength, envMapStrength)
    SetHDWaterParamsEx(PercentTo255(red), PercentTo255(green), PercentTo255(blue), override, vertexDisplacement,
        minOpacity, maxOpacity, reflectivity, emissivity, edgeSoftness, waveStrength, envMapStrength)
end

-- ===========================================================================

--- 'Change HD Water Color Override' - Change HD water
--- override color to (`Red`%, `Green`%, `Blue`%).
---
--- The color values are (Red, Green, Blue). It will also automatically
--- enable the color override. This only works on HD and DE water. It will
--- override the tinting color set with Set Water Tinting Color action.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterColor
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
function BlzSetHDWaterColorBJ(red, green, blue)
    BlzSetHDWaterColor(PercentTo255(red), PercentTo255(green), PercentTo255(blue))
    BlzSetHDWaterColorOverride(true)
end

-- ===========================================================================

--- 'Enable HD Water Color Override' - Enable HD water color override.
---
--- It doesn't change the actual color values. This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterColorOverride
function BlzSetHDWaterColorOverrideBJ()
    BlzSetHDWaterColorOverride(true)
end

-- ===========================================================================

--- 'Disable HD Water Color Override' - Disable HD water color override.
---
--- It doesn't change the actual color values. This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
function BlzClearHDWaterColorOverrideBJ()
    BlzSetHDWaterColorOverride(false)
end

-- ===========================================================================

--- 'Change HD Water Waves Vertex Displacement' - Change HD water
--- waves vertex displacement to `Waves-Vertex-Displacement`.
---
--- This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterVertexDisplacement use native instead.
---@param vertexDisplacement integer = `20`, lim: `[0,100]`. Waves-Vertex-Displacement.
function BlzSetHDWaterVertexDisplacementBJ(vertexDisplacement)
    BlzSetHDWaterVertexDisplacement(vertexDisplacement)
end

-- ===========================================================================

--- 'Change HD Water Minimum Opacity' - Change HD water minimum opacity to `Min-Opacity`.
---
--- This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterMinOpacity use native instead.
---@param minOpacity integer lim: `[0,100]`. Min-Opacity.
function BlzSetHDWaterMinOpacityBJ(minOpacity)
    BlzSetHDWaterMinOpacity(minOpacity)
end

-- ===========================================================================

--- 'Change HD Water Maximum Opacity' - Change HD water maximum opacity to `Max-Opacity`.
---
--- This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterMaxOpacity use native instead.
---@param maxOpacity integer = `100`, lim: `[0,100]`. Max-Opacity.
function BlzSetHDWaterMaxOpacityBJ(maxOpacity)
    BlzSetHDWaterMaxOpacity(maxOpacity)
end

-- ===========================================================================

--- 'Change HD Water Reflectivity' - Change HD water reflectivity to `Reflectivity`.
---
--- This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterReflectivity use native instead.
---@param reflectivity integer = `10`, lim: `[0,100]`.
function BlzSetHDWaterReflectivityBJ(reflectivity)
    BlzSetHDWaterReflectivity(reflectivity)
end

-- ===========================================================================

--- 'Change HD Water Emissivity' - Change HD water emissivity to `Emissivity`.
---
--- This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterEmissivity use native instead.
---@param emissivity integer = `0`, lim: `[0,100]`.
function BlzSetHDWaterEmissivityBJ(emissivity)
    BlzSetHDWaterEmissivity(emissivity)
end

-- ===========================================================================

--- 'Change HD Water Edge Softness' - Change HD water edge sofness to `Edge-Softness`.
---
--- This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterEdgeSoftness use native instead.
---@param edgeSoftness integer = `50`, lim: `[0,100]`. Edge-Softness.
function BlzSetHDWaterEdgeSoftnessBJ(edgeSoftness)
    BlzSetHDWaterEdgeSoftness(edgeSoftness)
end

-- ===========================================================================

--- 'Change HD Water Wave Normal Map Strength' - Change HD water
--- waves normal map strength to `Waves-Normal-Map-Strength`.
---
--- This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterWaveStrength use native instead.
---@param waveStrength integer = `100`, lim: `[0,100]`. Waves-Normal-Map-Strength.
function BlzSetHDWaterWaveStrengthBJ(waveStrength)
    BlzSetHDWaterWaveStrength(waveStrength)
end

-- ===========================================================================

--- 'Change HD Water Environment Map Reflectivity' - Change HD water
--- environment map reflectivity to `Environment-Map-Reflectivity`.
---
--- This only works on HD and DE water.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetHDWaterEnvMapStrength use native instead.
---@param envMapStrengthy integer = `100`, lim: `[0,100]`. Environment-Map-Reflectivity.
function BlzSetHDWaterEnvMapStrengthBJ(envMapStrengthy)
    BlzSetHDWaterEnvMapStrength(envMapStrengthy)
end

-- ===========================================================================

---@see CreateFogModifierRect
---@param whichPlayer player = `Player(0)`.
---@param whichFogState fogState = `FOG_OF_WAR_VISIBLE`. Determines what type of fog the area is being modified to. See `fogstate` for type explanation.
---@param r rect = `GetPlayableMapRect()`. The rect where the fog is.
---@param afterUnits boolean = `false`. Will determine whether or not units in that area will be masked by the fog. If it is set to true and the fogstate is masked, it will hide all the units in the fog modifier's radius and mask the area. If set to false, it will only mask the areas that are not visible to the units.
---@return fogmodifier
function CreateFogModifierRectSimple(whichPlayer, whichFogState, r, afterUnits)
    bj_lastCreatedFogModifier = CreateFogModifierRect(whichPlayer, whichFogState, r, true, afterUnits)
    return bj_lastCreatedFogModifier
end

-- ===========================================================================

---@see CreateFogModifierRadiusLoc
---@param whichPlayer player = `Player(0)`.
---@param whichFogState fogState = `FOG_OF_WAR_VISIBLE`. Determines what type of fog the area is being modified to. See `fogstate` for type explanation.
---@param center location = `GetRectCenter`. The location where the fog modifier begins.
---@param radius number = `512`, lim: `[0,)`. Determines the extent that the fog travels (expanding from the location `center`).
---@param afterUnits boolean = `false`. Will determine whether or not units in that area will be masked by the fog. If it is set to true and the `fogstate` is masked, it will hide all the units in the fog modifier's radius and mask the area. If set to false, it will only mask the areas that are not visible to the units.
---@return fogmodifier
function CreateFogModifierRadiusLocSimple(whichPlayer, whichFogState, center, radius, afterUnits)
    bj_lastCreatedFogModifier = CreateFogModifierRadiusLoc(whichPlayer, whichFogState, center, radius, true, afterUnits)
    return bj_lastCreatedFogModifier
end

-- ===========================================================================

--- 'Create Visibility Modifier Region' - Create an initially `Enabled/Disabled` visibility modifier
--- for `Player` emitting `Visibility State` across `Region`.
---
--- Version of CreateFogModifierRect that assumes use of sharedVision
--- and gives the option of immediately enabling the modifier, so that
--- triggers can default to modifiers that are immediately enabled.
---
---@see CreateFogModifierRect
---@param enabled boolean = `true`. Enabled/Disabled.
---@param whichPlayer player = `Player(0)`. Player.
---@param whichFogState fogState = `FOG_OF_WAR_VISIBLE`. Determines what type of fog the area is being modified to. See `fogstate` for type explanation.
---@param r rect = `GetPlayableMapRect()`. Region.
---@return fogmodifier
function CreateFogModifierRectBJ(enabled, whichPlayer, whichFogState, r)
    bj_lastCreatedFogModifier = CreateFogModifierRect(whichPlayer, whichFogState, r, true, false)
    if enabled then
        FogModifierStart(bj_lastCreatedFogModifier)
    end
    return bj_lastCreatedFogModifier
end

-- ===========================================================================

--- 'Create Visibility Modifier Circle' - Create an initially `Enabled/Disabled` visibility modifier
--- for `Player` emitting `Visibility State` from `Point` to a radius of `Radius`.
---
--- Version of CreateFogModifierRadius that assumes use of sharedVision
--- and gives the option of immediately enabling the modifier, so that
--- triggers can default to modifiers that are immediately enabled.
---
---@see CreateFogModifierRadiusLoc
---@param enabled boolean = `true`. Enabled/Disabled.
---@param whichPlayer player = `Player(0)`. Player.
---@param whichFogState fogState = `FOG_OF_WAR_VISIBLE`. Determines what type of fog the area is being modified to. See `fogstate` for type explanation.
---@param center location = `GetRectCenter`. Point.
---@param radius number = `512`, lim: `[0,)`. Determines the extent that the fog travels (expanding from the location `center`).
---@return fogmodifier
function CreateFogModifierRadiusLocBJ(enabled, whichPlayer, whichFogState, center, radius)
    bj_lastCreatedFogModifier = CreateFogModifierRadiusLoc(whichPlayer, whichFogState, center, radius, true, false)
    if enabled then
        FogModifierStart(bj_lastCreatedFogModifier)
    end
    return bj_lastCreatedFogModifier
end

-- ===========================================================================

--- 'Last Created Visibility Modifier' - Last created visibility modifier.
---
--- This is the last visibility modifier created via a
--- 'Visibility - Create Visibility Modifier' trigger action.
---@return fogmodifier
function GetLastCreatedFogModifier()
    return bj_lastCreatedFogModifier
end

-- ===========================================================================

--- 'Enable Fog Of War' - Enable fog of war.
---
--- **Note:** "Fog" is explained in `fogstate`.
---
---@see FogEnable
function FogEnableOn()
    FogEnable(true)
end

-- ===========================================================================

--- 'Disable Fog Of War' - Disable fog of war.
function FogEnableOff()
    FogEnable(false)
end

-- ===========================================================================

--- 'Enable Black Mask' - Enable black mask.
---
--- **Note:** "Fog mask" is explained in `fogstate`.
---
---@see FogMaskEnable
function FogMaskEnableOn()
    FogMaskEnable(true)
end

-- ===========================================================================

--- 'Disable Black Mask' - Disable black mask.
function FogMaskEnableOff()
    FogMaskEnable(false)
end

-- ===========================================================================

--- 'Turn Day/Night Cycle On/Off' - Turn the day/night cycle `On/Off`.
---
---@see SuspendTimeOfDay
---@param flag boolean = `false`. On/Off.
function UseTimeOfDayBJ(flag)
    SuspendTimeOfDay(not flag)
end

-- ===========================================================================

--- 'Set Fog' - Set fog to style `Style`, z-start `Z-Start`, z-end
--- `Z-End`, density `Density` and color (`Red`%, `Green`%, `Blue`%).
---
--- The color values are (Red, Green, Blue). This version is kept for
--- retrocompatibility, using the single parameters actions is recommended.
---
---@see SetTerrainFogEx
---@param style integer = `0`.
---@param zstart number = `1000`, lim: `[0,)`. Z-Start.
---@param zend number = `8000`, lim: `[0,)`. Z-End.
---@param density number = `0`, lim: `[0,)`.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
function SetTerrainFogExBJ(style, zstart, zend, density, red, green, blue)
    SetTerrainFogEx(style, zstart, zend, density, red * 0.01, green * 0.01, blue * 0.01)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---
---@see SetTerrainFogExV
---@param style integer
---@param zstart number
---@param zend number
---@param density number
---@param heightStart number
---@param heightEnd number
---@param linearStart number
---@param linearEnd number
---@param red number
---@param green number
---@param blue number
function SetTerrainFogExVBJ(style, zstart, zend, density, heightStart, heightEnd, linearStart, linearEnd, red, green, blue)
    SetTerrainFogExV(style, zstart, zend, density, heightStart, heightEnd, linearStart, linearEnd, red * 0.01,
        green * 0.01, blue * 0.01)
end

-- ===========================================================================

--- 'Set Fog Style' - Set fog style to `Style`.
---
--- Not all styles are compatible with all parameters, refer to the Map Options menu.
---
--- **Patch:** 3.0.1.24323 (historic: introduced in 3.0.0.24268,
--- but changed function signature to take integer).
---
---@see BlzSetTerrainFogStyle
---@param style integer = `0`.
function BlzSetTerrainFogStyleBJ(style)
    BlzSetTerrainFogStyle(ConvertFogStyle(style))
end

-- ===========================================================================

--- 'Set Fog Z-Start' - Set fog z-start to `Z-Start`.
---
--- It applies only to styles Linear, Height and New Exponential.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogZStart use native instead.
---@param zStart number = `1000`, lim: `[0,)`. Z-Start.
function BlzSetTerrainFogZStartBJ(zStart)
    BlzSetTerrainFogZStart(zStart)
end

-- ===========================================================================

--- 'Set Fog Z-End' - Set fog z-end to `Z-End`.
---
--- It applies only to styles Linear, Height and New Exponential.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogZEnd use native instead.
---@param zEnd number = `8000`, lim: `[0,)`. Z-End.
function BlzSetTerrainFogZEndBJ(zEnd)
    BlzSetTerrainFogZEnd(zEnd)
end

-- ===========================================================================

--- 'Set Fog Density' - Set fog density to `Density`.
---
--- It applies only to styles Exponential and New Explonential.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogDensity use native instead.
---@param density number = `0`, lim: `[0,)`.
function BlzSetTerrainFogDensityBJ(density)
    BlzSetTerrainFogDensity(density)
end

-- ===========================================================================

--- 'Set Fog Height-Start' - Set fog height-start to `Height-Start`.
---
--- It applies only to style Height.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogHeightStart use native instead.
---@param heightStart number = `0`, lim: `[0,)`. Height-Start.
function BlzSetTerrainFogHeightStartBJ(heightStart)
    BlzSetTerrainFogHeightStart(heightStart)
end

-- ===========================================================================

--- 'Set Fog Height-End' - Set fog height-end to `Height-End`.
---
--- It applies only to style Height.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogHeightEnd use native instead.
---@param heightEnd number = `0`, lim: `[0,)`. Height-End.
function BlzSetTerrainFogHeightEndBJ(heightEnd)
    BlzSetTerrainFogHeightEnd(heightEnd)
end

-- ===========================================================================

--- 'Set Fog Linear-Start' - Set fog linear-start to `Linear-Start`.
---
--- It applies only to style Height.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogLinearStart use native instead.
---@param linearStart number = `10000`, lim: `[0,)`. Linear-Start.
function BlzSetTerrainFogLinearStartBJ(linearStart)
    BlzSetTerrainFogLinearStart(linearStart)
end

-- ===========================================================================

--- 'Set Fog Linear-End' - Set fog linear-end to `Linear-End`.
---
--- It applies only to style Height.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogLinearEnd use native instead.
---@param linearEnd number = `10000`, lim: `[0,)`. Linear-End.
function BlzSetTerrainFogLinearEndBJ(linearEnd)
    BlzSetTerrainFogLinearEnd(linearEnd)
end

-- ===========================================================================

--- 'Set Fog Max Opacity' - Set fog linear density to `Linear-Density`.
---
--- It applies to all styles.
---
--- It refers to max opacity.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogMaxLinearDensity use native instead.
---@param maxLinearDensity number = `0`, lim: `[0,)`. Linear-Density.
function BlzSetTerrainFogMaxLinearDensityBJ(maxLinearDensity)
    BlzSetTerrainFogMaxLinearDensity(maxLinearDensity)
end

-- ===========================================================================

--- 'Set Fog Draw Over Sky' - Set fog draw over sky to `Draw-Over-Sky`.
---
--- It will cover the skybox with the fog. It applies to all styles.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogDrawOverSky use native instead.
---@param drawOverSky boolean = `false`. Draw-Over-Sky.
function BlzSetTerrainFogDrawOverSkyBJ(drawOverSky)
    BlzSetTerrainFogDrawOverSky(drawOverSky)
end

-- ===========================================================================

--- 'Set Fog Color' - Set fog color to (`Red`%, `Green`%, `Blue`%).
---
--- The color values are (Red, Green, Blue). It applies to all styles.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzSetTerrainFogColor
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
function BlzSetTerrainFogColorBJ(red, green, blue)
    BlzSetTerrainFogColor(red * 0.01, green * 0.01, blue * 0.01)
end

-- ===========================================================================

--- 'Reset Fog' - Reset fog to default values.
---
---@see ResetTerrainFog use native instead.
function ResetTerrainFogBJ()
    ResetTerrainFog()
end

-- ===========================================================================

--- 'Play Animation For Doodads In Circle' - Play the `Animation Name`
--- animation for all doodads of type `Doodad Type` within `Radius` of `Point`.
---
--- Special animation names: 'show', 'hide', 'soundon', 'soundoff'.
---
--- **Bug:** If animName is null and there is at least one target, the game will crash.
---
--- **Note:** Only doodads whose origin is within the radius distance of the point are considered.
---
--- **Note:** There are the special values "hide" and "show" for animName, which will hide
--- respectively show the doodad. When a doodad is hidden this way, its animation will pause at the
--- current time frame. Re-showing the doodad resumes the animation.
---
--- **Note:** The animName parameter also accepts "soundon" and "soundoff" to enable
--- or disable the doodad’s sound, respectively, without affecting the animation.
--- Using "soundon" after "soundoff" will restart the sound from the beginning.
---
--- **Note:** If a target does not have an animation identified by animName (and it's not one of the
--- special animation names either), it will play its first declared animation instead.
---
--- **Note:** If animRandom is true and the picked animation is looped,
--- it will freshly re-pick from the set when an animation ends.
---
---@see SetDoodadAnimation
---@param animName string = `"death"`. String identifier of the animation that should be played. See `SetUnitAnimation` for the list of available tokens and the rules used to look up an `whichAnimation`. The behavior is similar, except this function supports a set of hardcoded magic strings (see notes below) instead of token combinations. Also, substrings that are not recognized as tokens are ignored, rather than being replaced with `"stand"`. Because of the internal match/mismatch logic, if the argument contains no valid tokens, the function may select an animation with an arbitrary name (also containing no recognized tokens) as the best match, even over animations that do have valid tokens. For example, if the model has two animations named `"Stand"` (name contains one recognizable token, see list above) and `"Something"` (an arbitrary name that does not contain recognizable tokens), and you use "Something" as animName, the "Something" animation will be set. However, this does not mean the function can match arbitrary words, it’s just a side effect of matching algorithm.
---@param doodadID integer The type of the doodad that should be affected.
---@param radius number = `128`. Maximum pick distance from the point.
---@param center location = `GetRectCenter`. Point.
function SetDoodadAnimationBJ(animName, doodadID, radius, center)
    SetDoodadAnimation(GetLocationX(center), GetLocationY(center), radius, doodadID, false, animName, false)
end

-- ===========================================================================

--- 'Play Animation For Doodads In Region' - Play the `Animation Name`
--- animation for all doodads of type `Doodad Type` within `Rect`.
---
--- Special animation names: 'show', 'hide', 'soundon', 'soundoff'.
---
--- **Note:** Only doodads whose *origin* is in the rect are considered targets.
---
--- **Note:** The animation won't play for an observer until they
--- have sight visibility of the doodad, at which point it will play.
---
---@see SetDoodadAnimationRect
---@param animName string = `"death"`. Animation Name.
---@param doodadID integer Only select doodads of the given type ID (rawcode).
---@param r rect = `GetPlayableMapRect()`. The rect wherein doodads should play an animation.
function SetDoodadAnimationRectBJ(animName, doodadID, r)
    SetDoodadAnimationRect(r, doodadID, animName, false)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---
---@see BlzSetSingleDoodadAnimation
---@param animName string
---@param index integer
function BlzSetSingleDoodadAnimationBJ(animName, index)
    BlzSetSingleDoodadAnimation(index, animName, false)
end

-- ===========================================================================

--- 'Add/Remove Unit Animation Tag' - `Add/Remove` the `Tag` animation tag to `Unit`.
---
---@see AddUnitAnimationProperties use native instead.
---@param add boolean = `true`. Add/Remove.
---@param animProperties string = `"gold"`. Tag.
---@param whichUnit unit Unit.
function AddUnitAnimationPropertiesBJ(add, animProperties, whichUnit)
    AddUnitAnimationProperties(whichUnit, animProperties, add)
end

-- ===========================================================================

--- 'Set Doodads Team Color In Circle' - Set to team color `Color`
--- all doodads of type `Doodad Type` within `Radius` of `Point`.
---
--- The doodad model has to support team color.
---
--- **Patch:** 3.0.0.24268.
---
---@see SetDoodadColor
---@param color playerColor = `PLAYER_COLOR_RED`.
---@param doodadID integer Doodad Type.
---@param radius number = `128`.
---@param center location = `GetRectCenter`. Point.
function SetDoodadColorBJ(color, doodadID, radius, center)
    SetDoodadColor(GetLocationX(center), GetLocationY(center), radius, doodadID, false, color)
end

-- ===========================================================================

--- 'Set Doodads Team Color In Region' - Set to team color
--- `Color` all doodads of type `Doodad Type` within `Rect`.
---
--- The doodad model has to support team color.
---
--- **Patch:** 3.0.0.24268.
---
---@see SetDoodadColorRect use native instead.
---@param color playerColor = `PLAYER_COLOR_RED`.
---@param doodadID integer Doodad Type.
---@param r rect = `GetPlayableMapRect()`. Rect.
function SetDoodadColorRectBJ(color, doodadID, r)
    SetDoodadColorRect(r, doodadID, color)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---
---@see BlzSetSingleDoodadColor use native instead.
---@param color playerColor
---@param index integer
function BlzSetSingleDoodadColorBJ(color, index)
    BlzSetSingleDoodadColor(index, color)
end

-- ===========================================================================

--- 'Show Glow' - Show `Unit` hero glow popcorn particle effect.
---
--- If the hero glow is not present in the unit model, it does nothing.
---
--- **Patch:** 3.0.0.24268.
---
---@see AllowHeroGlowOnUnit use native instead.
---@param whichUnit unit = `GetLastCreatedUnit()`. Unit.
function AllowHeroGlowOnUnitBJ(whichUnit)
    AllowHeroGlowOnUnit(whichUnit)
end

-- ===========================================================================

--- 'Hide Glow' - Hide `Unit` hero glow popcorn particle effect.
---
--- If the hero glow is not present in the unit model, it does nothing.
---
--- **Patch:** 3.0.0.24268.
---
---@see DisallowHeroGlowOnUnit use native instead.
---@param whichUnit unit = `GetLastCreatedUnit()`. Unit.
function DisallowHeroGlowOnUnitBJ(whichUnit)
    DisallowHeroGlowOnUnit(whichUnit)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
function ToggleHeroGlowOnAllUnitsBJEnum()
    if bj_HeroGlowAllUnitsFlag then
        AllowHeroGlowOnUnit(GetEnumUnit())
    else
        DisallowHeroGlowOnUnit(GetEnumUnit())
    end
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---
---@see AllowHeroGlowOnAllUnitsBJ
---@param allow boolean = `true`.
function ToggleHeroGlowOnAllUnitsBJ(allow)
    local index
    local indexPlayer
    local g

    bj_HeroGlowAllUnitsFlag = allow
    g = CreateGroup()
    index = 0
    while true do
        indexPlayer = Player(index)

        --  Enumerate and allow/disallow glow on every unit owned by the player.
        GroupEnumUnitsOfPlayer(g, indexPlayer, nil)
        ForGroup(g, ToggleHeroGlowOnAllUnitsBJEnum)
        GroupClear(g)

        index = index + 1
        if index == bj_MAX_PLAYER_SLOTS then break end
    end
    DestroyGroup(g)
end

-- ===========================================================================

--- 'Show Glow On All Units' - Show hero glow popcorn particle effect on all units.
---
--- If the hero glow is not present in the unit model, it does nothing.
---
--- **Patch:** 3.0.0.24268.
---
---@see ToggleHeroGlowOnAllUnitsBJ
function AllowHeroGlowOnAllUnitsBJ()
    ToggleHeroGlowOnAllUnitsBJ(true)
end

-- ===========================================================================

--- 'Hide Glow On All Units' - Hide hero glow popcorn particle effect on all units.
---
--- If the hero glow is not present in the unit model, it does nothing.
---
--- **Patch:** 3.0.0.24268.
function DisallowHeroGlowOnAllUnitsBJ()
    ToggleHeroGlowOnAllUnitsBJ(false)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---
---@see HeroGlowIsAllowedOnUnit use native instead.
---@param whichUnit unit
---@return boolean
function HeroGlowIsAllowedOnUnitBJ(whichUnit)
    return HeroGlowIsAllowedOnUnit(whichUnit)
end

-- ===========================================================================

--- 'Create' - Create an image using `Image` of size `Size`
--- at `Point` with Z offset `Z` using image type `Type`.
---
--- Use 'Image - Change Render Always State' to toggle display of this image. By default, images are
--- not rendered. The point specified is used as the bottom-left corner of the image. Images need an
--- alpha channel in order to be displayed properly.
---
--- **Patch:** 1.18a.
---
---@see CreateImage
---@param file string = `"ReplaceableTextures\\Splats\\AuraRune9b.blp"`. The path to the image. The image itself should have its border alpha-ed out completely. If an invalid path is specified CreateImage returns image(-1).
---@param size number = `256`. The z-dimensions of the image.
---@param where location = `GetRectCenter`. Point.
---@param zOffset number = `0`. The z-cooridnate of where to create the image.
---@param imageType integer = `2`. Working values range from 1 to 4 (4 and 1 included). Using 0 causes CreateImage to return image(-1). Every other value will simply cause WC3 to not display the image. imageTypes also influence the order in which images are drawn above one another: | Value | Name | Description | |-------|----------------|-------------| | 1 | Selection | Drawn above all other imageTypes. | | 2 | Indicator | Drawn above imageType 4, but below 1 and 3. | | 3 | Occlusion Mask | Drawn above imageType 4 and 2 and below imageType 1. | | 4 | Ubersplat | Drawn below every other type. Images of this type are additionally affected by time of day and the fog of war (only for tinting). | Multiple images with the same type are drawn in their order of creation, meaning that the image created first is drawn below the image created after.
---@return image
function CreateImageBJ(file, size, where, zOffset, imageType)
    bj_lastCreatedImage = CreateImage(file, size, size, size, GetLocationX(where), GetLocationY(where), zOffset, 0, 0,
        0, imageType)
    return bj_lastCreatedImage
end

-- ===========================================================================

--- 'Show/Hide' - `Show/Hide` `Image`.
---
--- **Patch:** 1.18a.
---
---@see ShowImage use native instead.
---@param flag boolean = `true`. Show/Hide.
---@param whichImage image = `GetLastCreatedImage()`. Image.
function ShowImageBJ(flag, whichImage)
    ShowImage(whichImage, flag)
end

-- ===========================================================================

--- 'Change Position' - Change the position of `Image` to `Position` with Z offset `Z`.
---
--- The point specified is used as the bottom-left corner of the image.
---
--- The only difference: takes a location instead of X, Y coordinates.
---
--- **Patch:** 1.18a.
---
---@see SetImagePosition
---@param whichImage image = `GetLastCreatedImage()`. Image.
---@param where location = `GetRectCenter`. Position.
---@param zOffset number = `0`. Z.
function SetImagePositionBJ(whichImage, where, zOffset)
    SetImagePosition(whichImage, GetLocationX(where), GetLocationY(where), zOffset)
end

-- ===========================================================================

--- 'Change Color' - Change the color of `Image` to (`Red`%,
--- `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
--- Similar to SetImageColor, however this takes 0-100
--- values as percent for colors. Alpha channel=(100-alpha).
---
--- **Patch:** 1.18a.
---
---@see SetImageColor
---@param whichImage image = `GetLastCreatedImage()`. Image.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
---@param alpha number = `0`. Transparency.
function SetImageColorBJ(whichImage, red, green, blue, alpha)
    SetImageColor(whichImage, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - alpha))
end

-- ===========================================================================

--- 'Last Created Image' - Last created image.
---
--- **Patch:** 1.18a.
---@return image
function GetLastCreatedImage()
    return bj_lastCreatedImage
end

-- ===========================================================================

--- 'Create' - Create ubersplat at `Location` of type `Type` with color
--- (`Red`%, `Green`%, `Blue`%) and `Transparency`% transparency
--- (`Enable/Disable` paused state, `Enble/Disable` skipping birth time).
---
--- The color values are (Red, Green, Blue). A 100% transparent color is
--- completely invisible. Use 'Ubersplat - Change Render Always State' to
--- toggle display of this ubersplat. By default, ubersplats are not rendered.
---
--- **Patch:** 1.18a.
---
---@see CreateUbersplat
---@param where location = `GetRectCenter`. Location.
---@param name string = `"NGOL"`. Type.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
---@param alpha number = `0`. Transparency.
---@param forcePaused boolean = `false`. Enable/Disable.
---@param noBirthTime boolean = `false`. Enble/Disable.
---@return ubersplat
function CreateUbersplatBJ(where, name, red, green, blue, alpha, forcePaused, noBirthTime)
    bj_lastCreatedUbersplat = CreateUbersplat(GetLocationX(where), GetLocationY(where), name, PercentTo255(red),
        PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - alpha), forcePaused, noBirthTime)
    return bj_lastCreatedUbersplat
end

-- ===========================================================================

--- 'Show/Hide' - `Show/Hide` `Ubersplat`.
---
--- **Patch:** 1.18a.
---
---@see ShowUbersplat use native instead.
---@param flag boolean = `true`. Show/Hide.
---@param whichSplat ubersplat = `GetLastCreatedUbersplat()`. Ubersplat.
function ShowUbersplatBJ(flag, whichSplat)
    ShowUbersplat(whichSplat, flag)
end

-- ===========================================================================

--- 'Last Created Ubersplat' - Last created ubersplat.
---
--- **Patch:** 1.18a.
---@return ubersplat
function GetLastCreatedUbersplat()
    return bj_lastCreatedUbersplat
end

-- ===========================================================================

--- 'Last Created Minimap Icon' - Last created minimap icon.
---
--- This is the last minimap icon created via a Create Minimap Icon trigger action.
---
--- **Patch:** 1.32.0.13369.
---@return minimapicon
function GetLastCreatedMinimapIcon()
    return bj_lastCreatedMinimapIcon
end

-- ===========================================================================

--- 'Create Minimap Icon On Unit' - Create Minimap Icon on `Unit` of color (`Red`, `Green`, `Blue`)
--- using `Model File` and fog visibility `Hidden in Fog`.
---
--- **Patch:** 1.32.0.13369.
---
---@see CreateMinimapIconOnUnit use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param red integer = `255`.
---@param green integer = `255`.
---@param blue integer = `255`.
---@param pingPath string Model File.
---@param fogVisibility fogState = `FOG_OF_WAR_MASKED`. Hidden in Fog.
---@return minimapicon
function CreateMinimapIconOnUnitBJ(whichUnit, red, green, blue, pingPath, fogVisibility)
    bj_lastCreatedMinimapIcon = CreateMinimapIconOnUnit(whichUnit, red, green, blue, pingPath, fogVisibility)
    return bj_lastCreatedMinimapIcon
end

-- ===========================================================================

--- 'Create Minimap Icon At Point' - Create Minimap Icon at `Location` of color (`Red`, `Green`,
--- `Blue`) using `Model File` and fog visibility `Hidden in Fog`.
---
--- **Patch:** 1.32.0.13369.
---
---@see CreateMinimapIconAtLoc use native instead.
---@param where location Location.
---@param red integer = `255`.
---@param green integer = `255`.
---@param blue integer = `255`.
---@param pingPath string Model File.
---@param fogVisibility fogState = `FOG_OF_WAR_MASKED`. Hidden in Fog.
---@return minimapicon
function CreateMinimapIconAtLocBJ(where, red, green, blue, pingPath, fogVisibility)
    bj_lastCreatedMinimapIcon = CreateMinimapIconAtLoc(where, red, green, blue, pingPath, fogVisibility)
    return bj_lastCreatedMinimapIcon
end

-- ===========================================================================

--- 'Create Minimap Icon' - Create Minimap Icon at (`X`, `Y`) of color (`Red`, `Green`, `Blue`)
--- using `Model File` and fog visibility `Hidden in Fog`.
---
--- **Patch:** 1.32.0.13369.
---
---@see CreateMinimapIcon use native instead.
---@param x number
---@param y number
---@param red integer = `255`.
---@param green integer = `255`.
---@param blue integer = `255`.
---@param pingPath string Model File.
---@param fogVisibility fogState Hidden in Fog.
---@return minimapicon
function CreateMinimapIconBJ(x, y, red, green, blue, pingPath, fogVisibility)
    bj_lastCreatedMinimapIcon = CreateMinimapIcon(x, y, red, green, blue, pingPath, fogVisibility)
    return bj_lastCreatedMinimapIcon
end

-- ===========================================================================

--- 'Create Minimap Icon On Unit' - Create campaign
--- quest minimap icon on `Unit` using `Style` style.
---
--- **Patch:** 1.32.0.13369.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param style campIconStyle = `bj_CAMPPINGSTYLE_BONUS`.
function CampaignMinimapIconUnitBJ(whichUnit, style)
    local red
    local green
    local blue
    local path
    if (style == bj_CAMPPINGSTYLE_PRIMARY) then
        --  green
        red = 255
        green = 0
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestObjectivePrimary")
    elseif (style == bj_CAMPPINGSTYLE_PRIMARY_GREEN) then
        --  green
        red = 0
        green = 255
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestObjectivePrimary")
    elseif (style == bj_CAMPPINGSTYLE_PRIMARY_RED) then
        --  green
        red = 255
        green = 0
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestObjectivePrimary")
    elseif (style == bj_CAMPPINGSTYLE_BONUS) then
        --  yellow
        red = 255
        green = 255
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestObjectiveBonus")
    elseif (style == bj_CAMPPINGSTYLE_TURNIN) then
        --  yellow
        red = 255
        green = 255
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestTurnIn")
    elseif (style == bj_CAMPPINGSTYLE_BOSS) then
        --  red
        red = 255
        green = 0
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestBoss")
    elseif (style == bj_CAMPPINGSTYLE_CONTROL_ALLY) then
        --  green
        red = 0
        green = 255
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestControlPoint")
    elseif (style == bj_CAMPPINGSTYLE_CONTROL_NEUTRAL) then
        --  white
        red = 255
        green = 255
        blue = 255
        path = SkinManagerGetLocalPath("MinimapQuestControlPoint")
    elseif (style == bj_CAMPPINGSTYLE_CONTROL_ENEMY) then
        --  red
        red = 255
        green = 0
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestControlPoint")
    end
    CreateMinimapIconOnUnitBJ(whichUnit, red, green, blue, path, FOG_OF_WAR_MASKED)
    SetMinimapIconOrphanDestroy(bj_lastCreatedMinimapIcon, true)
end

-- ===========================================================================

--- 'Create Minimap Icon At Point' - Create campaign
--- quest minimap icon at `Location` using `Style` style.
---
--- **Patch:** 1.32.0.13369.
---@param where location Location.
---@param style campIconStyle = `bj_CAMPPINGSTYLE_BONUS`.
function CampaignMinimapIconLocBJ(where, style)
    local red
    local green
    local blue
    local path
    if (style == bj_CAMPPINGSTYLE_PRIMARY) then
        --  green (different from the unit version)
        red = 0
        green = 255
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestObjectivePrimary")
    elseif (style == bj_CAMPPINGSTYLE_PRIMARY_GREEN) then
        --  green (different from the unit version)
        red = 0
        green = 255
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestObjectivePrimary")
    elseif (style == bj_CAMPPINGSTYLE_PRIMARY_RED) then
        --  green (different from the unit version)
        red = 255
        green = 0
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestObjectivePrimary")
    elseif (style == bj_CAMPPINGSTYLE_BONUS) then
        --  yellow
        red = 255
        green = 255
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestObjectiveBonus")
    elseif (style == bj_CAMPPINGSTYLE_TURNIN) then
        --  yellow
        red = 255
        green = 255
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestTurnIn")
    elseif (style == bj_CAMPPINGSTYLE_BOSS) then
        --  red
        red = 255
        green = 0
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestBoss")
    elseif (style == bj_CAMPPINGSTYLE_CONTROL_ALLY) then
        --  green
        red = 0
        green = 255
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestControlPoint")
    elseif (style == bj_CAMPPINGSTYLE_CONTROL_NEUTRAL) then
        --  white
        red = 255
        green = 255
        blue = 255
        path = SkinManagerGetLocalPath("MinimapQuestControlPoint")
    elseif (style == bj_CAMPPINGSTYLE_CONTROL_ENEMY) then
        --  red
        red = 255
        green = 0
        blue = 0
        path = SkinManagerGetLocalPath("MinimapQuestControlPoint")
    end
    CreateMinimapIconAtLocBJ(where, red, green, blue, path, FOG_OF_WAR_MASKED)
end

-- ***************************************************************************
-- *
-- *  Sound Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Play Sound' - Play `Sound`.
---
--- Sounds cannot be played at map initialization. Use the Sound Editor to create sound variables
--- and set their fade rates. Note that a 3D sound must be positioned to be played.
---
--- Starts the sound.
---
--- **Note:** You can only play the same sound handle once.
---
--- **Note:** You can only play 16 sounds in general.
---
--- **Note:** Sounds of the same filepath (on different sound handles) must
--- have a delay of at least 0.1 seconds inbetween them to be played. You can
--- overcome this by starting one earlier and then using `SetSoundPosition`.
---
---@see StartSound
---@see PlaySound
---@param soundHandle sound? = `nil`. Sound.
function PlaySoundBJ(soundHandle)
    bj_lastPlayedSound = soundHandle
    if (soundHandle ~= nil) then
        StartSound(soundHandle)
    end
end

-- ===========================================================================

--- 'Stop Sound' - Stop `Sound` `After Fading/Immediately`.
---
---@see StopSound
---@param soundHandle sound The sound to stop.
---@param fadeOut boolean = `true`. turns down the volume with `fadeOutRate` as stated in constructor.
function StopSoundBJ(soundHandle, fadeOut)
    StopSound(soundHandle, false, fadeOut)
end

-- ===========================================================================

--- 'Set Sound Volume' - Set volume of `Sound` to `Volume`%.
---
---@see SetSoundVolume
---@param soundHandle sound which sound.
---@param volumePercent number = `100`, lim: `[0,100]`. Volume.
function SetSoundVolumeBJ(soundHandle, volumePercent)
    SetSoundVolume(soundHandle, PercentToInt(volumePercent, 127))
end

-- ===========================================================================

--- 'Skip To Sound Offset' - Skip to `Offset` seconds from the start of `Sound`.
---
--- This should only be used on sounds that are currently
--- playing. This should not be used on 3D sounds.
---
--- **Note:** Must be called immediately after calling `StartSound`.
---
--- **Patch:** 1.07.
---
---@see SetSoundPlayPosition
---@param newOffset number = `0`, lim: `[0,)`. Offset.
---@param soundHandle sound Sound.
function SetSoundOffsetBJ(newOffset, soundHandle)
    SetSoundPlayPosition(soundHandle, R2I(newOffset * 1000))
end

-- ===========================================================================

--- 'Set Sound Cutoff Distance' - Set cutoff distance of `Sound` to `Distance`.
---
---@see SetSoundDistanceCutoff use native instead.
---@param soundHandle sound Sound.
---@param cutoff number Distance.
function SetSoundDistanceCutoffBJ(soundHandle, cutoff)
    SetSoundDistanceCutoff(soundHandle, cutoff)
end

-- ===========================================================================

--- 'Set Sound Pitch' - Set pitch of `Sound` to `Pitch`.
---
---@see SetSoundPitch use native instead.
---@param soundHandle sound Sound.
---@param pitch number
function SetSoundPitchBJ(soundHandle, pitch)
    SetSoundPitch(soundHandle, pitch)
end

-- ===========================================================================

--- 'Set 3D Sound Position' - Set position of `3D Sound` to `Point` with Z offset `Z`.
---
--- This should only be used on sounds that have the '3D Sound' flag set in the Sound Editor.
---
--- **Note:** This call is only valid if the sound was created with 3d enabled.
---
---@see SetSoundPosition
---@param soundHandle sound 3D Sound.
---@param loc location = `GetRectCenter`. Point.
---@param z number = `0`.
function SetSoundPositionLocBJ(soundHandle, loc, z)
    SetSoundPosition(soundHandle, GetLocationX(loc), GetLocationY(loc), z)
end

-- ===========================================================================

--- 'Attach 3D Sound To Unit' - Attach `3D Sound` to `Unit`.
---
--- This should only be used on sounds that have the '3D Sound' flag set in the Sound Editor.
---
---@see AttachSoundToUnit use native instead.
---@param soundHandle sound? = `nil`. 3D Sound.
---@param whichUnit unit Unit.
function AttachSoundToUnitBJ(soundHandle, whichUnit)
    AttachSoundToUnit(soundHandle, whichUnit)
end

-- ===========================================================================

--- **Note:** This call is only valid if the sound was created with 3d enabled.
---
---@see SetSoundConeAngles
---@param soundHandle sound
---@param inside number
---@param outside number
---@param outsideVolumePercent number = `100`, lim: `[0,100]`.
function SetSoundConeAnglesBJ(soundHandle, inside, outside, outsideVolumePercent)
    SetSoundConeAngles(soundHandle, inside, outside, PercentToInt(outsideVolumePercent, 127))
end

-- ===========================================================================

--- 'Destroy Sound' - Destroy `Sound`.
---
--- If the sound is already playing, it will be destroyed upon finishing.
---
---@see KillSoundWhenDone use native instead.
---@param soundHandle sound Sound.
function KillSoundWhenDoneBJ(soundHandle)
    KillSoundWhenDone(soundHandle)
end

-- ===========================================================================

--- 'Play Sound At Point' - Play `3D Sound` at `Volume`%
--- volume, located at `Point` with Z offset `Z`.
---
--- Sounds cannot be played at map initialization. This should only be
--- used on sounds that have the '3D Sound' flag set in the Sound Editor.
---
--- **Patch:** 1.07.
---@param soundHandle sound? = `nil`. 3D Sound.
---@param volumePercent number = `100`, lim: `[0,100]`. Volume.
---@param loc location = `GetRectCenter`. Point.
---@param z number = `0`.
function PlaySoundAtPointBJ(soundHandle, volumePercent, loc, z)
    SetSoundPositionLocBJ(soundHandle, loc, z)
    SetSoundVolumeBJ(soundHandle, volumePercent)
    PlaySoundBJ(soundHandle)
end

-- ===========================================================================

--- 'Play Sound On Unit' - Play `3D Sound` at `Volume`% volume, attached to `Unit`.
---
--- Sounds cannot be played at map initialization. This should only be
--- used on sounds that have the '3D Sound' flag set in the Sound Editor.
---
--- **Patch:** 1.07.
---@param soundHandle sound? = `nil`. The 3D sound to play.
---@param volumePercent number = `100`, lim: `[0,100]`. Volume.
---@param whichUnit unit Unit.
function PlaySoundOnUnitBJ(soundHandle, volumePercent, whichUnit)
    AttachSoundToUnitBJ(soundHandle, whichUnit)
    SetSoundVolumeBJ(soundHandle, volumePercent)
    PlaySoundBJ(soundHandle)
end

-- ===========================================================================

--- 'Play Sound From Offset' - Play `Sound` at `Volume`%
--- volume, skipping the first `Offset` seconds.
---
--- Sounds cannot be played at map initialization. This should not be used on 3D sounds.
---
--- **Patch:** 1.07.
---@param soundHandle sound? = `nil`. Sound.
---@param volumePercent number = `100`, lim: `[0,100]`. Volume.
---@param startingOffset number = `0`, lim: `[0,)`. Offset.
function PlaySoundFromOffsetBJ(soundHandle, volumePercent, startingOffset)
    SetSoundVolumeBJ(soundHandle, volumePercent)
    PlaySoundBJ(soundHandle)
    SetSoundOffsetBJ(startingOffset, soundHandle)
end

-- ===========================================================================

--- 'Play Music' - Play `Music`.
---
---@see PlayMusic use native instead.
---@param musicFileName string Music.
function PlayMusicBJ(musicFileName)
    bj_lastPlayedMusic = musicFileName
    PlayMusic(musicFileName)
end

-- ===========================================================================

--- 'Play Music From Offset' - Play `Music`, skipping the first
--- `Offset` seconds and fading in over `Fade Time` seconds.
---
--- **Patch:** 1.07.
---
---@see PlayMusicEx
---@param musicFileName string The path to the music file.
---@param startingOffset number = `0`, lim: `[0,)`. Offset.
---@param fadeInTime number = `0`, lim: `[0,)`. Fade Time.
function PlayMusicExBJ(musicFileName, startingOffset, fadeInTime)
    bj_lastPlayedMusic = musicFileName
    PlayMusicEx(musicFileName, R2I(startingOffset * 1000), R2I(fadeInTime * 1000))
end

-- ===========================================================================

--- 'Skip To Music Offset' - Skip to `Offset` seconds from the start of the current music.
---
--- **Patch:** 1.07.
---
---@see SetMusicPlayPosition
---@param newOffset number = `0`, lim: `[0,)`. Offset.
function SetMusicOffsetBJ(newOffset)
    SetMusicPlayPosition(R2I(newOffset * 1000))
end

-- ===========================================================================

--- 'Play Music Theme' - Play `Music Theme`.
---
--- This will play a music theme once, and then resume the game music.
---
---@see PlayThematicMusic use native instead.
---@param musicName string = `"HeroicVictory"`. Music Theme.
function PlayThematicMusicBJ(musicName)
    PlayThematicMusic(musicName)
end

-- ===========================================================================

--- 'Play Music Theme From Offset' - Play `Music Theme`, skipping the first `Offset` seconds.
---
--- This will play a music theme once, and then resume the game music.
---
--- **Note:** Only one thematic music at a time, cancels the previous one.
---
--- **Note:** Probably meant for boss fights and similar where the sound should go in foreground.
---
--- **Patch:** 1.07.
---
---@see PlayThematicMusicEx
---@param musicName string = `"HeroicVictory"`. The path to the music file.
---@param startingOffset number = `0`, lim: `[0,)`. Offset.
function PlayThematicMusicExBJ(musicName, startingOffset)
    PlayThematicMusicEx(musicName, R2I(startingOffset * 1000))
end

-- ===========================================================================

--- 'Skip To Music Theme Offset' - Skip to `Offset`
--- seconds from the start of the current music theme.
---
--- **Patch:** 1.07.
---
---@see SetThematicMusicPlayPosition
---@param newOffset number = `0`, lim: `[0,)`. Offset.
function SetThematicMusicOffsetBJ(newOffset)
    SetThematicMusicPlayPosition(R2I(newOffset * 1000))
end

-- ===========================================================================

--- 'Stop Music Theme' - Stop the currently playing music theme.
---
---@see EndThematicMusic use native instead.
function EndThematicMusicBJ()
    EndThematicMusic()
end

-- ===========================================================================

--- 'Stop Music' - Stop music `After Fading/Immediately`.
---
---@see StopMusic use native instead.
---@param fadeOut boolean = `true`. After Fading/Immediately.
function StopMusicBJ(fadeOut)
    StopMusic(fadeOut)
end

-- ===========================================================================

--- 'Resume Music' - Resume music.
---
---@see ResumeMusic use native instead.
function ResumeMusicBJ()
    ResumeMusic()
end

-- ===========================================================================

--- 'Set Music Volume' - Set music volume to `Volume`%.
---
---@see SetMusicVolume
---@param volumePercent number = `100`, lim: `[0,100]`. Volume.
function SetMusicVolumeBJ(volumePercent)
    SetMusicVolume(PercentToInt(volumePercent, 127))
end

-- ===========================================================================

--- 'Set Music Theme Volume' - Set music theme volume to `Volume`%.
---
--- **Patch:** 1.32.1.14604.
---
---@see SetThematicMusicVolume
---@param volumePercent number = `100`, lim: `[0,100]`. Volume.
function SetThematicMusicVolumeBJ(volumePercent)
    SetThematicMusicVolume(PercentToInt(volumePercent, 127))
end

-- ===========================================================================

--- 'Sound Length' - Length of `Sound`.
---
--- This returns the duration of a sound, in seconds.
---
---@see GetSoundDuration
---@param soundHandle sound? = `GetLastPlayedSound()`. Sound.
---@return number
function GetSoundDurationBJ(soundHandle)
    if (soundHandle == nil) then
        return bj_NOTHING_SOUND_DURATION
    else
        return I2R(GetSoundDuration(soundHandle)) * 0.001
    end
end

-- ===========================================================================

--- 'Music Length' - Length of `Music`.
---
--- This returns the duration of a music score, in seconds.
---
--- **Note:** Beweare that this might return different values for different players if you use
--- native wc3-sounds as these can have different length in different languages. This can cause
--- desyncs if you use the duration for non-local stuff.
---
---@see GetSoundFileDuration
---@param musicFileName string = `GetLastPlayedMusic()`. Music.
---@return number
function GetSoundFileDurationBJ(musicFileName)
    return I2R(GetSoundFileDuration(musicFileName)) * 0.001
end

-- ===========================================================================

--- 'Last Played Sound' - Last played sound.
---
--- This is the last sound played via a 'Sound - Play
--- Sound' or 'Cinematic - Transmission' trigger action.
---@return sound
function GetLastPlayedSound()
    return bj_lastPlayedSound
end

-- ===========================================================================

--- 'Last Played Music' - Last played music.
---
--- This is the last music played via a 'Sound - Play Music' trigger action.
---@return string
function GetLastPlayedMusic()
    return bj_lastPlayedMusic
end

-- ===========================================================================

--- 'Set Volume Channel' - Set `Volume Channel` to `Volume`%.
---
---@see VolumeGroupSetVolume
---@param vgroup volumeGroup = `SOUND_VOLUMEGROUP_MUSIC`. Volume Channel.
---@param percent number = `100`, lim: `[0,100]`. Volume.
function VolumeGroupSetVolumeBJ(vgroup, percent)
    VolumeGroupSetVolume(vgroup, percent * 0.01)
end

-- ===========================================================================

function SetCineModeVolumeGroupsImmediateBJ()
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_UNITMOVEMENT, bj_CINEMODE_VOLUME_UNITMOVEMENT)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_UNITSOUNDS, bj_CINEMODE_VOLUME_UNITSOUNDS)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_COMBAT, bj_CINEMODE_VOLUME_COMBAT)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_SPELLS, bj_CINEMODE_VOLUME_SPELLS)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_UI, bj_CINEMODE_VOLUME_UI)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_MUSIC, bj_CINEMODE_VOLUME_MUSIC)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_AMBIENTSOUNDS, bj_CINEMODE_VOLUME_AMBIENTSOUNDS)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_FIRE, bj_CINEMODE_VOLUME_FIRE)
end

-- ===========================================================================

--- 'Set All Volume Channels For Cinematics' - Setup all volume channels for cinematics.
---
--- This uses the same volume channel settings as the 'Cinematic - Cinematic Mode' action.
function SetCineModeVolumeGroupsBJ()
    --  Delay the request if it occurs at map init.
    if bj_gameStarted then
        SetCineModeVolumeGroupsImmediateBJ()
    else
        TimerStart(bj_volumeGroupsTimer, bj_GAME_STARTED_THRESHOLD, false, SetCineModeVolumeGroupsImmediateBJ)
    end
end

-- ===========================================================================

function SetSpeechVolumeGroupsImmediateBJ()
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_UNITMOVEMENT, bj_SPEECH_VOLUME_UNITMOVEMENT)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_UNITSOUNDS, bj_SPEECH_VOLUME_UNITSOUNDS)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_COMBAT, bj_SPEECH_VOLUME_COMBAT)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_SPELLS, bj_SPEECH_VOLUME_SPELLS)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_UI, bj_SPEECH_VOLUME_UI)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_MUSIC, bj_SPEECH_VOLUME_MUSIC)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_AMBIENTSOUNDS, bj_SPEECH_VOLUME_AMBIENTSOUNDS)
    VolumeGroupSetVolume(SOUND_VOLUMEGROUP_FIRE, bj_SPEECH_VOLUME_FIRE)
end

-- ===========================================================================

--- 'Set All Volume Channels For Speech' - Setup all volume channels for speech.
function SetSpeechVolumeGroupsBJ()
    --  Delay the request if it occurs at map init.
    if bj_gameStarted then
        SetSpeechVolumeGroupsImmediateBJ()
    else
        TimerStart(bj_volumeGroupsTimer, bj_GAME_STARTED_THRESHOLD, false, SetSpeechVolumeGroupsImmediateBJ)
    end
end

-- ===========================================================================

---@see VolumeGroupReset use native instead.
function VolumeGroupResetImmediateBJ()
    VolumeGroupReset()
end

-- ===========================================================================

--- 'Reset All Volume Channels' - Reset all volume channels to 100%.
---
---@see VolumeGroupReset
function VolumeGroupResetBJ()
    --  Delay the request if it occurs at map init.
    if bj_gameStarted then
        VolumeGroupResetImmediateBJ()
    else
        TimerStart(bj_volumeGroupsTimer, bj_GAME_STARTED_THRESHOLD, false, VolumeGroupResetImmediateBJ)
    end
end

-- ===========================================================================

--- **Note:** If you just started the sound this still returns false.
---
---@see GetSoundIsPlaying
---@param soundHandle sound
---@return boolean
function GetSoundIsPlayingBJ(soundHandle)
    return GetSoundIsLoading(soundHandle) or GetSoundIsPlaying(soundHandle)
end

-- ===========================================================================

--- 'Wait For Sound' - Wait for `Sound` to be `Time` seconds from finished playing.
---
--- This action only waits if the sound is currently playing. If the sound
--- has not yet started, or has already finished, this action does nothing.
---
---@see TriggerWaitForSound use native instead.
---@param soundHandle sound = `GetLastPlayedSound()`. Sound.
---@param offset number = `0`, lim: `[0,)`. Time.
function WaitForSoundBJ(soundHandle, offset)
    TriggerWaitForSound(soundHandle, offset)
end

-- ===========================================================================

--- 'Set Music List (Using A Specific Initial Song)' - Set
--- the music list to `Music`, starting with song `Index`.
---
--- This sets the list of music to use when the current song
--- ends. This does not stop the currently playing music.
---
---@see SetMapMusic
---@param musicName string = `"music"`. Music.
---@param index integer = `0`.
function SetMapMusicIndexedBJ(musicName, index)
    SetMapMusic(musicName, false, index)
end

-- ===========================================================================

--- 'Set Music List (Using A Random Initial Song)' - Set
--- the music list to `Music`, starting with a random song.
---
--- This sets the list of music to use when the current song
--- ends. This does not stop the currently playing music.
---
--- Music Interface.
---
--- **Note:** If music is disabled, these calls do nothing.
---
--- **Note:** If musicName is a semicolon-delimited list, the whole list of music is played. The
--- index and random parameters seem to be with respect to the list.
---
---@see SetMapMusic
---@param musicName string = `"music"`. Music.
function SetMapMusicRandomBJ(musicName)
    SetMapMusic(musicName, true, 0)
end

-- ===========================================================================

--- 'Clear Music List' - Clear the music list.
---
--- Clearing the music list will cause music to cease after the currently playing music ends.
---
---@see ClearMapMusic use native instead.
function ClearMapMusicBJ()
    ClearMapMusic()
end

-- ===========================================================================

--- 'Add/Remove 3D Sound Across Region' - `Add/Remove` `3D Sound` across `Region`.
---
--- This should only be used on sounds that have the '3D Sound' flag set in the Sound Editor.
---
---@see SetStackedSound
---@param add boolean = `true`. Add/Remove.
---@param soundHandle sound 3D Sound.
---@param r rect = `GetPlayableMapRect()`. Region.
function SetStackedSoundBJ(add, soundHandle, r)
    local width = GetRectMaxX(r) - GetRectMinX(r)
    local height = GetRectMaxY(r) - GetRectMinY(r)

    SetSoundPosition(soundHandle, GetRectCenterX(r), GetRectCenterY(r), 0)
    if add then
        RegisterStackedSound(soundHandle, true, width, height)
    else
        UnregisterStackedSound(soundHandle, true, width, height)
    end
end

-- ===========================================================================

---@see StartSound
---@param whichPlayer player = `Player(0)`. Player.
---@param soundHandle sound? = `nil`.
function StartSoundForPlayerBJ(whichPlayer, soundHandle)
    if (whichPlayer == GetLocalPlayer()) then
        StartSound(soundHandle)
    end
end

-- ===========================================================================

---@see VolumeGroupSetVolume
---@param whichPlayer player = `Player(0)`. Player.
---@param vgroup volumeGroup = `SOUND_VOLUMEGROUP_UI`.
---@param scale number = `1`, lim: `[0,1]`.
function VolumeGroupSetVolumeForPlayerBJ(whichPlayer, vgroup, scale)
    if (GetLocalPlayer() == whichPlayer) then
        VolumeGroupSetVolume(vgroup, scale)
    end
end

-- ===========================================================================

--- 'Enable/Disable Dawn And Dusk Sounds' - `Enable/Disable` dawn and dusk sounds.
---@param flag boolean = `true`. Enable/Disable.
function EnableDawnDusk(flag)
    bj_useDawnDuskSounds = flag
end

-- ===========================================================================

--- **Patch:** 1.07.
---@return boolean
function IsDawnDuskEnabled()
    return bj_useDawnDuskSounds
end

-- ***************************************************************************
-- *
-- *  Day/Night ambient sounds
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Use Daytime Ambient Theme' - Use the `Theme` daytime ambient theme.
---@param inLabel string = `"LordaeronSummerDay"`. Theme.
function SetAmbientDaySound(inLabel)
    local ToD

    --  Stop old sound, if necessary
    if (bj_dayAmbientSound ~= nil) then
        StopSound(bj_dayAmbientSound, true, true)
    end

    --  Create new sound
    bj_dayAmbientSound = CreateMIDISound(inLabel, 20, 20)

    --  Start the sound if necessary, based on current time
    ToD = GetTimeOfDay()
    if (ToD >= bj_TOD_DAWN and ToD < bj_TOD_DUSK) then
        StartSound(bj_dayAmbientSound)
    end
end

-- ===========================================================================

--- 'Use Nighttime Ambient Theme' - Use the `Theme` nighttime ambient theme.
---@param inLabel string = `"LordaeronSummerNight"`. Theme.
function SetAmbientNightSound(inLabel)
    local ToD

    --  Stop old sound, if necessary
    if (bj_nightAmbientSound ~= nil) then
        StopSound(bj_nightAmbientSound, true, true)
    end

    --  Create new sound
    bj_nightAmbientSound = CreateMIDISound(inLabel, 20, 20)

    --  Start the sound if necessary, based on current time
    ToD = GetTimeOfDay()
    if (ToD < bj_TOD_DAWN or ToD >= bj_TOD_DUSK) then
        StartSound(bj_nightAmbientSound)
    end
end

-- ***************************************************************************
-- *
-- *  Special Effect Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Create Special Effect At Point' - Create a special effect at `Point` using `Model File`.
---
---@see AddSpecialEffectLoc use native instead.
---@param where location = `GetRectCenter`. Point.
---@param modelName string = `"Abilities\\Spells\\Human\\ThunderClap\\ThunderClapCaster.mdl"`. Model File.
---@return effect
function AddSpecialEffectLocBJ(where, modelName)
    bj_lastCreatedEffect = AddSpecialEffectLoc(modelName, where)
    return bj_lastCreatedEffect
end

-- ===========================================================================

--- 'Create Special Effect On Unit' - Create a special effect
--- attached to the `Attachment Point` of `Unit` using `Model File`.
---
---@see AddSpecialEffectTarget use native instead.
---@param attachPointName string = `"overhead"`. Attachment Point.
---@param targetWidget widget = `GetTriggerUnit()`. Unit.
---@param modelName string = `"Abilities\\Spells\\Other\\TalkToMe\\TalkToMe.mdl"`. Model File.
---@return effect
function AddSpecialEffectTargetUnitBJ(attachPointName, targetWidget, modelName)
    bj_lastCreatedEffect = AddSpecialEffectTarget(modelName, targetWidget, attachPointName)
    return bj_lastCreatedEffect
end

--  Two distinct trigger actions can't share the same function name, so this
--  dummy function simply mimics the behavior of an existing call.
--
--  Commented out - Destructibles have no attachment points.
--
--  function AddSpecialEffectTargetDestructableBJ takes string attachPointName, widget targetWidget, string modelName returns effect
--  return AddSpecialEffectTargetUnitBJ(attachPointName, targetWidget, modelName)
--  endfunction
--  Two distinct trigger actions can't share the same function name, so this
--  dummy function simply mimics the behavior of an existing call.
--
--  Commented out - Items have no attachment points.
--
--  function AddSpecialEffectTargetItemBJ takes string attachPointName, widget targetWidget, string modelName returns effect
--  return AddSpecialEffectTargetUnitBJ(attachPointName, targetWidget, modelName)
--  endfunction

-- ===========================================================================

--- 'Destroy Special Effect' - Destroy `Special Effect`.
---
--- Destroying an effect plays its removal animation before removing itself.
---
---@see DestroyEffect use native instead.
---@param whichEffect effect = `GetLastCreatedEffectBJ()`. Special Effect.
function DestroyEffectBJ(whichEffect)
    DestroyEffect(whichEffect)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24288 then temporarily removed and reintroduced in 3.0.1.24309.
---
---@see BlzRemoveEffect use native instead.
---@param whichEffect effect
function RemoveEffectBJ(whichEffect)
    BlzRemoveEffect(whichEffect)
end

-- ===========================================================================

--- 'Last Created Special Effect' - Last created special effect.
---@return effect
function GetLastCreatedEffectBJ()
    return bj_lastCreatedEffect
end

-- ===========================================================================

--- Note: this function should be used in conjunction with the one
--- below, which is the only one that is really exposed in GUI.
---
--- **Patch:** 3.0.0.24268.
function DestroyEffectAsyncBJ()
    local localEffect = bj_destroyOrRemoveEffectAsyncEffect
    local localTime = bj_destroyOrRemoveEffectAsyncTime

    TriggerSleepAction(localTime)
    DestroyEffect(localEffect)
end

-- ===========================================================================

--- 'Destroy Special Effect After Time' - Destroy `Special Effect` after `Time` seconds.
---
--- Effect is destroyed after time has passed.
---
--- **Patch:** 3.0.0.24268.
---@param whichEffect effect = `GetLastCreatedEffectBJ()`. Special Effect.
---@param time number = `2`.
function DestroyEffectAfterTimeBJ(whichEffect, time)
    --  Save arguments to globals
    bj_destroyOrRemoveEffectAsyncEffect = whichEffect
    bj_destroyOrRemoveEffectAsyncTime = time

    --  Externalize to an async thread
    ExecuteFunc("DestroyEffectAsyncBJ")
end

-- ===========================================================================

--- Note: this function should be used in conjunction with the one
--- below, which is the only one that is really exposed in GUI.
---
--- **Patch:** 3.0.0.24288 then temporarily removed and reintroduced in 3.0.1.24309.
function RemoveEffectAsyncBJ()
    local localEffect = bj_destroyOrRemoveEffectAsyncEffect
    local localTime = bj_destroyOrRemoveEffectAsyncTime

    TriggerSleepAction(localTime)
    BlzRemoveEffect(localEffect)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24288 then temporarily removed and reintroduced in 3.0.1.24309.
---
---@see BlzRemoveEffect
---@param whichEffect effect
---@param time number
function RemoveEffectAfterTimeBJ(whichEffect, time)
    --  Save arguments to globals
    bj_destroyOrRemoveEffectAsyncEffect = whichEffect
    bj_destroyOrRemoveEffectAsyncTime = time

    --  Externalize to an async thread
    ExecuteFunc("RemoveEffectAsyncBJ")
end

-- ***************************************************************************
-- *
-- *  Command Button Effect Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Create Ability Button Effect' - Create Ability Button Effect for `Ability` and `OrderID`.
---
--- **Patch:** 1.32.0.13369.
---
---@see CreateCommandButtonEffect use native instead.
---@param abilityId integer = `0`. Ability.
---@param order string OrderID.
---@return commandbuttoneffect
function CreateCommandButtonEffectBJ(abilityId, order)
    bj_lastCreatedCommandButtonEffect = CreateCommandButtonEffect(abilityId, order)
    return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Create Train Button Effect' - Create Train Button Effect for `unitcode`.
---
--- **Patch:** 1.32.0.13369.
---@param unitId integer = `GetUnitTypeId`. unitcode.
---@return commandbuttoneffect
function CreateTrainCommandButtonEffectBJ(unitId)
    bj_lastCreatedCommandButtonEffect = CreateCommandButtonEffect(FourCC('Aque'), UnitId2String(unitId))
    return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Create Research Button Effect' - Create Research Button Effect for `techcode`.
---
--- **Patch:** 1.32.0.13369.
---
---@see CreateUpgradeCommandButtonEffect use native instead.
---@param techId integer techcode.
---@return commandbuttoneffect
function CreateUpgradeCommandButtonEffectBJ(techId)
    bj_lastCreatedCommandButtonEffect = CreateUpgradeCommandButtonEffect(techId)
    return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- **Patch:** 1.32.0.14411.
---@param order string
---@return commandbuttoneffect
function CreateCommonCommandButtonEffectBJ(order)
    bj_lastCreatedCommandButtonEffect = CreateCommandButtonEffect(0, order)
    return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Create Learn Button Effect' - Create Learn Button Effect for `skill`.
---
--- **Patch:** 1.32.0.13369.
---
---@see CreateLearnCommandButtonEffect use native instead.
---@param abilityId integer skill.
---@return commandbuttoneffect
function CreateLearnCommandButtonEffectBJ(abilityId)
    bj_lastCreatedCommandButtonEffect = CreateLearnCommandButtonEffect(abilityId)
    return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Create Build Button Effect' - Create Build Button Effect for `unitcode`.
---
--- **Patch:** 1.32.0.13369.
---@param unitId integer = `GetUnitTypeId`. unitcode.
---@return commandbuttoneffect
function CreateBuildCommandButtonEffectBJ(unitId)
    local r = GetPlayerRace(GetLocalPlayer())
    local abilityId
    if (r == RACE_HUMAN) then
        abilityId = FourCC('AHbu')
    elseif (r == RACE_ORC) then
        abilityId = FourCC('AObu')
    elseif (r == RACE_UNDEAD) then
        abilityId = FourCC('AUbu')
    elseif (r == RACE_NIGHTELF) then
        abilityId = FourCC('AEbu')
    else
        abilityId = FourCC('ANbu')
    end
    bj_lastCreatedCommandButtonEffect = CreateCommandButtonEffect(abilityId, UnitId2String(unitId))
    return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Last Created Button Effect' - Last created Button effect.
---
--- **Patch:** 1.32.0.13369.
---@return commandbuttoneffect
function GetLastCreatedCommandButtonEffectBJ()
    return bj_lastCreatedCommandButtonEffect
end

-- ***************************************************************************
-- *
-- *  Hero and Item Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Position Of Item' - Position of `Item`.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@return location
function GetItemLoc(whichItem)
    return Location(GetItemX(whichItem), GetItemY(whichItem))
end

-- ===========================================================================

--- 'Item Life' - Current life of `Item`.
---
---@see GetWidgetLife use native instead.
---@param whichWidget widget = `GetLastCreatedItem()`. Item.
---@return number
function GetItemLifeBJ(whichWidget)
    return GetWidgetLife(whichWidget)
end

-- ===========================================================================

--- 'Set Life' - Set life of `Item` to `Value`.
---
---@see SetWidgetLife use native instead.
---@param whichWidget widget = `GetLastCreatedItem()`. Item.
---@param life number = `50`, lim: `[0,)`. Value.
function SetItemLifeBJ(whichWidget, life)
    SetWidgetLife(whichWidget, life)
end

-- ===========================================================================

--- 'Add Experience' - Add `Quantity` experience to `Hero`, `Show/Hide` level-up graphics.
---
---@see AddHeroXP use native instead.
---@param xpToAdd integer = `1000`. Quantity.
---@param whichHero unit = `GetTriggerUnit()`. Hero.
---@param showEyeCandy boolean = `false`. Show/Hide.
function AddHeroXPSwapped(xpToAdd, whichHero, showEyeCandy)
    AddHeroXP(whichHero, xpToAdd, showEyeCandy)
end

-- ===========================================================================

--- 'Set Level' - Set `Hero` Hero-level to `Level`, `Show/Hide` level-up graphics.
---
--- Sets the hero to chosen level.
---
--- The level can only be increased; lowering the level does nothing. Further, the level will not
--- exceed the hero's maximum level set in WorldEditor.
---
--- **Bug:** Making a hero level up using this function (or via other means) will reset the
--- skillpoint modification caused by `UnitModifySkillPoints` if the amount of skillpoints is beyond
--- the amount of ability levels that can still be learned.
---
--- **Patch:** 1.07.
---
---@see SetHeroLevel
---@param whichHero unit = `GetTriggerUnit()`. The target hero unit.
---@param newLevel integer = `2`, lim: `[1,)`. New level of the hero.
---@param showEyeCandy boolean = `false`. False to hide level-up effects, true to show. The level-up effects include: floating experience gain text, sound and a visual effect.
function SetHeroLevelBJ(whichHero, newLevel, showEyeCandy)
    local oldLevel = GetHeroLevel(whichHero)

    if (newLevel > oldLevel) then
        SetHeroLevel(whichHero, newLevel, showEyeCandy)
    elseif (newLevel < oldLevel) then
        UnitStripHeroLevel(whichHero, oldLevel - newLevel)
    else
        --  No change in level - ignore the request.
    end
end

-- ===========================================================================

--- 'Decrease Level Of Ability For Unit' - Decrease level of `Ability` for `Unit`.
---
--- If the unit does not have the ability, this does nothing.
---
--- **Patch:** 1.17a.
---
---@see DecUnitAbilityLevel use native instead.
---@param abilcode integer Ability.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return integer
function DecUnitAbilityLevelSwapped(abilcode, whichUnit)
    return DecUnitAbilityLevel(whichUnit, abilcode)
end

-- ===========================================================================

--- 'Increase Level Of Ability For Unit' - Increase level of `Ability` for `Unit`.
---
--- If the unit does not have the ability, this does nothing.
---
--- **Patch:** 1.17a.
---
---@see IncUnitAbilityLevel use native instead.
---@param abilcode integer Ability.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return integer
function IncUnitAbilityLevelSwapped(abilcode, whichUnit)
    return IncUnitAbilityLevel(whichUnit, abilcode)
end

-- ===========================================================================

--- 'Set Level Of Ability For Unit' - Set level of `Ability` for `Unit` to `Level`.
---
--- If the unit does not have the ability, this does nothing.
---
--- **Patch:** 1.17a.
---
---@see SetUnitAbilityLevel use native instead.
---@param abilcode integer Ability.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param level integer = `1`, lim: `[1,)`.
---@return integer
function SetUnitAbilityLevelSwapped(abilcode, whichUnit, level)
    return SetUnitAbilityLevel(whichUnit, abilcode, level)
end

-- ===========================================================================

--- 'Level Of Ability For Unit' - Level of `Ability` for `Unit`.
---
--- If the unit does not have the ability, the result will be zero.
---
--- **Patch:** 1.13.
---
---@see GetUnitAbilityLevel use native instead.
---@param abilcode integer Ability.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return integer
function GetUnitAbilityLevelSwapped(abilcode, whichUnit)
    return GetUnitAbilityLevel(whichUnit, abilcode)
end

-- ===========================================================================

--- 'Unit Has Specific Buff' - `Unit` has buff `Buff`.
---
--- **Patch:** 1.13.
---@param whichUnit unit = `GetTriggerUnit()`. Target unit.
---@param buffcode integer Abilities' raw code identifier.
---@return boolean
function UnitHasBuffBJ(whichUnit, buffcode)
    return (GetUnitAbilityLevel(whichUnit, buffcode) > 0)
end

-- ===========================================================================

--- 'Remove Specific Buff' - Remove `Buff` buff from `Unit`.
---
--- **Patch:** 1.13.
---
---@see UnitRemoveAbility use native instead.
---@param buffcode integer Buff.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function UnitRemoveBuffBJ(buffcode, whichUnit)
    return UnitRemoveAbility(whichUnit, buffcode)
end

-- ===========================================================================

--- 'Give Item To Hero' - Give `Item` to `Hero`.
---
---@see UnitAddItem use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param whichHero unit = `GetTriggerUnit()`. Hero.
---@return boolean
function UnitAddItemSwapped(whichItem, whichHero)
    return UnitAddItem(whichHero, whichItem)
end

-- ===========================================================================

--- 'Create Item For Hero' - Create `Item-Type` and give it to `Hero`.
---
---@see UnitAddItemById
---@param itemId integer = `FourCC 'texp'`. The rawcode of the item.
---@param whichHero unit = `GetTriggerUnit()`. Hero.
---@return item
function UnitAddItemByIdSwapped(itemId, whichHero)
    --  Create the item at the hero's feet first, and then give it to him.
    --  This is to ensure that the item will be left at the hero's feet if
    --  his inventory is full.
    bj_lastCreatedItem = CreateItem(itemId, GetUnitX(whichHero), GetUnitY(whichHero))
    UnitAddItem(whichHero, bj_lastCreatedItem)
    return bj_lastCreatedItem
end

-- ===========================================================================

--- 'Drop Item From Hero' - Drop `Item` from `Hero`.
---
--- The item is removed from the Hero and placed on the ground at the Hero's feet.
---
---@see UnitRemoveItem use native instead.
---@param whichItem item Item.
---@param whichHero unit Hero.
function UnitRemoveItemSwapped(whichItem, whichHero)
    bj_lastRemovedItem = whichItem
    UnitRemoveItem(whichHero, whichItem)
end

-- ===========================================================================

--- 'Equip Item To Hero' - Equip `Item` to `Hero`.
---
--- **Patch:** 3.0.0.24268.
---
---@see UnitEquipItem
---@param whichItem item Item.
---@param whichHero unit = `GetTriggerUnit()`. Hero.
---@return boolean
function UnitEquipItemSwapped(whichItem, whichHero)
    local success = BlzUnitEquipItem(whichHero, whichItem)
    if (success) then
        bj_lastEquippedItem = whichItem
    end

    return success
end

-- ===========================================================================

--- 'Create Equipment For Hero' - Create `Item-Type` and give it to `Hero`.
---
--- **Patch:** 3.0.0.24268.
---@param itemId integer = `FourCC 'texp'`. The rawcode of the item.
---@param whichHero unit = `GetTriggerUnit()`. Hero.
---@return item
function UnitEquipItemByIdSwapped(itemId, whichHero)
    --  Create the item at the hero's feet first, and then give it to him.
    --  This is to ensure that the item will be left at the hero's feet if
    --  his inventory is full.
    local success

    bj_lastCreatedItem = CreateItem(itemId, GetUnitX(whichHero), GetUnitY(whichHero))
    success = BlzUnitEquipItem(whichHero, bj_lastCreatedItem)

    if (success) then
        bj_lastEquippedItem = bj_lastCreatedItem
    end

    return bj_lastCreatedItem
end

-- ===========================================================================

--- 'Drop Item From Hero Inventory Slot' - Drop the item from slot `Index` of `Hero`.
---
--- If an item exists in the given slot, it is removed from
--- the Hero and placed on the ground at the Hero's feet.
---
--- Translates 0-based slot indices to 1-based slot indices.
---
---@see UnitRemoveItemFromSlot
---@param itemSlot integer = `1`, lim: `[1,6]`. Index.
---@param whichHero unit Target unit.
---@return item
function UnitRemoveItemFromSlotSwapped(itemSlot, whichHero)
    bj_lastRemovedItem = UnitRemoveItemFromSlot(whichHero, itemSlot - 1)
    return bj_lastRemovedItem
end

-- ===========================================================================

--- 'Unequip Item From Hero' - From `Hero` unequip `Item`.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzUnitUnequipItem use native instead.
---@see UnitUnequipItem
---@param whichHero unit Hero.
---@param whichItem item Item.
function UnitUnequipItemSwapped(whichHero, whichItem)
    bj_lastUnequippedItem = whichItem
    BlzUnitUnequipItem(whichHero, whichItem)
end

-- ===========================================================================

--- 'Unequip Item From Hero Loadout Slot' - From `Hero` unequip loadout slot `LoadoutSlot`.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzUnitUnequipItemFromSlot use native instead.
---@see UnitUnequipItemFromSlot
---@param whichHero unit Hero.
---@param slot loadoutSlot LoadoutSlot.
---@return item?
function UnitUnequipItemFromSlotSwapped(whichHero, slot)
    bj_lastUnequippedItem = BlzUnitUnequipItemFromSlot(whichHero, slot)
    return bj_lastUnequippedItem
end

-- ===========================================================================

--- 'Create' - Create `Item` at `Point`.
---
---@see CreateItem
---@param itemId integer = `FourCC 'texp'`. The rawcode of the item.
---@param loc location = `GetRectCenter`. Point.
---@return item
function CreateItemLoc(itemId, loc)
    bj_lastCreatedItem = CreateItem(itemId, GetLocationX(loc), GetLocationY(loc))
    return bj_lastCreatedItem
end

-- ===========================================================================

--- 'Last Created Item' - Last created item.
---
--- This is the last item created via an 'Item - Create'
--- or 'Hero - Create Item For Hero' trigger action.
---@return item
function GetLastCreatedItem()
    return bj_lastCreatedItem
end

-- ===========================================================================

--- 'Last Dropped Item' - Last dropped item.
---
--- This is the last item dropped via a 'Hero - Drop Item' trigger action.
---@return item
function GetLastRemovedItem()
    return bj_lastRemovedItem
end

-- ===========================================================================

--- 'Last Equipped Item' - Last equipped item.
---
--- This is the last item equipped via a 'Hero - Equip Item To
--- Hero' or 'Hero - Create Equipment For Hero' trigger action.
---
--- **Patch:** 3.0.0.24268.
---@return item
function GetLastEquippedItem()
    return bj_lastEquippedItem
end

-- ===========================================================================

--- 'Last Unequipped Item' - Last unequipped item.
---
--- This is the last item unequipped via a 'Hero - Unequip Item From
--- Hero' or 'Hero - Unequip Item From Hero Loadout Slot' trigger action.
---
--- **Patch:** 3.0.0.24268.
---@return item
function GetLastUnequippedItem()
    return bj_lastUnequippedItem
end

-- ===========================================================================

--- 'Move (Instantly)' - Move `Item` to `Point`.
---
---@see SetItemPosition
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param loc location = `GetRectCenter`. Point.
function SetItemPositionLoc(whichItem, loc)
    SetItemPosition(whichItem, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

--- 'Learned Hero Skill' - Learned Hero Skill.
---
---@see GetLearnedSkill use native instead.
---@return integer
function GetLearnedSkillBJ()
    return GetLearnedSkill()
end

-- ===========================================================================

--- 'Enable/Disable Experience Gain' - `Enable/Disable` experience gain for `Hero`.
---
---@see SuspendHeroXP
---@param flag boolean = `false`. Enable/Disable.
---@param whichHero unit = `GetTriggerUnit()`. Hero.
function SuspendHeroXPBJ(flag, whichHero)
    SuspendHeroXP(whichHero, not flag)
end

-- ===========================================================================

--- 'Set Damage Handicap' - Make `Player`'s units deal `Percent`% of normal damage.
---
--- **Patch:** 1.32.0.13369.
---
---@see SetPlayerHandicapDamage
---@param whichPlayer player = `Player(0)`. Player.
---@param handicapPercent number = `100`, lim: `[0,)`. Percent.
function SetPlayerHandicapDamageBJ(whichPlayer, handicapPercent)
    SetPlayerHandicapDamage(whichPlayer, handicapPercent * 0.01)
end

-- ===========================================================================

--- 'Damage Handicap' - `Player` percentage of normal damage.
---
--- **Patch:** 1.32.0.13369.
---
---@see GetPlayerHandicapDamage
---@param whichPlayer player = `Player(0)`. Player.
---@return number
function GetPlayerHandicapDamageBJ(whichPlayer)
    return GetPlayerHandicapDamage(whichPlayer) * 100
end

-- ===========================================================================

--- 'Set Revive Time Rate' - Make `Player` Heroes' revive time rate to be `Percent`% of normal rate.
---
--- **Patch:** 1.32.0.13369.
---
---@see SetPlayerHandicapReviveTime
---@param whichPlayer player = `Player(0)`. Player.
---@param handicapPercent number = `100`, lim: `[0,)`. Percent.
function SetPlayerHandicapReviveTimeBJ(whichPlayer, handicapPercent)
    SetPlayerHandicapReviveTime(whichPlayer, handicapPercent * 0.01)
end

-- ===========================================================================

--- 'Revive Time Rate' - `Player` revive time rate.
---
--- Revive Time rates are specified as percentages, with 100% being normal.
---
--- **Patch:** 1.32.0.13369.
---
---@see GetPlayerHandicapReviveTime
---@param whichPlayer player = `Player(0)`. Player.
---@return number
function GetPlayerHandicapReviveTimeBJ(whichPlayer)
    return GetPlayerHandicapReviveTime(whichPlayer) * 100
end

-- ===========================================================================

--- 'Set Experience Rate' - Make `Player` Heroes gain `Percent`% experience from future kills.
---
---@see SetPlayerHandicapXP
---@param whichPlayer player = `Player(0)`. Player.
---@param handicapPercent number = `100`, lim: `[0,)`. Percent.
function SetPlayerHandicapXPBJ(whichPlayer, handicapPercent)
    SetPlayerHandicapXP(whichPlayer, handicapPercent * 0.01)
end

-- ===========================================================================

--- 'Experience Rate' - `Player` experience rate.
---
--- Experience rates are specified as percentages, with 100% being normal.
---
---@see GetPlayerHandicapXP
---@param whichPlayer player = `Player(0)`. Player.
---@return number
function GetPlayerHandicapXPBJ(whichPlayer)
    return GetPlayerHandicapXP(whichPlayer) * 100
end

-- ===========================================================================

--- 'Set Handicap' - Set `Player` handicap to `Percent`%.
---
--- Handicaps apply to the max life of all units owned or created for the
--- player. Heroes are less affected by handicaps than non-Hero units.
---
---@see SetPlayerHandicap
---@param whichPlayer player = `Player(0)`. Player.
---@param handicapPercent number = `100`, lim: `[1,10000]`. Percent.
function SetPlayerHandicapBJ(whichPlayer, handicapPercent)
    SetPlayerHandicap(whichPlayer, handicapPercent * 0.01)
end

-- ===========================================================================

--- 'Handicap' - `Player` handicap.
---
--- Handicap values are specified as percentages, with 100% being normal.
---
---@see GetPlayerHandicap
---@param whichPlayer player = `Player(0)`. Player.
---@return number
function GetPlayerHandicapBJ(whichPlayer)
    return GetPlayerHandicap(whichPlayer) * 100
end

-- ===========================================================================

--- 'Hero Attribute' - `Attribute` of `Hero` (`Include/Exclude` bonuses).
---
--- **Patch:** 1.07.
---
---@see BlzGetHeroStat
---@param whichStat heroStat = `bj_HEROSTAT_STR`. Attribute.
---@param whichHero unit Hero.
---@param includeBonuses boolean = `false`. Include/Exclude.
---@return integer
function GetHeroStatBJ(whichStat, whichHero, includeBonuses)
    if (whichStat == bj_HEROSTAT_STR) then
        return GetHeroStr(whichHero, includeBonuses)
    elseif (whichStat == bj_HEROSTAT_AGI) then
        return GetHeroAgi(whichHero, includeBonuses)
    elseif (whichStat == bj_HEROSTAT_INT) then
        return GetHeroInt(whichHero, includeBonuses)
    else
        --  Unrecognized hero stat - return 0
        return 0
    end
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param whichHero unit Hero.
---@param whichStat heroStat = `bj_HEROSTAT_STR`. Attribute.
---@param value integer = `10`.
function SetHeroStat(whichHero, whichStat, value)
    --  Ignore requests for negative hero stats.
    if (value <= 0) then
        return
    end

    if (whichStat == bj_HEROSTAT_STR) then
        SetHeroStr(whichHero, value, true)
    elseif (whichStat == bj_HEROSTAT_AGI) then
        SetHeroAgi(whichHero, value, true)
    elseif (whichStat == bj_HEROSTAT_INT) then
        SetHeroInt(whichHero, value, true)
    else
        --  Unrecognized hero stat - ignore the request.
    end
end

-- ===========================================================================

--- 'Modify Hero Attribute' - Modify `Attribute` of `Hero`: `Modify` `Value`.
---
--- **Patch:** 1.07.
---@param whichStat heroStat = `bj_HEROSTAT_STR`. Attribute.
---@param whichHero unit Hero.
---@param modifyMethod modifyMethod = `bj_MODIFYMETHOD_ADD`. Modify.
---@param value integer = `10`.
function ModifyHeroStat(whichStat, whichHero, modifyMethod, value)
    if (modifyMethod == bj_MODIFYMETHOD_ADD) then
        SetHeroStat(whichHero, whichStat, GetHeroStatBJ(whichStat, whichHero, false) + value)
    elseif (modifyMethod == bj_MODIFYMETHOD_SUB) then
        SetHeroStat(whichHero, whichStat, GetHeroStatBJ(whichStat, whichHero, false) - value)
    elseif (modifyMethod == bj_MODIFYMETHOD_SET) then
        SetHeroStat(whichHero, whichStat, value)
    else
        --  Unrecognized modification method - ignore the request.
    end
end

-- ===========================================================================

--- 'Modify Hero Skill Points' - Modify unspent skill points of `Hero`: `Modify` `Value` points.
---
--- **Patch:** 1.07.
---
---@see UnitModifySkillPoints
---@param whichHero unit Hero.
---@param modifyMethod modifyMethod = `bj_MODIFYMETHOD_ADD`. Modify.
---@param value integer = `1`.
---@return boolean
function ModifyHeroSkillPoints(whichHero, modifyMethod, value)
    if (modifyMethod == bj_MODIFYMETHOD_ADD) then
        return UnitModifySkillPoints(whichHero, value)
    elseif (modifyMethod == bj_MODIFYMETHOD_SUB) then
        return UnitModifySkillPoints(whichHero, -value)
    elseif (modifyMethod == bj_MODIFYMETHOD_SET) then
        return UnitModifySkillPoints(whichHero, value - GetHeroSkillPoints(whichHero))
    else
        --  Unrecognized modification method - ignore the request and return failure.
        return false
    end
end

-- ===========================================================================

--- **Patch:** 1.17a.
---
---@see UnitDropItemPoint use native instead.
---@param whichUnit unit
---@param whichItem item = `GetLastCreatedItem()`.
---@param x number = `GetLocationX(GetRectCenter)`.
---@param y number = `GetLocationY(GetRectCenter)`.
---@return boolean
function UnitDropItemPointBJ(whichUnit, whichItem, x, y)
    return UnitDropItemPoint(whichUnit, whichItem, x, y)
end

-- ===========================================================================

--- 'Issue Drop Item Order' - Order `Unit` to drop `Item` at `Point`.
---
--- **Patch:** 1.17a.
---
---@see UnitDropItemPoint
---@param whichUnit unit Target unit.
---@param whichItem item = `GetLastCreatedItem()`. Handle to item instance.
---@param loc location = `GetRectCenter`. Point.
---@return boolean
function UnitDropItemPointLoc(whichUnit, whichItem, loc)
    return UnitDropItemPoint(whichUnit, whichItem, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

--- 'Issue Move Item In Inventory Order' - Order `Unit` to move `Item` to inventory slot `Index`.
---
--- This only works if the unit is already carrying the item.
--- If an item exists in the slot, the items will be swapped.
---
--- **Patch:** 1.17a.
---
---@see UnitDropItemSlot
---@param whichUnit unit Target unit.
---@param whichItem item = `GetLastCreatedItem()`. Handle to item instance.
---@param slot integer = `1`, lim: `[1,6]`. Index.
---@return boolean
function UnitDropItemSlotBJ(whichUnit, whichItem, slot)
    return UnitDropItemSlot(whichUnit, whichItem, slot - 1)
end

-- ===========================================================================

--- 'Issue Give Item Order' - Order `Unit` to give `Item` to `Unit`.
---
--- **Patch:** 1.17a.
---
---@see UnitDropItemTarget use native instead.
---@param whichUnit unit Unit.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param target widget Unit.
---@return boolean
function UnitDropItemTargetBJ(whichUnit, whichItem, target)
    return UnitDropItemTarget(whichUnit, whichItem, target)
end

-- ===========================================================================

--- 'Use Item On A Destructible' - Order `Hero` to use `Item` on `Destructible`.
---
--- Two distinct trigger actions can't share the same function name, so
--- this dummy function simply mimics the behavior of an existing call.
---
---@see UnitUseItemTarget use native instead.
---@param whichUnit unit Hero.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param target widget Destructible.
---@return boolean
function UnitUseItemDestructable(whichUnit, whichItem, target)
    return UnitUseItemTarget(whichUnit, whichItem, target)
end

-- ===========================================================================

--- 'Use Item On A Point' - Order `Hero` to use `Item` on `Point`.
---
--- **Bug:** Seems to always return false (tested v1.32.10).
---
---@see UnitUseItemPoint
---@param whichUnit unit Target unit.
---@param whichItem item = `GetLastCreatedItem()`. Handle to item instance.
---@param loc location = `GetRectCenter`. Point.
---@return boolean
function UnitUseItemPointLoc(whichUnit, whichItem, loc)
    return UnitUseItemPoint(whichUnit, whichItem, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

--- 'Item Carried By Hero' - Item carried by `Hero` in slot `Index`.
---
--- Translates 0-based slot indices to 1-based slot indices.
---
---@see UnitItemInSlot
---@param whichUnit unit = `GetTriggerUnit()`. Target unit.
---@param itemSlot integer = `1`, lim: `[1,6]`. Index.
---@return item?
function UnitItemInSlotBJ(whichUnit, itemSlot)
    return UnitItemInSlot(whichUnit, itemSlot - 1)
end

-- ===========================================================================

--- 'Item In Bag Slot By Hero' - Item bagged by `Hero` in bag slot `Index`.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzUnitItemInBagSlot
---@see UnitItemInBagSlot
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemSlot integer = `1`, lim: `[1,30]`. Index.
---@return item?
function UnitItemInBagSlotBJ(whichUnit, itemSlot)
    return BlzUnitItemInBagSlot(whichUnit, itemSlot - 1)
end

-- ===========================================================================

--- 'Item Equipped By Hero' - Item equipped by `Hero` in `Slot`.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzUnitItemInEquipmentSlot use native instead.
---@see UnitItemInEquipmentSlot
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param slot loadoutSlot
---@return item?
function UnitItemInEquipmentSlotBJ(whichUnit, slot)
    return BlzUnitItemInEquipmentSlot(whichUnit, slot)
end

-- ===========================================================================

--- Translates 0-based slot indices to 1-based slot indices.
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@return integer
function GetInventoryIndexOfItemTypeBJ(whichUnit, itemId)
    local index
    local indexItem

    index = 0
    while true do
        indexItem = UnitItemInSlot(whichUnit, index)
        if (indexItem ~= nil) and (GetItemTypeId(indexItem) == itemId) then
            return index + 1
        end

        index = index + 1
        if index >= bj_MAX_INVENTORY then break end
    end
    return 0
end

-- ===========================================================================

--- 'Item Carried By Hero Of Type' - Item carried by `Hero` of type `Item-Type`.
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@return item?
function GetItemOfTypeFromUnitBJ(whichUnit, itemId)
    local index = GetInventoryIndexOfItemTypeBJ(whichUnit, itemId)

    if (index == 0) then
        return nil
    else
        return UnitItemInSlot(whichUnit, index - 1)
    end
end

-- ===========================================================================

--- 'Hero Has Item Of Type' - `Hero` has an item of type `Item-Type`.
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@return boolean
function UnitHasItemOfTypeBJ(whichUnit, itemId)
    return GetInventoryIndexOfItemTypeBJ(whichUnit, itemId) > 0
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---
---@see UnitHasItemOfTypeBaggedBJ
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@return integer
function GetInventoryBagIndexOfItemTypeBJ(whichUnit, itemId)
    local index
    local indexItem

    index = 0
    while true do
        indexItem = BlzUnitItemInBagSlot(whichUnit, index)
        if (indexItem ~= nil) and (GetItemTypeId(indexItem) == itemId) then
            return index + 1
        end

        index = index + 1
        if index >= bj_MAX_EXTENDED_INVENTORY then break end
    end
    return 0
end

-- ===========================================================================

--- 'Item In Bag Slot By Hero Of Item Type' - Item bagged by `Hero` of type `Item-Type`.
---
--- **Patch:** 3.0.0.24268.
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@return item?
function GetItemOfTypeFromUnitBagBJ(whichUnit, itemId)
    local index = GetInventoryBagIndexOfItemTypeBJ(whichUnit, itemId)

    if (index == 0) then
        return nil
    else
        return BlzUnitItemInBagSlot(whichUnit, index - 1)
    end
end

-- ===========================================================================

--- 'Hero Has Item Of Type Bagged' - `Hero` has an item of type `Item-Type` bagged.
---
--- **Patch:** 3.0.0.24268.
---
---@see GetInventoryBagIndexOfItemTypeBJ
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@return boolean
function UnitHasItemOfTypeBaggedBJ(whichUnit, itemId)
    return GetInventoryBagIndexOfItemTypeBJ(whichUnit, itemId) > 0
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param whichEquipmentType equipmentTypePick Equipment-Type.
---@return integer
function GetInventoryBagIndexOfEquipmentTypeBJ(whichUnit, whichEquipmentType)
    local index
    local indexItem

    index = 0
    while true do
        indexItem = BlzUnitItemInBagSlot(whichUnit, index)
        if (indexItem ~= nil) and (BlzGetItemEquipmentType(indexItem) == whichEquipmentType) then
            return index + 1
        end

        index = index + 1
        if index >= bj_MAX_EXTENDED_INVENTORY then break end
    end
    return 0
end

-- ===========================================================================

--- 'Item In Bag Slot By Hero Of Equipment Type' - Item
--- bagged by `Hero` of equipment type `Equipment-Type`.
---
--- **Patch:** 3.0.0.24268.
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param whichEquipmentType equipmentTypePick Equipment-Type.
---@return item?
function GetItemOfEquipmentTypeFromUnitBagBJ(whichUnit, whichEquipmentType)
    local index = GetInventoryBagIndexOfEquipmentTypeBJ(whichUnit, whichEquipmentType)

    if (index == 0) then
        return nil
    else
        return BlzUnitItemInBagSlot(whichUnit, index - 1)
    end
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---
---@see UnitHasItemOfTypeEquippedBJ
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@return integer
function GetEquipmentInventoryIndexOfItemTypeBJ(whichUnit, itemId)
    local index
    local indexItem

    index = 0
    while true do
        indexItem = BlzUnitItemInEquipmentSlot(whichUnit, ConvertLoadoutSlot(index))
        if (indexItem ~= nil) and (GetItemTypeId(indexItem) == itemId) then
            return index + 1
        end

        index = index + 1
        if index >= bj_MAX_EQUIPMENT_INVENTORY then break end
    end
    return 0
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param whichEquipmentType equipmentTypePick Equipment-Type.
---@return integer
function GetEquipmentInventoryIndexOfEquipmentTypeBJ(whichUnit, whichEquipmentType)
    local index
    local indexItem

    index = 0
    while true do
        indexItem = BlzUnitItemInEquipmentSlot(whichUnit, ConvertLoadoutSlot(index))
        if (indexItem ~= nil) and (BlzGetItemEquipmentType(indexItem) == whichEquipmentType) then
            return index + 1
        end

        index = index + 1
        if index >= bj_MAX_EQUIPMENT_INVENTORY then break end
    end
    return 0
end

-- ===========================================================================

--- 'Item Equipped By Hero of Type' - Item equipped by `Hero` of type `Item-Type`.
---
--- **Patch:** 3.0.0.24268.
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@return item?
function GetItemEquippedByHeroOfTypeBJ(whichUnit, itemId)
    local index = GetEquipmentInventoryIndexOfItemTypeBJ(whichUnit, itemId)

    if (index == 0) then
        return nil
    else
        return BlzUnitItemInEquipmentSlot(whichUnit, ConvertLoadoutSlot(index - 1))
    end
end

-- ===========================================================================

--- 'Item Equipped By Hero of Equipment Type' - Item
--- equipped by `Hero` of equipment type `Equipment-Type`.
---
--- **Patch:** 3.0.0.24268.
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param whichEquipmentType equipmentTypePick Equipment-Type.
---@return item?
function GetItemEquippedByHeroOfEquipmentTypeBJ(whichUnit, whichEquipmentType)
    local index = GetEquipmentInventoryIndexOfEquipmentTypeBJ(whichUnit, whichEquipmentType)

    if (index == 0) then
        return nil
    else
        return BlzUnitItemInEquipmentSlot(whichUnit, ConvertLoadoutSlot(index - 1))
    end
end

-- ===========================================================================

--- 'Hero Has Item Of Type Equipped' - `Hero` has an item of type `Item-Type` equipped.
---
--- **Patch:** 3.0.0.24268.
---
---@see GetEquipmentInventoryIndexOfItemTypeBJ
---@param whichUnit unit = `GetTriggerUnit()`. Hero.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@return boolean
function UnitHasItemOfTypeEquippedBJ(whichUnit, itemId)
    return GetEquipmentInventoryIndexOfItemTypeBJ(whichUnit, itemId) > 0
end

-- ===========================================================================

--- 'Count Items Carried' - Number of items carried by `Unit`.
---
--- **Patch:** 1.13.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return integer
function UnitInventoryCount(whichUnit)
    local index = 0
    local count = 0

    while true do
        if (UnitItemInSlot(whichUnit, index) ~= nil) then
            count = count + 1
        end

        index = index + 1
        if index >= bj_MAX_INVENTORY then break end
    end

    return count
end

-- ===========================================================================

--- 'Size of Inventory' - Size of inventory for `Unit`.
---
--- **Patch:** 1.17a.
---
---@see UnitInventorySize use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return integer
function UnitInventorySizeBJ(whichUnit)
    return UnitInventorySize(whichUnit)
end

-- ===========================================================================

--- 'Count Items In Bag' - Number of items carried in bag by `Unit`.
---
--- **Patch:** 3.0.0.24268.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return integer
function UnitExtendedInventoryCount(whichUnit)
    local index = 0
    local count = 0

    while true do
        if (BlzUnitItemInBagSlot(whichUnit, index) ~= nil) then
            count = count + 1
        end

        index = index + 1
        if index >= bj_MAX_EXTENDED_INVENTORY then break end
    end

    return count
end

-- ===========================================================================

--- 'Size of Bag' - Size of bag for `Unit`.
---
--- **Patch:** 3.0.0.24268.
---
---@see BlzUnitExtendedInventorySize use native instead.
---@see UnitExtendedInventorySize
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return integer
function UnitExtendedInventorySizeBJ(whichUnit)
    return BlzUnitExtendedInventorySize(whichUnit)
end

-- ===========================================================================

--- 'Count Items Equipped' - Number of items equipped by `Unit`.
---
--- **Patch:** 3.0.0.24268.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return integer
function UnitEquipmentCount(whichUnit)
    local index = 0
    local count = 0

    while true do
        if (BlzUnitItemInEquipmentSlot(whichUnit, ConvertLoadoutSlot(index)) ~= nil) then
            count = count + 1
        end

        index = index + 1
        if index >= bj_MAX_EQUIPMENT_INVENTORY then break end
    end

    return count
end

-- ===========================================================================

--- 'Make Invulnerable/Vulnerable' - Make `Item` `Invulnerable/Vulnerable`.
---
---@see SetItemInvulnerable use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param flag boolean = `true`. Invulnerable/Vulnerable.
function SetItemInvulnerableBJ(whichItem, flag)
    SetItemInvulnerable(whichItem, flag)
end

-- ===========================================================================

--- 'Make Item Drop From Heroes Upon Death' - Make `Item` `Drop from/Stay with` Heroes upon death.
---
---@see SetItemDropOnDeath use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param flag boolean = `true`. Drop from/Stay with.
function SetItemDropOnDeathBJ(whichItem, flag)
    SetItemDropOnDeath(whichItem, flag)
end

-- ===========================================================================

--- 'Make Undroppable' - Make `Item` `Droppable/Undroppable`.
---
--- An undroppable item cannot be removed from a Hero's inventory once it has been picked up.
---
---@see SetItemDroppable use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param flag boolean = `false`. Droppable/Undroppable.
function SetItemDroppableBJ(whichItem, flag)
    SetItemDroppable(whichItem, flag)
end

-- ===========================================================================

--- 'Change Owner' - Change ownership of `Item` to `Player` and `Change/Retain Color`.
---
--- Not all items are capable of changing color.
---
---@see SetItemPlayer use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param whichPlayer player = `Player(0)`. Player.
---@param changeColor boolean = `true`. Change/Retain Color.
function SetItemPlayerBJ(whichItem, whichPlayer, changeColor)
    SetItemPlayer(whichItem, whichPlayer, changeColor)
end

-- ===========================================================================

--- 'Show/Hide Item' - `Show/Hide` `Item`.
---
--- This hides items on the ground. It does not affect items held by units.
---
--- **Patch:** 1.07.
---
---@see SetItemVisible use native instead.
---@param show boolean = `false`. Show/Hide.
---@param whichItem item = `GetLastCreatedItem()`. Item.
function SetItemVisibleBJ(show, whichItem)
    SetItemVisible(whichItem, show)
end

-- ===========================================================================

--- 'Item Is Hidden' - `Item` is hidden.
---
--- Items held by units are considered hidden.
---
--- **Patch:** 1.07.
---
---@see IsItemVisible
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@return boolean
function IsItemHiddenBJ(whichItem)
    return not IsItemVisible(whichItem)
end

-- ===========================================================================

--- 'Random Item-Type' - Random level `Level` item-type.
---
--- This function corresponds to the original unclassified
--- item system with levels 0-10. Use -1 for any level.
---
---@see ChooseRandomItem use native instead.
---@param level integer = `1`, lim: `[-1,10]`.
---@return integer
function ChooseRandomItemBJ(level)
    return ChooseRandomItem(level)
end

-- ===========================================================================

--- 'Random Item-Type Of Class' - Random level `Level`.`Class` item-type.
---
--- This function corresponds to the newer item classification
--- system with levels 0-8. Use -1 for any level.
---
--- **Patch:** 1.07.
---
---@see ChooseRandomItemEx use native instead.
---@param level integer = `1`, lim: `[-1,8]`.
---@param whichType itemType = `ITEM_TYPE_ANY`. Class.
---@return integer
function ChooseRandomItemExBJ(level, whichType)
    return ChooseRandomItemEx(whichType, level)
end

-- ===========================================================================

--- 'Random Item-Type Of Class With Filter' - Random level
--- `Level`.`Class`,`EquipmentType`,`ItemTag` item-type.
---
--- **Patch:** 3.0.0.24268.
---
---@see ChooseRandomItemExWithFilter use native instead.
---@param level integer = `1`, lim: `[-1,8]`.
---@param whichType itemType = `ITEM_TYPE_ANY`. Class.
---@param whichEquipmentType equipmentTypePick = `EQUIPMENT_TYPE_ANY`. EquipmentType.
---@param whichTag itemTagPick = `ITEMTAG_TYPE_ANY`. ItemTag.
---@return integer
function ChooseRandomItemExWithFilterBJ(level, whichType, whichEquipmentType, whichTag)
    return ChooseRandomItemExWithFilter(whichType, level, whichEquipmentType, whichTag)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24306.
---
---@see ChooseRandomItemExWithFilterAndIncludes use native instead.
---@param level integer
---@param whichType itemType
---@param whichEquipmentType equipmentTypePick
---@param whichTag itemTagPick
---@param includeInvalidMorphs boolean
---@param includeNonPickRandom boolean
---@return integer
function ChooseRandomItemExWithFilterAndIncludesBJ(level, whichType, whichEquipmentType, whichTag, includeInvalidMorphs, includeNonPickRandom)
    return ChooseRandomItemExWithFilterAndIncludes(whichType, level, whichEquipmentType, whichTag, includeInvalidMorphs,
        includeNonPickRandom)
end

-- ===========================================================================

--- 'Random Neutral Building Unit-Type' - Random neutral building unit-type.
---
---@see ChooseRandomNPBuilding use native instead.
---@return integer
function ChooseRandomNPBuildingBJ()
    return ChooseRandomNPBuilding()
end

-- ===========================================================================

--- 'Random Creep Unit-Type' - Random level `Level` creep unit-type.
---
--- Use -1 for any level.
---
---@see ChooseRandomCreep use native instead.
---@param level integer = `1`, lim: `[-1,10]`.
---@return integer
function ChooseRandomCreepBJ(level)
    return ChooseRandomCreep(level)
end

-- ===========================================================================

--- 'Pick Every Item In Region And Do Action' - Pick every item in `Region` and do `Action`.
---
--- Use 'Picked Item' to refer each item as it is picked. Wait actions should not be used within
--- this function. This works for every item in the region, including hidden items.
---
--- **Note:** Includes hidden items on the Ground. `IsItemVisible` & `SetItemVisible`.
---
--- **Patch:** 1.07.
---
---@see EnumItemsInRect
---@param r rect = `GetPlayableMapRect()`. Region.
---@param actionFunc function = `DoNothing()`. Action.
function EnumItemsInRectBJ(r, actionFunc)
    EnumItemsInRect(r, nil, actionFunc)
end

-- ===========================================================================

--- **Patch:** 1.07.
---
---@see GroupPickRandomUnitEnum for the details of this algorithm.
function RandomItemInRectBJEnum()
    bj_itemRandomConsidered = bj_itemRandomConsidered + 1
    if (GetRandomInt(1, bj_itemRandomConsidered) == 1) then
        bj_itemRandomCurrentPick = GetEnumItem()
    end
end

-- ===========================================================================

--- 'Random Item In Region Matching Condition' - Random item in `Region` matching `Condition`.
---
--- Use 'Matching Item' to refer to the item being considered.
---
--- Picks a random item from within a rect, matching a condition.
---
--- **Patch:** 1.07.
---@param r rect = `GetPlayableMapRect()`. Region.
---@param filter boolexpr? = `nil`. Condition.
---@return item?
function RandomItemInRectBJ(r, filter)
    bj_itemRandomConsidered = 0
    bj_itemRandomCurrentPick = nil
    EnumItemsInRect(r, filter, RandomItemInRectBJEnum)
    DestroyBoolExpr(filter)
    return bj_itemRandomCurrentPick
end

-- ===========================================================================

--- 'Random Item In Region' - Random item in `Region`.
---
--- Picks a random item from within a rect.
---
--- **Patch:** 1.07.
---@param r rect = `GetPlayableMapRect()`. Region.
---@return item?
function RandomItemInRectSimpleBJ(r)
    return RandomItemInRectBJ(r, nil)
end

-- ===========================================================================

--- 'Item Status Check' - `Item` is `Status`.
---
--- **Patch:** 1.07.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param status itemStatus = `bj_ITEM_STATUS_HIDDEN`.
---@return boolean
function CheckItemStatus(whichItem, status)
    if (status == bj_ITEM_STATUS_HIDDEN) then
        return not IsItemVisible(whichItem)
    elseif (status == bj_ITEM_STATUS_OWNED) then
        return IsItemOwned(whichItem)
    elseif (status == bj_ITEM_STATUS_INVULNERABLE) then
        return IsItemInvulnerable(whichItem)
    elseif (status == bj_ITEM_STATUS_POWERUP) then
        return IsItemPowerup(whichItem)
    elseif (status == bj_ITEM_STATUS_SELLABLE) then
        return IsItemSellable(whichItem)
    elseif (status == bj_ITEM_STATUS_PAWNABLE) then
        return IsItemPawnable(whichItem)
    else
        --  Unrecognized status - return false
        return false
    end
end

-- ===========================================================================

--- 'Item-Type Status Check' - `Item-Type` is `Status`.
---
--- **Patch:** 1.07.
---@param itemId integer = `GetItemTypeId`. Item-Type.
---@param status itemCodeStatus = `bj_ITEMCODE_STATUS_POWERUP`.
---@return boolean
function CheckItemcodeStatus(itemId, status)
    if (status == bj_ITEMCODE_STATUS_POWERUP) then
        return IsItemIdPowerup(itemId)
    elseif (status == bj_ITEMCODE_STATUS_SELLABLE) then
        return IsItemIdSellable(itemId)
    elseif (status == bj_ITEMCODE_STATUS_PAWNABLE) then
        return IsItemIdPawnable(itemId)
    else
        --  Unrecognized status - return false
        return false
    end
end

-- ***************************************************************************
-- *
-- *  Unit Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Convert Unit-Type To Order' - Order(`Unit-Type`).
---@param unitId integer = `FourCC 'hfoo'`. Unit-Type.
---@return integer
function UnitId2OrderIdBJ(unitId)
    return unitId
end

-- ===========================================================================

--- 'Convert String To Unit-Type' - Unit-type(`String`).
---
---@see UnitId use native instead.
---@param unitIdString string = `"footman"`. String.
---@return integer
function String2UnitIdBJ(unitIdString)
    return UnitId(unitIdString)
end

-- ===========================================================================

--- 'Convert Unit-Type To String' - String(`Unit-Type`).
---
--- **Example (Lua):**
--- `UnitId2String( FourCC("hfoo") ) --> "footman" (internal name, not localized)`{.lua}.
---
--- **Bug:** Always returns null after the game is loaded/if the game is a replay.
---
--- **Bug:** Do not use this in a global initialisation (on map init) as it returns null there.
---
---@see UnitId2String
---@param unitId integer = `GetUnitTypeId`. Unit-Type.
---@return string
function UnitId2StringBJ(unitId)
    local unitString = UnitId2String(unitId)

    if (unitString ~= nil) then
        return unitString
    end

    --  The unitId was not recognized - return an empty string.
    return ""
end

-- ===========================================================================

--- 'Convert String To Order' - Order(`String`).
---
--- Example order strings: ''harvest'', ''move'', ''smart'', ''attack''.
---
--- Returns an internal ID for the unit order string.
---
--- **Example (Lua):**
---
--- ```lua
--- OrderId("humanbuild") == 851995 -- this order opens the human build menu
--- ```
---
--- **Bug:** Do not use this in a global initialisation (map init) as it returns 0 there.
---
--- **Bug:** Orders: `humainbuild` / `orcbuild` / `nightelfbuild` / `undeadbuild` are
--- [totally broken](https://www.hiveworkshop.com/threads/build-order-causing-all-player-builders-to-open-build-menu.339196/post-3529953),
--- don't issue them.
---
---@see OrderId
---@param orderIdString string = `"stop"`. String.
---@return integer
function String2OrderIdBJ(orderIdString)
    local orderId

    --  Check to see if it's a generic order.
    orderId = OrderId(orderIdString)
    if (orderId ~= 0) then
        return orderId
    end

    --  Check to see if it's a (train) unit order.
    orderId = UnitId(orderIdString)
    if (orderId ~= 0) then
        return orderId
    end

    --  Unrecognized - return 0
    return 0
end

-- ===========================================================================

--- 'Convert Order To String' - String(`Order`).
---
--- Example order strings: ''harvest'', ''move'', ''smart'', ''attack''.
---
--- Returns the human-readable unit order string.
---
--- Not all order IDs have a corresponding text string. Returns empty string in this case.
---
--- **Example (Lua):**
---
--- ```lua
--- OrderId2String(851995) --> returns "humanbuild" (opens human build menu)
--- ```
---
--- **Bug:** Always returns null after the game is loaded/if the game is a replay.
---
--- **Bug:** Do not use this in a global initialisation (map init) as it returns null there.
---
---@see OrderId2String
---@param orderId integer = `GetIssuedOrderIdBJ()`. Order.
---@return string
function OrderId2StringBJ(orderId)
    local orderString

    --  Check to see if it's a generic order.
    orderString = OrderId2String(orderId)
    if (orderString ~= nil) then
        return orderString
    end

    --  Check to see if it's a (train) unit order.
    orderString = UnitId2String(orderId)
    if (orderString ~= nil) then
        return orderString
    end

    --  Unrecognized - return an empty string.
    return ""
end

-- ===========================================================================

--- 'Issued Order' - Issued order.
---
--- When responding to 'Is Issued An Order' unit events, this refers to the order being issued.
---
---@see GetIssuedOrderId use native instead.
---@return integer
function GetIssuedOrderIdBJ()
    return GetIssuedOrderId()
end

-- ===========================================================================

--- 'Killing Unit' - Killing unit.
---
--- When responding to a 'Dies' unit event, this refers to the killer of the dying unit. In cases
--- where a unit dies from a source other than a killing unit, this returns 'No unit'.
---
---@see GetKillingUnit use native instead.
---@return unit?
function GetKillingUnitBJ()
    return GetKillingUnit()
end

-- ===========================================================================

---@see CreateUnitAtLoc
---@param id player = `Player(0)`. The owner of the unit.
---@param unitid integer = `FourCC 'hfoo'`. The rawcode of the unit.
---@param loc location = `GetRectCenter`. The position of the unit.
---@param face number = `bj_UNIT_FACING`, lim: `[0,360]`. Unit facing in degrees.
---@return unit
function CreateUnitAtLocSaveLast(id, unitid, loc, face)
    if (unitid == FourCC('ugol')) then
        bj_lastCreatedUnit = CreateBlightedGoldmine(id, GetLocationX(loc), GetLocationY(loc), face)
    else
        bj_lastCreatedUnit = CreateUnitAtLoc(id, unitid, loc, face)
    end

    return bj_lastCreatedUnit
end

-- ===========================================================================

--- 'Last Created Unit' - Last created unit.
---
--- This is the last unit created via a 'Unit - Create' trigger action.
---@return unit
function GetLastCreatedUnit()
    return bj_lastCreatedUnit
end

-- ===========================================================================

--- 'Create Units Facing Angle' - Create `Number` `Unit`
--- for `Player` at `Point` facing `Direction` degrees.
---
--- The facing angle is expected in degrees, with 0 being east and 90
--- being north. Use 'Last Created Unit Group' to refer to these created
--- units. Use 'Last Created Unit' to refer to exactly one of these units.
---@param count integer = `1`, lim: `[1,)`. Number.
---@param unitId integer = `FourCC 'hfoo'`. The rawcode of the unit.
---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Point.
---@param face number = `bj_UNIT_FACING`, lim: `[0,360]`. Direction.
---@return group
function CreateNUnitsAtLoc(count, unitId, whichPlayer, loc, face)
    GroupClear(bj_lastCreatedGroup)
    while true do
        count = count - 1
        if count < 0 then break end
        CreateUnitAtLocSaveLast(whichPlayer, unitId, loc, face)
        GroupAddUnit(bj_lastCreatedGroup, bj_lastCreatedUnit)
    end
    return bj_lastCreatedGroup
end

-- ===========================================================================

--- 'Create Units Facing Point' - Create `Number` `Unit` for `Player` at `Point` facing `Point`.
---
--- Use 'Last Created Unit Group' to refer to these created units.
--- Use 'Last Created Unit' to refer to exactly one of these units.
---@param count integer = `1`, lim: `[1,)`. Number.
---@param unitId integer = `FourCC 'hfoo'`. The rawcode of the unit.
---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Point.
---@param lookAt location = `GetUnitLoc`. Point.
---@return group
function CreateNUnitsAtLocFacingLocBJ(count, unitId, whichPlayer, loc, lookAt)
    return CreateNUnitsAtLoc(count, unitId, whichPlayer, loc, AngleBetweenPoints(loc, lookAt))
end

-- ===========================================================================

--- **Patch:** 1.07.
function GetLastCreatedGroupEnum()
    GroupAddUnit(bj_groupLastCreatedDest, GetEnumUnit())
end

-- ===========================================================================

--- 'Last Created Unit Group' - Last created unit group.
---
--- This is the last set of units created via a 'Unit - Create' trigger action.
---@return group
function GetLastCreatedGroup()
    bj_groupLastCreatedDest = CreateGroup()
    ForGroup(bj_lastCreatedGroup, GetLastCreatedGroupEnum)
    return bj_groupLastCreatedDest
end

-- ===========================================================================

--- 'Create Corpse' - Create a `Unit` corpse for `Player` at `Point`.
---
--- Not all units have corpse forms. Use 'Last Created Unit' to refer to this unit.
---
---@see CreateCorpse
---@param unitid integer = `FourCC 'hfoo'`. The rawcode of the unit for the corpse.
---@param whichPlayer player = `Player(0)`. The owner of the corpse.
---@param loc location = `GetRectCenter`. Point.
---@return unit
function CreateCorpseLocBJ(unitid, whichPlayer, loc)
    bj_lastCreatedUnit = CreateCorpse(whichPlayer, unitid, GetLocationX(loc), GetLocationY(loc), GetRandomReal(0, 360))
    return bj_lastCreatedUnit
end

-- ===========================================================================

--- 'Suspend Corpse Decay' - `Suspend/Resume` corpse decay for `Unit`.
---
--- This only works on corpses, and only after the corpses' death animations have finished.
---
---@see UnitSuspendDecay use native instead.
---@param suspend boolean = `true`. Suspend/Resume.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function UnitSuspendDecayBJ(suspend, whichUnit)
    UnitSuspendDecay(whichUnit, suspend)
end

-- ===========================================================================

--- **Patch:** 1.07.
function DelayedSuspendDecayStopAnimEnum()
    local enumUnit = GetEnumUnit()

    if (GetUnitState(enumUnit, UNIT_STATE_LIFE) <= 0) then
        SetUnitTimeScale(enumUnit, 0.0001)
    end
end

-- ===========================================================================

--- **Patch:** 1.07.
function DelayedSuspendDecayBoneEnum()
    local enumUnit = GetEnumUnit()

    if (GetUnitState(enumUnit, UNIT_STATE_LIFE) <= 0) then
        UnitSuspendDecay(enumUnit, true)
        SetUnitTimeScale(enumUnit, 0.0001)
    end
end

-- ===========================================================================

--- Game code explicitly sets the animation back to "decay bone" after the
--- initial corpse fades away, so we reset it now.  It's best not to show
--- off corpses thus created until after this grace period has passed.
---
--- **Patch:** 1.07.
function DelayedSuspendDecayFleshEnum()
    local enumUnit = GetEnumUnit()

    if (GetUnitState(enumUnit, UNIT_STATE_LIFE) <= 0) then
        UnitSuspendDecay(enumUnit, true)
        SetUnitTimeScale(enumUnit, 10.0)
        SetUnitAnimation(enumUnit, "decay flesh")
    end
end

-- ===========================================================================

--- Waits a short period of time to ensure that the corpse is
--- decaying, and then suspend the animation and corpse decay.
---
--- **Patch:** 1.07.
function DelayedSuspendDecay()
    local boneGroup
    local fleshGroup

    --  Switch the global unit groups over to local variables and recreate
    --  the global versions, so that this function can handle overlapping
    --  calls.
    boneGroup = bj_suspendDecayBoneGroup
    fleshGroup = bj_suspendDecayFleshGroup
    bj_suspendDecayBoneGroup = CreateGroup()
    bj_suspendDecayFleshGroup = CreateGroup()

    ForGroup(fleshGroup, DelayedSuspendDecayStopAnimEnum)
    ForGroup(boneGroup, DelayedSuspendDecayStopAnimEnum)

    TriggerSleepAction(bj_CORPSE_MAX_DEATH_TIME)
    ForGroup(fleshGroup, DelayedSuspendDecayFleshEnum)
    ForGroup(boneGroup, DelayedSuspendDecayBoneEnum)

    TriggerSleepAction(0.05)
    ForGroup(fleshGroup, DelayedSuspendDecayStopAnimEnum)

    DestroyGroup(boneGroup)
    DestroyGroup(fleshGroup)
end

-- ===========================================================================

--- **Patch:** 1.07.
function DelayedSuspendDecayCreate()
    bj_delayedSuspendDecayTrig = CreateTrigger()
    TriggerRegisterTimerExpireEvent(bj_delayedSuspendDecayTrig, bj_delayedSuspendDecayTimer)
    TriggerAddAction(bj_delayedSuspendDecayTrig, DelayedSuspendDecay)
end

-- ===========================================================================

--- 'Create Permanent Corpse' - Create a permanent `Style` `Unit`
--- corpse for `Player` at `Point` facing `Direction` degrees.
---
--- Fleshy corpses will often appear skeletal for the first 8 seconds of their existence.
---
--- **Patch:** 1.07.
---@param style corpseCreation = `bj_CORPSETYPE_BONE`.
---@param unitid integer = `FourCC 'hfoo'`. The rawcode of the unit for the corpse.
---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Point.
---@param facing number = `GetRandomDirectionDeg()`, lim: `[0,360]`. Unit facing in degrees.
---@return unit
function CreatePermanentCorpseLocBJ(style, unitid, whichPlayer, loc, facing)
    bj_lastCreatedUnit = CreateCorpse(whichPlayer, unitid, GetLocationX(loc), GetLocationY(loc), facing)
    SetUnitBlendTime(bj_lastCreatedUnit, 0)

    if (style == bj_CORPSETYPE_FLESH) then
        SetUnitAnimation(bj_lastCreatedUnit, "decay flesh")
        GroupAddUnit(bj_suspendDecayFleshGroup, bj_lastCreatedUnit)
    elseif (style == bj_CORPSETYPE_BONE) then
        SetUnitAnimation(bj_lastCreatedUnit, "decay bone")
        GroupAddUnit(bj_suspendDecayBoneGroup, bj_lastCreatedUnit)
    else
        --  Unknown decay style - treat as skeletal.
        SetUnitAnimation(bj_lastCreatedUnit, "decay bone")
        GroupAddUnit(bj_suspendDecayBoneGroup, bj_lastCreatedUnit)
    end

    TimerStart(bj_delayedSuspendDecayTimer, 0.05, false, nil)
    return bj_lastCreatedUnit
end

-- ===========================================================================

--- 'Property' - `Property` of `Unit`.
---
--- The arguments are swapped for WorldEdit usage. Equivalent to `GetUnitState`.
---
---@see GetUnitState use native instead.
---@param whichState unitState = `UNIT_STATE_LIFE`. Property.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return number
function GetUnitStateSwap(whichState, whichUnit)
    return GetUnitState(whichUnit, whichState)
end

-- ===========================================================================

--- Returns the current unit state in percent. Unit states representing
--- current value and max value must be provided in that order.
---
--- In case of failure returns 0.
---
--- **Example:** a unit with 30/60 HP will return 50.0, meaning the unit is at 50% HP.
---
--- **Patch:** 1.07.
---
---@see GetUnitState
---@param whichUnit unit? = `GetTriggerUnit()`. Unit.
---@param whichState unitState = `UNIT_STATE_LIFE`.
---@param whichMaxState unitState = `UNIT_STATE_MAX_LIFE`.
---@return number
function GetUnitStatePercent(whichUnit, whichState, whichMaxState)
    local value = GetUnitState(whichUnit, whichState)
    local maxValue = GetUnitState(whichUnit, whichMaxState)

    --  Return 0 for null units.
    if (whichUnit == nil) or (maxValue == 0) then
        return 0.0
    end

    return value / maxValue * 100.0
end

-- ===========================================================================

--- 'Percentage Life' - Percentage life of `Unit`.
---
--- **Patch:** 1.07.
---@param whichUnit unit? = `GetTriggerUnit()`. Unit.
---@return number
function GetUnitLifePercent(whichUnit)
    return GetUnitStatePercent(whichUnit, UNIT_STATE_LIFE, UNIT_STATE_MAX_LIFE)
end

-- ===========================================================================

--- 'Percentage Mana' - Percentage mana of `Unit`.
---
--- **Patch:** 1.07.
---@param whichUnit unit? = `GetTriggerUnit()`. Unit.
---@return number
function GetUnitManaPercent(whichUnit)
    return GetUnitStatePercent(whichUnit, UNIT_STATE_MANA, UNIT_STATE_MAX_MANA)
end

-- ===========================================================================

--- 'Select Unit' - Select `Unit`.
---
--- Deselects all units and selects only the given unit.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function SelectUnitSingle(whichUnit)
    ClearSelection()
    SelectUnit(whichUnit, true)
end

-- ===========================================================================

--- **Bug:** If you use this function to select a unit after calling `ClearSelection` (like
--- `SelectUnitSingle` does) and you have a unit sub-menu opened (like spellbook or build
--- structure), the command buttons of the selected unit won't show until you select another unit.
function SelectGroupBJEnum()
    SelectUnit(GetEnumUnit(), true)
end

-- ===========================================================================

--- 'Select Unit Group' - Select `Unit Group`.
---
--- Deselects all units and selects up to 12 units of the unit group.
---@param g group = `GetUnitsInRectAll`. Unit Group.
function SelectGroupBJ(g)
    ClearSelection()
    ForGroup(g, SelectGroupBJEnum)
end

-- ===========================================================================

--- 'Add Unit' - Add `Unit` to selection.
---
--- Selects the given unit in addition to whatever is already selected.
---
--- **Bug:** If you use this function to select a unit after calling `ClearSelection` (like
--- `SelectUnitSingle` does) and you have a unit sub-menu opened (like spellbook or build
--- structure), the command buttons of the selected unit won't show until you select another unit.
---
---@see SelectUnit
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function SelectUnitAdd(whichUnit)
    SelectUnit(whichUnit, true)
end

-- ===========================================================================

--- 'Remove Unit' - Remove `Unit` from selection.
---
--- Deselects the given unit, retaining the rest of the current selection.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function SelectUnitRemove(whichUnit)
    SelectUnit(whichUnit, false)
end

-- ===========================================================================

--- 'Clear Selection For Player' - Clear selection for `Player`.
---
--- Forces a player to deselect all units.
---
--- **Patch:** 1.07.
---
---@see ClearSelection
---@param whichPlayer player = `Player(0)`. Player.
function ClearSelectionForPlayer(whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        ClearSelection()
    end
end

-- ===========================================================================

--- 'Select Unit For Player' - Select `Unit` for `Player`.
---
--- Forces a player to deselect all units and select only the given unit.
---
--- **Patch:** 1.07.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichPlayer player = `Player(0)`. Player.
function SelectUnitForPlayerSingle(whichUnit, whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        ClearSelection()
        SelectUnit(whichUnit, true)
    end
end

-- ===========================================================================

--- 'Select Unit Group For Player' - Select `Unit Group` for `Player`.
---
--- Forces a player to deselect all units and select up to 12 units of the unit group.
---
--- **Patch:** 1.07.
---@param g group = `GetUnitsInRectAll`. Unit Group.
---@param whichPlayer player = `Player(0)`. Player.
function SelectGroupForPlayerBJ(g, whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        ClearSelection()
        ForGroup(g, SelectGroupBJEnum)
    end
end

-- ===========================================================================

--- 'Add Unit To Selection For Player' - Add `Unit` to selection for `Player`.
---
--- Forces a player to select the given unit in addition to whatever is already selected.
---
--- **Patch:** 1.07.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichPlayer player = `Player(0)`. Player.
function SelectUnitAddForPlayer(whichUnit, whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SelectUnit(whichUnit, true)
    end
end

-- ===========================================================================

--- 'Remove Unit From Selection For Player' - Remove `Unit` from selection for `Player`.
---
--- Forces a player to deselect the given unit, retaining the rest of the current selection.
---
--- **Patch:** 1.07.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichPlayer player = `Player(0)`. Player.
function SelectUnitRemoveForPlayer(whichUnit, whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SelectUnit(whichUnit, false)
    end
end

-- ===========================================================================

--- 'Set Life (To Value)' - Set life of `Unit` to `Value`.
---
---@see SetUnitState
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param newValue number = `GetUnitStateSwap`, lim: `[0,)`. Value.
function SetUnitLifeBJ(whichUnit, newValue)
    SetUnitState(whichUnit, UNIT_STATE_LIFE, RMaxBJ(0, newValue))
end

-- ===========================================================================

--- 'Set Mana (To Value)' - Set mana of `Unit` to `Value`.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param newValue number = `0`, lim: `[0,)`. Value.
function SetUnitManaBJ(whichUnit, newValue)
    SetUnitState(whichUnit, UNIT_STATE_MANA, RMaxBJ(0, newValue))
end

-- ===========================================================================

--- 'Set Life (To Percentage)' - Set life of `Unit` to `Percent`%.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param percent number = `100`, lim: `[0,100]`.
function SetUnitLifePercentBJ(whichUnit, percent)
    SetUnitState(whichUnit, UNIT_STATE_LIFE, GetUnitState(whichUnit, UNIT_STATE_MAX_LIFE) * RMaxBJ(0, percent) * 0.01)
end

-- ===========================================================================

--- 'Set Mana (To Percentage)' - Set mana of `Unit` to `Percent`%.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param percent number = `100`, lim: `[0,100]`.
function SetUnitManaPercentBJ(whichUnit, percent)
    SetUnitState(whichUnit, UNIT_STATE_MANA, GetUnitState(whichUnit, UNIT_STATE_MAX_MANA) * RMaxBJ(0, percent) * 0.01)
end

-- ===========================================================================

--- 'Unit Is Dead' - `Unit` is dead.
---
--- Having non negative life doesn't imply the unit being necessarily dead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function IsUnitDeadBJ(whichUnit)
    return GetUnitState(whichUnit, UNIT_STATE_LIFE) <= 0
end

-- ===========================================================================

--- 'Unit Is Alive' - `Unit` is alive.
---
--- Having positive life doesn't imply the unit being necessarily alive.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function IsUnitAliveBJ(whichUnit)
    return not IsUnitDeadBJ(whichUnit)
end

-- ===========================================================================

--- **Patch:** 3.0.1.24360.
---
---@see BlzUnitIsAlive
---@param whichUnit unit
---@return boolean
function UnitIsDeadBJ(whichUnit)
    return not BlzUnitIsAlive(whichUnit)
end

-- ===========================================================================

--- **Patch:** 3.0.1.24360.
---
---@see BlzUnitIsAlive use native instead.
---@param whichUnit unit
---@return boolean
function UnitIsAliveBJ(whichUnit)
    return BlzUnitIsAlive(whichUnit)
end

-- ===========================================================================

function IsUnitGroupDeadBJEnum()
    if not IsUnitDeadBJ(GetEnumUnit()) then
        bj_isUnitGroupDeadResult = false
    end
end

-- ===========================================================================

--- 'Units Of Unit Group Are Dead' - All units of `Unit Group` are dead.
---
--- This is true if every unit in the unit group is dead. Affected by Set Destroy Next.
---
--- Returns true if every unit of the group is dead.
---@param g group = `GetUnitsInRectAll`. Unit Group.
---@return boolean
function IsUnitGroupDeadBJ(g)
    --  If the user wants the group destroyed, remember that fact and clear
    --  the flag, in case it is used again in the callback.
    local wantDestroy = bj_wantDestroyGroup
    bj_wantDestroyGroup = false

    bj_isUnitGroupDeadResult = true
    ForGroup(g, IsUnitGroupDeadBJEnum)

    --  If the user wants the group destroyed, do so now.
    if (wantDestroy) then
        DestroyGroup(g)
    end
    return bj_isUnitGroupDeadResult
end

-- ===========================================================================

function IsUnitGroupEmptyBJEnum()
    bj_isUnitGroupEmptyResult = false
end

-- ===========================================================================

--- 'Unit Group Is Empty' - `Unit Group` is empty.
---
--- This is true if the unit group contains no units. Affected by Set Destroy Next.
---
--- Returns true if the group contains no units.
---@param g group = `GetUnitsInRectAll`. Unit Group.
---@return boolean
function IsUnitGroupEmptyBJ(g)
    --  If the user wants the group destroyed, remember that fact and clear
    --  the flag, in case it is used again in the callback.
    local wantDestroy = bj_wantDestroyGroup
    bj_wantDestroyGroup = false

    bj_isUnitGroupEmptyResult = true
    ForGroup(g, IsUnitGroupEmptyBJEnum)

    --  If the user wants the group destroyed, do so now.
    if (wantDestroy) then
        DestroyGroup(g)
    end
    return bj_isUnitGroupEmptyResult
end

-- ===========================================================================

function IsUnitGroupInRectBJEnum()
    if not RectContainsUnit(bj_isUnitGroupInRectRect, GetEnumUnit()) then
        bj_isUnitGroupInRectResult = false
    end
end

-- ===========================================================================

--- 'Units Of Unit Group Are In Region' - All units of `Unit Group` are in `Region`.
---
--- This is true if every unit in the unit group is in the given region.
---
--- Returns true if every unit of the group is within the given rect.
---@param g group = `GetUnitsInRectAll`. Unit Group.
---@param r rect Region.
---@return boolean
function IsUnitGroupInRectBJ(g, r)
    bj_isUnitGroupInRectResult = true
    bj_isUnitGroupInRectRect = r
    ForGroup(g, IsUnitGroupInRectBJEnum)
    return bj_isUnitGroupInRectResult
end

-- ===========================================================================

--- 'Unit Is Hidden' - `Unit` is hidden.
---
--- A unit can be hidden with the 'Unit - Hide' trigger action, or
--- by placing the unit into a transport, Soul Gem, altar, etc.
---
---@see IsUnitHidden use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function IsUnitHiddenBJ(whichUnit)
    return IsUnitHidden(whichUnit)
end

-- ===========================================================================

--- 'Hide' - Hide `Unit`.
---
--- Use the 'Unhide Unit' action to show a unit. Hidden
--- units do not show up in 'Units In Region' queries.
---
--- Hides unit.
---
--- Equivalent to `ShowUnit(whichUnit, false)`.
---
---@see ShowUnit
---@param whichUnit unit Target unit to hide.
function ShowUnitHide(whichUnit)
    ShowUnit(whichUnit, false)
end

-- ===========================================================================

--- 'Unhide' - Unhide `Unit`.
---
--- Use the 'Hide Unit' action to hide a unit. Hidden
--- units do not show up in 'Units In Region' queries.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function ShowUnitShow(whichUnit)
    --  Prevent dead heroes from being unhidden.
    if (IsUnitType(whichUnit, UNIT_TYPE_HERO) and IsUnitDeadBJ(whichUnit)) then
        return
    end

    ShowUnit(whichUnit, true)
end

-- ===========================================================================

---@see GetUnitTypeId
---@return boolean
function IssueHauntOrderAtLocBJFilter()
    return GetUnitTypeId(GetFilterUnit()) == FourCC('ngol')
end

-- ===========================================================================

---@param whichPeon unit Unit.
---@param loc location = `GetRectCenter`. Point.
---@return boolean
function IssueHauntOrderAtLocBJ(whichPeon, loc)
    local g = nil
    local goldMine = nil

    --  Search for a gold mine within a 1-cell radius of the specified location.
    g = CreateGroup()
    GroupEnumUnitsInRangeOfLoc(g, loc, 2 * bj_CELLWIDTH, filterIssueHauntOrderAtLocBJ)
    goldMine = FirstOfGroup(g)
    DestroyGroup(g)

    --  If no mine was found, abort the request.
    if (goldMine == nil) then
        return false
    end

    --  Issue the Haunt Gold Mine order.
    return IssueTargetOrderById(whichPeon, FourCC('ugol'), goldMine)
end

-- ===========================================================================

--- 'Issue Build Order' - Order `Unit` to build a `Unit-Type` at `Point`.
---
---@see IssueBuildOrderById
---@param whichPeon unit Unit.
---@param unitId integer = `FourCC 'hbar'`. Unit-Type.
---@param loc location = `GetRectCenter`. Point.
---@return boolean
function IssueBuildOrderByIdLocBJ(whichPeon, unitId, loc)
    if (unitId == FourCC('ugol')) then
        return IssueHauntOrderAtLocBJ(whichPeon, loc)
    else
        return IssueBuildOrderById(whichPeon, unitId, GetLocationX(loc), GetLocationY(loc))
    end
end

-- ===========================================================================

--- 'Issue Train/Upgrade Order' - Order `Unit` to train/upgrade to a `Unit-Type`.
---
--- This action can be used to order a unit to upgrade itself. A Town
--- Hall, for example, can be upgraded by ordering it to train a Keep.
---
---@see IssueImmediateOrderById use native instead.
---@param whichUnit unit Unit.
---@param unitId integer = `FourCC 'hfoo'`. Unit-Type.
---@return boolean
function IssueTrainOrderByIdBJ(whichUnit, unitId)
    return IssueImmediateOrderById(whichUnit, unitId)
end

-- ===========================================================================

--- 'Issue Train Order' - Order `Unit Group` to train a `Unit-Type`.
---
--- This action can also be used to order a unit to upgrade itself. A Town
--- Hall, for example, can be upgraded by ordering it to train a Keep. This
--- will issue an order to at most 12 units from the specified unit group.
---
---@see GroupImmediateOrderById use native instead.
---@param g group = `GetUnitsInRectAll`. Unit Group.
---@param unitId integer = `FourCC 'hfoo'`. Unit-Type.
---@return boolean
function GroupTrainOrderByIdBJ(g, unitId)
    return GroupImmediateOrderById(g, unitId)
end

-- ===========================================================================

--- 'Issue Research Order' - Order `Unit` to research `Tech-Type`.
---
--- Weapons and armor upgrades can be researched multiple times via this trigger action.
---
---@see IssueImmediateOrderById use native instead.
---@param whichUnit unit Unit.
---@param techId integer = `FourCC 'Rhde'`. Tech-Type.
---@return boolean
function IssueUpgradeOrderByIdBJ(whichUnit, techId)
    return IssueImmediateOrderById(whichUnit, techId)
end

-- ===========================================================================

--- 'Attacked Unit' - Attacked unit.
---
--- When responding to an 'Is Attacked' unit event, this refers to the unit that is being attacked.
---
---@see GetTriggerUnit use native instead.
---@return unit
function GetAttackedUnitBJ()
    return GetTriggerUnit()
end

-- ===========================================================================

--- 'Change Unit Flying Height' - Change `Unit` flying height to `Height` at `Rate`.
---
--- Only flying units use flying heights.
---
---@see SetUnitFlyHeight use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param newHeight number Height.
---@param rate number
function SetUnitFlyHeightBJ(whichUnit, newHeight, rate)
    SetUnitFlyHeight(whichUnit, newHeight, rate)
end

-- ===========================================================================

--- 'Change Unit Turn Speed' - Change `Unit` turn speed to `Value`.
---
--- A unit's turn speed determines how quickly the unit changes direction. Turn speed values are
--- expected to be between 0 and 1, with smaller numbers indicating slower turning rates.
---
---@see SetUnitTurnSpeed use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param turnSpeed number = `0.5`, lim: `[0,1]`. Value.
function SetUnitTurnSpeedBJ(whichUnit, turnSpeed)
    SetUnitTurnSpeed(whichUnit, turnSpeed)
end

-- ===========================================================================

--- 'Change Unit Prop Window Angle' - Change `Unit` prop window angle to `Angle`.
---
---@see SetUnitPropWindow
---@param whichUnit unit = `GetTriggerUnit()`. The function will modify this unit's propulsion window.
---@param propWindow number Angle.
function SetUnitPropWindowBJ(whichUnit, propWindow)
    local angle = propWindow
    if (angle <= 0) then
        angle = 1
    elseif (angle >= 360) then
        angle = 359
    end
    angle = angle * bj_DEGTORAD

    SetUnitPropWindow(whichUnit, angle)
end

-- ===========================================================================

--- 'Prop Window Angle (Current)' - Current prop window angle of `Unit`.
---
---@see GetUnitPropWindow
---@param whichUnit unit = `GetTriggerUnit()`. The function will return this unit's propulsion window angle.
---@return number
function GetUnitPropWindowBJ(whichUnit)
    return GetUnitPropWindow(whichUnit) * bj_RADTODEG
end

-- ===========================================================================

--- 'Prop Window Angle (Default)' - Default prop window angle of `Unit`.
---
---@see GetUnitDefaultPropWindow use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return number
function GetUnitDefaultPropWindowBJ(whichUnit)
    return GetUnitDefaultPropWindow(whichUnit)
end

-- ===========================================================================

--- 'Change Unit Blend Time' - Change `Unit` blend time to `Value`.
---
--- A unit's blend time determines how quickly the unit's body parts turn to face a direction.
---
---@see SetUnitBlendTime use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param blendTime number = `0`. Value.
function SetUnitBlendTimeBJ(whichUnit, blendTime)
    SetUnitBlendTime(whichUnit, blendTime)
end

-- ===========================================================================

--- 'Set Acquisition Range' - Set `Unit` acquisition range to `Range`.
---
--- The acquisition range of a unit is the distance at which the unit acquires targets to attack.
---
---@see SetUnitAcquireRange use native instead.
---@param whichUnit unit Unit.
---@param acquireRange number Range.
function SetUnitAcquireRangeBJ(whichUnit, acquireRange)
    SetUnitAcquireRange(whichUnit, acquireRange)
end

-- ===========================================================================

--- 'Make Unit Sleep At Night' - Make `Unit` `Sleep/Remain Awake` when unprovoked at night.
---
--- Units owned by players 1 though Max Player # never sleep.
---
---@see UnitAddSleep use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param canSleep boolean = `true`. Sleep/Remain Awake.
function UnitSetCanSleepBJ(whichUnit, canSleep)
    UnitAddSleep(whichUnit, canSleep)
end

-- ===========================================================================

--- 'Unit Sleeps At Night' - `Unit` sleeps when unprovoked at night.
---
--- Units owned by players 1 though Max Player # never sleep.
---
---@see UnitCanSleep use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function UnitCanSleepBJ(whichUnit)
    return UnitCanSleep(whichUnit)
end

-- ===========================================================================

--- 'Wake Up' - Wake up `Unit`.
---
--- This affects nocturnal sleep, not magical sleep.
---
---@see UnitWakeUp use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function UnitWakeUpBJ(whichUnit)
    UnitWakeUp(whichUnit)
end

-- ===========================================================================

--- 'Unit Is Sleeping' - `Unit` is sleeping.
---
--- Units owned by players 1 though Max Player # never sleep.
---
---@see UnitIsSleeping use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function UnitIsSleepingBJ(whichUnit)
    return UnitIsSleeping(whichUnit)
end

-- ===========================================================================

--- **Patch:** 1.07.
function WakePlayerUnitsEnum()
    UnitWakeUp(GetEnumUnit())
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param whichPlayer player = `Player(0)`.
function WakePlayerUnits(whichPlayer)
    local g = CreateGroup()
    GroupEnumUnitsOfPlayer(g, whichPlayer, nil)
    ForGroup(g, WakePlayerUnitsEnum)
    DestroyGroup(g)
end

-- ===========================================================================

--- 'Enable/Disable Sleeping For All Creeps' - `Enable/Disable` sleeping for all creeps.
---
--- This affects nocturnal sleep, not magical sleep.
---
--- **Patch:** 1.07.
---@param enable boolean = `false`. Enable/Disable.
function EnableCreepSleepBJ(enable)
    SetPlayerState(Player(PLAYER_NEUTRAL_AGGRESSIVE), PLAYER_STATE_NO_CREEP_SLEEP, IntegerTertiaryOp(enable, 0, 1))

    --  If we're disabling, attempt to wake any already-sleeping creeps.
    if (not enable) then
        WakePlayerUnits(Player(PLAYER_NEUTRAL_AGGRESSIVE))
    end
end

-- ===========================================================================

--- 'Turn Alarm Generation On/Off' - Turn alarm generation for `Unit` `On/Off`.
---
--- This only affects buildings.
---
--- **Patch:** 1.07.
---
---@see UnitIgnoreAlarm
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param generate boolean = `false`. On/Off.
---@return boolean
function UnitGenerateAlarms(whichUnit, generate)
    return UnitIgnoreAlarm(whichUnit, not generate)
end

-- ===========================================================================

--- 'Unit Generates Alarms' - `Unit` generates alarms.
---
--- **Patch:** 1.07.
---
---@see UnitIgnoreAlarmToggled
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function DoesUnitGenerateAlarms(whichUnit)
    return not UnitIgnoreAlarmToggled(whichUnit)
end

-- ===========================================================================

--- Pauses a unit.
function PauseAllUnitsBJEnum()
    PauseUnit(GetEnumUnit(), bj_pauseAllUnitsFlag)
end

-- ===========================================================================

--- 'Pause/Unpause All Units' - `Pause/Unpause` all units.
---
--- A paused unit stops and performs no orders, but remembers its orders and continues them upon
--- being unpaused. This action only affects units that exist when this action is run.
---
--- Pause all units.
---@param pause boolean = `true`. Pause/Unpause.
function PauseAllUnitsBJ(pause)
    local index
    local indexPlayer
    local g

    bj_pauseAllUnitsFlag = pause
    g = CreateGroup()
    index = 0
    while true do
        indexPlayer = Player(index)

        --  If this is a computer slot, pause/resume the AI.
        if (GetPlayerController(indexPlayer) == MAP_CONTROL_COMPUTER) then
            PauseCompAI(indexPlayer, pause)
        end

        --  Enumerate and unpause every unit owned by the player.
        GroupEnumUnitsOfPlayer(g, indexPlayer, nil)
        ForGroup(g, PauseAllUnitsBJEnum)
        GroupClear(g)

        index = index + 1
        if index == bj_MAX_PLAYER_SLOTS then break end
    end
    DestroyGroup(g)
end

-- ===========================================================================

--- 'Pause/Unpause' - `Pause/Unpause` `Unit`.
---
--- A paused unit stops and performs no orders, but remembers
--- its orders and continues them upon being unpaused.
---
---@see PauseUnit use native instead.
---@param pause boolean = `true`. Pause/Unpause.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function PauseUnitBJ(pause, whichUnit)
    PauseUnit(whichUnit, pause)
end

-- ===========================================================================

--- 'Unit Is Paused' - `Unit` is paused.
---
---@see IsUnitPaused use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function IsUnitPausedBJ(whichUnit)
    return IsUnitPaused(whichUnit)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---
---@see BlzUnitEnableAuras
function BlzAllUnitsEnableAurasBJEnum()
    BlzUnitEnableAuras(GetEnumUnit(), bj_enableAurasAllUnits, bj_affectsUIAurasAllUnits)
end

-- ===========================================================================

--- 'Enable/Disable Aura Abilities For All Units' - Set all units aura abilities to
--- `Enabled/Disabled` and their UIs to `Affect-UI/Don't-Affect-UI`.
---
--- If an aura ability was disabled beforehand and this is run to disable it again, two enables are
--- required to restore it back. Very useful to remove aura effects during cinematics.
---
--- **Patch:** 3.0.0.24268.
---@param enable boolean = `false`. Enabled/Disabled.
---@param affectsUI boolean = `true`. Affect-UI/Don't-Affect-UI.
function BlzAllUnitsEnableAurasBJ(enable, affectsUI)
    local index
    local indexPlayer
    local g

    bj_enableAurasAllUnits = enable
    bj_affectsUIAurasAllUnits = affectsUI
    g = CreateGroup()
    index = 0
    while true do
        indexPlayer = Player(index)

        --  Enumerate and enable/disable auras on every unit owned by the player.
        GroupEnumUnitsOfPlayer(g, indexPlayer, nil)
        ForGroup(g, BlzAllUnitsEnableAurasBJEnum)
        GroupClear(g)

        index = index + 1
        if index == bj_MAX_PLAYER_SLOTS then break end
    end
    DestroyGroup(g)
end

-- ===========================================================================

--- 'Pause/Unpause Expiration Timer' - `Pause/Unpause` the expiration timer for `Unit`.
---
--- Only summoned units have expiration timers.
---
--- **Patch:** 1.07.
---
---@see UnitPauseTimedLife use native instead.
---@param flag boolean = `true`. Pause/Unpause.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function UnitPauseTimedLifeBJ(flag, whichUnit)
    UnitPauseTimedLife(whichUnit, flag)
end

-- ===========================================================================

--- 'Add Expiration Timer' - Add a `Duration` second `Buff Type` expiration timer to `Unit`.
---
--- **Patch:** 1.07.
---
---@see UnitApplyTimedLife use native instead.
---@param duration number = `60`, lim: `[0,)`.
---@param buffId integer = `FourCC 'BTLF'`. Buff Type.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function UnitApplyTimedLifeBJ(duration, buffId, whichUnit)
    UnitApplyTimedLife(whichUnit, buffId, duration)
end

-- ===========================================================================

--- 'Shared Vision' - `Grant/Deny` shared vision of `Unit` to `Player`.
---
--- Note that neutral player slots cannot share their vision.
---
---@see UnitShareVision use native instead.
---@param share boolean = `true`. Grant/Deny.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichPlayer player = `Player(0)`. Player.
function UnitShareVisionBJ(share, whichUnit, whichPlayer)
    UnitShareVision(whichUnit, whichPlayer, share)
end

-- ===========================================================================

--- 'Remove Buffs' - Remove `Buff Type` buffs from `Unit`.
---
---@see UnitRemoveBuffs
---@param buffType removeBuffs = `bj_REMOVEBUFFS_ALL`. Buff Type.
---@param whichUnit unit = `GetTriggerUnit()`. The unit to modify.
function UnitRemoveBuffsBJ(buffType, whichUnit)
    if (buffType == bj_REMOVEBUFFS_POSITIVE) then
        UnitRemoveBuffs(whichUnit, true, false)
    elseif (buffType == bj_REMOVEBUFFS_NEGATIVE) then
        UnitRemoveBuffs(whichUnit, false, true)
    elseif (buffType == bj_REMOVEBUFFS_ALL) then
        UnitRemoveBuffs(whichUnit, true, true)
    elseif (buffType == bj_REMOVEBUFFS_NONTLIFE) then
        UnitRemoveBuffsEx(whichUnit, true, true, false, false, false, true, false)
    else
        --  Unrecognized dispel type - ignore the request.
    end
end

-- ===========================================================================

--- 'Remove Buffs By Type' - Remove `Buff Type` buffs considered `Buff Resist` from `Unit`
--- (`Include/Exclude` expiration timers, `Include/Exclude` auras).
---
--- **Patch:** 1.07.
---
---@see UnitRemoveBuffsEx
---@param polarity buffPolarity = `bj_BUFF_POLARITY_EITHER`. Buff Type.
---@param resist buffResist = `bj_BUFF_RESIST_EITHER`. Buff Resist.
---@param whichUnit unit = `GetTriggerUnit()`. The unit to modify.
---@param bTLife boolean = `true`. Should be true if timed life buffs should be included.
---@param bAura boolean = `true`. Should be true if aura buffs should be included.
function UnitRemoveBuffsExBJ(polarity, resist, whichUnit, bTLife, bAura)
    local bPos = (polarity == bj_BUFF_POLARITY_EITHER) or (polarity == bj_BUFF_POLARITY_POSITIVE)
    local bNeg = (polarity == bj_BUFF_POLARITY_EITHER) or (polarity == bj_BUFF_POLARITY_NEGATIVE)
    local bMagic = (resist == bj_BUFF_RESIST_BOTH) or (resist == bj_BUFF_RESIST_MAGIC)
    local bPhys = (resist == bj_BUFF_RESIST_BOTH) or (resist == bj_BUFF_RESIST_PHYSICAL)

    UnitRemoveBuffsEx(whichUnit, bPos, bNeg, bMagic, bPhys, bTLife, bAura, false)
end

-- ===========================================================================

--- 'Count Buffs By Type' - Number of `Buff Type` buffs considered `Buff Resist` on `Unit`
--- (`Include/Exclude` expiration timers, `Include/Exclude` auras).
---
--- **Patch:** 1.07.
---
---@see UnitCountBuffsEx
---@param polarity buffPolarity = `bj_BUFF_POLARITY_EITHER`. Buff Type.
---@param resist buffResist = `bj_BUFF_RESIST_EITHER`. Buff Resist.
---@param whichUnit unit = `GetTriggerUnit()`. The unit to query.
---@param bTLife boolean = `true`. Should be true if timed life buffs should be included.
---@param bAura boolean = `true`. Should be true if aura buffs should be included.
---@return integer
function UnitCountBuffsExBJ(polarity, resist, whichUnit, bTLife, bAura)
    local bPos = (polarity == bj_BUFF_POLARITY_EITHER) or (polarity == bj_BUFF_POLARITY_POSITIVE)
    local bNeg = (polarity == bj_BUFF_POLARITY_EITHER) or (polarity == bj_BUFF_POLARITY_NEGATIVE)
    local bMagic = (resist == bj_BUFF_RESIST_BOTH) or (resist == bj_BUFF_RESIST_MAGIC)
    local bPhys = (resist == bj_BUFF_RESIST_BOTH) or (resist == bj_BUFF_RESIST_PHYSICAL)

    return UnitCountBuffsEx(whichUnit, bPos, bNeg, bMagic, bPhys, bTLife, bAura, false)
end

-- ===========================================================================

--- 'Remove Ability' - Remove `Ability` from `Unit`.
---
--- In most cases, removing an ability in this manner is permanent.
---
--- Equivalent to `UnitRemoveAbility`, but arguments are swapped.
---
---@see UnitRemoveAbility use native instead.
---@param abilityId integer Ability.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function UnitRemoveAbilityBJ(abilityId, whichUnit)
    return UnitRemoveAbility(whichUnit, abilityId)
end

-- ===========================================================================

--- 'Add Ability' - Add `Ability` to `Unit`.
---
--- Equivalent to `UnitAddAbility`, but arguments are swapped.
---
--- **Patch:** 1.07.
---
---@see UnitAddAbility use native instead.
---@param abilityId integer Ability.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function UnitAddAbilityBJ(abilityId, whichUnit)
    return UnitAddAbility(whichUnit, abilityId)
end

-- ===========================================================================

--- 'Remove Classification' - Remove classification of `Classification` from `Unit`.
---
--- The info panel for a selected unit won't update until the unit is re-selected.
---
--- **Patch:** 1.15.
---
---@see UnitRemoveType use native instead.
---@param whichType unitType = `UNIT_TYPE_MECHANICAL`. Classification.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function UnitRemoveTypeBJ(whichType, whichUnit)
    return UnitRemoveType(whichUnit, whichType)
end

-- ===========================================================================

--- 'Add Classification' - Add classification of `Classification` to `Unit`.
---
--- The info panel for a selected unit won't update until the unit is re-selected.
---
--- **Patch:** 1.15.
---
---@see UnitAddType use native instead.
---@param whichType unitType = `UNIT_TYPE_MECHANICAL`. Classification.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function UnitAddTypeBJ(whichType, whichUnit)
    return UnitAddType(whichUnit, whichType)
end

-- ===========================================================================

--- **Patch:** 1.13.
---
---@see UnitMakeAbilityPermanent use native instead.
---@param permanent boolean = `true`.
---@param abilityId integer
---@param whichUnit unit
---@return boolean
function UnitMakeAbilityPermanentBJ(permanent, abilityId, whichUnit)
    return UnitMakeAbilityPermanent(whichUnit, permanent, abilityId)
end

-- ===========================================================================

--- 'Make Unit Explode On Death' - Make `Unit` `Explode/Die Normally` on death.
---
---@see SetUnitExploded use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param exploded boolean = `true`. Explode/Die Normally.
function SetUnitExplodedBJ(whichUnit, exploded)
    SetUnitExploded(whichUnit, exploded)
end

-- ===========================================================================

--- 'Explode' - Explode `Unit`.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function ExplodeUnitBJ(whichUnit)
    SetUnitExploded(whichUnit, true)
    KillUnit(whichUnit)
end

-- ===========================================================================

--- 'Transporting Unit' - Transporting unit.
---
--- When responding to an 'Is Loaded Into A Transport' unit
--- event, this refers to the transport that loaded the unit.
---
---@see GetTransportUnit use native instead.
---@return unit
function GetTransportUnitBJ()
    return GetTransportUnit()
end

-- ===========================================================================

--- 'Loading Unit' - Loading unit.
---
--- When responding to an 'Is Loaded Into A Transport' unit
--- event, this refers to the unit that is being loaded.
---
---@see GetLoadedUnit use native instead.
---@return unit
function GetLoadedUnitBJ()
    return GetLoadedUnit()
end

-- ===========================================================================

--- 'Unit Is In Transport' - `Unit` is loaded into `Transport`.
---
---@see IsUnitInTransport use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichTransport unit Transport.
---@return boolean
function IsUnitInTransportBJ(whichUnit, whichTransport)
    return IsUnitInTransport(whichUnit, whichTransport)
end

-- ===========================================================================

--- 'Unit Is Being Transported' - `Unit` is being transported.
---
---@see IsUnitLoaded use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function IsUnitLoadedBJ(whichUnit)
    return IsUnitLoaded(whichUnit)
end

-- ===========================================================================

--- 'Unit Is An Illusion' - `Unit` is an illusion.
---
---@see IsUnitIllusion use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@return boolean
function IsUnitIllusionBJ(whichUnit)
    return IsUnitIllusion(whichUnit)
end

-- ===========================================================================

--- 'Replace' - Replace `Unit` with a `Unit-Type` using `Property Usage` life and mana.
---
--- Use 'Last Replaced Unit' to refer to the replacement unit. Note that any variables
--- referring to the old unit will need to be updated. Replacing a Haunted Gold Mine
--- will usually yield a normal Gold Mine in addition to the replacement unit.
---
--- This attempts to replace a unit with a new unit type by creating a new
--- unit of the desired type using the old unit's location, facing, etc.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param newUnitId integer = `FourCC 'hfoo'`. The rawcode of the unit.
---@param unitStateMethod unitStateAdjMethod = `bj_UNIT_STATE_METHOD_RELATIVE`. Property Usage.
---@return unit
function ReplaceUnitBJ(whichUnit, newUnitId, unitStateMethod)
    local oldUnit = whichUnit
    local newUnit
    local wasHidden
    local index
    local indexItem
    local oldRatio

    --  If we have bogus data, don't attempt the replace.
    if (oldUnit == nil) then
        bj_lastReplacedUnit = oldUnit
        return oldUnit
    end

    --  Hide the original unit.
    wasHidden = IsUnitHidden(oldUnit)
    ShowUnit(oldUnit, false)

    --  Create the replacement unit.
    if (newUnitId == FourCC('ugol')) then
        newUnit = CreateBlightedGoldmine(GetOwningPlayer(oldUnit), GetUnitX(oldUnit), GetUnitY(oldUnit),
            GetUnitFacing(oldUnit))
    else
        newUnit = CreateUnit(GetOwningPlayer(oldUnit), newUnitId, GetUnitX(oldUnit), GetUnitY(oldUnit),
            GetUnitFacing(oldUnit))
    end

    --  Set the unit's life and mana according to the requested method.
    if (unitStateMethod == bj_UNIT_STATE_METHOD_RELATIVE) then
        --  Set the replacement's current/max life ratio to that of the old unit.
        --  If both units have mana, do the same for mana.
        if (GetUnitState(oldUnit, UNIT_STATE_MAX_LIFE) > 0) then
            oldRatio = GetUnitState(oldUnit, UNIT_STATE_LIFE) / GetUnitState(oldUnit, UNIT_STATE_MAX_LIFE)
            SetUnitState(newUnit, UNIT_STATE_LIFE, oldRatio * GetUnitState(newUnit, UNIT_STATE_MAX_LIFE))
        end

        if (GetUnitState(oldUnit, UNIT_STATE_MAX_MANA) > 0) and (GetUnitState(newUnit, UNIT_STATE_MAX_MANA) > 0) then
            oldRatio = GetUnitState(oldUnit, UNIT_STATE_MANA) / GetUnitState(oldUnit, UNIT_STATE_MAX_MANA)
            SetUnitState(newUnit, UNIT_STATE_MANA, oldRatio * GetUnitState(newUnit, UNIT_STATE_MAX_MANA))
        end
    elseif (unitStateMethod == bj_UNIT_STATE_METHOD_ABSOLUTE) then
        --  Set the replacement's current life to that of the old unit.
        --  If the new unit has mana, do the same for mana.
        SetUnitState(newUnit, UNIT_STATE_LIFE, GetUnitState(oldUnit, UNIT_STATE_LIFE))
        if (GetUnitState(newUnit, UNIT_STATE_MAX_MANA) > 0) then
            SetUnitState(newUnit, UNIT_STATE_MANA, GetUnitState(oldUnit, UNIT_STATE_MANA))
        end
    elseif (unitStateMethod == bj_UNIT_STATE_METHOD_DEFAULTS) then
        --  The newly created unit should already have default life and mana.
    elseif (unitStateMethod == bj_UNIT_STATE_METHOD_MAXIMUM) then
        --  Use max life and mana.
        SetUnitState(newUnit, UNIT_STATE_LIFE, GetUnitState(newUnit, UNIT_STATE_MAX_LIFE))
        SetUnitState(newUnit, UNIT_STATE_MANA, GetUnitState(newUnit, UNIT_STATE_MAX_MANA))
    else
        --  Unrecognized unit state method - ignore the request.
    end

    --  Mirror properties of the old unit onto the new unit.
    -- call PauseUnit(newUnit, IsUnitPaused(oldUnit))
    SetResourceAmount(newUnit, GetResourceAmount(oldUnit))

    --  If both the old and new units are heroes, handle their hero info.
    if (IsUnitType(oldUnit, UNIT_TYPE_HERO) and IsUnitType(newUnit, UNIT_TYPE_HERO)) then
        SetHeroXP(newUnit, GetHeroXP(oldUnit), false)

        index = 0
        while true do
            indexItem = UnitItemInSlot(oldUnit, index)
            if (indexItem ~= nil) then
                UnitRemoveItem(oldUnit, indexItem)
                UnitAddItem(newUnit, indexItem)
            end

            index = index + 1
            if index >= bj_MAX_INVENTORY then break end
        end
    end

    --  Remove or kill the original unit.  It is sometimes unsafe to remove
    --  hidden units, so kill the original unit if it was previously hidden.
    if wasHidden then
        KillUnit(oldUnit)
        RemoveUnit(oldUnit)
    else
        RemoveUnit(oldUnit)
    end

    bj_lastReplacedUnit = newUnit
    return newUnit
end

-- ===========================================================================

--- 'Last Replaced Unit' - Last replaced unit.
---
--- This is the last unit created via a 'Unit - Replace' trigger action.
---@return unit
function GetLastReplacedUnitBJ()
    return bj_lastReplacedUnit
end

-- ===========================================================================

--- 'Move Unit And Face Angle (Instantly)' - Move `Unit`
--- instantly to `Point`, facing `Direction` degrees.
---
--- The facing angle is expected in degrees, with 0 being east and 90 being north.
---
---@see SetUnitPositionLoc
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param loc location = `GetRectCenter`. map location to teleport to.
---@param facing number = `bj_UNIT_FACING`. Unit facing in degrees. * 0 = East * 90 = North * 180 = West * 270 = South * -90 = South (wraps around).
function SetUnitPositionLocFacingBJ(whichUnit, loc, facing)
    SetUnitPositionLoc(whichUnit, loc)
    SetUnitFacing(whichUnit, facing)
end

-- ===========================================================================

--- 'Move Unit And Face Point (Instantly)' - Move `Unit` instantly to `Point`, facing `Point`.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param loc location = `GetRectCenter`. Point.
---@param lookAt location = `GetUnitLoc`. Point.
function SetUnitPositionLocFacingLocBJ(whichUnit, loc, lookAt)
    SetUnitPositionLoc(whichUnit, loc)
    SetUnitFacing(whichUnit, AngleBetweenPoints(loc, lookAt))
end

-- ===========================================================================

--- 'Add Item-Type (To Marketplace)' - Add `Item-Type` to
--- `Marketplace` with `Count` in stock and a max stock of `Max`.
---
--- This only affects a building if it has the 'Sell Items' ability.
---
--- **Patch:** 1.07.
---
---@see AddItemToStock use native instead.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@param whichUnit unit = `GetTriggerUnit()`. Marketplace.
---@param currentStock integer = `0`. Count.
---@param stockMax integer = `1`. Max.
function AddItemToStockBJ(itemId, whichUnit, currentStock, stockMax)
    AddItemToStock(whichUnit, itemId, currentStock, stockMax)
end

-- ===========================================================================

--- 'Add Unit-Type (To Marketplace)' - Add `Unit-Type` to
--- `Marketplace` with `Count` in stock and a max stock of `Max`.
---
--- This only affects a building if it has the 'Sell Units' ability.
---
--- **Patch:** 1.07.
---
---@see AddUnitToStock use native instead.
---@param unitId integer = `FourCC 'hfoo'`. Unit-Type.
---@param whichUnit unit = `GetTriggerUnit()`. Marketplace.
---@param currentStock integer = `0`. Count.
---@param stockMax integer = `1`. Max.
function AddUnitToStockBJ(unitId, whichUnit, currentStock, stockMax)
    AddUnitToStock(whichUnit, unitId, currentStock, stockMax)
end

-- ===========================================================================

--- 'Remove Item-Type (From Marketplace)' - Remove `Item-Type` from `Marketplace`.
---
--- This only affects a building if it has the 'Sell Items' ability.
---
--- **Patch:** 1.07.
---
---@see RemoveItemFromStock use native instead.
---@param itemId integer = `FourCC 'texp'`. Item-Type.
---@param whichUnit unit = `GetTriggerUnit()`. Marketplace.
function RemoveItemFromStockBJ(itemId, whichUnit)
    RemoveItemFromStock(whichUnit, itemId)
end

-- ===========================================================================

--- 'Remove Unit-Type (From Marketplace)' - Remove `Unit-Type` from `Marketplace`.
---
--- This only affects a building if it has the 'Sell Units' ability.
---
--- **Patch:** 1.07.
---
---@see RemoveUnitFromStock use native instead.
---@param unitId integer = `FourCC 'hfoo'`. Unit-Type.
---@param whichUnit unit = `GetTriggerUnit()`. Marketplace.
function RemoveUnitFromStockBJ(unitId, whichUnit)
    RemoveUnitFromStock(whichUnit, unitId)
end

-- ===========================================================================

--- 'Enable/Disable Supply Usage' - `Enable/Disable` supply usage for `Unit`.
---
--- **Patch:** 1.07.
---
---@see SetUnitUseFood use native instead.
---@param enable boolean = `false`. Enable/Disable.
---@param whichUnit unit Unit.
function SetUnitUseFoodBJ(enable, whichUnit)
    SetUnitUseFood(whichUnit, enable)
end

-- ===========================================================================

--- 'Damage Area' - Cause `Unit` to damage circular area after `Seconds` seconds of radius `Size` at
--- `Location`, dealing `Amount` damage of attack type `AttackType` and damage type `DamageType`.
---
--- This does not interrupt the unit's orders. The source
--- unit gets credit for kills resulting from this damage.
---
--- **Bug:** Has been known to cause crashes in battle.net.
---
--- **Patch:** 1.17a.
---
---@see UnitDamagePoint
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param delay number = `0`. Seconds.
---@param radius number = `500`. Size.
---@param loc location = `GetRectCenter`. Location.
---@param amount number = `100`.
---@param whichAttack attackType? = `ATTACK_TYPE_NORMAL`. AttackType.
---@param whichDamage damageType? = `DAMAGE_TYPE_NORMAL`. DamageType.
---@return boolean
function UnitDamagePointLoc(whichUnit, delay, radius, loc, amount, whichAttack, whichDamage)
    return UnitDamagePoint(whichUnit, delay, radius, GetLocationX(loc), GetLocationY(loc), amount, true, false,
        whichAttack, whichDamage, WEAPON_TYPE_WHOKNOWS)
end

-- ===========================================================================

--- 'Damage Target' - Cause `Unit` to damage `Target`, dealing `Amount`
--- damage of attack type `AttackType` and damage type `DamageType`.
---
--- This does not interrupt the unit's orders. The source
--- unit gets credit for kills resulting from this damage.
---
--- **Note:** For some insight about the different configurations of the different types see
--- [this post](http://www.wc3c.net/showpost.php?p=1030046&postcount=19).
---
--- **Patch:** 1.17a.
---
---@see UnitDamageTarget
---@param whichUnit unit = `GetTriggerUnit()`. The source of the damage. To actual deal damage it should be not `null`.
---@param target unit = `GetTriggerUnit()`. The target being damaged.
---@param amount number = `500`. How much damage is being dealt.
---@param whichAttack attackType? = `ATTACK_TYPE_NORMAL`. AttackType.
---@param whichDamage damageType? = `DAMAGE_TYPE_NORMAL`. DamageType.
---@return boolean
function UnitDamageTargetBJ(whichUnit, target, amount, whichAttack, whichDamage)
    return UnitDamageTarget(whichUnit, target, amount, true, false, whichAttack, whichDamage, WEAPON_TYPE_WHOKNOWS)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24288 then temporarily removed and reintroduced in 3.0.1.24309.
---
---@see BlzUnitHeal
---@param whichUnit unit
---@param life number
---@return number
function UnitHealBJ(whichUnit, life)
    return BlzUnitHeal(whichUnit, whichUnit, life, false, true)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24288 then temporarily removed and reintroduced in 3.0.1.24309.
---
---@see BlzUnitHeal
---@param whichUnit unit
---@param source unit
---@param life number
---@return number
function UnitHealFromOtherBJ(whichUnit, source, life)
    return BlzUnitHeal(whichUnit, source, life, false, true)
end

-- ***************************************************************************
-- *
-- *  Destructable Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Create' - Create a `Destructible-Type` at `Point` facing
--- `Direction` with scale `Scale` and variation `Variation`.
---
--- The facing angle is expected in degrees, with 0 being east and 90 being
--- north. Use 'Last Created Destructible' to refer to this destructible.
---
---@see CreateDestructable
---@param objectid integer = `FourCC 'LTlt'`. The rawcode of the destructable to be created.
---@param loc location = `GetRectCenter`. Point.
---@param facing number = `GetRandomDirectionDeg()`. Rotation, destructable facing in degrees. * 0 = East * 90 = North * 180 = West * 270 = South * -90 = South (wraps around).
---@param scale number = `1`, lim: `[0,)`. The X-Y-Z scaling value of the destructable.
---@param variation integer = `0`, lim: `[0,)`. The integer representing the variation of the destructable to be created.
---@return destructable
function CreateDestructableLoc(objectid, loc, facing, scale, variation)
    bj_lastCreatedDestructable = CreateDestructable(objectid, GetLocationX(loc), GetLocationY(loc), facing, scale,
        variation)
    return bj_lastCreatedDestructable
end

-- ===========================================================================

--- 'Create (Dead)' - Create a dead `Destructible-Type` at `Point`
--- facing `Direction` with scale `Scale` and variation `Variation`.
---
--- The facing angle is expected in degrees, with 0 being east and 90 being
--- north. Use 'Last Created Destructible' to refer to this destructible.
---
---@see CreateDeadDestructable
---@param objectid integer = `FourCC 'LTlt'`. The rawcode of the destructable to be created.
---@param loc location = `GetRectCenter`. Point.
---@param facing number = `GetRandomDirectionDeg()`. Rotation, destructable facing in degrees. * 0 = East * 90 = North * 180 = West * 270 = South * -90 = South (wraps around).
---@param scale number = `1`, lim: `[0,)`. The X-Y-Z scaling value of the destructable.
---@param variation integer = `0`, lim: `[0,)`. The integer representing the variation of the destructable to be created.
---@return destructable
function CreateDeadDestructableLocBJ(objectid, loc, facing, scale, variation)
    bj_lastCreatedDestructable = CreateDeadDestructable(objectid, GetLocationX(loc), GetLocationY(loc), facing, scale,
        variation)
    return bj_lastCreatedDestructable
end

-- ===========================================================================

--- 'Last Created Destructible' - Last created destructible.
---
--- This is the last destructible created via a 'Destructible - Create' trigger action.
---@return destructable
function GetLastCreatedDestructable()
    return bj_lastCreatedDestructable
end

-- ===========================================================================

--- 'Show/Hide' - `Show/Hide` `Destructible`.
---
--- Hidden destructibles are not displayed, but still affect pathing and visibility.
---
--- **Patch:** 1.07.
---
---@see ShowDestructable use native instead.
---@param flag boolean = `false`. Show/Hide.
---@param d destructable = `GetLastCreatedDestructable()`. Destructible.
function ShowDestructableBJ(flag, d)
    ShowDestructable(d, flag)
end

-- ===========================================================================

--- 'Make Invulnerable/Vulnerable' - Make `Destructible` `Invulnerable/Vulnerable`.
---
---@see SetDestructableInvulnerable use native instead.
---@param d destructable = `GetLastCreatedDestructable()`. Destructible.
---@param flag boolean = `true`. Invulnerable/Vulnerable.
function SetDestructableInvulnerableBJ(d, flag)
    SetDestructableInvulnerable(d, flag)
end

-- ===========================================================================

--- 'Destructible Is Invulnerable' - `Destructible` is invulnerable.
---
---@see IsDestructableInvulnerable use native instead.
---@param d destructable = `GetLastCreatedDestructable()`. Destructible.
---@return boolean
function IsDestructableInvulnerableBJ(d)
    return IsDestructableInvulnerable(d)
end

-- ===========================================================================

--- 'Position Of Destructible' - Position of `Destructible`.
---
--- Returns a new location of destructable's position.
---@param whichDestructable destructable = `GetLastCreatedDestructable()`. Destructible.
---@return location
function GetDestructableLoc(whichDestructable)
    return Location(GetDestructableX(whichDestructable), GetDestructableY(whichDestructable))
end

-- ===========================================================================

--- 'Pick Every Destructible In Region And Do Action' -
--- Pick every destructible in `Region` and do `Action`.
---
--- Use 'Picked Destructible' to refer each destructible as it is picked.
--- This works for every destructible in the region, including dead
--- destructibles. Wait actions should not be used within this function.
---
--- **Note:** Includes hidden destructables. `ShowDestructable`.
---
---@see EnumDestructablesInRect
---@param r rect = `GetPlayableMapRect()`. Region.
---@param actionFunc function = `DoNothing()`. Action.
function EnumDestructablesInRectAll(r, actionFunc)
    EnumDestructablesInRect(r, nil, actionFunc)
end

-- ===========================================================================

---@return boolean
function EnumDestructablesInCircleBJFilter()
    local destLoc = GetDestructableLoc(GetFilterDestructable())
    local result

    result = DistanceBetweenPoints(destLoc, bj_enumDestructableCenter) <= bj_enumDestructableRadius
    RemoveLocation(destLoc)
    return result
end

-- ===========================================================================

--- 'Destructible Is Dead' - `Destructible` is dead.
---
--- Returns hitpoint value.
---
---@see GetDestructableLife
---@param d destructable = `GetLastCreatedDestructable()`. Destructible.
---@return boolean
function IsDestructableDeadBJ(d)
    return GetDestructableLife(d) <= 0
end

-- ===========================================================================

--- 'Destructible Is Alive' - `Destructible` is alive.
---@param d destructable = `GetLastCreatedDestructable()`. Destructible.
---@return boolean
function IsDestructableAliveBJ(d)
    return not IsDestructableDeadBJ(d)
end

-- ===========================================================================

---@see GroupPickRandomUnitEnum for the details of this algorithm.
function RandomDestructableInRectBJEnum()
    bj_destRandomConsidered = bj_destRandomConsidered + 1
    if (GetRandomInt(1, bj_destRandomConsidered) == 1) then
        bj_destRandomCurrentPick = GetEnumDestructable()
    end
end

-- ===========================================================================

--- 'Random Destructible In Region Matching Condition' -
--- Random destructible in `Region` matching `Condition`.
---
--- Use 'Matching Destructible' to refer to the destructible being considered.
---
--- Picks a random destructable from within a rect, matching a condition.
---
--- **Note:** Destroys the `filter` `boolexpr` received as argument.
---@param r rect = `GetPlayableMapRect()`. Region.
---@param filter boolexpr? = `nil`. Condition.
---@return destructable?
function RandomDestructableInRectBJ(r, filter)
    bj_destRandomConsidered = 0
    bj_destRandomCurrentPick = nil
    EnumDestructablesInRect(r, filter, RandomDestructableInRectBJEnum)
    DestroyBoolExpr(filter)
    return bj_destRandomCurrentPick
end

-- ===========================================================================

--- 'Random Destructible In Region' - Random destructible in `Region`.
---
--- Picks a random destructable from within a rect.
---@param r rect = `GetPlayableMapRect()`. Region.
---@return destructable?
function RandomDestructableInRectSimpleBJ(r)
    return RandomDestructableInRectBJ(r, nil)
end

-- ===========================================================================

--- 'Pick Every Destructible In Circle And Do Action' - Pick every
--- destructible within `Radius` of `Point` and do `Action`.
---
--- Use 'Picked Destructible' to refer each destructible as it is picked.
--- This works for every destructible in the region, including dead
--- destructibles. Wait actions should not be used within this function.
---
--- Enumerates within a rect, with a filter to narrow
--- the enumeration down objects within a circular area.
---
---@see EnumDestructablesInRect
---@param radius number = `256`.
---@param loc location = `GetRectCenter`. Point.
---@param actionFunc function = `DoNothing()`. Action.
function EnumDestructablesInCircleBJ(radius, loc, actionFunc)
    local r

    if (radius >= 0) then
        bj_enumDestructableCenter = loc
        bj_enumDestructableRadius = radius
        r = GetRectFromCircleBJ(loc, radius)
        EnumDestructablesInRect(r, filterEnumDestructablesInCircleBJ, actionFunc)
        RemoveRect(r)
    end
end

-- ===========================================================================

--- 'Set Life (To Percentage)' - Set life of `Destructible` to `Percent`%.
---
---@see SetDestructableLife
---@param d destructable = `GetLastCreatedDestructable()`. Destructible.
---@param percent number = `100`, lim: `[0,100]`.
function SetDestructableLifePercentBJ(d, percent)
    SetDestructableLife(d, GetDestructableMaxLife(d) * percent * 0.01)
end

-- ===========================================================================

--- 'Set Max Life' - Set max life of `Destructible` to `Value`.
---
---@see SetDestructableMaxLife use native instead.
---@param d destructable = `GetLastCreatedDestructable()`. Destructible.
---@param max number = `100`, lim: `[0,)`. Value.
function SetDestructableMaxLifeBJ(d, max)
    SetDestructableMaxLife(d, max)
end

-- ===========================================================================

--- 'Open/Close/Destroy Gate' - `Open/Close/Destroy` `Gate`.
---@param gateOperation gateOp = `bj_GATEOPERATION_OPEN`. Open/Close/Destroy.
---@param d destructable = `GetLastCreatedDestructable()`. The destructable to resurrect. If it is not dead, there will be no effect.
function ModifyGateBJ(gateOperation, d)
    if (gateOperation == bj_GATEOPERATION_CLOSE) then
        if (GetDestructableLife(d) <= 0) then
            DestructableRestoreLife(d, GetDestructableMaxLife(d), true)
        end
        SetDestructableAnimation(d, "stand")
    elseif (gateOperation == bj_GATEOPERATION_OPEN) then
        if (GetDestructableLife(d) > 0) then
            KillDestructable(d)
        end
        SetDestructableAnimation(d, "death alternate")
    elseif (gateOperation == bj_GATEOPERATION_DESTROY) then
        if (GetDestructableLife(d) > 0) then
            KillDestructable(d)
        end
        SetDestructableAnimation(d, "death")
    else
        --  Unrecognized gate state - ignore the request.
    end
end

-- ===========================================================================

--- 'Elevator Height' - Height of `Elevator`.
---
--- An elevator's height can be changed using the 'Destructible - Set Elevator Height' action.
---
--- Determine the elevator's height from its occlusion height.
---
--- **Patch:** 1.07.
---@param d destructable = `GetLastCreatedDestructable()`. Elevator.
---@return integer
function GetElevatorHeight(d)
    local height

    height = 1 + R2I(GetDestructableOccluderHeight(d) / bj_CLIFFHEIGHT)
    if (height < 1) or (height > 3) then
        height = 1
    end
    return height
end

-- ===========================================================================

--- 'Set Elevator Height' - Set height of `Elevator` to `Height`.
---
--- To properly animate an elevator, we must know not only what height we want to change to, but
--- also what height we are currently at.  This code determines the elevator's current height from
--- its occlusion height. Arbitrarily changing an elevator's occlusion height is thus inadvisable.
---
--- **Patch:** 1.07.
---@param d destructable = `GetLastCreatedDestructable()`. Elevator.
---@param newHeight integer = `1`, lim: `[1,3]`. Height.
function ChangeElevatorHeight(d, newHeight)
    local oldHeight

    --  Cap the new height within the supported range.
    newHeight = IMaxBJ(1, newHeight)
    newHeight = IMinBJ(3, newHeight)

    --  Find out what height the elevator is already at.
    oldHeight = GetElevatorHeight(d)

    --  Set the elevator's occlusion height.
    SetDestructableOccluderHeight(d, bj_CLIFFHEIGHT * (newHeight - 1))

    if (newHeight == 1) then
        if (oldHeight == 2) then
            SetDestructableAnimation(d, "birth")
            QueueDestructableAnimation(d, "stand")
        elseif (oldHeight == 3) then
            SetDestructableAnimation(d, "birth third")
            QueueDestructableAnimation(d, "stand")
        else
            --  Unrecognized old height - snap to new height.
            SetDestructableAnimation(d, "stand")
        end
    elseif (newHeight == 2) then
        if (oldHeight == 1) then
            SetDestructableAnimation(d, "death")
            QueueDestructableAnimation(d, "stand second")
        elseif (oldHeight == 3) then
            SetDestructableAnimation(d, "birth second")
            QueueDestructableAnimation(d, "stand second")
        else
            --  Unrecognized old height - snap to new height.
            SetDestructableAnimation(d, "stand second")
        end
    elseif (newHeight == 3) then
        if (oldHeight == 1) then
            SetDestructableAnimation(d, "death third")
            QueueDestructableAnimation(d, "stand third")
        elseif (oldHeight == 2) then
            SetDestructableAnimation(d, "death second")
            QueueDestructableAnimation(d, "stand third")
        else
            --  Unrecognized old height - snap to new height.
            SetDestructableAnimation(d, "stand third")
        end
    else
        --  Unrecognized new height - ignore the request.
    end
end

-- ===========================================================================

--- Grab the unit and throw his own coords in his face, forcing him to
--- push and shove until he finds a spot where noone will bother him.
---
--- **Patch:** 1.07.
function NudgeUnitsInRectEnum()
    local nudgee = GetEnumUnit()

    SetUnitPosition(nudgee, GetUnitX(nudgee), GetUnitY(nudgee))
end

-- ===========================================================================

--- **Patch:** 1.07.
function NudgeItemsInRectEnum()
    local nudgee = GetEnumItem()

    SetItemPosition(nudgee, GetItemX(nudgee), GetItemY(nudgee))
end

-- ===========================================================================

--- Nudge the items and units within a given rect ever so gently, so
--- as to encourage them to find locations where they can peacefully
--- coexist with pathing restrictions and live happy, fruitful lives.
---
--- **Patch:** 1.07.
---@param nudgeArea rect = `GetPlayableMapRect()`.
function NudgeObjectsInRect(nudgeArea)
    local g

    g = CreateGroup()
    GroupEnumUnitsInRect(g, nudgeArea, nil)
    ForGroup(g, NudgeUnitsInRectEnum)
    DestroyGroup(g)

    EnumItemsInRect(nudgeArea, nil, NudgeItemsInRectEnum)
end

-- ===========================================================================

--- **Patch:** 1.07.
function NearbyElevatorExistsEnum()
    local d = GetEnumDestructable()
    local dType = GetDestructableTypeId(d)

    if (dType == bj_ELEVATOR_CODE01) or (dType == bj_ELEVATOR_CODE02) then
        bj_elevatorNeighbor = d
    end
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param x number
---@param y number
---@return boolean
function NearbyElevatorExists(x, y)
    local findThreshold = 32
    local r

    --  If another elevator is overlapping this one, ignore the wall.
    r = Rect(x - findThreshold, y - findThreshold, x + findThreshold, y + findThreshold)
    bj_elevatorNeighbor = nil
    EnumDestructablesInRect(r, nil, NearbyElevatorExistsEnum)
    RemoveRect(r)

    return bj_elevatorNeighbor ~= nil
end

-- ===========================================================================

--- 'Picked Destructible' - Picked destructible.
---
--- When using the 'Pick Every Destructible...' action,
--- this refers to each destructible as it is picked.
---
--- Returns handle, or null on failure.
---
--- **Patch:** 1.07.
function FindElevatorWallBlockerEnum()
    bj_elevatorWallBlocker = GetEnumDestructable()
end

-- ===========================================================================

--- This toggles pathing on or off for one wall of an elevator by killing
--- or reviving a pathing blocker at the appropriate location (and creating
--- the pathing blocker in the first place, if it does not yet exist).
---
--- **Patch:** 1.07.
---@param x number = `GetLocationX(GetRectCenter)`. The x-coordinate of the destructable.
---@param y number = `GetLocationY(GetRectCenter)`. The y-coordinate of the destructable.
---@param facing number = `GetRandomDirectionDeg()`. Rotation, destructable facing in degrees. * 0 = East * 90 = North * 180 = West * 270 = South * -90 = South (wraps around).
---@param open boolean = `false`. Open/Close.
function ChangeElevatorWallBlocker(x, y, facing, open)
    local blocker = nil
    local findThreshold = 32
    local nudgeLength = 4.25 * bj_CELLWIDTH
    local nudgeWidth = 1.25 * bj_CELLWIDTH
    local r

    --  Search for the pathing blocker within the general area.
    r = Rect(x - findThreshold, y - findThreshold, x + findThreshold, y + findThreshold)
    bj_elevatorWallBlocker = nil
    EnumDestructablesInRect(r, nil, FindElevatorWallBlockerEnum)
    RemoveRect(r)
    blocker = bj_elevatorWallBlocker

    --  Ensure that the blocker exists.
    if (blocker == nil) then
        blocker = CreateDeadDestructable(bj_ELEVATOR_BLOCKER_CODE, x, y, facing, 1, 0)
    elseif (GetDestructableTypeId(blocker) ~= bj_ELEVATOR_BLOCKER_CODE) then
        --  If a different destructible exists in the blocker's spot, ignore
        --  the request.  (Two destructibles cannot occupy the same location
        --  on the map, so we cannot create an elevator blocker here.)
        return
    end

    if (open) then
        --  Ensure that the blocker is dead.
        if (GetDestructableLife(blocker) > 0) then
            KillDestructable(blocker)
        end
    else
        --  Ensure that the blocker is alive.
        if (GetDestructableLife(blocker) <= 0) then
            DestructableRestoreLife(blocker, GetDestructableMaxLife(blocker), false)
        end

        --  Nudge any objects standing in the blocker's way.
        if (facing == 0) then
            r = Rect(x - nudgeWidth / 2, y - nudgeLength / 2, x + nudgeWidth / 2, y + nudgeLength / 2)
            NudgeObjectsInRect(r)
            RemoveRect(r)
        elseif (facing == 90) then
            r = Rect(x - nudgeLength / 2, y - nudgeWidth / 2, x + nudgeLength / 2, y + nudgeWidth / 2)
            NudgeObjectsInRect(r)
            RemoveRect(r)
        else
            --  Unrecognized blocker angle - don't nudge anything.
        end
    end
end

-- ===========================================================================

--- 'Open/Close Elevator Walls' - `Open/Close` `Walls` of `Elevator`.
---
--- **Patch:** 1.07.
---@param open boolean = `false`. Open/Close.
---@param walls elevatorWall = `bj_ELEVATOR_WALL_TYPE_ALL`.
---@param d destructable = `GetLastCreatedDestructable()`. Elevator.
function ChangeElevatorWalls(open, walls, d)
    local x = GetDestructableX(d)
    local y = GetDestructableY(d)
    local distToBlocker = 192
    local distToNeighbor = 256

    if (walls == bj_ELEVATOR_WALL_TYPE_ALL) or (walls == bj_ELEVATOR_WALL_TYPE_EAST) then
        if (not NearbyElevatorExists(x + distToNeighbor, y)) then
            ChangeElevatorWallBlocker(x + distToBlocker, y, 0, open)
        end
    end

    if (walls == bj_ELEVATOR_WALL_TYPE_ALL) or (walls == bj_ELEVATOR_WALL_TYPE_NORTH) then
        if (not NearbyElevatorExists(x, y + distToNeighbor)) then
            ChangeElevatorWallBlocker(x, y + distToBlocker, 90, open)
        end
    end

    if (walls == bj_ELEVATOR_WALL_TYPE_ALL) or (walls == bj_ELEVATOR_WALL_TYPE_SOUTH) then
        if (not NearbyElevatorExists(x, y - distToNeighbor)) then
            ChangeElevatorWallBlocker(x, y - distToBlocker, 90, open)
        end
    end

    if (walls == bj_ELEVATOR_WALL_TYPE_ALL) or (walls == bj_ELEVATOR_WALL_TYPE_WEST) then
        if (not NearbyElevatorExists(x - distToNeighbor, y)) then
            ChangeElevatorWallBlocker(x - distToBlocker, y, 0, open)
        end
    end
end

-- ***************************************************************************
-- *
-- *  Neutral Building Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Enable/Disable Way Gate' - `Enable/Disable` `Way Gate`.
---
---@see WaygateActivate use native instead.
---@param activate boolean = `true`. Enable/Disable.
---@param waygate unit Way Gate.
function WaygateActivateBJ(activate, waygate)
    WaygateActivate(waygate, activate)
end

-- ===========================================================================

--- 'Way Gate Is Enabled' - `Way Gate` is enabled.
---
---@see WaygateIsActive use native instead.
---@param waygate unit Way Gate.
---@return boolean
function WaygateIsActiveBJ(waygate)
    return WaygateIsActive(waygate)
end

-- ===========================================================================

--- 'Set Way Gate Destination' - Set `Way Gate` destination to `Target`.
---
--- **Note:** The caller must not forget to remove the passed `loc` location.
---
--- **Note:** If this ability is temporarily removed from the unit and
--- readded later, the unit remembers the previously set target position.
---
--- **Note:** The values are rounded to fit on a 64-based grid, offset by 32. (exact formula?).
---
---@see WaygateSetDestination
---@param waygate unit Way Gate.
---@param loc location = `GetRectCenter`. Target.
function WaygateSetDestinationLocBJ(waygate, loc)
    WaygateSetDestination(waygate, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

--- 'Way Gate Destination' - Destination of `Way Gate`.
---
--- **Note:** Creates a new location object and returns
--- it. The caller must remove it on its own after use.
---@param waygate unit Way Gate.
---@return location
function WaygateGetDestinationLocBJ(waygate)
    return Location(WaygateGetDestinationX(waygate), WaygateGetDestinationY(waygate))
end

-- ===========================================================================

--- 'Turn Special Minimap Icon On/Off' - Turn special minimap icon `On/Off` for `Unit`.
---
--- Use the 'Neutral Building - Change Special Minimap
--- Icon' action to control the icon that is displayed.
---
--- **Patch:** 1.07.
---
---@see UnitSetUsesAltIcon use native instead.
---@param flag boolean = `true`. On/Off.
---@param whichUnit unit Unit.
function UnitSetUsesAltIconBJ(flag, whichUnit)
    UnitSetUsesAltIcon(whichUnit, flag)
end

-- ***************************************************************************
-- *
-- *  UI Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Force UI Key' - Force `Player` to press the key `Key`.
---
--- Only call `ForceUIKey` locally for whichPlayer. Since this emulates a player's actions, it
--- cannot desync, like if player pressed a keyboard button.
---
--- **Note:** Most importantly, the outcome is affected by local player's hotkey layout.
---
---@see ForceUIKey
---@see ForceUICancel
---@see ForceUICancelBJ
---@param whichPlayer player = `Player(0)`. Player.
---@param key string = `"A"`.
function ForceUIKeyBJ(whichPlayer, key)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        ForceUIKey(key)
    end
end

-- ===========================================================================

--- 'Force UI Cancel' - Force `Player` to press Escape/Cancel.
---
--- Only call `ForceUICancel` locally for whichPlayer. Since this emulates a player's actions, it
--- cannot desync, like if player pressed a keyboard button.
---
---@see ForceUICancel
---@see ForceUIKey
---@see ForceUIKeyBJ
---@param whichPlayer player = `Player(0)`. Player.
function ForceUICancelBJ(whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        ForceUICancel()
    end
end

-- ***************************************************************************
-- *
-- *  Group and Force Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Pick Every Unit In Unit Group And Do Multiple Actions'
--- - Pick every unit in `Unit Group` and do (Actions).
---
--- Use 'Picked Unit' to refer each unit as it is picked. This works for every unit in the group,
--- including dead units. Wait actions should not be used within this function. Add actions to this
--- function in the main display. Affected by Set Destroy Next.
---
--- **Note:** If the global `bj_wantDestroyGroup` is set
--- to `true` then destroys the passed group `whichGroup`.
---
--- **Patch:** 1.07.
---
---@see ForGroup
---@param whichGroup group = `GetUnitsInRectAll`. Unit Group.
---@param callback function
function ForGroupBJ(whichGroup, callback)
    --  If the user wants the group destroyed, remember that fact and clear
    --  the flag, in case it is used again in the callback.
    local wantDestroy = bj_wantDestroyGroup
    bj_wantDestroyGroup = false

    ForGroup(whichGroup, callback)

    --  If the user wants the group destroyed, do so now.
    if (wantDestroy) then
        DestroyGroup(whichGroup)
    end
end

-- ===========================================================================

--- 'Add Unit' - Add `Unit` to `Unit Group`.
---
--- This adds a unit to a Unit Group variable. This does not affect the unit itself.
---
--- Here only the argument order is swapped for WorldEdit trigger usage.
---
---@see GroupAddUnit use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichGroup group Unit Group.
function GroupAddUnitSimple(whichUnit, whichGroup)
    GroupAddUnit(whichGroup, whichUnit)
end

-- ===========================================================================

--- 'Remove Unit' - Remove `Unit` from `Unit Group`.
---
--- This removes a unit from a Unit Group variable. This does not affect the unit itself.
---
--- Here only the argument order is swapped for WorldEdit trigger usage.
---
---@see GroupRemoveUnit use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichGroup group Unit Group.
function GroupRemoveUnitSimple(whichUnit, whichGroup)
    GroupRemoveUnit(whichGroup, whichUnit)
end

-- ===========================================================================

function GroupAddGroupEnum()
    GroupAddUnit(bj_groupAddGroupDest, GetEnumUnit())
end

-- ===========================================================================

--- 'Add Unit Group' - Add all units of `Unit Group` to `Unit Group`.
---
--- This adds all units of a unit group to a Unit Group variable. This does not affect the units
--- themselves. First group is affected by Set Destroy Next.
---
--- **Note:** If the global `bj_wantDestroyGroup` is set to
--- `true` then destroys the passed group `sourceGroup`.
---@param sourceGroup group = `GetUnitsInRectAll`. Unit Group.
---@param destGroup group Unit Group.
function GroupAddGroup(sourceGroup, destGroup)
    --  If the user wants the group destroyed, remember that fact and clear
    --  the flag, in case it is used again in the callback.
    local wantDestroy = bj_wantDestroyGroup
    bj_wantDestroyGroup = false

    bj_groupAddGroupDest = destGroup
    ForGroup(sourceGroup, GroupAddGroupEnum)

    --  If the user wants the group destroyed, do so now.
    if (wantDestroy) then
        DestroyGroup(sourceGroup)
    end
end

-- ===========================================================================

function GroupRemoveGroupEnum()
    GroupRemoveUnit(bj_groupRemoveGroupDest, GetEnumUnit())
end

-- ===========================================================================

--- 'Remove Unit Group' - Remove all units of `Unit Group` from `Unit Group`.
---
--- This removes all units of a unit group from a Unit Group variable. This does not affect the
--- units themselves. First group is affected by Set Destroy Next.
---
--- **Note:** If the global `bj_wantDestroyGroup` is set to
--- `true` then destroys the passed group `sourceGroup`.
---@param sourceGroup group = `GetUnitsInRectAll`. Unit Group.
---@param destGroup group Unit Group.
function GroupRemoveGroup(sourceGroup, destGroup)
    --  If the user wants the group destroyed, remember that fact and clear
    --  the flag, in case it is used again in the callback.
    local wantDestroy = bj_wantDestroyGroup
    bj_wantDestroyGroup = false

    bj_groupRemoveGroupDest = destGroup
    ForGroup(sourceGroup, GroupRemoveGroupEnum)

    --  If the user wants the group destroyed, do so now.
    if (wantDestroy) then
        DestroyGroup(sourceGroup)
    end
end

-- ===========================================================================

--- 'Add Player' - Add `Player` to `Player Group`.
---
--- This adds a player to a Player Group variable. This does not affect the player.
---
---@see ForceAddPlayer use native instead.
---@param whichPlayer player = `Player(0)`. Player.
---@param whichForce force Player Group.
function ForceAddPlayerSimple(whichPlayer, whichForce)
    ForceAddPlayer(whichForce, whichPlayer)
end

-- ===========================================================================

--- 'Remove Player' - Remove `Player` from `Player Group`.
---
--- This removes a player from a Player Group variable. This does not affect the player.
---
---@see ForceRemovePlayer use native instead.
---@param whichPlayer player = `Player(0)`. Player.
---@param whichForce force Player Group.
function ForceRemovePlayerSimple(whichPlayer, whichForce)
    ForceRemovePlayer(whichForce, whichPlayer)
end

-- ===========================================================================

--- Consider each unit, one at a time, keeping a "current pick".   Once all units are considered,
--- this "current pick" will be the resulting random unit.
---
--- The chance of picking a given unit over the "current pick" is 1/N, where N is the number of
--- units considered thusfar (including the current consideration).
function GroupPickRandomUnitEnum()
    bj_groupRandomConsidered = bj_groupRandomConsidered + 1
    if (GetRandomInt(1, bj_groupRandomConsidered) == 1) then
        bj_groupRandomCurrentPick = GetEnumUnit()
    end
end

-- ===========================================================================

--- 'Random Unit From Unit Group' - Random unit from `Unit Group`.
---
--- Affected by Set Destroy Next.
---
--- Picks a random unit from a group.
---
--- **Note:** If the global `bj_wantDestroyGroup` is set
--- to `true` then destroys the passed group `whichGroup`.
---@param whichGroup group = `GetUnitsInRectAll`. Unit Group.
---@return unit?
function GroupPickRandomUnit(whichGroup)
    --  If the user wants the group destroyed, remember that fact and clear
    --  the flag, in case it is used again in the callback.
    local wantDestroy = bj_wantDestroyGroup
    bj_wantDestroyGroup = false

    bj_groupRandomConsidered = 0
    bj_groupRandomCurrentPick = nil
    ForGroup(whichGroup, GroupPickRandomUnitEnum)

    --  If the user wants the group destroyed, do so now.
    if (wantDestroy) then
        DestroyGroup(whichGroup)
    end
    return bj_groupRandomCurrentPick
end

-- ===========================================================================

---@see GroupPickRandomUnitEnum for the details of this algorithm.
function ForcePickRandomPlayerEnum()
    bj_forceRandomConsidered = bj_forceRandomConsidered + 1
    if (GetRandomInt(1, bj_forceRandomConsidered) == 1) then
        bj_forceRandomCurrentPick = GetEnumPlayer()
    end
end

-- ===========================================================================

--- 'Random Player From Player Group' - Random player from `Player Group`.
---
--- Picks a random player from a force.
---@param whichForce force = `GetPlayersAll()`. Player Group.
---@return player?
function ForcePickRandomPlayer(whichForce)
    bj_forceRandomConsidered = 0
    bj_forceRandomCurrentPick = nil
    ForForce(whichForce, ForcePickRandomPlayerEnum)
    return bj_forceRandomCurrentPick
end

-- ===========================================================================

--- For the target player choose all currently selected units
--- that match the filter and run `enumAction` on them.
---
--- **Note:** Destroys the `enumFilter` `boolexpr` received as argument.
---
---@see GroupEnumUnitsSelected
---@param whichPlayer player = `Player(0)`.
---@param enumFilter boolexpr? = `nil`.
---@param enumAction function
function EnumUnitsSelected(whichPlayer, enumFilter, enumAction)
    local g = CreateGroup()
    SyncSelections()
    GroupEnumUnitsSelected(g, whichPlayer, enumFilter)
    DestroyBoolExpr(enumFilter)
    ForGroup(g, enumAction)
    DestroyGroup(g)
end

-- ===========================================================================

--- 'Units In Region Matching Condition' - Units in `Region` matching `Condition`.
---
--- Use 'Matching Unit' to refer to the unit on whom the comparison is being performed.
---
--- **Note:** Destroys the `filter` `boolexpr` received as argument.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---
---@see GroupEnumUnitsInRect
---@param r rect = `GetPlayableMapRect()`. The rect in which units are considered.
---@param filter boolexpr? = `nil`. A filter function that is run for each considered unit.
---@return group
function GetUnitsInRectMatching(r, filter)
    local g = CreateGroup()
    GroupEnumUnitsInRect(g, r, filter)
    DestroyBoolExpr(filter)
    return g
end

-- ===========================================================================

--- 'Units In Region' - Units in `Region`.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---@param r rect = `GetPlayableMapRect()`. Region.
---@return group
function GetUnitsInRectAll(r)
    return GetUnitsInRectMatching(r, nil)
end

-- ===========================================================================

---@see GetOwningPlayer
---@return boolean
function GetUnitsInRectOfPlayerFilter()
    return GetOwningPlayer(GetFilterUnit()) == bj_groupEnumOwningPlayer
end

-- ===========================================================================

--- 'Units In Region Owned By Player' - Units in `Region` owned by `Player`.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---@param r rect = `GetPlayableMapRect()`. Region.
---@param whichPlayer player = `Player(0)`. Player.
---@return group
function GetUnitsInRectOfPlayer(r, whichPlayer)
    local g = CreateGroup()
    bj_groupEnumOwningPlayer = whichPlayer
    GroupEnumUnitsInRect(g, r, filterGetUnitsInRectOfPlayer)
    return g
end

-- ===========================================================================

--- 'Units In Range Matching Condition' - Units within `Radius` of `Point` matching `Condition`.
---
--- Use 'Matching Unit' to refer to the unit on whom the comparison is being performed.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---
---@see GroupEnumUnitsInRangeOfLoc
---@param radius number = `512`, lim: `[0,)`. Radius in map units.
---@param whichLocation location = `GetRectCenter`. Center location of the circle within which units should be considered.
---@param filter boolexpr? = `nil`. A filter function that is run for each considered unit.
---@return group
function GetUnitsInRangeOfLocMatching(radius, whichLocation, filter)
    local g = CreateGroup()
    GroupEnumUnitsInRangeOfLoc(g, whichLocation, radius, filter)
    DestroyBoolExpr(filter)
    return g
end

-- ===========================================================================

--- 'Units In Range' - Units within `Radius` of `Point`.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---@param radius number = `512`, lim: `[0,)`. Radius in map units.
---@param whichLocation location = `GetRectCenter`. Point.
---@return group
function GetUnitsInRangeOfLocAll(radius, whichLocation)
    return GetUnitsInRangeOfLocMatching(radius, whichLocation, nil)
end

-- ===========================================================================

---@see GetUnitTypeId
---@return boolean
function GetUnitsOfTypeIdAllFilter()
    return GetUnitTypeId(GetFilterUnit()) == bj_groupEnumTypeId
end

-- ===========================================================================

--- 'Units Of Type' - Units of type `Unit-Type`.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---@param unitid integer = `FourCC 'hfoo'`. Unit-Type.
---@return group
function GetUnitsOfTypeIdAll(unitid)
    local result = CreateGroup()
    local g = CreateGroup()
    local index

    index = 0
    while true do
        bj_groupEnumTypeId = unitid
        GroupClear(g)
        GroupEnumUnitsOfPlayer(g, Player(index), filterGetUnitsOfTypeIdAll)
        GroupAddGroup(g, result)

        index = index + 1
        if index == bj_MAX_PLAYER_SLOTS then break end
    end
    DestroyGroup(g)

    return result
end

-- ===========================================================================

--- 'Units Owned By Player Matching Condition' - Units owned by `Player` matching `Condition`.
---
--- Use 'Matching Unit' to refer to the unit on whom the comparison is being performed.
---
--- **Note:** Destroys the `filter` `boolexpr` received as argument.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---
---@see GroupEnumUnitsOfPlayer
---@param whichPlayer player = `Player(0)`. The player whose units to consider for adding units.
---@param filter boolexpr? = `nil`. A filter function that is run for each considered unit.
---@return group
function GetUnitsOfPlayerMatching(whichPlayer, filter)
    local g = CreateGroup()
    GroupEnumUnitsOfPlayer(g, whichPlayer, filter)
    DestroyBoolExpr(filter)
    return g
end

-- ===========================================================================

--- 'Units Owned By Player' - Units owned by `Player`.
---@param whichPlayer player = `Player(0)`. Player.
---@return group
function GetUnitsOfPlayerAll(whichPlayer)
    return GetUnitsOfPlayerMatching(whichPlayer, nil)
end

-- ===========================================================================

---@see GetUnitTypeId
---@return boolean
function GetUnitsOfPlayerAndTypeIdFilter()
    return GetUnitTypeId(GetFilterUnit()) == bj_groupEnumTypeId
end

-- ===========================================================================

--- 'Units Owned By Player Of Type' - Units owned by `Player` of type `Unit-Type`.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---
---@see GroupEnumUnitsOfPlayer
---@param whichPlayer player = `Player(0)`. Player.
---@param unitid integer = `FourCC 'hfoo'`. Unit-Type.
---@return group
function GetUnitsOfPlayerAndTypeId(whichPlayer, unitid)
    local g = CreateGroup()
    bj_groupEnumTypeId = unitid
    GroupEnumUnitsOfPlayer(g, whichPlayer, filterGetUnitsOfPlayerAndTypeId)
    return g
end

-- ===========================================================================

--- 'Units Selected' - Units currently selected by `Player`.
---
--- This should not be used in trigger conditions.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---@param whichPlayer player = `Player(0)`. Player.
---@return group
function GetUnitsSelectedAll(whichPlayer)
    local g = CreateGroup()
    SyncSelections()
    GroupEnumUnitsSelected(g, whichPlayer, nil)
    return g
end

-- ===========================================================================

--- 'Convert Player To Player Group' - Player group(`Player`).
---
--- Creates a new force to include the target player.
---
--- **Note:** Creates a new force object and returns
--- it. The caller must remove it on its own after use.
---@param whichPlayer player = `Player(0)`. Player.
---@return force
function GetForceOfPlayer(whichPlayer)
    local f = CreateForce()
    ForceAddPlayer(f, whichPlayer)
    return f
end

-- ===========================================================================

--- 'All Players' - All players.
---
--- Includes unused and neutral players.
---
---@see ForceEnumPlayers
---@return force
function GetPlayersAll()
    return bj_FORCE_ALL_PLAYERS
end

-- ===========================================================================

--- 'All Players Of Control' - All players controlled by a `Control Type` player.
---
--- **Note:** Creates a new force object and returns
--- it. The caller must remove it on its own after use.
---@param whichControl mapControl = `MAP_CONTROL_COMPUTER`. Control Type.
---@return force
function GetPlayersByMapControl(whichControl)
    local f = CreateForce()
    local playerIndex
    local indexPlayer

    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)
        if GetPlayerController(indexPlayer) == whichControl then
            ForceAddPlayer(f, indexPlayer)
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYER_SLOTS then break end
    end

    return f
end

-- ===========================================================================

--- 'Allies Of Player' - All allies of `Player`.
---
--- All allies of the specified player, including him/herself.
---
--- **Note:** Creates a new force object and returns
--- it. The caller must remove it on its own after use.
---
---@see ForceEnumAllies
---@param whichPlayer player = `Player(0)`. Player.
---@return force
function GetPlayersAllies(whichPlayer)
    local f = CreateForce()
    ForceEnumAllies(f, whichPlayer, nil)
    return f
end

-- ===========================================================================

--- 'Enemies Of Player' - All enemies of `Player`.
---
--- **Note:** Creates a new force object and returns
--- it. The caller must remove it on its own after use.
---
---@see ForceEnumEnemies
---@param whichPlayer player = `Player(0)`. Player.
---@return force
function GetPlayersEnemies(whichPlayer)
    local f = CreateForce()
    ForceEnumEnemies(f, whichPlayer, nil)
    return f
end

-- ===========================================================================

--- 'All Players Matching Condition' - All players matching `Condition`.
---
--- Use 'Matching Player' to refer to the player on whom the comparison
--- is being performed. This includes unused and neutral players.
---
--- **Note:** Destroys the `filter` `boolexpr` received as argument.
---
--- **Note:** Creates a new force object and returns
--- it. The caller must remove it on its own after use.
---@param filter boolexpr? = `nil`. Condition.
---@return force
function GetPlayersMatching(filter)
    local f = CreateForce()
    ForceEnumPlayers(f, filter)
    DestroyBoolExpr(filter)
    return f
end

-- ===========================================================================

function CountUnitsInGroupEnum()
    bj_groupCountUnits = bj_groupCountUnits + 1
end

-- ===========================================================================

--- 'Count Units In Unit Group' - Number of units in `Unit Group`.
---
--- Affected by Set Destroy Next.
---
--- **Note:** If the global `bj_wantDestroyGroup` is
--- set to `true` then destroys the passed group `g`.
---@param g group = `GetUnitsInRectAll`. Unit Group.
---@return integer
function CountUnitsInGroup(g)
    --  If the user wants the group destroyed, remember that fact and clear
    --  the flag, in case it is used again in the callback.
    local wantDestroy = bj_wantDestroyGroup
    bj_wantDestroyGroup = false

    bj_groupCountUnits = 0
    ForGroup(g, CountUnitsInGroupEnum)

    --  If the user wants the group destroyed, do so now.
    if (wantDestroy) then
        DestroyGroup(g)
    end
    return bj_groupCountUnits
end

-- ===========================================================================

function CountPlayersInForceEnum()
    bj_forceCountPlayers = bj_forceCountPlayers + 1
end

-- ===========================================================================

--- 'Count Players In Player Group' - Number of players in `Player Group`.
---@param f force = `GetPlayersByMapControl`. Player Group.
---@return integer
function CountPlayersInForceBJ(f)
    bj_forceCountPlayers = 0
    ForForce(f, CountPlayersInForceEnum)
    return bj_forceCountPlayers
end

-- ===========================================================================

--- **Bug:** Not an even distribution. See <http://www.hiveworkshop.com/forums/l-715/g-275344/>.
---
--- **Patch:** 1.07.
function GetRandomSubGroupEnum()
    if (bj_randomSubGroupWant > 0) then
        if (bj_randomSubGroupWant >= bj_randomSubGroupTotal) or (GetRandomReal(0, 1) < bj_randomSubGroupChance) then
            --  We either need every remaining unit, or the unit passed its chance check.
            GroupAddUnit(bj_randomSubGroupGroup, GetEnumUnit())
            bj_randomSubGroupWant = bj_randomSubGroupWant - 1
        end
    end
    bj_randomSubGroupTotal = bj_randomSubGroupTotal - 1
end

-- ===========================================================================

--- 'Random N Units From Unit Group' - Random `Count` units from `Unit Group`.
---
--- **Bug:** Not an even distribution. See <http://www.hiveworkshop.com/forums/l-715/g-275344/>.
---
--- **Note:** Creates a new group object and returns
--- it. The caller must remove it on its own after use.
---
--- **Patch:** 1.07.
---@param count integer = `4`.
---@param sourceGroup group = `GetUnitsInRectAll`. Unit Group.
---@return group
function GetRandomSubGroup(count, sourceGroup)
    local g = CreateGroup()

    bj_randomSubGroupGroup = g
    bj_randomSubGroupWant = count
    bj_randomSubGroupTotal = CountUnitsInGroup(sourceGroup)

    if (bj_randomSubGroupWant <= 0 or bj_randomSubGroupTotal <= 0) then
        return g
    end

    bj_randomSubGroupChance = I2R(bj_randomSubGroupWant) / I2R(bj_randomSubGroupTotal)
    ForGroup(sourceGroup, GetRandomSubGroupEnum)
    return g
end

-- ===========================================================================

--- **Patch:** 1.07.
---@return boolean
function LivingPlayerUnitsOfTypeIdFilter()
    local filterUnit = GetFilterUnit()
    return IsUnitAliveBJ(filterUnit) and GetUnitTypeId(filterUnit) == bj_livingPlayerUnitsTypeId
end

-- ===========================================================================

--- 'Count Living Units Owned By Player' - Number of living `Unit-Type` units owned by `Player`.
---
--- **Patch:** 1.07.
---@param unitId integer = `FourCC 'hfoo'`. Unit-Type.
---@param whichPlayer player = `Player(0)`. Player.
---@return integer
function CountLivingPlayerUnitsOfTypeId(unitId, whichPlayer)
    local g
    local matchedCount

    g = CreateGroup()
    bj_livingPlayerUnitsTypeId = unitId
    GroupEnumUnitsOfPlayer(g, whichPlayer, filterLivingPlayerUnitsOfTypeId)
    matchedCount = CountUnitsInGroup(g)
    DestroyGroup(g)

    return matchedCount
end

-- ***************************************************************************
-- *
-- *  Animation Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Reset Unit Animation' - Reset `Unit`'s animation.
---
--- Sets the unit's animation back to whatever the unit is doing.
---
--- **Note:** Animation (sequence) selection logic:
---
---@see SetUnitAnimation
---@param whichUnit unit Unit.
function ResetUnitAnimation(whichUnit)
    SetUnitAnimation(whichUnit, "stand")
end

-- ===========================================================================

--- 'Change Unit Animation Speed' - Change `Unit`'s
--- animation speed to `Percent`% of its original speed.
---
--- To revert a unit's animation speed to default, set its animation speed to 100%.
---
---@see SetUnitTimeScale
---@param whichUnit unit Unit.
---@param percentScale number = `100`, lim: `[0,)`. Percent.
function SetUnitTimeScalePercent(whichUnit, percentScale)
    SetUnitTimeScale(whichUnit, percentScale * 0.01)
end

-- ===========================================================================

--- 'Change Unit Size' - Change `Unit`'s size to (`X`%, `Y`%, `Z`%) of its original size.
---
--- The scaling values apply to (Length, Width, Height) when viewing a unit head-on.
---
--- **Bug:** Only takes scaleX into account and uses scaleX for all three dimensions.
---
---@see SetUnitScale
---@param whichUnit unit Unit.
---@param percentScaleX number = `100`, lim: `[0,)`. X.
---@param percentScaleY number = `100`, lim: `[0,)`. Y.
---@param percentScaleZ number = `100`, lim: `[0,)`. Z.
function SetUnitScalePercent(whichUnit, percentScaleX, percentScaleY, percentScaleZ)
    SetUnitScale(whichUnit, percentScaleX * 0.01, percentScaleY * 0.01, percentScaleZ * 0.01)
end

-- ===========================================================================

--- 'Change Unit Vertex Coloring' - Change `Unit`'s vertex coloring
--- to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). Most units default to 100% red, green, and blue, with
--- 0% transparency. A 100% transparent unit is completely invisible.
---
--- This version differs from the common.j interface in that the alpha value is reversed so as to be
--- displayed as transparency, and all four parameters are treated as percentages rather than bytes.
---
--- Sets the unit's color to the color defined by (red,green,blue,alpha).
---
--- **Bug:** Tested 1.36.2 SD: If the unit has some secondary models/animations, these are not
--- affected. E.g. the skulls surrounding Blood Mage are fully visible despite low alpha setting:
---
--- ```lua
--- bloodmage = CreateUnit(Player(0), FourCC("Hblm"), 0,0, 0)
--- SetUnitVertexColor(bloodmage, 255, 255, 255, 32)
--- ```
---
--- **Note:** Also changes the colors of attached custom special effects.
---
--- **Note:** Not to be confused with `SetUnitColor`
--- which changes a unit's player accent (tinting) color.
---
---@see SetUnitVertexColor
---@param whichUnit unit The unit which will be colored.
---@param red number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of red color.
---@param green number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of green color.
---@param blue number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of blue color.
---@param transparency number = `0`, lim: `[0,100]`. An integer from 0-100 determining the transparency. A value of 100 is complete transparency while a value of 0 is complete opacity.
function SetUnitVertexColorBJ(whichUnit, red, green, blue, transparency)
    SetUnitVertexColor(whichUnit, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Flash Speech Indicator For Unit' - Flash a speech indicator for `Unit` of color (`Red`%,
--- `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
--- Adds a blinking circle around the unit with the color
--- (red,green,blue,alpha). The circle blinks twice. This function is commonly
--- used for cinematic modes and is seen in `TransmissionFromUnitWithNameBJ`.
---
--- **Note:** The size of the indicator depends on a unit's selection size. To modify this, you must
--- edit the object editor field of the unit listed as "Art - Selection Size".
---
--- **Note:** The size of the indicator depends on a widget's selection size. To modify this, you
--- must edit the object editor field of the widget listed as "Art - Selection Size".
---
---@see UnitAddIndicator
---@see AddIndicator
---@param whichUnit unit The unit the indicator will be applied to.
---@param red number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of red color in the indicator.
---@param green number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of green color in the indicator.
---@param blue number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of blue color in the indicator.
---@param transparency number = `0`, lim: `[0,100]`. An integer from 0-100 determining the transparency of the indicator. A value of 100 is complete transparency while a value of 0 is complete opacity.
function UnitAddIndicatorBJ(whichUnit, red, green, blue, transparency)
    AddIndicator(whichUnit, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Flash Speech Indicator For Destructible' - Flash a speech indicator for `Destructible` of color
--- (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
--- Adds a blinking circle around the destructable with the color
--- (red,green,blue,alpha). The circle blinks twice. This function is commonly
--- used for cinematic modes and is seen in `TransmissionFromUnitWithNameBJ`.
---
--- **Note:** The size of the indicator depends on a destructable's selection size. To modify this,
--- you must edit the object editor field of the destructable listed as "Art - Selection Size".
---
---@see AddIndicator
---@param whichDestructable destructable The destructable the indicator will be applied to.
---@param red number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of red color in the indicator.
---@param green number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of green color in the indicator.
---@param blue number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of blue color in the indicator.
---@param transparency number = `0`, lim: `[0,100]`. An integer from 0-100 determining the transparency of the indicator. A value of 100 is complete transparency while a value of 0 is complete opacity.
function DestructableAddIndicatorBJ(whichDestructable, red, green, blue, transparency)
    AddIndicator(whichDestructable, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Flash Speech Indicator For Item' - Flash a speech indicator for `Item` of color (`Red`%,
--- `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
--- Adds a blinking circle around the item with the color
--- (red,green,blue,alpha). The circle blinks twice. This function is commonly
--- used for cinematic modes and is seen in `TransmissionFromUnitWithNameBJ`.
---
--- **Note:** The size of the indicator depends on a item's selection size. To modify this, you must
--- edit the object editor field of the item listed as "Art - Selection Size".
---@param whichItem item The item the indicator will be applied to.
---@param red number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of red color in the indicator.
---@param green number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of green color in the indicator.
---@param blue number = `100`, lim: `[0,100]`. An integer from 0-100 determining the amount of blue color in the indicator.
---@param transparency number = `0`, lim: `[0,100]`. An integer from 0-100 determining the transparency of the indicator. A value of 100 is complete transparency while a value of 0 is complete opacity.
function ItemAddIndicatorBJ(whichItem, red, green, blue, transparency)
    AddIndicator(whichItem, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Make Unit Face Point' - Make `Unit` face `Point` over `Time` seconds.
---
--- Forces a unit to face a point. This only works if the source unit is not moving at the time.
---
--- Sets a unit's facing to point directly at a location.
---
---@see SetUnitFacingTimed
---@param whichUnit unit = `GetTriggerUnit()`. Target unit.
---@param target location = `GetRectCenter`. Point.
---@param duration number = `0`, lim: `[0,)`. Value >= 0 and < 1: same turn speed as `SetUnitFacing`. Values >= 1 seem to be applied like a multiplier, slowing down the turn speed.
function SetUnitFacingToFaceLocTimed(whichUnit, target, duration)
    local unitLoc = GetUnitLoc(whichUnit)

    SetUnitFacingTimed(whichUnit, AngleBetweenPoints(unitLoc, target), duration)
    RemoveLocation(unitLoc)
end

-- ===========================================================================

--- 'Make Unit Face Unit' - Make `Unit` face `Unit` over `Time` seconds.
---
--- Forces a unit to face another unit. This only works
--- if the source unit is not moving at the time.
---
--- Sets a unit's facing to point directly at another unit.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param target unit = `GetTriggerUnit()`. Unit.
---@param duration number = `0`, lim: `[0,)`. Value >= 0 and < 1: same turn speed as `SetUnitFacing`. Values >= 1 seem to be applied like a multiplier, slowing down the turn speed.
function SetUnitFacingToFaceUnitTimed(whichUnit, target, duration)
    local unitLoc = GetUnitLoc(target)

    SetUnitFacingToFaceLocTimed(whichUnit, unitLoc, duration)
    RemoveLocation(unitLoc)
end

-- ===========================================================================

--- 'Queue Unit Animation' - Queue `Unit`'s `Animation Name` animation.
---
---@see QueueUnitAnimation use native instead.
---@param whichUnit unit Unit.
---@param whichAnimation string = `"stand"`. Animation Name.
function QueueUnitAnimationBJ(whichUnit, whichAnimation)
    QueueUnitAnimation(whichUnit, whichAnimation)
end

-- ===========================================================================

--- This version differs from the common.j interface in that the alpha value is reversed so as to be
--- displayed as transparency, and all four parameters are treated as percentages rather than bytes.
---
--- **Patch:** 3.0.0.24268.
---
---@see SetDestructableVertexColor
---@param whichDestructable destructable
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
---@param transparency number
function SetDestructableVertexColorBJ(whichDestructable, red, green, blue, transparency)
    SetDestructableVertexColor(whichDestructable, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Play Destructible Animation' - Play `Destructible`'s `Animation Name` animation.
---
---@see SetDestructableAnimation use native instead.
---@param d destructable Destructible.
---@param whichAnimation string = `"stand"`. Animation Name.
function SetDestructableAnimationBJ(d, whichAnimation)
    SetDestructableAnimation(d, whichAnimation)
end

-- ===========================================================================

--- 'Queue Destructible Animation' - Queue `Destructible`'s `Animation Name` animation.
---
---@see QueueDestructableAnimation use native instead.
---@param d destructable Destructible.
---@param whichAnimation string = `"stand"`. Animation Name.
function QueueDestructableAnimationBJ(d, whichAnimation)
    QueueDestructableAnimation(d, whichAnimation)
end

-- ===========================================================================

--- 'Change Destructible Animation Speed' - Change `Destructible`'s
--- animation speed to `Percent`% of its original speed.
---
--- To revert a destructible's animation speed to default, set its animation speed to 100%.
---
--- **Patch:** 1.07.
---
---@see SetDestructableAnimationSpeed
---@param d destructable target destructable.
---@param percentScale number = `100`. Percent.
function SetDestAnimationSpeedPercent(d, percentScale)
    SetDestructableAnimationSpeed(d, percentScale * 0.01)
end

-- ***************************************************************************
-- *
-- *  Dialog Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Show/Hide' - `Show/Hide` `Dialog` for `Player`.
---
--- Dialogs cannot be displayed at map initialization.
---
---@see DialogDisplay use native instead.
---@param flag boolean = `true`. Show/Hide.
---@param whichDialog dialog Dialog.
---@param whichPlayer player = `Player(0)`. Player.
function DialogDisplayBJ(flag, whichDialog, whichPlayer)
    DialogDisplay(whichPlayer, whichDialog, flag)
end

-- ===========================================================================

--- 'Change Title' - Change the title of `Dialog` to `Title`.
---
---@see DialogSetMessage use native instead.
---@param whichDialog dialog Dialog.
---@param message string = `"Defeat!"`. Title.
function DialogSetMessageBJ(whichDialog, message)
    DialogSetMessage(whichDialog, message)
end

-- ===========================================================================

--- 'Create Dialog Button' - Create a dialog button for `Dialog` labelled `Text`.
---
---@see DialogAddButton
---@param whichDialog dialog Target dialog to add the button to.
---@param buttonText string Custom text.
---@return button
function DialogAddButtonBJ(whichDialog, buttonText)
    bj_lastCreatedButton = DialogAddButton(whichDialog, buttonText, 0)
    return bj_lastCreatedButton
end

-- ===========================================================================

---@see DialogAddButton use native instead.
---@param whichDialog dialog
---@param buttonText string
---@param hotkey integer = `0`.
---@return button
function DialogAddButtonWithHotkeyBJ(whichDialog, buttonText, hotkey)
    bj_lastCreatedButton = DialogAddButton(whichDialog, buttonText, hotkey)
    return bj_lastCreatedButton
end

-- ===========================================================================

--- 'Clear' - Clear `Dialog`.
---
--- This clears the title and all buttons for the specified dialog.
---
---@see DialogClear use native instead.
---@param whichDialog dialog Dialog.
function DialogClearBJ(whichDialog)
    DialogClear(whichDialog)
end

-- ===========================================================================

--- 'Last Created Dialog Button' - Last created dialog Button.
---
--- This is the last dialog button created via a 'Dialog - Create Dialog Button' trigger action.
---@return button
function GetLastCreatedButtonBJ()
    return bj_lastCreatedButton
end

-- ===========================================================================

--- 'Clicked Dialog Button' - Clicked dialog button.
---
--- When responding to a 'Dialog - Button Clicked' event,
--- this refers to the dialog button that is being clicked.
---
---@see GetClickedButton use native instead.
---@return button
function GetClickedButtonBJ()
    return GetClickedButton()
end

-- ===========================================================================

--- 'Clicked Dialog' - Clicked dialog.
---
--- When responding to a 'Dialog - Dialog Button Click' event,
--- this refers to the dialog containing the clicked button.
---
---@see GetClickedDialog use native instead.
---@return dialog
function GetClickedDialogBJ()
    return GetClickedDialog()
end

-- ***************************************************************************
-- *
-- *  Alliance Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Set Aspect Of Alliance' - For `Player`, turn `Alliance Type` `On/Off` toward `Player`.
---
--- This modifies one aspect of a player's alliance state, leaving others
--- untouched. Note that neutral player slots cannot share their vision.
---
--- Sets the given alliance setting on `sourcePlayer` towards `otherPlayer`.
---
--- Example, make it so red has vision of blue's units:
---
--- ```jass
--- function ShowBlueToRed takes nothing returns nothing
---    local player red = Player(0)
---    local player blue = Player(1)
---    // note the reversed order: "blue's vision is shared to red"
---    call SetPlayerAlliance(blue, red, ALLIANCE_SHARED_VISION, true)
--- endfunction
--- ```
---
--- However in this case after sharing control, the player with control will see
--- controllable enemy units colored in "green-ally" color when hovering over them.
--- The minimap will still correctly show all of them as enemies (for all ally
--- color modes, see `GetAllyColorFilterState`). Enemy units will attack correctly.
---
--- **Note:** Players are not required to be allies. Tested in v1.07.
---
---@see SetPlayerAlliance
---@param sourcePlayer player = `Player(0)`. is the target being changed.
---@param whichAllianceSetting allianceType = `ALLIANCE_PASSIVE`. handle to alliance type.
---@param value boolean = `true`. `true` to share, `false` to stop sharing.
---@param otherPlayer player = `Player(1)`. is the receiver of the effect (beneficiary).
function SetPlayerAllianceBJ(sourcePlayer, whichAllianceSetting, value, otherPlayer)
    --  Prevent players from attempting to ally with themselves.
    if (sourcePlayer == otherPlayer) then
        return
    end

    SetPlayerAlliance(sourcePlayer, otherPlayer, whichAllianceSetting, value)
end

-- ===========================================================================

--- Set all flags used by the in-game "Ally" checkbox.
---@param sourcePlayer player = `Player(0)`. Player.
---@param otherPlayer player = `Player(1)`. Player.
---@param flag boolean = `false`. `true` to share, `false` to stop sharing.
function SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, flag)
    SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_PASSIVE, flag)
    SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_HELP_REQUEST, flag)
    SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_HELP_RESPONSE, flag)
    SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_XP, flag)
    SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_SPELLS, flag)
end

-- ===========================================================================

--- Set all flags used by the in-game "Shared Vision" checkbox.
---@param sourcePlayer player = `Player(0)`. is the target being changed.
---@param otherPlayer player = `Player(1)`. is the receiver of the effect (beneficiary).
---@param flag boolean = `false`. `true` to share, `false` to stop sharing.
function SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, flag)
    SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_VISION, flag)
end

-- ===========================================================================

--- Set all flags used by the in-game "Shared Units" checkbox.
---@param sourcePlayer player = `Player(0)`. is the target being changed.
---@param otherPlayer player = `Player(1)`. is the receiver of the effect (beneficiary).
---@param flag boolean = `false`. `true` to share, `false` to stop sharing.
function SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, flag)
    SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_CONTROL, flag)
end

-- ===========================================================================

--- Set all flags used by the in-game "Shared Units" checkbox
--- with the Full Shared Unit Control feature enabled.
---@param sourcePlayer player = `Player(0)`. is the target being changed.
---@param otherPlayer player = `Player(1)`. is the receiver of the effect (beneficiary).
---@param flag boolean = `false`. `true` to share, `false` to stop sharing.
function SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, flag)
    SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_ADVANCED_CONTROL, flag)
end

-- ===========================================================================

--- 'Set Alliance' - Make `Player` treat `Player` as an `Alliance Setting`.
---
--- Note that neutral player slots cannot share their vision.
---@param sourcePlayer player = `Player(0)`. Player.
---@param otherPlayer player = `Player(1)`. Player.
---@param allianceState allianceState = `bj_ALLIANCE_ALLIED_VISION`. Alliance Setting.
function SetPlayerAllianceStateBJ(sourcePlayer, otherPlayer, allianceState)
    --  Prevent players from attempting to ally with themselves.
    if (sourcePlayer == otherPlayer) then
        return
    end

    if allianceState == bj_ALLIANCE_UNALLIED then
        SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, false)
    elseif allianceState == bj_ALLIANCE_UNALLIED_VISION then
        SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, false)
    elseif allianceState == bj_ALLIANCE_ALLIED then
        SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, false)
    elseif allianceState == bj_ALLIANCE_ALLIED_VISION then
        SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, false)
    elseif allianceState == bj_ALLIANCE_ALLIED_UNITS then
        SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, false)
    elseif allianceState == bj_ALLIANCE_ALLIED_ADVUNITS then
        SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, true)
    elseif allianceState == bj_ALLIANCE_NEUTRAL then
        SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_PASSIVE, true)
    elseif allianceState == bj_ALLIANCE_NEUTRAL_VISION then
        SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, true)
        SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, false)
        SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_PASSIVE, true)
    else
        --  Unrecognized alliance state - ignore the request.
    end
end

-- ===========================================================================

--- 'Set Alliance' - Make `Player` treat `Player` as an `Alliance Setting`.
---
--- Note that neutral player slots cannot share their vision.
---
--- Set the alliance states for an entire force towards another force.
---
--- **Patch:** 1.07.
---@param sourceForce force = `GetPlayersAll()`. Player.
---@param targetForce force = `GetPlayersAll()`. Player.
---@param allianceState allianceState = `bj_ALLIANCE_ALLIED_VISION`. Alliance Setting.
function SetForceAllianceStateBJ(sourceForce, targetForce, allianceState)
    local sourceIndex
    local targetIndex

    sourceIndex = 0
    while true do

        if (sourceForce == bj_FORCE_ALL_PLAYERS or IsPlayerInForce(Player(sourceIndex), sourceForce)) then
            targetIndex = 0
            while true do
                if (targetForce == bj_FORCE_ALL_PLAYERS or IsPlayerInForce(Player(targetIndex), targetForce)) then
                    SetPlayerAllianceStateBJ(Player(sourceIndex), Player(targetIndex), allianceState)
                end

                targetIndex = targetIndex + 1
                if targetIndex == bj_MAX_PLAYER_SLOTS then break end
            end
        end

        sourceIndex = sourceIndex + 1
        if sourceIndex == bj_MAX_PLAYER_SLOTS then break end
    end
end

-- ===========================================================================

--- Test to see if two players are co-allied (allied with each other).
---
---@see GetPlayerAlliance
---@param playerA player = `GetTriggerPlayer()`. Player.
---@param playerB player = `Player(0)`. Player.
---@return boolean
function PlayersAreCoAllied(playerA, playerB)
    --  Players are considered to be allied with themselves.
    if (playerA == playerB) then
        return true
    end

    --  Co-allies are both allied with each other.
    if GetPlayerAlliance(playerA, playerB, ALLIANCE_PASSIVE) then
        if GetPlayerAlliance(playerB, playerA, ALLIANCE_PASSIVE) then
            return true
        end
    end
    return false
end

-- ===========================================================================

--- Force (whichPlayer) AI player to share vision and
--- advanced unit control with all AI players of its allies.
---@param whichPlayer player = `GetTriggerPlayer()`.
function ShareEverythingWithTeamAI(whichPlayer)
    local playerIndex
    local indexPlayer

    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)
        if (PlayersAreCoAllied(whichPlayer, indexPlayer) and whichPlayer ~= indexPlayer) then
            if (GetPlayerController(indexPlayer) == MAP_CONTROL_COMPUTER) then
                SetPlayerAlliance(whichPlayer, indexPlayer, ALLIANCE_SHARED_VISION, true)
                SetPlayerAlliance(whichPlayer, indexPlayer, ALLIANCE_SHARED_CONTROL, true)
                SetPlayerAlliance(whichPlayer, indexPlayer, ALLIANCE_SHARED_ADVANCED_CONTROL, true)
            end
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- 'Share Vision And Full Unit Control With Team' - Grant shared vision
--- and full shared unit control of `Player` units with his/her allies.
---
--- Two players are considered allies if they are both allied with each other.
---
--- Force (whichPlayer) to share vision and advanced unit control with all of his/her allies.
---@param whichPlayer player = `Player(0)`. Player.
function ShareEverythingWithTeam(whichPlayer)
    local playerIndex
    local indexPlayer

    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)
        if (PlayersAreCoAllied(whichPlayer, indexPlayer) and whichPlayer ~= indexPlayer) then
            SetPlayerAlliance(whichPlayer, indexPlayer, ALLIANCE_SHARED_VISION, true)
            SetPlayerAlliance(whichPlayer, indexPlayer, ALLIANCE_SHARED_CONTROL, true)
            SetPlayerAlliance(indexPlayer, whichPlayer, ALLIANCE_SHARED_CONTROL, true)
            SetPlayerAlliance(whichPlayer, indexPlayer, ALLIANCE_SHARED_ADVANCED_CONTROL, true)
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- Creates a 'Neutral Victim' player slot.  This slot is passive towards
--- all other players, but all other players are aggressive towards him/her.
function ConfigureNeutralVictim()
    local index
    local indexPlayer
    local neutralVictim = Player(bj_PLAYER_NEUTRAL_VICTIM)

    index = 0
    while true do
        indexPlayer = Player(index)

        SetPlayerAlliance(neutralVictim, indexPlayer, ALLIANCE_PASSIVE, true)
        SetPlayerAlliance(indexPlayer, neutralVictim, ALLIANCE_PASSIVE, false)

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end

    --  Neutral Victim and Neutral Aggressive should not fight each other.
    indexPlayer = Player(PLAYER_NEUTRAL_AGGRESSIVE)
    SetPlayerAlliance(neutralVictim, indexPlayer, ALLIANCE_PASSIVE, true)
    SetPlayerAlliance(indexPlayer, neutralVictim, ALLIANCE_PASSIVE, true)

    --  Neutral Victim does not give bounties.
    SetPlayerState(neutralVictim, PLAYER_STATE_GIVES_BOUNTY, 0)
end

-- ===========================================================================

--- **Note:** New color is only applied if the unit
--- really changed ownership from one player to another.
---
--- **Note:** Reforged: The HP bar will always have the
--- color of its owner player, regardless of `changeColor`.
---
---@see SetUnitOwner
function MakeUnitsPassiveForPlayerEnum()
    SetUnitOwner(GetEnumUnit(), Player(bj_PLAYER_NEUTRAL_VICTIM), false)
end

-- ===========================================================================

--- 'Give Units To Neutral Victim' - Give all `Player` units to the Neutral Victim player.
---
--- By default, the Neutral Victim player treats all other players
--- as allies, but is treated as an enemy by all other players.
---
--- Change ownership for every unit of (whichPlayer)'s team to neutral passive.
---@param whichPlayer player = `Player(0)`. Player.
function MakeUnitsPassiveForPlayer(whichPlayer)
    local playerUnits = CreateGroup()
    CachePlayerHeroData(whichPlayer)
    GroupEnumUnitsOfPlayer(playerUnits, whichPlayer, nil)
    ForGroup(playerUnits, MakeUnitsPassiveForPlayerEnum)
    DestroyGroup(playerUnits)
end

-- ===========================================================================

--- Change ownership for every unit of (whichPlayer)'s team to neutral passive.
---@param whichPlayer player = `GetTriggerPlayer()`.
function MakeUnitsPassiveForTeam(whichPlayer)
    local playerIndex
    local indexPlayer

    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)
        if PlayersAreCoAllied(whichPlayer, indexPlayer) then
            MakeUnitsPassiveForPlayer(indexPlayer)
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- Determine whether or not victory/defeat is disabled via cheat codes.
---@param gameResult playerGameResult = `PLAYER_GAME_RESULT_VICTORY`.
---@return boolean
function AllowVictoryDefeat(gameResult)
    if (gameResult == PLAYER_GAME_RESULT_VICTORY) then
        return not IsNoVictoryCheat()
    end
    if (gameResult == PLAYER_GAME_RESULT_DEFEAT) then
        return not IsNoDefeatCheat()
    end
    if (gameResult == PLAYER_GAME_RESULT_NEUTRAL) then
        return (not IsNoVictoryCheat()) and (not IsNoDefeatCheat())
    end
    return true
end

-- ===========================================================================

---@see EndGame
function EndGameBJ()
    EndGame(true)
end

-- ===========================================================================

---@param whichPlayer player = `Player(0)`.
---@param leftGame boolean = `false`.
function MeleeVictoryDialogBJ(whichPlayer, leftGame)
    local t = CreateTrigger()
    local d = DialogCreate()
    local formatString

    --  Display "player was victorious" or "player has left the game" message
    if (leftGame) then
        formatString = GetLocalizedString("PLAYER_LEFT_GAME")
    else
        formatString = GetLocalizedString("PLAYER_VICTORIOUS")
    end

    DisplayTimedTextFromPlayer(whichPlayer, 0, 0, 60, formatString)

    DialogSetMessage(d, GetLocalizedString("GAMEOVER_VICTORY_MSG"))
    DialogAddButton(d, GetLocalizedString("GAMEOVER_CONTINUE_GAME"), GetLocalizedHotkey("GAMEOVER_CONTINUE_GAME"))

    t = CreateTrigger()
    TriggerRegisterDialogButtonEvent(t,
        DialogAddQuitButton(d, true, GetLocalizedString("GAMEOVER_QUIT_GAME"),
            GetLocalizedHotkey("GAMEOVER_QUIT_GAME")))

    DialogDisplay(whichPlayer, d, true)
    StartSoundForPlayerBJ(whichPlayer, bj_victoryDialogSound)
end

-- ===========================================================================

---@param whichPlayer player = `Player(0)`.
---@param leftGame boolean = `false`.
function MeleeDefeatDialogBJ(whichPlayer, leftGame)
    local t = CreateTrigger()
    local d = DialogCreate()
    local formatString

    --  Display "player was defeated" or "player has left the game" message
    if (leftGame) then
        formatString = GetLocalizedString("PLAYER_LEFT_GAME")
    else
        formatString = GetLocalizedString("PLAYER_DEFEATED")
    end

    DisplayTimedTextFromPlayer(whichPlayer, 0, 0, 60, formatString)

    DialogSetMessage(d, GetLocalizedString("GAMEOVER_DEFEAT_MSG"))

    --  Only show the continue button if the game is not over and observers on death are allowed
    if (not bj_meleeGameOver and IsMapFlagSet(MAP_OBSERVERS_ON_DEATH)) then
        DialogAddButton(d, GetLocalizedString("GAMEOVER_CONTINUE_OBSERVING"),
            GetLocalizedHotkey("GAMEOVER_CONTINUE_OBSERVING"))
    end

    t = CreateTrigger()
    TriggerRegisterDialogButtonEvent(t,
        DialogAddQuitButton(d, true, GetLocalizedString("GAMEOVER_QUIT_GAME"),
            GetLocalizedHotkey("GAMEOVER_QUIT_GAME")))

    DialogDisplay(whichPlayer, d, true)
    StartSoundForPlayerBJ(whichPlayer, bj_defeatDialogSound)
end

-- ===========================================================================

---@param whichPlayer player = `Player(0)`.
---@param leftGame boolean = `true`.
function GameOverDialogBJ(whichPlayer, leftGame)
    local t = CreateTrigger()
    local d = DialogCreate()
    local s

    --  Display "player left the game" message
    DisplayTimedTextFromPlayer(whichPlayer, 0, 0, 60, GetLocalizedString("PLAYER_LEFT_GAME"))

    if (GetIntegerGameState(GAME_STATE_DISCONNECTED) ~= 0) then
        s = GetLocalizedString("GAMEOVER_DISCONNECTED")
    else
        s = GetLocalizedString("GAMEOVER_GAME_OVER")
    end

    DialogSetMessage(d, s)

    t = CreateTrigger()
    TriggerRegisterDialogButtonEvent(t,
        DialogAddQuitButton(d, true, GetLocalizedString("GAMEOVER_OK"), GetLocalizedHotkey("GAMEOVER_OK")))

    DialogDisplay(whichPlayer, d, true)
    StartSoundForPlayerBJ(whichPlayer, bj_defeatDialogSound)
end

-- ===========================================================================

---@see RemovePlayer
---@param whichPlayer player = `Player(0)`.
---@param gameResult playerGameResult = `PLAYER_GAME_RESULT_TIE`.
---@param leftGame boolean = `false`.
function RemovePlayerPreserveUnitsBJ(whichPlayer, gameResult, leftGame)
    if AllowVictoryDefeat(gameResult) then

        RemovePlayer(whichPlayer, gameResult)

        if (gameResult == PLAYER_GAME_RESULT_VICTORY) then
            MeleeVictoryDialogBJ(whichPlayer, leftGame)
            return
        elseif (gameResult == PLAYER_GAME_RESULT_DEFEAT) then
            MeleeDefeatDialogBJ(whichPlayer, leftGame)
        else
            GameOverDialogBJ(whichPlayer, leftGame)
        end

    end
end

-- ===========================================================================

function CustomVictoryOkBJ()
    if bj_isSinglePlayer then
        PauseGame(false)
        --  Bump the difficulty back up to the default.
        SetGameDifficulty(GetDefaultDifficulty())
    end

    if (bj_changeLevelMapName == nil) then
        EndGame(bj_changeLevelShowScores)
    else
        ChangeLevel(bj_changeLevelMapName, bj_changeLevelShowScores)
    end
end

-- ===========================================================================

function CustomVictoryQuitBJ()
    if bj_isSinglePlayer then
        PauseGame(false)
        --  Bump the difficulty back up to the default.
        SetGameDifficulty(GetDefaultDifficulty())
    end

    EndGame(bj_changeLevelShowScores)
end

-- ===========================================================================

---@param whichPlayer player = `Player(0)`. Player.
function CustomVictoryDialogBJ(whichPlayer)
    local t = CreateTrigger()
    local d = DialogCreate()

    DialogSetMessage(d, GetLocalizedString("GAMEOVER_VICTORY_MSG"))

    t = CreateTrigger()
    TriggerRegisterDialogButtonEvent(t,
        DialogAddButton(d, GetLocalizedString("GAMEOVER_CONTINUE"), GetLocalizedHotkey("GAMEOVER_CONTINUE")))
    TriggerAddAction(t, CustomVictoryOkBJ)

    t = CreateTrigger()
    TriggerRegisterDialogButtonEvent(t,
        DialogAddButton(d, GetLocalizedString("GAMEOVER_QUIT_MISSION"), GetLocalizedHotkey("GAMEOVER_QUIT_MISSION")))
    TriggerAddAction(t, CustomVictoryQuitBJ)

    if (GetLocalPlayer() == whichPlayer) then
        EnableUserControl(true)
        if bj_isSinglePlayer then
            PauseGame(true)
        end
        EnableUserUI(false)
    end

    DialogDisplay(whichPlayer, d, true)
    VolumeGroupSetVolumeForPlayerBJ(whichPlayer, SOUND_VOLUMEGROUP_UI, 1.0)
    StartSoundForPlayerBJ(whichPlayer, bj_victoryDialogSound)
end

-- ===========================================================================

---@param whichPlayer player = `Player(0)`. Player.
function CustomVictorySkipBJ(whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        if bj_isSinglePlayer then
            --  Bump the difficulty back up to the default.
            SetGameDifficulty(GetDefaultDifficulty())
        end

        if (bj_changeLevelMapName == nil) then
            EndGame(bj_changeLevelShowScores)
        else
            ChangeLevel(bj_changeLevelMapName, bj_changeLevelShowScores)
        end
    end
end

-- ===========================================================================

--- 'Victory' - Victory `Player` (`Show/Skip` dialogs, `Show/Skip` scores).
---@param whichPlayer player = `Player(0)`. Player.
---@param showDialog boolean = `true`. Show/Skip.
---@param showScores boolean = `true`. Show/Skip.
function CustomVictoryBJ(whichPlayer, showDialog, showScores)
    if AllowVictoryDefeat(PLAYER_GAME_RESULT_VICTORY) then
        RemovePlayer(whichPlayer, PLAYER_GAME_RESULT_VICTORY)

        if not bj_isSinglePlayer then
            DisplayTimedTextFromPlayer(whichPlayer, 0, 0, 60, GetLocalizedString("PLAYER_VICTORIOUS"))
        end

        --  UI only needs to be displayed to users.
        if (GetPlayerController(whichPlayer) == MAP_CONTROL_USER) then
            bj_changeLevelShowScores = showScores
            if showDialog then
                CustomVictoryDialogBJ(whichPlayer)
            else
                CustomVictorySkipBJ(whichPlayer)
            end
        end
    end
end

-- ===========================================================================

function CustomDefeatRestartBJ()
    PauseGame(false)
    RestartGame(true)
end

-- ===========================================================================

function CustomDefeatReduceDifficultyBJ()
    local diff = GetGameDifficulty()

    PauseGame(false)

    --  Knock the difficulty down, if possible.
    if (diff == MAP_DIFFICULTY_EASY) then
        --  Sorry, but it doesn't get any easier than this.
    elseif (diff == MAP_DIFFICULTY_NORMAL) then
        SetGameDifficulty(MAP_DIFFICULTY_EASY)
    elseif (diff == MAP_DIFFICULTY_HARD) then
        SetGameDifficulty(MAP_DIFFICULTY_NORMAL)
    else
        --  Unrecognized difficulty
    end

    RestartGame(true)
end

-- ===========================================================================

function CustomDefeatLoadBJ()
    PauseGame(false)
    DisplayLoadDialog()
end

-- ===========================================================================

function CustomDefeatQuitBJ()
    if bj_isSinglePlayer then
        PauseGame(false)
    end

    --  Bump the difficulty back up to the default.
    SetGameDifficulty(GetDefaultDifficulty())
    EndGame(true)
end

-- ===========================================================================

---@param whichPlayer player = `Player(0)`. Player.
---@param message string = `"Defeat!"`.
function CustomDefeatDialogBJ(whichPlayer, message)
    local t = CreateTrigger()
    local d = DialogCreate()

    DialogSetMessage(d, message)

    if bj_isSinglePlayer then
        t = CreateTrigger()
        TriggerRegisterDialogButtonEvent(t,
            DialogAddButton(d, GetLocalizedString("GAMEOVER_LOAD"), GetLocalizedHotkey("GAMEOVER_LOAD")))
        TriggerAddAction(t, CustomDefeatLoadBJ)

        t = CreateTrigger()
        TriggerRegisterDialogButtonEvent(t,
            DialogAddButton(d, GetLocalizedString("GAMEOVER_RESTART"), GetLocalizedHotkey("GAMEOVER_RESTART")))
        TriggerAddAction(t, CustomDefeatRestartBJ)

        if (GetGameDifficulty() ~= MAP_DIFFICULTY_EASY) then
            t = CreateTrigger()
            TriggerRegisterDialogButtonEvent(t,
                DialogAddButton(d, GetLocalizedString("GAMEOVER_REDUCE_DIFFICULTY"),
                    GetLocalizedHotkey("GAMEOVER_REDUCE_DIFFICULTY")))
            TriggerAddAction(t, CustomDefeatReduceDifficultyBJ)
        end
    end

    t = CreateTrigger()
    TriggerRegisterDialogButtonEvent(t,
        DialogAddButton(d, GetLocalizedString("GAMEOVER_QUIT_MISSION"), GetLocalizedHotkey("GAMEOVER_QUIT_MISSION")))
    TriggerAddAction(t, CustomDefeatQuitBJ)

    if (GetLocalPlayer() == whichPlayer) then
        EnableUserControl(true)
        if bj_isSinglePlayer then
            PauseGame(true)
        end
        EnableUserUI(false)
    end

    DialogDisplay(whichPlayer, d, true)
    VolumeGroupSetVolumeForPlayerBJ(whichPlayer, SOUND_VOLUMEGROUP_UI, 1.0)
    StartSoundForPlayerBJ(whichPlayer, bj_defeatDialogSound)
end

-- ===========================================================================

--- 'Defeat' - Defeat `Player` with the message: `Message`.
---@param whichPlayer player = `Player(0)`. Player.
---@param message string = `"Defeat!"`.
function CustomDefeatBJ(whichPlayer, message)
    if AllowVictoryDefeat(PLAYER_GAME_RESULT_DEFEAT) then
        RemovePlayer(whichPlayer, PLAYER_GAME_RESULT_DEFEAT)

        if not bj_isSinglePlayer then
            DisplayTimedTextFromPlayer(whichPlayer, 0, 0, 60, GetLocalizedString("PLAYER_DEFEATED"))
        end

        --  UI only needs to be displayed to users.
        if (GetPlayerController(whichPlayer) == MAP_CONTROL_USER) then
            CustomDefeatDialogBJ(whichPlayer, message)
        end
    end
end

-- ===========================================================================

--- 'Set Next Level' - Set the next level to `Level`.
---
--- This sets a level to be started after the current game ends.
---@param nextLevel string = `"Maps\\MapName.w3m"`. Level.
function SetNextLevelBJ(nextLevel)
    if (nextLevel == "") then
        bj_changeLevelMapName = nil
    else
        bj_changeLevelMapName = nextLevel
    end
end

-- ===========================================================================

--- 'Show/Hide In Score Screen' - `Show/Hide` `Player` in the post-game score screen.
---
---@see SetPlayerOnScoreScreen use native instead.
---@param flag boolean = `false`. Show/Hide.
---@param whichPlayer player = `Player(0)`. Player.
function SetPlayerOnScoreScreenBJ(flag, whichPlayer)
    SetPlayerOnScoreScreen(whichPlayer, flag)
end

-- ***************************************************************************
-- *
-- *  Quest Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Create Quest' - Create a `Quest Type` quest titled `Title` with
--- the description `Description`, using icon path `Icon Path`.
---
---@see CreateQuest
---@param questType questState = `bj_QUESTTYPE_REQ_DISCOVERED`. Quest Type.
---@param title string lim: `(,24]`.
---@param description string
---@param iconPath string = `"ReplaceableTextures\\CommandButtons\\BTNAmbush.blp"`. The path of the new icon.
---@return quest
function CreateQuestBJ(questType, title, description, iconPath)
    local required = (questType == bj_QUESTTYPE_REQ_DISCOVERED) or (questType == bj_QUESTTYPE_REQ_UNDISCOVERED)
    local discovered = (questType == bj_QUESTTYPE_REQ_DISCOVERED) or (questType == bj_QUESTTYPE_OPT_DISCOVERED)

    bj_lastCreatedQuest = CreateQuest()
    QuestSetTitle(bj_lastCreatedQuest, title)
    QuestSetDescription(bj_lastCreatedQuest, description)
    QuestSetIconPath(bj_lastCreatedQuest, iconPath)
    QuestSetRequired(bj_lastCreatedQuest, required)
    QuestSetDiscovered(bj_lastCreatedQuest, discovered)
    QuestSetCompleted(bj_lastCreatedQuest, false)
    return bj_lastCreatedQuest
end

-- ===========================================================================

--- 'Destroy Quest' - Destroy `Quest`.
---
--- Destroyed quests are removed from the quest log.
---
---@see DestroyQuest use native instead.
---@param whichQuest quest = `GetLastCreatedQuestBJ()`. Quest.
function DestroyQuestBJ(whichQuest)
    DestroyQuest(whichQuest)
end

-- ===========================================================================

--- 'Enable/Disable Quest' - `Enable/Disable` `Quest`.
---
--- Disabled quests are not displayed in the quest log.
---
---@see QuestSetEnabled use native instead.
---@param enabled boolean = `false`. Enable/Disable.
---@param whichQuest quest = `GetLastCreatedQuestBJ()`. Quest.
function QuestSetEnabledBJ(enabled, whichQuest)
    QuestSetEnabled(whichQuest, enabled)
end

-- ===========================================================================

--- 'Change Quest Title' - Change the title of `Quest` to `Title`.
---
---@see QuestSetTitle use native instead.
---@param whichQuest quest = `GetLastCreatedQuestBJ()`. Quest.
---@param title string lim: `(,24]`.
function QuestSetTitleBJ(whichQuest, title)
    QuestSetTitle(whichQuest, title)
end

-- ===========================================================================

--- 'Change Quest Description' - Change the description of `Quest` to `Description`.
---
---@see QuestSetDescription use native instead.
---@param whichQuest quest = `GetLastCreatedQuestBJ()`. Quest.
---@param description string
function QuestSetDescriptionBJ(whichQuest, description)
    QuestSetDescription(whichQuest, description)
end

-- ===========================================================================

--- 'Mark Quest As Completed' - Mark `Quest` as `Completed/Incomplete`.
---
---@see QuestSetCompleted use native instead.
---@param whichQuest quest = `GetLastCreatedQuestBJ()`. Quest.
---@param completed boolean = `true`. Completed/Incomplete.
function QuestSetCompletedBJ(whichQuest, completed)
    QuestSetCompleted(whichQuest, completed)
end

-- ===========================================================================

--- 'Mark Quest As Failed' - Mark `Quest` as `Failed/Not Failed`.
---
---@see QuestSetFailed use native instead.
---@param whichQuest quest = `GetLastCreatedQuestBJ()`. Quest.
---@param failed boolean = `true`. Failed/Not Failed.
function QuestSetFailedBJ(whichQuest, failed)
    QuestSetFailed(whichQuest, failed)
end

-- ===========================================================================

--- 'Mark Quest As Discovered' - Mark `Quest` as `Discovered/Undiscovered`.
---
---@see QuestSetDiscovered use native instead.
---@param whichQuest quest = `GetLastCreatedQuestBJ()`. Quest.
---@param discovered boolean = `true`. Discovered/Undiscovered.
function QuestSetDiscoveredBJ(whichQuest, discovered)
    QuestSetDiscovered(whichQuest, discovered)
end

-- ===========================================================================

--- 'Last Created Quest' - Last created quest.
---
--- This is the last quest created via a 'Quest - Create Quest' trigger action.
---@return quest
function GetLastCreatedQuestBJ()
    return bj_lastCreatedQuest
end

-- ===========================================================================

--- 'Create Quest Requirement' - Create a quest requirement
--- for `Quest` with the description `Description`.
---
---@see QuestCreateItem
---@param whichQuest quest = `GetLastCreatedQuestBJ()`. The quest to add the requirement to.
---@param description string
---@return questitem
function CreateQuestItemBJ(whichQuest, description)
    bj_lastCreatedQuestItem = QuestCreateItem(whichQuest)
    QuestItemSetDescription(bj_lastCreatedQuestItem, description)
    QuestItemSetCompleted(bj_lastCreatedQuestItem, false)
    return bj_lastCreatedQuestItem
end

-- ===========================================================================

--- 'Change Quest Requirement Description' - Change the
--- description of `Quest Requirement` to `Description`.
---
---@see QuestItemSetDescription use native instead.
---@param whichQuestItem questitem = `GetLastCreatedQuestItemBJ()`. Quest Requirement.
---@param description string
function QuestItemSetDescriptionBJ(whichQuestItem, description)
    QuestItemSetDescription(whichQuestItem, description)
end

-- ===========================================================================

--- 'Mark Quest Requirement As Completed' - Mark `Quest Requirement` as `Completed/Incomplete`.
---
---@see QuestItemSetCompleted use native instead.
---@param whichQuestItem questitem = `GetLastCreatedQuestItemBJ()`. Quest Requirement.
---@param completed boolean = `true`. Completed/Incomplete.
function QuestItemSetCompletedBJ(whichQuestItem, completed)
    QuestItemSetCompleted(whichQuestItem, completed)
end

-- ===========================================================================

--- 'Last Created Quest Requirement' - Last created quest requirement.
---
--- This is the last quest requirement created via a
--- 'Quest - Create Quest Requirement' trigger action.
---@return questitem
function GetLastCreatedQuestItemBJ()
    return bj_lastCreatedQuestItem
end

-- ===========================================================================

--- 'Create Defeat Condition' - Create a defeat condition with the description `Description`.
---
--- Defeat conditions are displayed for every quest.
---
---@see CreateDefeatCondition
---@param description string
---@return defeatcondition
function CreateDefeatConditionBJ(description)
    bj_lastCreatedDefeatCondition = CreateDefeatCondition()
    DefeatConditionSetDescription(bj_lastCreatedDefeatCondition, description)
    return bj_lastCreatedDefeatCondition
end

-- ===========================================================================

--- 'Destroy Defeat Condition' - Destroy `Defeat Condition`.
---
--- Destroyed defeat conditions are removed from the quest log.
---
---@see DestroyDefeatCondition use native instead.
---@param whichCondition defeatcondition = `GetLastCreatedDefeatConditionBJ()`. Defeat Condition.
function DestroyDefeatConditionBJ(whichCondition)
    DestroyDefeatCondition(whichCondition)
end

-- ===========================================================================

--- 'Change Defeat Condition Description' - Change the
--- description of `Defeat Condition` to `Description`.
---
---@see DefeatConditionSetDescription use native instead.
---@param whichCondition defeatcondition = `GetLastCreatedDefeatConditionBJ()`. Defeat Condition.
---@param description string
function DefeatConditionSetDescriptionBJ(whichCondition, description)
    DefeatConditionSetDescription(whichCondition, description)
end

-- ===========================================================================

--- 'Last Created Defeat Condition' - Last created defeat condition.
---
--- This is the last defeat condition created via a
--- 'Quest - Create Defeat Condition' trigger action.
---@return defeatcondition
function GetLastCreatedDefeatConditionBJ()
    return bj_lastCreatedDefeatCondition
end

-- ===========================================================================

--- 'Flash Quest Dialog Button' - Flash the quest dialog button.
---
---@see FlashQuestDialogButton use native instead.
function FlashQuestDialogButtonBJ()
    FlashQuestDialogButton()
end

-- ===========================================================================

--- 'Quest Message' - Display to `Player Group` the `Quest Message Type` message: `Message`.
---@param f force = `GetPlayersAll()`. Player Group.
---@param messageType questMsgType = `bj_QUESTMESSAGE_UPDATED`. Quest Message Type.
---@param message string text (supports color codes).
function QuestMessageBJ(f, messageType, message)
    if (IsPlayerInForce(GetLocalPlayer(), f)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.

        if (messageType == bj_QUESTMESSAGE_DISCOVERED) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_QUEST, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_QUEST, message)
            StartSound(bj_questDiscoveredSound)
            FlashQuestDialogButton()

        elseif (messageType == bj_QUESTMESSAGE_UPDATED) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_QUESTUPDATE, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_QUESTUPDATE, message)
            StartSound(bj_questUpdatedSound)
            FlashQuestDialogButton()

        elseif (messageType == bj_QUESTMESSAGE_COMPLETED) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_QUESTDONE, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_QUESTDONE, message)
            StartSound(bj_questCompletedSound)
            FlashQuestDialogButton()

        elseif (messageType == bj_QUESTMESSAGE_FAILED) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_QUESTFAILED, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_QUESTFAILED, message)
            StartSound(bj_questFailedSound)
            FlashQuestDialogButton()

        elseif (messageType == bj_QUESTMESSAGE_REQUIREMENT) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_QUESTREQUIREMENT, message)

        elseif (messageType == bj_QUESTMESSAGE_MISSIONFAILED) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_MISSIONFAILED, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_MISSIONFAILED, message)
            StartSound(bj_questFailedSound)

        elseif (messageType == bj_QUESTMESSAGE_HINT) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_HINT, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_HINT, message)
            StartSound(bj_questHintSound)

        elseif (messageType == bj_QUESTMESSAGE_ALWAYSHINT) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_ALWAYSHINT, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_ALWAYSHINT, message)
            StartSound(bj_questHintSound)

        elseif (messageType == bj_QUESTMESSAGE_SECRET) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_SECRET, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_SECRET, message)
            StartSound(bj_questSecretSound)

        elseif (messageType == bj_QUESTMESSAGE_UNITACQUIRED) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_UNITACQUIRED, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_UNITACQUIRED, message)
            StartSound(bj_questHintSound)

        elseif (messageType == bj_QUESTMESSAGE_UNITAVAILABLE) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_UNITAVAILABLE, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_UNITAVAILABLE, message)
            StartSound(bj_questHintSound)

        elseif (messageType == bj_QUESTMESSAGE_ITEMACQUIRED) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_ITEMACQUIRED, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_ITEMACQUIRED, message)
            StartSound(bj_questItemAcquiredSound)

        elseif (messageType == bj_QUESTMESSAGE_WARNING) then
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_WARNING, " ")
            DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_TEXT_DELAY_WARNING, message)
            StartSound(bj_questWarningSound)

        else
            --  Unrecognized message type - ignore the request.
        end
    end
end

-- ***************************************************************************
-- *
-- *  Timer Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Start Timer' - Start `Timer` as a `One-Shot/Repeating`
--- timer that will expire in `Time` seconds.
---
---@see TimerStart
---@param t timer Handle to timer.
---@param periodic boolean = `false`. True: repeat timer after expiration (loop). False: timer only runs once.
---@param timeout number = `30`, lim: `[0,)`. Delay in seconds.
---@return timer
function StartTimerBJ(t, periodic, timeout)
    bj_lastStartedTimer = t
    TimerStart(t, timeout, periodic, nil)
    return bj_lastStartedTimer
end

-- ===========================================================================

---@see CreateTimer
---@param periodic boolean = `false`. True: repeat timer after expiration (loop). False: timer only runs once.
---@param timeout number = `2`, lim: `[0,)`. Delay in seconds.
---@return timer
function CreateTimerBJ(periodic, timeout)
    bj_lastStartedTimer = CreateTimer()
    TimerStart(bj_lastStartedTimer, timeout, periodic, nil)
    return bj_lastStartedTimer
end

-- ===========================================================================

---@see DestroyTimer use native instead.
---@param whichTimer timer
function DestroyTimerBJ(whichTimer)
    DestroyTimer(whichTimer)
end

-- ===========================================================================

--- 'Pause Timer' - `Pause/Resume` `Timer`.
---
---@see PauseTimer
---@see ResumeTimer
---@param pause boolean = `true`. Pause/Resume.
---@param whichTimer timer = `GetLastCreatedTimerBJ()`. Timer.
function PauseTimerBJ(pause, whichTimer)
    if pause then
        PauseTimer(whichTimer)
    else
        ResumeTimer(whichTimer)
    end
end

-- ===========================================================================

--- 'Last Started Timer' - Last started timer.
---
--- This is the last timer started via a 'Countdown Timer - Start Timer' trigger action.
---@return timer
function GetLastCreatedTimerBJ()
    return bj_lastStartedTimer
end

-- ===========================================================================

--- 'Create Timer Window' - Create a timer window for `Timer` with title `Title`.
---
--- Timer Windows cannot be displayed at map initialization.
---
---@see CreateTimerDialog
---@param t timer? = `GetLastCreatedTimerBJ()`. connect the timer dialog to this timer, it'll always follow its "time remaining".
---@param title string
---@return timerdialog
function CreateTimerDialogBJ(t, title)
    bj_lastCreatedTimerDialog = CreateTimerDialog(t)
    TimerDialogSetTitle(bj_lastCreatedTimerDialog, title)
    TimerDialogDisplay(bj_lastCreatedTimerDialog, true)
    return bj_lastCreatedTimerDialog
end

-- ===========================================================================

--- 'Destroy Timer Window' - Destroy `Timer Window`.
---
---@see DestroyTimerDialog use native instead.
---@param td timerdialog = `GetLastCreatedTimerDialogBJ()`. Timer Window.
function DestroyTimerDialogBJ(td)
    DestroyTimerDialog(td)
end

-- ===========================================================================

--- 'Change Timer Window Title' - Change the title of `Timer Window` to `Title`.
---
---@see TimerDialogSetTitle use native instead.
---@param td timerdialog = `GetLastCreatedTimerDialogBJ()`. Timer Window.
---@param title string
function TimerDialogSetTitleBJ(td, title)
    TimerDialogSetTitle(td, title)
end

-- ===========================================================================

--- 'Change Timer Window Title Color' - Change the color of the title for `Timer Window` to (`Red`%,
--- `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
---@see TimerDialogSetTitleColor
---@param td timerdialog = `GetLastCreatedTimerDialogBJ()`. The timerdialog.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `80`, lim: `[0,100]`.
---@param blue number = `20`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function TimerDialogSetTitleColorBJ(td, red, green, blue, transparency)
    TimerDialogSetTitleColor(td, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Change Timer Window Time Color' - Change the color of the time for `Timer Window` to (`Red`%,
--- `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
---@see TimerDialogSetTimeColor
---@param td timerdialog = `GetLastCreatedTimerDialogBJ()`. The timerdialog.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `80`, lim: `[0,100]`.
---@param blue number = `20`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function TimerDialogSetTimeColorBJ(td, red, green, blue, transparency)
    TimerDialogSetTimeColor(td, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

---@see TimerDialogSetSpeed use native instead.
---@param td timerdialog
---@param speedMultFactor number
function TimerDialogSetSpeedBJ(td, speedMultFactor)
    TimerDialogSetSpeed(td, speedMultFactor)
end

-- ===========================================================================

--- 'Show/Hide Timer Window For Player' - `Show/Hide` `Timer Window` for `Player`.
---
--- Timer Windows cannot be displayed at map initialization.
---
--- **Patch:** 1.07.
---
---@see TimerDialogDisplay
---@param show boolean = `false`. `true` to show, `false` to hide.
---@param td timerdialog = `GetLastCreatedTimerDialogBJ()`. Timer Window.
---@param whichPlayer player = `Player(0)`. Player.
function TimerDialogDisplayForPlayerBJ(show, td, whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        TimerDialogDisplay(td, show)
    end
end

-- ===========================================================================

--- 'Show/Hide Timer Window' - `Show/Hide` `Timer Window`.
---
--- Timer Windows cannot be displayed at map initialization.
---
---@see TimerDialogDisplay use native instead.
---@param show boolean = `false`. Show/Hide.
---@param td timerdialog = `GetLastCreatedTimerDialogBJ()`. Timer Window.
function TimerDialogDisplayBJ(show, td)
    TimerDialogDisplay(td, show)
end

-- ===========================================================================

--- 'Last Created Timer Window' - Last created timer window.
---
--- This is the last timer window created via a 'Countdown
--- Timer - Create Timer Window' trigger action.
---@return timerdialog
function GetLastCreatedTimerDialogBJ()
    return bj_lastCreatedTimerDialog
end

-- ***************************************************************************
-- *
-- *  Leaderboard Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

---@see LeaderboardSetSizeByItemCount
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
function LeaderboardResizeBJ(lb)
    local size = LeaderboardGetItemCount(lb)

    if (LeaderboardGetLabelText(lb) == "") then
        size = size - 1
    end
    LeaderboardSetSizeByItemCount(lb, size)
end

-- ===========================================================================

--- 'Change Player Value' - Change the value for `Player` in `Leaderboard` to `Value`.
---
---@see LeaderboardSetItemValue
---@param whichPlayer player = `Player(0)`. Player.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param val integer = `0`. Value.
function LeaderboardSetPlayerItemValueBJ(whichPlayer, lb, val)
    LeaderboardSetItemValue(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), val)
end

-- ===========================================================================

--- 'Change Player Label' - Change the label for `Player` in `Leaderboard` to `Label`.
---
---@see LeaderboardSetItemLabel
---@param whichPlayer player = `Player(0)`. Player.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param val string Label.
function LeaderboardSetPlayerItemLabelBJ(whichPlayer, lb, val)
    LeaderboardSetItemLabel(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), val)
end

-- ===========================================================================

--- 'Change Player Style' - Change the display style for `Player` in `Leaderboard` to `Show/Hide`
--- the label, `Show/Hide` the value, and `Show/Hide` the icon.
---
---@see LeaderboardSetItemStyle
---@param whichPlayer player = `Player(0)`. Player.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param showLabel boolean = `true`. Show/Hide.
---@param showValue boolean = `true`. Show/Hide.
---@param showIcon boolean = `true`. Show/Hide.
function LeaderboardSetPlayerItemStyleBJ(whichPlayer, lb, showLabel, showValue, showIcon)
    LeaderboardSetItemStyle(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), showLabel, showValue, showIcon)
end

-- ===========================================================================

--- 'Change Player Label Color' - Change the color of the label for `Player` in `Leaderboard` to
--- (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
---@see LeaderboardSetItemLabelColor
---@param whichPlayer player = `Player(0)`. Player.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `80`, lim: `[0,100]`.
---@param blue number = `20`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function LeaderboardSetPlayerItemLabelColorBJ(whichPlayer, lb, red, green, blue, transparency)
    LeaderboardSetItemLabelColor(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), PercentTo255(red), PercentTo255(green),
        PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Change Player Value Color' - Change the color of the value for `Player` in `Leaderboard` to
--- (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
---@see LeaderboardSetItemValueColor
---@param whichPlayer player = `Player(0)`. Player.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `80`, lim: `[0,100]`.
---@param blue number = `20`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function LeaderboardSetPlayerItemValueColorBJ(whichPlayer, lb, red, green, blue, transparency)
    LeaderboardSetItemValueColor(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), PercentTo255(red), PercentTo255(green),
        PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Change Label Colors' - Change the color of all labels for `Leaderboard`
--- to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
---@see LeaderboardSetLabelColor
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `80`, lim: `[0,100]`.
---@param blue number = `20`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function LeaderboardSetLabelColorBJ(lb, red, green, blue, transparency)
    LeaderboardSetLabelColor(lb, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Change Value Colors' - Change the color of all values for `Leaderboard`
--- to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
---@see LeaderboardSetValueColor
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `80`, lim: `[0,100]`.
---@param blue number = `20`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function LeaderboardSetValueColorBJ(lb, red, green, blue, transparency)
    LeaderboardSetValueColor(lb, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Change Title' - Change the title of `Leaderboard` to `Title`.
---
---@see LeaderboardSetLabel
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param label string Title.
function LeaderboardSetLabelBJ(lb, label)
    LeaderboardSetLabel(lb, label)
    LeaderboardResizeBJ(lb)
end

-- ===========================================================================

--- 'Change Style' - Change the display style for `Leaderboard` to `Show/Hide` the title,
--- `Show/Hide` labels, `Show/Hide` values, and `Show/Hide` icons.
---
---@see LeaderboardSetStyle use native instead.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param showLabel boolean = `true`. Show/Hide.
---@param showNames boolean = `true`. Show/Hide.
---@param showValues boolean = `true`. Show/Hide.
---@param showIcons boolean = `true`. Show/Hide.
function LeaderboardSetStyleBJ(lb, showLabel, showNames, showValues, showIcons)
    LeaderboardSetStyle(lb, showLabel, showNames, showValues, showIcons)
end

-- ===========================================================================

---@see LeaderboardGetItemCount use native instead.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`.
---@return integer
function LeaderboardGetItemCountBJ(lb)
    return LeaderboardGetItemCount(lb)
end

-- ===========================================================================

--- 'Leaderboard Contains Player' - `Leaderboard` contains `Player`.
---
---@see LeaderboardHasPlayerItem use native instead.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param whichPlayer player = `Player(0)`. Player.
---@return boolean
function LeaderboardHasPlayerItemBJ(lb, whichPlayer)
    return LeaderboardHasPlayerItem(lb, whichPlayer)
end

-- ===========================================================================

---@see PlayerSetLeaderboard
---@param lb leaderboard
---@param toForce force = `GetPlayersAll()`. Player Group.
function ForceSetLeaderboardBJ(lb, toForce)
    local index
    local indexPlayer

    index = 0
    while true do
        indexPlayer = Player(index)
        if IsPlayerInForce(indexPlayer, toForce) then
            PlayerSetLeaderboard(indexPlayer, lb)
        end
        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- 'Create' - Create a leaderboard for `Player Group` titled `Title`.
---
--- Leaderboards cannot be displayed at map initialization. If
--- no title is specified, the title line will not be displayed.
---
---@see CreateLeaderboard
---@param toForce force = `GetPlayersAll()`. Player Group.
---@param label string Title.
---@return leaderboard
function CreateLeaderboardBJ(toForce, label)
    bj_lastCreatedLeaderboard = CreateLeaderboard()
    LeaderboardSetLabel(bj_lastCreatedLeaderboard, label)
    ForceSetLeaderboardBJ(bj_lastCreatedLeaderboard, toForce)
    LeaderboardDisplay(bj_lastCreatedLeaderboard, true)
    return bj_lastCreatedLeaderboard
end

-- ===========================================================================

--- 'Destroy' - Destroy `Leaderboard`.
---
---@see DestroyLeaderboard use native instead.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
function DestroyLeaderboardBJ(lb)
    DestroyLeaderboard(lb)
end

-- ===========================================================================

--- 'Show/Hide' - `Show/Hide` `Leaderboard`.
---
--- Leaderboards cannot be displayed at map initialization.
---
---@see LeaderboardDisplay use native instead.
---@param show boolean = `false`. Show/Hide.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
function LeaderboardDisplayBJ(show, lb)
    LeaderboardDisplay(lb, show)
end

-- ===========================================================================

--- 'Add Player' - Add `Player` to `Leaderboard` with label `Label` and value `Value`.
---
---@see LeaderboardAddItem
---@param whichPlayer player = `Player(0)`. Player.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param label string
---@param value integer = `0`.
function LeaderboardAddItemBJ(whichPlayer, lb, label, value)
    if (LeaderboardHasPlayerItem(lb, whichPlayer)) then
        LeaderboardRemovePlayerItem(lb, whichPlayer)
    end
    LeaderboardAddItem(lb, label, value, whichPlayer)
    LeaderboardResizeBJ(lb)
    -- call LeaderboardSetSizeByItemCount(lb, LeaderboardGetItemCount(lb))
end

-- ===========================================================================

--- 'Remove Player' - Remove `Player` from `Leaderboard`.
---
---@see LeaderboardRemovePlayerItem
---@param whichPlayer player = `Player(0)`. Player.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
function LeaderboardRemovePlayerItemBJ(whichPlayer, lb)
    LeaderboardRemovePlayerItem(lb, whichPlayer)
    LeaderboardResizeBJ(lb)
end

-- ===========================================================================

--- 'Sort' - Sort `Leaderboard` by `Field` in `Ascending/Descending` order.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@param sortType sortType = `bj_SORTTYPE_SORTBYVALUE`. Field.
---@param ascending boolean = `false`. Ascending/Descending.
function LeaderboardSortItemsBJ(lb, sortType, ascending)
    if (sortType == bj_SORTTYPE_SORTBYVALUE) then
        LeaderboardSortItemsByValue(lb, ascending)
    elseif (sortType == bj_SORTTYPE_SORTBYPLAYER) then
        LeaderboardSortItemsByPlayer(lb, ascending)
    elseif (sortType == bj_SORTTYPE_SORTBYLABEL) then
        LeaderboardSortItemsByLabel(lb, ascending)
    else
        --  Unrecognized sort type - ignore the request.
    end
end

-- ===========================================================================

---@see LeaderboardSortItemsByPlayer use native instead.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`.
---@param ascending boolean = `false`.
function LeaderboardSortItemsByPlayerBJ(lb, ascending)
    LeaderboardSortItemsByPlayer(lb, ascending)
end

-- ===========================================================================

---@see LeaderboardSortItemsByLabel use native instead.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`.
---@param ascending boolean = `false`.
function LeaderboardSortItemsByLabelBJ(lb, ascending)
    LeaderboardSortItemsByLabel(lb, ascending)
end

-- ===========================================================================

--- 'Leaderboard Position' - Position of `Player` in `Leaderboard`.
---
---@see LeaderboardGetPlayerIndex
---@param whichPlayer player = `Player(0)`. Player.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@return integer
function LeaderboardGetPlayerIndexBJ(whichPlayer, lb)
    return LeaderboardGetPlayerIndex(lb, whichPlayer) + 1
end

-- ===========================================================================

--- 'Player In Position' - Player in position `Position` of `Leaderboard`.
---
--- Returns the player who is occupying a specified position in a
--- leaderboard. The position parameter is expected in the range of 1..16.
---
--- **Patch:** 1.07.
---@param position integer = `1`, lim: `[1,28]`.
---@param lb leaderboard = `GetLastCreatedLeaderboard()`. Leaderboard.
---@return player
function LeaderboardGetIndexedPlayerBJ(position, lb)
    local index
    local indexPlayer

    index = 0
    while true do
        indexPlayer = Player(index)
        if (LeaderboardGetPlayerIndex(lb, indexPlayer) == position - 1) then
            return indexPlayer
        end

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end

    return Player(PLAYER_NEUTRAL_PASSIVE)
end

-- ===========================================================================

--- 'Leaderboard Of Player' - Leaderboard of `Player`.
---
--- Each player can have at most one leaderboard.
---
---@see PlayerGetLeaderboard use native instead.
---@param whichPlayer player = `Player(0)`. Player.
---@return leaderboard
function PlayerGetLeaderboardBJ(whichPlayer)
    return PlayerGetLeaderboard(whichPlayer)
end

-- ===========================================================================

--- 'Last Created Leaderboard' - Last created leaderboard.
---
--- This is the last leaderboard created via a 'Leaderboard - Create Leaderboard' trigger action.
---@return leaderboard
function GetLastCreatedLeaderboard()
    return bj_lastCreatedLeaderboard
end

-- ***************************************************************************
-- *
-- *  Multiboard Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Create' - Create a multiboard with `Columns` columns and `Rows` rows, titled `Title`.
---
--- Multiboards cannot be displayed at map initialization.
---
--- **Patch:** 1.13.
---
---@see CreateMultiboard
---@param cols integer = `1`, lim: `[1,28]`. Columns.
---@param rows integer = `1`, lim: `[1,32]`.
---@param title string lim: `(,512]`.
---@return multiboard
function CreateMultiboardBJ(cols, rows, title)
    bj_lastCreatedMultiboard = CreateMultiboard()
    MultiboardSetRowCount(bj_lastCreatedMultiboard, rows)
    MultiboardSetColumnCount(bj_lastCreatedMultiboard, cols)
    MultiboardSetTitleText(bj_lastCreatedMultiboard, title)
    MultiboardDisplay(bj_lastCreatedMultiboard, true)
    return bj_lastCreatedMultiboard
end

-- ===========================================================================

--- 'Destroy' - Destroy `Multiboard`.
---
--- **Patch:** 1.13.
---
---@see DestroyMultiboard use native instead.
---@param mb multiboard = `GetLastCreatedMultiboard()`. Multiboard.
function DestroyMultiboardBJ(mb)
    DestroyMultiboard(mb)
end

-- ===========================================================================

--- 'Last Created Multiboard' - Last created multiboard.
---
--- This is the last multiboard created via a 'Multiboard - Create Multiboard' trigger action.
---
--- **Patch:** 1.13.
---@return multiboard
function GetLastCreatedMultiboard()
    return bj_lastCreatedMultiboard
end

-- ===========================================================================

--- 'Show/Hide' - `Show/Hide` `Multiboard`.
---
--- Multiboards cannot be displayed at map initialization.
---
--- **Patch:** 1.13.
---
---@see MultiboardDisplay use native instead.
---@param show boolean = `false`. Show/Hide.
---@param mb multiboard = `GetLastCreatedMultiboard()`. Multiboard.
function MultiboardDisplayBJ(show, mb)
    MultiboardDisplay(mb, show)
end

-- ===========================================================================

--- 'Minimize/Maximize' - `Minimize/Maximize` `Multiboard`.
---
--- A minimized multiboard will only display the title.
---
--- **Patch:** 1.13.
---
---@see MultiboardMinimize use native instead.
---@param minimize boolean = `true`. Minimize/Maximize.
---@param mb multiboard = `GetLastCreatedMultiboard()`. Multiboard.
function MultiboardMinimizeBJ(minimize, mb)
    MultiboardMinimize(mb, minimize)
end

-- ===========================================================================

--- 'Change Title Color' - Change the color of the title for `Multiboard`
--- to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
--- **Note:** You can use this to avoid using color tags and text manipulation in code.
---
--- **Patch:** 1.13.
---
---@see MultiboardSetTitleTextColor
---@param mb multiboard = `GetLastCreatedMultiboard()`. Target multiboard.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `80`, lim: `[0,100]`.
---@param blue number = `20`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function MultiboardSetTitleTextColorBJ(mb, red, green, blue, transparency)
    MultiboardSetTitleTextColor(mb, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Show/Hide All Multiboards' - `Show/Hide` all multiboards.
---
--- **Patch:** 1.07.
---
---@see MultiboardSuppressDisplay
---@param flag boolean = `false`. Show/Hide.
function MultiboardAllowDisplayBJ(flag)
    MultiboardSuppressDisplay(not flag)
end

-- ===========================================================================

--- 'Set Item Display Style' - Set the display style for `Multiboard` item in column `Column`, row
--- `Row` to `Show/Hide` text and `Show/Hide` icons.
---
--- Use a column value of zero to affect all columns. Use a row value of zero to affect all rows.
---
--- **Patch:** 1.13.
---
---@see MultiboardSetItemStyle
---@param mb multiboard = `GetLastCreatedMultiboard()`. Multiboard.
---@param col integer = `1`, lim: `[0,)`. Column.
---@param row integer = `1`, lim: `[0,)`.
---@param showValue boolean = `true`. `true` to render text, `false` to hide text.
---@param showIcon boolean = `true`. `true` to render icon, `false` to hide icon.
function MultiboardSetItemStyleBJ(mb, col, row, showValue, showIcon)
    local curRow = 0
    local curCol = 0
    local numRows = MultiboardGetRowCount(mb)
    local numCols = MultiboardGetColumnCount(mb)
    local mbitem = nil

    --  Loop over rows, using 1-based index
    while true do
        curRow = curRow + 1
        if curRow > numRows then break end

        --  Apply setting to the requested row, or all rows (if row is 0)
        if (row == 0 or row == curRow) then
            --  Loop over columns, using 1-based index
            curCol = 0
            while true do
                curCol = curCol + 1
                if curCol > numCols then break end

                --  Apply setting to the requested column, or all columns (if col is 0)
                if (col == 0 or col == curCol) then
                    mbitem = MultiboardGetItem(mb, curRow - 1, curCol - 1)
                    MultiboardSetItemStyle(mbitem, showValue, showIcon)
                    MultiboardReleaseItem(mbitem)
                end
            end
        end
    end
end

-- ===========================================================================

--- 'Set Item Text' - Set the text for `Multiboard` item in column `Column`, row `Row` to `Text`.
---
--- Use a column value of zero to affect all columns. Use a row value of zero to affect all rows.
---
--- **Patch:** 1.13.
---
---@see MultiboardSetItemValue
---@param mb multiboard = `GetLastCreatedMultiboard()`. Multiboard.
---@param col integer = `1`, lim: `[0,)`. Column.
---@param row integer = `1`, lim: `[0,)`.
---@param val string lim: `(,128]`. New text.
function MultiboardSetItemValueBJ(mb, col, row, val)
    local curRow = 0
    local curCol = 0
    local numRows = MultiboardGetRowCount(mb)
    local numCols = MultiboardGetColumnCount(mb)
    local mbitem = nil

    --  Loop over rows, using 1-based index
    while true do
        curRow = curRow + 1
        if curRow > numRows then break end

        --  Apply setting to the requested row, or all rows (if row is 0)
        if (row == 0 or row == curRow) then
            --  Loop over columns, using 1-based index
            curCol = 0
            while true do
                curCol = curCol + 1
                if curCol > numCols then break end

                --  Apply setting to the requested column, or all columns (if col is 0)
                if (col == 0 or col == curCol) then
                    mbitem = MultiboardGetItem(mb, curRow - 1, curCol - 1)
                    MultiboardSetItemValue(mbitem, val)
                    MultiboardReleaseItem(mbitem)
                end
            end
        end
    end
end

-- ===========================================================================

--- 'Set Item Color' - Set the color for `Multiboard` item in column `Column`, row `Row` to (`Red`%,
--- `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- Use a column value of zero to affect all columns. Use a row value of zero to affect all rows.
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
--- **Patch:** 1.13.
---
---@see MultiboardSetItemValueColor
---@param mb multiboard = `GetLastCreatedMultiboard()`. Multiboard.
---@param col integer = `1`, lim: `[0,)`. Column.
---@param row integer = `1`, lim: `[0,)`.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `80`, lim: `[0,100]`.
---@param blue number = `20`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function MultiboardSetItemColorBJ(mb, col, row, red, green, blue, transparency)
    local curRow = 0
    local curCol = 0
    local numRows = MultiboardGetRowCount(mb)
    local numCols = MultiboardGetColumnCount(mb)
    local mbitem = nil

    --  Loop over rows, using 1-based index
    while true do
        curRow = curRow + 1
        if curRow > numRows then break end

        --  Apply setting to the requested row, or all rows (if row is 0)
        if (row == 0 or row == curRow) then
            --  Loop over columns, using 1-based index
            curCol = 0
            while true do
                curCol = curCol + 1
                if curCol > numCols then break end

                --  Apply setting to the requested column, or all columns (if col is 0)
                if (col == 0 or col == curCol) then
                    mbitem = MultiboardGetItem(mb, curRow - 1, curCol - 1)
                    MultiboardSetItemValueColor(mbitem, PercentTo255(red), PercentTo255(green), PercentTo255(blue),
                        PercentTo255(100.0 - transparency))
                    MultiboardReleaseItem(mbitem)
                end
            end
        end
    end
end

-- ===========================================================================

--- 'Set Item Width' - Set the width for `Multiboard` item in column
--- `Column`, row `Row` to `Width`% of the total screen width.
---
--- **Patch:** 1.13.
---
---@see MultiboardSetItemWidth
---@param mb multiboard = `GetLastCreatedMultiboard()`. Multiboard.
---@param col integer = `1`, lim: `[0,)`. Column.
---@param row integer = `1`, lim: `[0,)`.
---@param width number = `3`, lim: `[0,100]`.
function MultiboardSetItemWidthBJ(mb, col, row, width)
    local curRow = 0
    local curCol = 0
    local numRows = MultiboardGetRowCount(mb)
    local numCols = MultiboardGetColumnCount(mb)
    local mbitem = nil

    --  Loop over rows, using 1-based index
    while true do
        curRow = curRow + 1
        if curRow > numRows then break end

        --  Apply setting to the requested row, or all rows (if row is 0)
        if (row == 0 or row == curRow) then
            --  Loop over columns, using 1-based index
            curCol = 0
            while true do
                curCol = curCol + 1
                if curCol > numCols then break end

                --  Apply setting to the requested column, or all columns (if col is 0)
                if (col == 0 or col == curCol) then
                    mbitem = MultiboardGetItem(mb, curRow - 1, curCol - 1)
                    MultiboardSetItemWidth(mbitem, width / 100.0)
                    MultiboardReleaseItem(mbitem)
                end
            end
        end
    end
end

-- ===========================================================================

--- 'Set Item Icon' - Set the icon for `Multiboard`
--- item in column `Column`, row `Row` to `Icon File`.
---
--- **Patch:** 1.13.
---
---@see MultiboardSetItemIcon
---@param mb multiboard = `GetLastCreatedMultiboard()`. Multiboard.
---@param col integer = `1`, lim: `[0,)`. Column.
---@param row integer = `1`, lim: `[0,)`.
---@param iconFileName string = `"UI\\Feedback\\Resources\\ResourceGold.blp"`. Path to new icon texture.
function MultiboardSetItemIconBJ(mb, col, row, iconFileName)
    local curRow = 0
    local curCol = 0
    local numRows = MultiboardGetRowCount(mb)
    local numCols = MultiboardGetColumnCount(mb)
    local mbitem = nil

    --  Loop over rows, using 1-based index
    while true do
        curRow = curRow + 1
        if curRow > numRows then break end

        --  Apply setting to the requested row, or all rows (if row is 0)
        if (row == 0 or row == curRow) then
            --  Loop over columns, using 1-based index
            curCol = 0
            while true do
                curCol = curCol + 1
                if curCol > numCols then break end

                --  Apply setting to the requested column, or all columns (if col is 0)
                if (col == 0 or col == curCol) then
                    mbitem = MultiboardGetItem(mb, curRow - 1, curCol - 1)
                    MultiboardSetItemIcon(mbitem, iconFileName)
                    MultiboardReleaseItem(mbitem)
                end
            end
        end
    end
end

-- ***************************************************************************
-- *
-- *  Text Tag Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- Scale the font size linearly such that size 10 equates to height 0.023. Screen-relative font
--- heights are harder to grasp and than font sizes.
---
--- **Patch:** 1.07.
---@param size number = `10`, lim: `[1,)`.
---@return number
function TextTagSize2Height(size)
    return size * 0.023 / 10
end

-- ===========================================================================

--- Scale the speed linearly such that speed 128 equates
--- to 0.071. Screen-relative speeds are hard to grasp.
---
--- **Patch:** 1.07.
---@param speed number = `64`.
---@return number
function TextTagSpeed2Velocity(speed)
    return speed * 0.071 / 128
end

-- ===========================================================================

--- 'Change Color' - Change the color of `Floating Text` to
--- (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---
--- **Note:** The color can be set with this function even if the text tag is fading.
---
--- **Note:** The alpha value can only be set with this function while
--- the text tag is in suspended state (see `SetTextTagSuspended`).
---
--- **Patch:** 1.07.
---
---@see SetTextTagColor
---@param tt texttag = `GetLastCreatedTextTag()`. The text tag to modify.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
function SetTextTagColorBJ(tt, red, green, blue, transparency)
    SetTextTagColor(tt, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Set Velocity' - Set the velocity of `Floating Text` to `Speed` towards `Angle` degrees.
---
--- You can only accurately set the velocity of floating text once, when it is first created. The
--- angle is expected in degrees, with 0 being east and 90 being north.
---
--- **Patch:** 1.07.
---
---@see SetTextTagVelocity
---@param tt texttag = `GetLastCreatedTextTag()`. The text tag to modify.
---@param speed number = `64`.
---@param angle number = `90`.
function SetTextTagVelocityBJ(tt, speed, angle)
    local vel = TextTagSpeed2Velocity(speed)
    local xvel = vel * Cos(angle * bj_DEGTORAD)
    local yvel = vel * Sin(angle * bj_DEGTORAD)

    SetTextTagVelocity(tt, xvel, yvel)
end

-- ===========================================================================

--- 'Change Text' - Change text of `Floating Text` to `Message` using font size `Size`.
---
--- **Patch:** 1.18a.
---
---@see SetTextTagText
---@param tt texttag = `GetLastCreatedTextTag()`. The text tag to modify.
---@param s string New text. Does not support color codes "|c" or "|n" for new line, these symbols are hidden. To make a new line, you can use the literal "\n" new line character (0x0a LF; and "\r\n" counts as one line break).
---@param size number = `10`, lim: `[1,)`.
function SetTextTagTextBJ(tt, s, size)
    local textHeight = TextTagSize2Height(size)

    SetTextTagText(tt, s, textHeight)
end

-- ===========================================================================

--- 'Change Position To Point' - Change the position
--- of `Floating Text` to `Point` with Z offset `Z`.
---
--- **Note:** The absolute z coordinate is computed by terrain height at (x, y)
--- + heightOffset when this function is called. This also considers walkable
--- destructables. Later changes to the terrain height are not reacted to.
---
--- **Patch:** 1.18a.
---
---@see SetTextTagPos
---@param tt texttag = `GetLastCreatedTextTag()`. The text tag to modify.
---@param loc location = `GetRectCenter`. Point.
---@param zOffset number = `0`. z offset added.
function SetTextTagPosBJ(tt, loc, zOffset)
    SetTextTagPos(tt, GetLocationX(loc), GetLocationY(loc), zOffset)
end

-- ===========================================================================

--- 'Change Position To Unit' - Change the position of `Floating Text` to `Unit` with Z offset `Z`.
---
--- **Patch:** 1.18a.
---
---@see SetTextTagPosUnit use native instead.
---@param tt texttag = `GetLastCreatedTextTag()`. Floating Text.
---@param whichUnit unit Unit.
---@param zOffset number = `0`. Z.
function SetTextTagPosUnitBJ(tt, whichUnit, zOffset)
    SetTextTagPosUnit(tt, whichUnit, zOffset)
end

-- ===========================================================================

--- 'Suspend/Resume' - Change `Floating Text`: `Enable/Disable` suspend state.
---
--- **Patch:** 1.18a.
---
---@see SetTextTagSuspended use native instead.
---@param tt texttag = `GetLastCreatedTextTag()`. Floating Text.
---@param flag boolean = `true`. Enable/Disable.
function SetTextTagSuspendedBJ(tt, flag)
    SetTextTagSuspended(tt, flag)
end

-- ===========================================================================

--- 'Permanent/Expires' - Change `Floating Text`: `Enable/Disable` permanence.
---
--- **Patch:** 1.18a.
---
---@see SetTextTagPermanent use native instead.
---@param tt texttag = `GetLastCreatedTextTag()`. Floating Text.
---@param flag boolean = `true`. Enable/Disable.
function SetTextTagPermanentBJ(tt, flag)
    SetTextTagPermanent(tt, flag)
end

-- ===========================================================================

--- 'Change Age' - Change the age of `Floating Text` to `Time` seconds.
---
--- This does not affect permanent floating text.
---
--- **Patch:** 1.18a.
---
---@see SetTextTagAge use native instead.
---@param tt texttag = `GetLastCreatedTextTag()`. Floating Text.
---@param age number = `0`. Time.
function SetTextTagAgeBJ(tt, age)
    SetTextTagAge(tt, age)
end

-- ===========================================================================

--- 'Change Lifespan' - Change the lifespan of `Floating Text` to `Time` seconds.
---
--- This does not affect permanent floating text. This sets
--- the age at which floating text is removed and cleaned up.
---
--- **Patch:** 1.18a.
---
---@see SetTextTagLifespan use native instead.
---@param tt texttag = `GetLastCreatedTextTag()`. Floating Text.
---@param lifespan number = `5`. Time.
function SetTextTagLifespanBJ(tt, lifespan)
    SetTextTagLifespan(tt, lifespan)
end

-- ===========================================================================

--- 'Change Fading Age' - Change the fading age of `Floating Text` to `Time` seconds.
---
--- This does not affect permanent floating text. This
--- sets the age at which floating text begins fading.
---
--- **Patch:** 1.18a.
---
---@see SetTextTagFadepoint use native instead.
---@param tt texttag = `GetLastCreatedTextTag()`. Floating Text.
---@param fadepoint number = `4`. Time.
function SetTextTagFadepointBJ(tt, fadepoint)
    SetTextTagFadepoint(tt, fadepoint)
end

-- ===========================================================================

--- 'Create Floating Text At Point' - Create floating text that reads
--- `Message` at `Point` with Z offset `Z`, using font size `Size`,
--- color (`Red`%, `Green`%, `Blue`%), and `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible. Use
--- 'Floating Text - Permanent/Expires' to make this floating text temporary.
---
--- **Patch:** 1.07.
---
---@see CreateTextTag
---@param s string New text. Does not support color codes "|c" or "|n" for new line, these symbols are hidden. To make a new line, you can use the literal "\n" new line character (0x0a LF; and "\r\n" counts as one line break).
---@param loc location = `GetRectCenter`. Point.
---@param zOffset number = `0`. z offset added.
---@param size number = `10`, lim: `[1,)`.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
---@return texttag
function CreateTextTagLocBJ(s, loc, zOffset, size, red, green, blue, transparency)
    bj_lastCreatedTextTag = CreateTextTag()
    SetTextTagTextBJ(bj_lastCreatedTextTag, s, size)
    SetTextTagPosBJ(bj_lastCreatedTextTag, loc, zOffset)
    SetTextTagColorBJ(bj_lastCreatedTextTag, red, green, blue, transparency)

    return bj_lastCreatedTextTag
end

-- ===========================================================================

--- 'Create Floating Text Above Unit' - Create floating text that reads
--- `Message` above `Unit` with Z offset `Z`, using font size `Size`,
--- color (`Red`%, `Green`%, `Blue`%), and `Transparency`% transparency.
---
--- Floating text created in this manner does not follow the unit's movement. The color values are
--- (Red, Green, Blue). A 100% transparent color is completely invisible. Use 'Floating Text -
--- Permanent/Expires' to make this floating text temporary.
---
--- **Patch:** 1.07.
---@param s string New text. Does not support color codes "|c" or "|n" for new line, these symbols are hidden. To make a new line, you can use the literal "\n" new line character (0x0a LF; and "\r\n" counts as one line break).
---@param whichUnit unit Unit.
---@param zOffset number = `0`. z offset added.
---@param size number = `10`, lim: `[1,)`.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
---@param transparency number = `0`, lim: `[0,100]`.
---@return texttag
function CreateTextTagUnitBJ(s, whichUnit, zOffset, size, red, green, blue, transparency)
    bj_lastCreatedTextTag = CreateTextTag()
    SetTextTagTextBJ(bj_lastCreatedTextTag, s, size)
    SetTextTagPosUnitBJ(bj_lastCreatedTextTag, whichUnit, zOffset)
    SetTextTagColorBJ(bj_lastCreatedTextTag, red, green, blue, transparency)

    return bj_lastCreatedTextTag
end

-- ===========================================================================

--- 'Destroy' - Destroy `Floating Text`.
---
--- **Patch:** 1.07.
---
---@see DestroyTextTag use native instead.
---@param tt texttag = `GetLastCreatedTextTag()`. Floating Text.
function DestroyTextTagBJ(tt)
    DestroyTextTag(tt)
end

-- ===========================================================================

--- 'Show/Hide' - `Show/Hide` `Floating Text` for `Player Group`.
---
--- **Patch:** 1.07.
---
---@see SetTextTagVisibility
---@param show boolean = `true`. `true` (a truthy value in Lua) for showing, `false` (a falsy value in Lua) for hiding.
---@param tt texttag = `GetLastCreatedTextTag()`. The text tag to modify.
---@param whichForce force = `GetPlayersAll()`. Player Group.
function ShowTextTagForceBJ(show, tt, whichForce)
    if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        SetTextTagVisibility(tt, show)
    end
end

-- ===========================================================================

--- 'Last Created Floating Text' - Last created floating text.
---
--- This is the last floating text created via a 'Floating
--- Text - Create Floating Text' trigger action.
---
--- **Patch:** 1.07.
---@return texttag
function GetLastCreatedTextTag()
    return bj_lastCreatedTextTag
end

-- ***************************************************************************
-- *
-- *  Cinematic Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Pause Game' - Pause the game.
---
---@see PauseGame
function PauseGameOn()
    PauseGame(true)
end

-- ===========================================================================

--- 'Unpause Game' - Unpause the game.
function PauseGameOff()
    PauseGame(false)
end

-- ===========================================================================

--- 'Enable User Control' - Enable user control for `Player Group`.
---@param whichForce force = `GetPlayersAll()`. Player Group.
function SetUserControlForceOn(whichForce)
    if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        EnableUserControl(true)
    end
end

-- ===========================================================================

--- 'Disable User Control' - Disable user control for `Player Group`.
---
---@see EnableUserControl
---@param whichForce force = `GetPlayersAll()`. Player Group.
function SetUserControlForceOff(whichForce)
    if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        EnableUserControl(false)
    end
end

-- ===========================================================================

--- 'Letterbox Mode Off' - Turn off letterbox mode (show interface)
--- for `Player Group`: fade in over `Duration` seconds.
---
--- Puts the camera into normal (non-letterbox) mode, displaying the game interface.
---@param whichForce force = `GetPlayersAll()`. Player Group.
---@param fadeDuration number = `2`, lim: `[0,)`. Duration.
function ShowInterfaceForceOn(whichForce, fadeDuration)
    if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        ShowInterface(true, fadeDuration)
    end
end

-- ===========================================================================

--- 'Letterbox Mode On' - Turn on letterbox mode (hide interface)
--- for `Player Group`: fade out over `Duration` seconds.
---
--- Puts the camera into letterbox mode, hiding the game interface.
---
---@see ShowInterface
---@param whichForce force = `GetPlayersAll()`. Player Group.
---@param fadeDuration number = `2`, lim: `[0,)`. Duration.
function ShowInterfaceForceOff(whichForce, fadeDuration)
    if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        ShowInterface(false, fadeDuration)
    end
end

-- ===========================================================================

---@see PingMinimap
---@see PingMinimapLocForForce
---@param whichForce force = `GetPlayersAll()`. Player Group.
---@param x number = `GetLocationX(GetRectCenter)`. horizontal world coordinate of the ping.
---@param y number = `GetLocationY(GetRectCenter)`. vertical world coordinate of the ping.
---@param duration number = `1`, lim: `[0,)`. duration of the ping in seconds.
function PingMinimapForForce(whichForce, x, y, duration)
    if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        PingMinimap(x, y, duration)
        -- call StartSound(bj_pingMinimapSound)
    end
end

-- ===========================================================================

--- 'Ping Minimap' - Ping minimap for `Player Group` at `Point` for `Duration` seconds.
---
---@see PingMinimapForForce
---@param whichForce force = `GetPlayersAll()`. Player Group.
---@param loc location = `GetRectCenter`. Point.
---@param duration number = `1`, lim: `[0,)`. duration of the ping in seconds.
function PingMinimapLocForForce(whichForce, loc, duration)
    PingMinimapForForce(whichForce, GetLocationX(loc), GetLocationY(loc), duration)
end

-- ===========================================================================

---@see PingMinimap
---@param whichPlayer player = `Player(0)`. Player.
---@param x number = `GetLocationX(GetRectCenter)`. horizontal world coordinate of the ping.
---@param y number = `GetLocationY(GetRectCenter)`. vertical world coordinate of the ping.
---@param duration number = `bj_RESCUE_PING_TIME`, lim: `[0,)`. duration of the ping in seconds.
function PingMinimapForPlayer(whichPlayer, x, y, duration)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        PingMinimap(x, y, duration)
        -- call StartSound(bj_pingMinimapSound)
    end
end

-- ===========================================================================

---@param whichPlayer player = `Player(0)`.
---@param loc location = `GetRectCenter`. Point.
---@param duration number = `bj_RESCUE_PING_TIME`, lim: `[0,)`. duration of the ping in seconds.
function PingMinimapLocForPlayer(whichPlayer, loc, duration)
    PingMinimapForPlayer(whichPlayer, GetLocationX(loc), GetLocationY(loc), duration)
end

-- ===========================================================================

--- **Patch:** 1.07.
---
---@see PingMinimapLocForForceEx
---@see PingMinimapEx
---@param whichForce force = `GetPlayersAll()`. Player Group.
---@param x number = `GetLocationX(GetRectCenter)`. horizontal world coordinate of the ping.
---@param y number = `GetLocationY(GetRectCenter)`. vertical world coordinate of the ping.
---@param duration number = `1`, lim: `[0,)`. duration of the ping in seconds.
---@param style pingStyle = `bj_MINIMAPPINGSTYLE_SIMPLE`.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
function PingMinimapForForceEx(whichForce, x, y, duration, style, red, green, blue)
    local red255 = PercentTo255(red)
    local green255 = PercentTo255(green)
    local blue255 = PercentTo255(blue)

    if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.

        --  Prevent 100% red simple and flashy pings, as they become "attack" pings.
        if (red255 == 255) and (green255 == 0) and (blue255 == 0) then
            red255 = 254
        end

        if (style == bj_MINIMAPPINGSTYLE_SIMPLE) then
            PingMinimapEx(x, y, duration, red255, green255, blue255, false)
        elseif (style == bj_MINIMAPPINGSTYLE_FLASHY) then
            PingMinimapEx(x, y, duration, red255, green255, blue255, true)
        elseif (style == bj_MINIMAPPINGSTYLE_ATTACK) then
            PingMinimapEx(x, y, duration, 255, 0, 0, false)
        else
            --  Unrecognized ping style - ignore the request.
        end

        -- call StartSound(bj_pingMinimapSound)
    end
end

-- ===========================================================================

--- 'Ping Minimap With Color' - Ping minimap for `Player Group` at `Point` for `Duration` seconds,
--- using a `Style` ping of color (`Red`%, `Green`%, `Blue`%).
---
--- The color values are (Red, Green, Blue). Warning pings are always red.
---
--- **Patch:** 1.07.
---
---@see PingMinimapForForceEx
---@param whichForce force = `GetPlayersAll()`. Player Group.
---@param loc location = `GetRectCenter`. Point.
---@param duration number = `1`, lim: `[0,)`. duration of the ping in seconds.
---@param style pingStyle = `bj_MINIMAPPINGSTYLE_SIMPLE`.
---@param red number = `100`, lim: `[0,100]`.
---@param green number = `100`, lim: `[0,100]`.
---@param blue number = `100`, lim: `[0,100]`.
function PingMinimapLocForForceEx(whichForce, loc, duration, style, red, green, blue)
    PingMinimapForForceEx(whichForce, GetLocationX(loc), GetLocationY(loc), duration, style, red, green, blue)
end

-- ===========================================================================

--- 'Enable/Disable Boundary Tinting' - `Enable/Disable` boundary tinting for `Player Group`.
---
---@see EnableWorldFogBoundary
---@param enable boolean = `false`. Enable/Disable.
---@param f force = `GetPlayersAll()`. Player Group.
function EnableWorldFogBoundaryBJ(enable, f)
    if (IsPlayerInForce(GetLocalPlayer(), f)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        EnableWorldFogBoundary(enable)
    end
end

-- ===========================================================================

--- 'Enable/Disable Occlusion' - `Enable/Disable` occlusion for `Player Group`.
---
--- When occlusion is enabled, trees that block vision of units become transparent.
---
---@see EnableOcclusion
---@param enable boolean = `false`. Enable/Disable.
---@param f force = `GetPlayersAll()`. Player Group.
function EnableOcclusionBJ(enable, f)
    if (IsPlayerInForce(GetLocalPlayer(), f)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        EnableOcclusion(enable)
    end
end

-- ***************************************************************************
-- *
-- *  Cinematic Transmission Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- If cancelled, stop the sound and end the cinematic scene.
---
---@see EndCinematicScene
function CancelCineSceneBJ()
    StopSoundBJ(bj_cineSceneLastSound, true)
    EndCinematicScene()
end

-- ===========================================================================

--- Init a trigger to listen for END_CINEMATIC events and respond to them if a cinematic scene is in
--- progress.  For performance reasons, this should only be called once a cinematic scene has been
--- started, so that maps lacking such scenes do not bother to register for these events.
function TryInitCinematicBehaviorBJ()
    local index

    if (bj_cineSceneBeingSkipped == nil) then
        bj_cineSceneBeingSkipped = CreateTrigger()
        index = 0
        while true do
            TriggerRegisterPlayerEvent(bj_cineSceneBeingSkipped, Player(index), EVENT_PLAYER_END_CINEMATIC)
            index = index + 1
            if index == bj_MAX_PLAYERS then break end
        end
        TriggerAddAction(bj_cineSceneBeingSkipped, CancelCineSceneBJ)
    end
end

-- ===========================================================================

---@see SetCinematicScene
---@param soundHandle sound? = `nil`. Sound.
---@param portraitUnitId integer = `FourCC 'hfoo'`. Unit-Type.
---@param color playerColor = `PLAYER_COLOR_RED`.
---@param speakerTitle string Name.
---@param text string Message.
---@param sceneDuration number
---@param voiceoverDuration number
function SetCinematicSceneBJ(soundHandle, portraitUnitId, color, speakerTitle, text, sceneDuration, voiceoverDuration)
    bj_cineSceneLastSound = soundHandle
    SetCinematicScene(portraitUnitId, color, speakerTitle, text, sceneDuration, voiceoverDuration)
    PlaySoundBJ(soundHandle)
end

-- ===========================================================================

---@param soundHandle sound? = `GetLastPlayedSound()`. Sound.
---@param timeType timeType = `bj_TIMETYPE_ADD`. Method.
---@param timeVal number = `0`. Time.
---@return number
function GetTransmissionDuration(soundHandle, timeType, timeVal)
    local duration

    if (timeType == bj_TIMETYPE_ADD) then
        duration = GetSoundDurationBJ(soundHandle) + timeVal
    elseif (timeType == bj_TIMETYPE_SET) then
        duration = timeVal
    elseif (timeType == bj_TIMETYPE_SUB) then
        duration = GetSoundDurationBJ(soundHandle) - timeVal
    else
        --  Unrecognized timeType - ignore timeVal.
        duration = GetSoundDurationBJ(soundHandle)
    end

    --  Make sure we have a non-negative duration.
    if (duration < 0) then
        duration = 0
    end
    return duration
end

-- ===========================================================================

---@param soundHandle sound? = `GetLastPlayedSound()`. Sound.
---@param timeType timeType = `bj_TIMETYPE_ADD`. Method.
---@param timeVal number = `2`, lim: `[0,)`. Time.
function WaitTransmissionDuration(soundHandle, timeType, timeVal)
    if (timeType == bj_TIMETYPE_SET) then
        --  If we have a static duration wait, just perform the wait.
        TriggerSleepAction(timeVal)

    elseif (soundHandle == nil) then
        --  If the sound does not exist, perform a default length wait.
        TriggerSleepAction(bj_NOTHING_SOUND_DURATION)

    elseif (timeType == bj_TIMETYPE_SUB) then
        --  If the transmission is cutting off the sound, wait for the sound
        --  to be mostly finished.
        WaitForSoundBJ(soundHandle, timeVal)

    elseif (timeType == bj_TIMETYPE_ADD) then
        --  If the transmission is extending beyond the sound's length, wait
        --  for it to finish, and then wait the additional time.
        WaitForSoundBJ(soundHandle, 0)
        TriggerSleepAction(timeVal)

    else
        --  Unrecognized timeType - ignore.
    end
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param unitId integer = `FourCC 'hfoo'`. Unit-Type.
---@param color playerColor = `PLAYER_COLOR_RED`.
---@param x number = `GetLocationX(GetRectCenter)`. horizontal world coordinate of the ping.
---@param y number = `GetLocationY(GetRectCenter)`. vertical world coordinate of the ping.
---@param soundHandle sound? = `nil`. Sound.
---@param unitName string Name.
---@param message string
---@param duration number
function DoTransmissionBasicsXYBJ(unitId, color, x, y, soundHandle, unitName, message, duration)
    SetCinematicSceneBJ(soundHandle, unitId, color, unitName, message, duration + bj_TRANSMISSION_PORT_HANGTIME,
        duration)

    if (unitId ~= 0) then
        PingMinimap(x, y, bj_TRANSMISSION_PING_TIME)
        -- call SetCameraQuickPosition(x, y)
    end
end

-- ===========================================================================

--- 'Transmission From Unit' - Send transmission to `Player Group` from `Unit` named `Name`: Play
--- `Sound` and display `Message`. Modify duration: `Method` `Time` seconds and `Wait/Don't Wait`.
---
--- The duration of 'No sound' is 5 seconds.
---
--- Display a text message to a Player Group with an accompanying sound,
--- portrait, speech indicator, and all that good stuff.
--- - Query duration of sound
--- - Play sound
--- - Display text message for duration
--- - Display animating portrait for duration
--- - Display a speech indicator for the unit
--- - Ping the minimap
---@param toForce force = `GetPlayersAll()`. Player Group.
---@param whichUnit unit? = `GetTriggerUnit()`. Unit.
---@param unitName string Name.
---@param soundHandle sound? = `nil`. The 3D sound to play.
---@param message string
---@param timeType timeType = `bj_TIMETYPE_ADD`. Method.
---@param timeVal number = `0`, lim: `[0,)`. Time.
---@param wait boolean = `true`. Wait/Don't Wait.
function TransmissionFromUnitWithNameBJ(toForce, whichUnit, unitName, soundHandle, message, timeType, timeVal, wait)
    TryInitCinematicBehaviorBJ()

    AttachSoundToUnit(soundHandle, whichUnit)

    --  Ensure that the time value is non-negative.
    timeVal = RMaxBJ(timeVal, 0)

    bj_lastTransmissionDuration = GetTransmissionDuration(soundHandle, timeType, timeVal)
    bj_lastPlayedSound = soundHandle

    if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.

        if (whichUnit == nil) then
            --  If the unit reference is invalid, send the transmission from the center of the map with no portrait.
            DoTransmissionBasicsXYBJ(0, PLAYER_COLOR_RED, 0, 0, soundHandle, unitName, message,
                bj_lastTransmissionDuration)
        else
            DoTransmissionBasicsXYBJ(GetUnitTypeId(whichUnit), GetPlayerColor(GetOwningPlayer(whichUnit)),
                GetUnitX(whichUnit), GetUnitY(whichUnit), soundHandle, unitName, message, bj_lastTransmissionDuration)
            if (not IsUnitHidden(whichUnit)) then
                UnitAddIndicator(whichUnit, bj_TRANSMISSION_IND_RED, bj_TRANSMISSION_IND_BLUE,
                    bj_TRANSMISSION_IND_GREEN, bj_TRANSMISSION_IND_ALPHA)
            end
        end
    end

    if wait and (bj_lastTransmissionDuration > 0) then
        --  call TriggerSleepAction(bj_lastTransmissionDuration)
        WaitTransmissionDuration(soundHandle, timeType, timeVal)
    end
end

-- ===========================================================================

--- 'Play Dialogue From Speaker' - Play dialogue to `Player Group` from `Unit` with type
--- `Unit-Type`. Play `Sound`. Modify duration: `Method` `Time` seconds and `Wait/Don't Wait`.
---
--- The sound is required and it acts as the wrapper of the dialogue. Make
--- sure to assign to it proper text and speaker name using appropriate
--- actions and to assign facial animation path and labels if required.
---
--- **Patch:** 1.32.0.13369.
---@param toForce force = `GetPlayersAll()`. Player Group.
---@param speaker unit = `GetTriggerUnit()`. Unit.
---@param speakerType integer = `FourCC 'hfoo'`. Unit-Type.
---@param soundHandle sound? = `nil`. The 3D sound to play.
---@param timeType timeType = `bj_TIMETYPE_ADD`. Method.
---@param timeVal number = `0`, lim: `[0,)`. Time.
---@param wait boolean = `true`. Wait/Don't Wait.
---@return boolean
function PlayDialogueFromSpeakerEx(toForce, speaker, speakerType, soundHandle, timeType, timeVal, wait)
    -- Make sure that the runtime unit type and the parameter are the same,
    -- otherwise the offline animations will not match and will fail
    if GetUnitTypeId(speaker) ~= speakerType then
        BJDebugMsg(("Attempted to play FacialAnimation with the wrong speaker UnitType - Param: " .. I2S(speakerType) .. " Runtime: " .. I2S(GetUnitTypeId(speaker))))
        -- return false
    end

    TryInitCinematicBehaviorBJ()

    AttachSoundToUnit(soundHandle, speaker)

    --  Ensure that the time value is non-negative.
    timeVal = RMaxBJ(timeVal, 0)

    bj_lastTransmissionDuration = GetTransmissionDuration(soundHandle, timeType, timeVal)
    bj_lastPlayedSound = soundHandle

    if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
        SetCinematicSceneBJ(soundHandle, speakerType, GetPlayerColor(GetOwningPlayer(speaker)),
            GetLocalizedString(GetDialogueSpeakerNameKey(soundHandle)), GetLocalizedString(GetDialogueTextKey(soundHandle)), bj_lastTransmissionDuration + bj_TRANSMISSION_PORT_HANGTIME, bj_lastTransmissionDuration)
    end

    if wait and (bj_lastTransmissionDuration > 0) then
        --  call TriggerSleepAction(bj_lastTransmissionDuration)
        WaitTransmissionDuration(soundHandle, timeType, timeVal)
    end

    return true
end

-- ===========================================================================

--- 'Play Dialogue From Unit-Type' - Play dialogue to `Player Group` from
--- `Player` `Unit-Type` to the user interface at location `Point`. Play
--- `Sound`. Modify duration: `Method` `Time` seconds and `Wait/Don't Wait`.
---
--- The sound is required and it acts as the wrapper of the dialogue. Make
--- sure to assign to it proper text and speaker name using appropriate
--- actions and to assign facial animation path and labels if required.
---
--- **Patch:** 1.32.0.13369.
---@param toForce force = `GetPlayersAll()`. Player Group.
---@param fromPlayer player = `Player(0)`. Player.
---@param speakerType integer = `FourCC 'hfoo'`. Unit-Type.
---@param loc location = `GetRectCenter`. Point.
---@param soundHandle sound = `GetLastPlayedSound()`. Sound.
---@param timeType timeType = `bj_TIMETYPE_ADD`. Method.
---@param timeVal number = `0`, lim: `[0,)`. Time.
---@param wait boolean = `true`. Wait/Don't Wait.
---@return boolean
function PlayDialogueFromSpeakerTypeEx(toForce, fromPlayer, speakerType, loc, soundHandle, timeType, timeVal, wait)
    TryInitCinematicBehaviorBJ()

    --  Ensure that the time value is non-negative.
    timeVal = RMaxBJ(timeVal, 0)

    bj_lastTransmissionDuration = GetTransmissionDuration(soundHandle, timeType, timeVal)
    bj_lastPlayedSound = soundHandle

    if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
        SetCinematicSceneBJ(soundHandle, speakerType, GetPlayerColor(fromPlayer),
            GetLocalizedString(GetDialogueSpeakerNameKey(soundHandle)), GetLocalizedString(GetDialogueTextKey(soundHandle)), bj_lastTransmissionDuration + bj_TRANSMISSION_PORT_HANGTIME, bj_lastTransmissionDuration)
        if (speakerType ~= 0) then
            PingMinimap(GetLocationX(loc), GetLocationY(loc), bj_TRANSMISSION_PING_TIME)
        end
    end

    if wait and (bj_lastTransmissionDuration > 0) then
        --  call TriggerSleepAction(bj_lastTransmissionDuration)
        WaitTransmissionDuration(soundHandle, timeType, timeVal)
    end

    return true
end

-- ===========================================================================

--- 'Transmission From Unit-Type' - Send transmission to `Player Group` from a
--- `Player`.`Unit-Type` named `Name` at `Point`: Play `Sound` and display
--- `Message`. Modify duration: `Method` `Time` seconds and `Wait/Don't Wait`.
---
--- The duration of 'No sound' is 5 seconds.
---
--- This operates like TransmissionFromUnitWithNameBJ, but for a unit type rather than a unit
--- instance.  As such, no speech indicator is employed.
---@param toForce force = `GetPlayersAll()`. Player Group.
---@param fromPlayer player = `Player(0)`. Player.
---@param unitId integer = `FourCC 'hfoo'`. Unit-Type.
---@param unitName string Name.
---@param loc location = `GetRectCenter`. Point.
---@param soundHandle sound? = `nil`. Sound.
---@param message string
---@param timeType timeType = `bj_TIMETYPE_ADD`. Method.
---@param timeVal number = `0`, lim: `[0,)`. Time.
---@param wait boolean = `true`. Wait/Don't Wait.
function TransmissionFromUnitTypeWithNameBJ(toForce, fromPlayer, unitId, unitName, loc, soundHandle, message, timeType, timeVal, wait)
    TryInitCinematicBehaviorBJ()

    --  Ensure that the time value is non-negative.
    timeVal = RMaxBJ(timeVal, 0)

    bj_lastTransmissionDuration = GetTransmissionDuration(soundHandle, timeType, timeVal)
    bj_lastPlayedSound = soundHandle

    if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.

        DoTransmissionBasicsXYBJ(unitId, GetPlayerColor(fromPlayer), GetLocationX(loc), GetLocationY(loc), soundHandle,
            unitName, message, bj_lastTransmissionDuration)
    end

    if wait and (bj_lastTransmissionDuration > 0) then
        --  call TriggerSleepAction(bj_lastTransmissionDuration)
        WaitTransmissionDuration(soundHandle, timeType, timeVal)
    end
end

-- ===========================================================================

--- 'Last Transmission Length' - Length of last transmission.
---
--- This is the length, in seconds, of the last used 'Cinematic - Transmission' action.
---@return number
function GetLastTransmissionDurationBJ()
    return bj_lastTransmissionDuration
end

-- ===========================================================================

--- 'Turn Camera Blocker On/Off for Player' - Set camera blocker `Region` to `OnOff` for `Player`.
---
--- **Patch:** 3.0.0.24268.
---
---@see EnableCameraBlocker
---@param r rect Region.
---@param flag boolean = `true`. OnOff.
---@param whichPlayer player = `Player(0)`. Player.
function SetCameraBlockerForPlayerBJ(r, flag, whichPlayer)
    if (GetLocalPlayer() == whichPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.
        EnableCameraBlocker(r, flag)
    end
end

-- ===========================================================================

--- 'Subtitle Display Override' - Turn subtitle display override `On/Off`.
---
--- Turning this on will cause transmission text to be displayed on
--- the screen even if the user normally has subtitles turned off.
---
--- **Patch:** 1.07.
---
---@see ForceCinematicSubtitles use native instead.
---@param flag boolean = `true`. On/Off.
function ForceCinematicSubtitlesBJ(flag)
    ForceCinematicSubtitles(flag)
end

-- ***************************************************************************
-- *
-- *  Cinematic Mode Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Cinematic Mode (Timed)' - Turn cinematic mode `On/Off` for `Player Group` over `Time` seconds.
---
--- Makes many common UI settings changes at once, for use when beginning and
--- ending cinematic sequences.  Note that some affects apply to all players,
--- such as game speed.  This is unavoidable.
--- - Clear the screen of text messages
--- - Hide interface UI (letterbox mode)
--- - Hide game messages (ally under attack, etc.)
--- - Disable user control
--- - Disable occlusion
--- - Set game speed (for all players)
--- - Lock game speed (for all players)
--- - Disable black mask (for all players)
--- - Disable fog of war (for all players)
--- - Disable world boundary fog (for all players)
--- - Dim non-speech sound channels
--- - End any outstanding music themes
--- - Fix the random seed to a set value
--- - Reset the camera smoothing factor
---
--- **Patch:** 1.07.
---@param cineMode boolean = `true`. On/Off.
---@param forForce force = `GetPlayersAll()`. Player Group.
---@param interfaceFadeTime number = `0.2`, lim: `[0,)`. Time.
function CinematicModeExBJ(cineMode, forForce, interfaceFadeTime)
    --  If the game hasn't started yet, perform interface fades immediately
    if (not bj_gameStarted) then
        interfaceFadeTime = 0
    end

    if (cineMode) then
        --  Save the UI state so that we can restore it later.
        if (not bj_cineModeAlreadyIn) then
            SetCinematicAudio(true)
            bj_cineModeAlreadyIn = true
            bj_cineModePriorSpeed = GetGameSpeed()
            bj_cineModePriorFogSetting = IsFogEnabled()
            bj_cineModePriorMaskSetting = IsFogMaskEnabled()
            bj_cineModePriorDawnDusk = IsDawnDuskEnabled()
            bj_cineModeSavedSeed = GetRandomInt(0, 1000000)
        end

        --  Perform local changes
        if (IsPlayerInForce(GetLocalPlayer(), forForce)) then
            --  Use only local code (no net traffic) within this block to avoid desyncs.
            ClearTextMessages()
            ShowInterface(false, interfaceFadeTime)
            EnableUserControl(false)
            EnableOcclusion(false)
            SetCineModeVolumeGroupsBJ()
        end

        --  Perform global changes
        SetGameSpeed(bj_CINEMODE_GAMESPEED)
        SetMapFlag(MAP_LOCK_SPEED, true)
        FogMaskEnable(false)
        FogEnable(false)
        EnableWorldFogBoundary(false)
        EnableDawnDusk(false)

        --  Use a fixed random seed, so that cinematics play consistently.
        SetRandomSeed(0)
    else
        bj_cineModeAlreadyIn = false
        SetCinematicAudio(false)

        --  Perform local changes
        if (IsPlayerInForce(GetLocalPlayer(), forForce)) then
            --  Use only local code (no net traffic) within this block to avoid desyncs.
            ShowInterface(true, interfaceFadeTime)
            EnableUserControl(true)
            EnableOcclusion(true)
            VolumeGroupReset()
            EndThematicMusic()
            CameraResetSmoothingFactorBJ()
        end

        --  Perform global changes
        SetMapFlag(MAP_LOCK_SPEED, false)
        SetGameSpeed(bj_cineModePriorSpeed)
        FogMaskEnable(bj_cineModePriorMaskSetting)
        FogEnable(bj_cineModePriorFogSetting)
        EnableWorldFogBoundary(true)
        EnableDawnDusk(bj_cineModePriorDawnDusk)
        SetRandomSeed(bj_cineModeSavedSeed)
    end
end

-- ===========================================================================

--- 'Cinematic Mode' - Turn cinematic mode `On/Off` for `Player Group`.
---@param cineMode boolean = `true`. On/Off.
---@param forForce force = `GetPlayersAll()`. Player Group.
function CinematicModeBJ(cineMode, forForce)
    CinematicModeExBJ(cineMode, forForce, bj_CINEMODE_INTERFACEFADE)
end

-- ***************************************************************************
-- *
-- *  Cinematic Filter Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Show/Hide Filter' - `Show/Hide` filter.
---
---@see DisplayCineFilter use native instead.
---@param flag boolean = `false`. Show/Hide.
function DisplayCineFilterBJ(flag)
    DisplayCineFilter(flag)
end

-- ===========================================================================

---@param red number = `0`, lim: `[0,100]`.
---@param green number = `0`, lim: `[0,100]`.
---@param blue number = `0`, lim: `[0,100]`.
---@param duration number = `2`, lim: `[0,)`.
---@param tex cineFilterTexture = `"ReplaceableTextures\\CameraMasks\\White_mask.blp"`. Texture.
---@param startTrans number = `0`, lim: `[0,100]`. Transparency.
---@param endTrans number = `0`, lim: `[0,100]`. Transparency.
function CinematicFadeCommonBJ(red, green, blue, duration, tex, startTrans, endTrans)
    if (duration == 0) then
        --  If the fade is instant, use the same starting and ending values,
        --  so that we effectively do a set rather than a fade.
        startTrans = endTrans
    end
    EnableUserUI(false)
    SetCineFilterTexture(tex)
    SetCineFilterBlendMode(BLEND_MODE_BLEND)
    SetCineFilterTexMapFlags(TEXMAP_FLAG_NONE)
    SetCineFilterStartUV(0, 0, 1, 1)
    SetCineFilterEndUV(0, 0, 1, 1)
    SetCineFilterStartColor(PercentTo255(red), PercentTo255(green), PercentTo255(blue),
        PercentTo255(100.0 - startTrans))
    SetCineFilterEndColor(PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - endTrans))
    SetCineFilterDuration(duration)
    DisplayCineFilter(true)
end

-- ===========================================================================

function FinishCinematicFadeBJ()
    DestroyTimer(bj_cineFadeFinishTimer)
    bj_cineFadeFinishTimer = nil
    DisplayCineFilter(false)
    EnableUserUI(true)
end

-- ===========================================================================

---@param duration number = `2`, lim: `[0,)`. Delay in seconds.
function FinishCinematicFadeAfterBJ(duration)
    --  Create a timer to end the cinematic fade.
    bj_cineFadeFinishTimer = CreateTimer()
    TimerStart(bj_cineFadeFinishTimer, duration, false, FinishCinematicFadeBJ)
end

-- ===========================================================================

function ContinueCinematicFadeBJ()
    DestroyTimer(bj_cineFadeContinueTimer)
    bj_cineFadeContinueTimer = nil
    CinematicFadeCommonBJ(bj_cineFadeContinueRed, bj_cineFadeContinueGreen, bj_cineFadeContinueBlue,
        bj_cineFadeContinueDuration, bj_cineFadeContinueTex, bj_cineFadeContinueTrans, 100)
end

-- ===========================================================================

---@param duration number = `1`, lim: `[0,)`. Delay in seconds.
---@param red number = `0`, lim: `[0,100]`.
---@param green number = `0`, lim: `[0,100]`.
---@param blue number = `0`, lim: `[0,100]`.
---@param trans number = `0`, lim: `[0,100]`. Transparency.
---@param tex cineFilterTexture = `"ReplaceableTextures\\CameraMasks\\White_mask.blp"`. Texture.
function ContinueCinematicFadeAfterBJ(duration, red, green, blue, trans, tex)
    bj_cineFadeContinueRed = red
    bj_cineFadeContinueGreen = green
    bj_cineFadeContinueBlue = blue
    bj_cineFadeContinueTrans = trans
    bj_cineFadeContinueDuration = duration
    bj_cineFadeContinueTex = tex

    --  Create a timer to continue the cinematic fade.
    bj_cineFadeContinueTimer = CreateTimer()
    TimerStart(bj_cineFadeContinueTimer, duration, false, ContinueCinematicFadeBJ)
end

-- ===========================================================================

function AbortCinematicFadeBJ()
    if (bj_cineFadeContinueTimer ~= nil) then
        DestroyTimer(bj_cineFadeContinueTimer)
    end

    if (bj_cineFadeFinishTimer ~= nil) then
        DestroyTimer(bj_cineFadeFinishTimer)
    end
end

-- ===========================================================================

--- 'Fade Filter' - `Fade Type` over `Duration` seconds using texture `Texture` and color (`Red`%,
--- `Green`%, `Blue`%) with `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---@param fadetype fadeType = `bj_CINEFADETYPE_FADEOUTIN`. Fade Type.
---@param duration number = `2`, lim: `[0,)`. Delay in seconds.
---@param tex cineFilterTexture = `"ReplaceableTextures\\CameraMasks\\White_mask.blp"`. Texture.
---@param red number = `0`, lim: `[0,100]`.
---@param green number = `0`, lim: `[0,100]`.
---@param blue number = `0`, lim: `[0,100]`.
---@param trans number = `0`, lim: `[0,100]`. Transparency.
function CinematicFadeBJ(fadetype, duration, tex, red, green, blue, trans)
    if (fadetype == bj_CINEFADETYPE_FADEOUT) then
        --  Fade out to the requested color.
        AbortCinematicFadeBJ()
        CinematicFadeCommonBJ(red, green, blue, duration, tex, 100, trans)
    elseif (fadetype == bj_CINEFADETYPE_FADEIN) then
        --  Fade in from the requested color.
        AbortCinematicFadeBJ()
        CinematicFadeCommonBJ(red, green, blue, duration, tex, trans, 100)
        FinishCinematicFadeAfterBJ(duration)
    elseif (fadetype == bj_CINEFADETYPE_FADEOUTIN) then
        --  Fade out to the requested color, and then fade back in from it.
        if (duration > 0) then
            AbortCinematicFadeBJ()
            CinematicFadeCommonBJ(red, green, blue, duration * 0.5, tex, 100, trans)
            ContinueCinematicFadeAfterBJ(duration * 0.5, red, green, blue, trans, tex)
            FinishCinematicFadeAfterBJ(duration)
        end
    else
        --  Unrecognized fadetype - ignore the request.
    end
end

-- ===========================================================================

--- 'Advanced Filter' - Apply a filter over `Duration` seconds using `Blending Method` on texture
--- `Texture`, starting with color (`Red`%, `Green`%, `Blue`%) and `Transparency`% transparency and
--- ending with color (`Red`%, `Green`%, `Blue`%) and `Transparency`% transparency.
---
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
---@param duration number = `2`, lim: `[0,)`.
---@param bmode blendMode = `BLEND_MODE_BLEND`. Blending Method.
---@param tex cineFilterTexture = `"ReplaceableTextures\\CameraMasks\\White_mask.blp"`. Texture.
---@param red0 number = `100`, lim: `[0,100]`. Red.
---@param green0 number = `100`, lim: `[0,100]`. Green.
---@param blue0 number = `100`, lim: `[0,100]`. Blue.
---@param trans0 number = `100`, lim: `[0,100]`. Transparency.
---@param red1 number = `0`, lim: `[0,100]`. Red.
---@param green1 number = `0`, lim: `[0,100]`. Green.
---@param blue1 number = `0`, lim: `[0,100]`. Blue.
---@param trans1 number = `0`, lim: `[0,100]`. Transparency.
function CinematicFilterGenericBJ(duration, bmode, tex, red0, green0, blue0, trans0, red1, green1, blue1, trans1)
    AbortCinematicFadeBJ()
    SetCineFilterTexture(tex)
    SetCineFilterBlendMode(bmode)
    SetCineFilterTexMapFlags(TEXMAP_FLAG_NONE)
    SetCineFilterStartUV(0, 0, 1, 1)
    SetCineFilterEndUV(0, 0, 1, 1)
    SetCineFilterStartColor(PercentTo255(red0), PercentTo255(green0), PercentTo255(blue0), PercentTo255(100.0 - trans0))
    SetCineFilterEndColor(PercentTo255(red1), PercentTo255(green1), PercentTo255(blue1), PercentTo255(100.0 - trans1))
    SetCineFilterDuration(duration)
    DisplayCineFilter(true)
end

-- ***************************************************************************
-- *
-- *  Rescuable Unit Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Rescue Unit' - Rescue `Unit` for `Player` and `Change/Retain Color`.
---
--- Rescues a unit for a player.  This performs the default rescue behavior, including a rescue
--- sound, flashing selection circle, ownership change, and optionally a unit color change.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param rescuer player = `Player(0)`. Player.
---@param changeColor boolean = `true`. True to update unit's tinting color to new owner's color, false to leave old color.
function RescueUnitBJ(whichUnit, rescuer, changeColor)
    if IsUnitDeadBJ(whichUnit) or (GetOwningPlayer(whichUnit) == rescuer) then
        return
    end

    StartSound(bj_rescueSound)
    SetUnitOwner(whichUnit, rescuer, changeColor)
    UnitAddIndicator(whichUnit, 0, 255, 0, 255)
    PingMinimapForPlayer(rescuer, GetUnitX(whichUnit), GetUnitY(whichUnit), bj_RESCUE_PING_TIME)
end

-- ===========================================================================

function TriggerActionUnitRescuedBJ()
    local theUnit = GetTriggerUnit()

    if IsUnitType(theUnit, UNIT_TYPE_STRUCTURE) then
        RescueUnitBJ(theUnit, GetOwningPlayer(GetRescuer()), bj_rescueChangeColorBldg)
    else
        RescueUnitBJ(theUnit, GetOwningPlayer(GetRescuer()), bj_rescueChangeColorUnit)
    end
end

-- ===========================================================================

--- Attempt to init triggers for default rescue behavior.  For performance reasons, this should only
--- be attempted if a player is set to Rescuable, or if a specific unit is thus flagged.
function TryInitRescuableTriggersBJ()
    local index

    if (bj_rescueUnitBehavior == nil) then
        bj_rescueUnitBehavior = CreateTrigger()
        index = 0
        while true do
            TriggerRegisterPlayerUnitEvent(bj_rescueUnitBehavior, Player(index), EVENT_PLAYER_UNIT_RESCUED, nil)
            index = index + 1
            if index == bj_MAX_PLAYER_SLOTS then break end
        end
        TriggerAddAction(bj_rescueUnitBehavior, TriggerActionUnitRescuedBJ)
    end
end

-- ===========================================================================

--- 'Set Rescue Behavior For Units' - Make units `Change/Retain Color` when rescued.
---
--- By default, units owned by 'Rescuable' players do not change color when rescued. This action
--- does not affect units that have already been rescued.
---
--- Determines whether or not rescued units automatically change color upon being rescued.
---@param changeColor boolean = `false`. Change/Retain Color.
function SetRescueUnitColorChangeBJ(changeColor)
    bj_rescueChangeColorUnit = changeColor
end

-- ===========================================================================

--- 'Set Rescue Behavior For Buildings' - Make buildings `Change/Retain Color` when rescued.
---
--- By default, buildings owned by 'Rescuable' players change color when rescued. This action does
--- not affect buildings that have already been rescued.
---
--- Determines whether or not rescued buildings automatically change color upon being rescued.
---@param changeColor boolean = `false`. Change/Retain Color.
function SetRescueBuildingColorChangeBJ(changeColor)
    bj_rescueChangeColorBldg = changeColor
end

-- ===========================================================================

function MakeUnitRescuableToForceBJEnum()
    TryInitRescuableTriggersBJ()
    SetUnitRescuable(bj_makeUnitRescuableUnit, GetEnumPlayer(), bj_makeUnitRescuableFlag)
end

-- ===========================================================================

--- 'Make Rescuable' - Make `Unit` `Rescuable/Unrescuable` by `Player Group`.
---
---@see SetUnitRescuable
---@param whichUnit unit Unit.
---@param isRescuable boolean = `true`. Rescuable/Unrescuable.
---@param whichForce force = `bj_FORCE_PLAYER[0]`. Player Group.
function MakeUnitRescuableToForceBJ(whichUnit, isRescuable, whichForce)
    --  Flag the unit as rescuable/unrescuable for the appropriate players.
    bj_makeUnitRescuableUnit = whichUnit
    bj_makeUnitRescuableFlag = isRescuable
    ForForce(whichForce, MakeUnitRescuableToForceBJEnum)
end

-- ===========================================================================

function InitRescuableBehaviorBJ()
    local index

    index = 0
    while true do
        --  If at least one player slot is "Rescuable"-controlled, init the
        --  rescue behavior triggers.
        if (GetPlayerController(Player(index)) == MAP_CONTROL_RESCUABLE) then
            TryInitRescuableTriggersBJ()
            return
        end
        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end
end

-- ***************************************************************************
-- *
-- *  Research and Upgrade Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Set Current Research Level' - Set the current research level of `Tech` to `Level` for `Player`.
---
--- Use 0 or 1 for simple tech, or 0..3 for three-stage upgrades.
---
---@see SetPlayerTechResearched use native instead.
---@param techid integer Tech.
---@param levels integer = `0`, lim: `[0,)`. Level.
---@param whichPlayer player = `Player(0)`. Player.
function SetPlayerTechResearchedSwap(techid, levels, whichPlayer)
    SetPlayerTechResearched(whichPlayer, techid, levels)
end

-- ===========================================================================

--- 'Set Max Research Level' - Set the max research level of `Tech` to `Level` for `Player`.
---
--- Use 0 or 1 for simple tech, or 0..3 for three-stage upgrades. A limit of -1 allows unlimited
--- training of the unit-type. A limit of 0 makes the unit-type unavailable for training.
---
---@see SetPlayerTechMaxAllowed use native instead.
---@param techid integer = `FourCC 'hfoo'`. Tech.
---@param maximum integer = `0`, lim: `[-1,)`. Level.
---@param whichPlayer player = `Player(0)`. Player.
function SetPlayerTechMaxAllowedSwap(techid, maximum, whichPlayer)
    SetPlayerTechMaxAllowed(whichPlayer, techid, maximum)
end

-- ===========================================================================

--- 'Limit Training Of Heroes' - Limit training of Heroes to `Limit` for `Player`.
---
--- A limit of -1 allows unlimited training of Heroes.
--- A limit of 0 makes Heroes unavailable for training.
---
--- **Patch:** 1.07.
---@param maximum integer = `3`, lim: `[-1,)`. Limit.
---@param whichPlayer player = `Player(0)`. Player.
function SetPlayerMaxHeroesAllowed(maximum, whichPlayer)
    SetPlayerTechMaxAllowed(whichPlayer, FourCC('HERO'), maximum)
end

-- ===========================================================================

--- 'Current Research Level' - Current research level of `Tech` for `Player`.
---
--- Returns 0 or 1 for simple tech, or 0..3 for three-stage upgrades.
---
--- **Note:** Internally, specificonly=true only sets
--- flag 16, while false sets flags 8 and 16 for lookups.
---
--- **Note:** See: For unit type equivalents "Techtree -
--- Dependency Equivalents" aka `'udep'` aka "DependencyOr".
---
---@see GetPlayerTechCount
---@param techid integer Rawcode ID of the tech. Either an upgrade like Iron Plating `'Rhar'`, a unit type like Footman `'hfoo'` or one of the following special equivalency IDs: - `'HERO'` - any hero - `'TALT'` - any altar - `'TWN1'` - town hall tier 1 - `'TWN2'` - town hall tier 2 - etc. - `'TWN9'` - town hall tier 9, see `BlzGetPlayerTownHallCount`.
---@param whichPlayer player = `Player(0)`. The player whose tech level to query.
---@return integer
function GetPlayerTechCountSimple(techid, whichPlayer)
    return GetPlayerTechCount(whichPlayer, techid, true)
end

-- ===========================================================================

--- 'Max Research Level' - Max research level of `Tech` for `Player`.
---
--- Returns 0 or 1 for simple tech, or 0..3 for three-stage upgrades.
---
---@see GetPlayerTechMaxAllowed use native instead.
---@param techid integer Tech.
---@param whichPlayer player = `Player(0)`. Player.
---@return integer
function GetPlayerTechMaxAllowedSwap(techid, whichPlayer)
    return GetPlayerTechMaxAllowed(whichPlayer, techid)
end

-- ===========================================================================

--- 'Enable/Disable Ability' - `Enable/Disable` `Ability` for `Player`.
---
---@see SetPlayerAbilityAvailable use native instead.
---@param avail boolean = `false`. Enable/Disable.
---@param abilid integer Ability.
---@param whichPlayer player = `Player(0)`. Player.
function SetPlayerAbilityAvailableBJ(avail, abilid, whichPlayer)
    SetPlayerAbilityAvailable(whichPlayer, abilid, avail)
end

-- ***************************************************************************
-- *
-- *  Campaign Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Set Campaign Screen' - Set campaign to `Campaign`.
---
--- SetCampaignMenuRace is deprecated.
---
--- **Note:** Deprecated. Use SetCampaignMenuRaceEx instead.
---
---@see SetCampaignMenuRace
---@param campaignNumber campIndex = `bj_CAMPAIGN_INDEX_H`. Campaign.
function SetCampaignMenuRaceBJ(campaignNumber)
    if (campaignNumber == bj_CAMPAIGN_INDEX_T) then
        SetCampaignMenuRace(RACE_OTHER)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_H) then
        SetCampaignMenuRace(RACE_HUMAN)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_U) then
        SetCampaignMenuRace(RACE_UNDEAD)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_O) then
        SetCampaignMenuRace(RACE_ORC)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_N) then
        SetCampaignMenuRace(RACE_NIGHTELF)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_XN) then
        SetCampaignMenuRaceEx(bj_CAMPAIGN_OFFSET_XN)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_XH) then
        SetCampaignMenuRaceEx(bj_CAMPAIGN_OFFSET_XH)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_XU) then
        SetCampaignMenuRaceEx(bj_CAMPAIGN_OFFSET_XU)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_XO) then
        SetCampaignMenuRaceEx(bj_CAMPAIGN_OFFSET_XO)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_RH) then
        SetCampaignMenuRace(RACE_HUMAN)
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_RU) then
        SetCampaignMenuRace(RACE_UNDEAD)
    else
        --  Unrecognized campaign - ignore the request
    end
end

-- ===========================================================================

--- 'Enable/Disable Mission' - `Enable/Disable` `Mission`.
---
--- Converts a single campaign mission designation into campaign and mission numbers.
--- The 1000's digit is considered the campaign index, and the 1's digit is
--- considered the mission index within that campaign.  This is done so that the
--- trigger for this can use a single drop-down to list all of the campaign missions.
---
---@see SetMissionAvailable
---@param available boolean = `true`. Enable/Disable.
---@param missionIndex integer = `bj_MISSION_INDEX_H01`. Mission.
function SetMissionAvailableBJ(available, missionIndex)
    local campaignNumber = missionIndex / 1000
    local missionNumber = missionIndex - campaignNumber * 1000

    SetMissionAvailable(campaignNumber, missionNumber, available)
end

-- ===========================================================================

--- 'Enable/Disable Campaign' - `Enable/Disable` the `Campaign`.
---
---@see SetCampaignAvailable
---@param available boolean = `true`. Enable/Disable.
---@param campaignNumber campIndex = `bj_CAMPAIGN_INDEX_H`. Campaign.
function SetCampaignAvailableBJ(available, campaignNumber)
    local campaignOffset

    if (campaignNumber == bj_CAMPAIGN_INDEX_H) then
        SetTutorialCleared(true)
    end

    if (campaignNumber == bj_CAMPAIGN_INDEX_XN) then
        campaignOffset = bj_CAMPAIGN_OFFSET_XN
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_XH) then
        campaignOffset = bj_CAMPAIGN_OFFSET_XH
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_XU) then
        campaignOffset = bj_CAMPAIGN_OFFSET_XU
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_XO) then
        campaignOffset = bj_CAMPAIGN_OFFSET_XO
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_RH) then
        campaignOffset = bj_CAMPAIGN_OFFSET_RH
    elseif (campaignNumber == bj_CAMPAIGN_INDEX_RU) then
        campaignOffset = bj_CAMPAIGN_OFFSET_RU
    else
        campaignOffset = campaignNumber
    end

    SetCampaignAvailable(campaignOffset, available)
    SetCampaignMenuRaceBJ(campaignNumber)
    ForceCampaignSelectScreen()
end

-- ===========================================================================

--- 'Enable/Disable Cinematic' - `Enable/Disable` the `Cinematic`.
---@param available boolean = `true`. Enable/Disable.
---@param cinematicIndex cineIndex = `bj_CINEMATICINDEX_HED`. Cinematic.
function SetCinematicAvailableBJ(available, cinematicIndex)
    if (cinematicIndex == bj_CINEMATICINDEX_TOP) then
        SetOpCinematicAvailable(bj_CAMPAIGN_INDEX_T, available)
        PlayCinematic("TutorialOp")
    elseif (cinematicIndex == bj_CINEMATICINDEX_HOP) then
        SetOpCinematicAvailable(bj_CAMPAIGN_INDEX_H, available)
        PlayCinematic("HumanOp")
    elseif (cinematicIndex == bj_CINEMATICINDEX_HED) then
        SetEdCinematicAvailable(bj_CAMPAIGN_INDEX_H, available)
        PlayCinematic("HumanEd")
    elseif (cinematicIndex == bj_CINEMATICINDEX_OOP) then
        SetOpCinematicAvailable(bj_CAMPAIGN_INDEX_O, available)
        PlayCinematic("OrcOp")
    elseif (cinematicIndex == bj_CINEMATICINDEX_OED) then
        SetEdCinematicAvailable(bj_CAMPAIGN_INDEX_O, available)
        PlayCinematic("OrcEd")
    elseif (cinematicIndex == bj_CINEMATICINDEX_UOP) then
        SetEdCinematicAvailable(bj_CAMPAIGN_INDEX_U, available)
        PlayCinematic("UndeadOp")
    elseif (cinematicIndex == bj_CINEMATICINDEX_UED) then
        SetEdCinematicAvailable(bj_CAMPAIGN_INDEX_U, available)
        PlayCinematic("UndeadEd")
    elseif (cinematicIndex == bj_CINEMATICINDEX_NOP) then
        SetEdCinematicAvailable(bj_CAMPAIGN_INDEX_N, available)
        PlayCinematic("NightElfOp")
    elseif (cinematicIndex == bj_CINEMATICINDEX_NED) then
        SetEdCinematicAvailable(bj_CAMPAIGN_INDEX_N, available)
        PlayCinematic("NightElfEd")
    elseif (cinematicIndex == bj_CINEMATICINDEX_XOP) then
        SetOpCinematicAvailable(bj_CAMPAIGN_OFFSET_XN, available)
        --  call PlayCinematic( "IntroX" )
    elseif (cinematicIndex == bj_CINEMATICINDEX_XED) then
        SetEdCinematicAvailable(bj_CAMPAIGN_OFFSET_XU, available)
        PlayCinematic("OutroX")
    elseif (cinematicIndex == bj_CINEMATICINDEX_HFO) then
        SetOpCinematicAvailable(bj_CAMPAIGN_OFFSET_RH, available)
        PlayCinematic("IntroRE")
    elseif (cinematicIndex == bj_CINEMATICINDEX_UFE) then
        SetEdCinematicAvailable(bj_CAMPAIGN_INDEX_RU, available)
        PlayCinematic("OutroRE")
    else
        --  Unrecognized cinematic - ignore the request.
    end
end

-- ===========================================================================

--- 'Create Game Cache' - Create a game cache from `Filename`.
---
--- A game cache allows you to store data between maps, or between games on a given map. If the
--- specified file does not exist, it will be created.
---
---@see InitGameCache use native instead.
---@param campaignFile string = `"MapName.w3v"`. Filename.
---@return gamecache
function InitGameCacheBJ(campaignFile)
    bj_lastCreatedGameCache = InitGameCache(campaignFile)
    return bj_lastCreatedGameCache
end

-- ===========================================================================

--- 'Save Game Cache' - Save `Game Cache`.
---
--- Saves the game cache, using the same filename from which it was created.
---
---@see SaveGameCache use native instead.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@return boolean
function SaveGameCacheBJ(cache)
    return SaveGameCache(cache)
end

-- ===========================================================================

--- 'Last Created Game Cache' - Last created game cache.
---
--- This is the last game cache created via a 'Game Cache - Create Game Cache' trigger action.
---@return gamecache
function GetLastCreatedGameCacheBJ()
    return bj_lastCreatedGameCache
end

-- ===========================================================================

--- 'Create Hashtable' - Create a hashtable.
---
--- A hashtable allows you to store data.
---
--- **Patch:** 1.24a.
---
---@see InitHashtable use native instead.
---@return hashtable
function InitHashtableBJ()
    bj_lastCreatedHashtable = InitHashtable()
    return bj_lastCreatedHashtable
end

-- ===========================================================================

--- 'Last Created Hashtable' - Last created hashtable.
---
--- This is the last hashtable created via a 'Hashtable - Create Hashtable' trigger action.
---
--- **Patch:** 1.24a.
---@return hashtable
function GetLastCreatedHashtableBJ()
    return bj_lastCreatedHashtable
end

-- ===========================================================================

--- 'Store Real' - Store `Value` as `Label` of `Category` in `Game Cache`.
---
--- Use the 'Game Cache - Load Real Value' function to load this value
--- from a cache. Label and Category names should not contain spaces.
---
---@see StoreReal use native instead.
---@param value number
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
function StoreRealBJ(value, key, missionKey, cache)
    StoreReal(cache, missionKey, key, value)
end

-- ===========================================================================

--- 'Store Integer' - Store `Value` as `Label` of `Category` in `Game Cache`.
---
--- Use the 'Game Cache - Load Integer Value' function to load this value
--- from a cache. Label and Category names should not contain spaces.
---
---@see StoreInteger use native instead.
---@param value integer
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
function StoreIntegerBJ(value, key, missionKey, cache)
    StoreInteger(cache, missionKey, key, value)
end

-- ===========================================================================

--- 'Store Boolean' - Store `Value` as `Label` of `Category` in `Game Cache`.
---
--- Use the 'Game Cache - Load Boolean Value' function to load this value
--- from a cache. Label and Category names should not contain spaces.
---
---@see StoreBoolean use native instead.
---@param value boolean
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
function StoreBooleanBJ(value, key, missionKey, cache)
    StoreBoolean(cache, missionKey, key, value)
end

-- ===========================================================================

--- 'Store String' - Store `Value` as `Label` of `Category` in `Game Cache`.
---
--- Use the 'Game Cache - Load String Value' function to load this value
--- from a cache. Label and Category names should not contain spaces.
---
--- **Patch:** 1.07.
---
---@see StoreString use native instead.
---@param value string
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@return boolean
function StoreStringBJ(value, key, missionKey, cache)
    return StoreString(cache, missionKey, key, value)
end

-- ===========================================================================

--- 'Store Unit' - Store `Unit` as `Label` of `Category` in `Game Cache`.
---
--- Use the 'Game Cache - Restore Unit' actions to load this unit
--- from a cache. Label and Category names should not contain spaces.
---
---@see StoreUnit use native instead.
---@param whichUnit unit Unit.
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@return boolean
function StoreUnitBJ(whichUnit, key, missionKey, cache)
    return StoreUnit(cache, missionKey, key, whichUnit)
end

-- ===========================================================================

--- 'Save Real' - Save `Value` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Real Value' function to load this value from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveReal use native instead.
---@param value number
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
function SaveRealBJ(value, key, missionKey, table)
    SaveReal(table, missionKey, key, value)
end

-- ===========================================================================

--- 'Save Integer' - Save `Value` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Integer Value' function to load this value from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveInteger use native instead.
---@param value integer
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
function SaveIntegerBJ(value, key, missionKey, table)
    SaveInteger(table, missionKey, key, value)
end

-- ===========================================================================

--- 'Save Boolean' - Save `Value` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Boolean Value' function to load this value from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveBoolean use native instead.
---@param value boolean
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
function SaveBooleanBJ(value, key, missionKey, table)
    SaveBoolean(table, missionKey, key, value)
end

-- ===========================================================================

--- 'Save String' - Save `Value` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load String Value' function to load this value from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveStr use native instead.
---@param value string
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveStringBJ(value, key, missionKey, table)
    return SaveStr(table, missionKey, key, value)
end

-- ===========================================================================

--- 'Save Player Handle' - Save Handle Of`Player` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Player' actions to load this player from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SavePlayerHandle use native instead.
---@param whichPlayer player Player.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SavePlayerHandleBJ(whichPlayer, key, missionKey, table)
    return SavePlayerHandle(table, missionKey, key, whichPlayer)
end

-- ===========================================================================

--- 'Save Widget Handle' - Save Handle Of`Widget` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Widget' actions to load this widget from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveWidgetHandle use native instead.
---@param whichWidget widget Widget.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveWidgetHandleBJ(whichWidget, key, missionKey, table)
    return SaveWidgetHandle(table, missionKey, key, whichWidget)
end

-- ===========================================================================

--- 'Save Destructable Handle' - Save Handle Of`Destructable` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Destructable' actions to load this destructable from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveDestructableHandle use native instead.
---@param whichDestructable destructable Destructable.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveDestructableHandleBJ(whichDestructable, key, missionKey, table)
    return SaveDestructableHandle(table, missionKey, key, whichDestructable)
end

-- ===========================================================================

--- 'Save Item Handle' - Save Handle Of`Item` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Item' actions to load this item from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveItemHandle use native instead.
---@param whichItem item Item.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveItemHandleBJ(whichItem, key, missionKey, table)
    return SaveItemHandle(table, missionKey, key, whichItem)
end

-- ===========================================================================

--- 'Save Unit Handle' - Save Handle Of`Unit` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Unit' actions to load this unit from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveUnitHandle use native instead.
---@param whichUnit unit Unit.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveUnitHandleBJ(whichUnit, key, missionKey, table)
    return SaveUnitHandle(table, missionKey, key, whichUnit)
end

-- ===========================================================================

--- 'Save Ability Handle' - Save Handle Of`Ability` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Ability' actions to load this ability from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveAbilityHandle use native instead.
---@param whichAbility ability Ability.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveAbilityHandleBJ(whichAbility, key, missionKey, table)
    return SaveAbilityHandle(table, missionKey, key, whichAbility)
end

-- ===========================================================================

--- 'Save Timer Handle' - Save Handle Of`Timer` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Timer' actions to load this timer from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveTimerHandle use native instead.
---@param whichTimer timer Timer.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveTimerHandleBJ(whichTimer, key, missionKey, table)
    return SaveTimerHandle(table, missionKey, key, whichTimer)
end

-- ===========================================================================

--- 'Save Trigger Handle' - Save Handle Of`Trigger` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Trigger' actions to load this trigger from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveTriggerHandle use native instead.
---@param whichTrigger trigger Trigger.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveTriggerHandleBJ(whichTrigger, key, missionKey, table)
    return SaveTriggerHandle(table, missionKey, key, whichTrigger)
end

-- ===========================================================================

--- 'Save Triggercondition Handle' - Save Handle
--- Of`Triggercondition` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Triggercondition' actions
--- to load this triggercondition from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveTriggerConditionHandle use native instead.
---@param whichTriggercondition triggercondition Triggercondition.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveTriggerConditionHandleBJ(whichTriggercondition, key, missionKey, table)
    return SaveTriggerConditionHandle(table, missionKey, key, whichTriggercondition)
end

-- ===========================================================================

--- 'Save Triggeraction Handle' - Save Handle
--- Of`Triggeraction` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Triggeraction' actions to load this triggeraction from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveTriggerActionHandle use native instead.
---@param whichTriggeraction triggeraction Triggeraction.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveTriggerActionHandleBJ(whichTriggeraction, key, missionKey, table)
    return SaveTriggerActionHandle(table, missionKey, key, whichTriggeraction)
end

-- ===========================================================================

--- 'Save Eventid Handle' - Save Handle Of`Eventid` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Eventid' actions to load this eventid from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveTriggerEventHandle use native instead.
---@param whichEvent event Eventid.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveTriggerEventHandleBJ(whichEvent, key, missionKey, table)
    return SaveTriggerEventHandle(table, missionKey, key, whichEvent)
end

-- ===========================================================================

--- 'Save Force Handle' - Save Handle Of`Force` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Force' actions to load this force from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveForceHandle use native instead.
---@param whichForce force Force.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveForceHandleBJ(whichForce, key, missionKey, table)
    return SaveForceHandle(table, missionKey, key, whichForce)
end

-- ===========================================================================

--- 'Save Group Handle' - Save Handle Of`Group` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Group' actions to load this group from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveGroupHandle use native instead.
---@param whichGroup group Group.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveGroupHandleBJ(whichGroup, key, missionKey, table)
    return SaveGroupHandle(table, missionKey, key, whichGroup)
end

-- ===========================================================================

--- 'Save Location Handle' - Save Handle Of`Location` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Location' actions to load this location from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveLocationHandle use native instead.
---@param whichLocation location Location.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveLocationHandleBJ(whichLocation, key, missionKey, table)
    return SaveLocationHandle(table, missionKey, key, whichLocation)
end

-- ===========================================================================

--- 'Save Rect Handle' - Save Handle Of`Rect` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Rect' actions to load this rect from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveRectHandle use native instead.
---@param whichRect rect Rect.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveRectHandleBJ(whichRect, key, missionKey, table)
    return SaveRectHandle(table, missionKey, key, whichRect)
end

-- ===========================================================================

--- 'Save Boolexpr Handle' - Save Handle Of`Boolexpr` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Boolexpr' actions to load this boolexpr from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveBooleanExprHandle use native instead.
---@param whichBoolexpr boolexpr Boolexpr.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveBooleanExprHandleBJ(whichBoolexpr, key, missionKey, table)
    return SaveBooleanExprHandle(table, missionKey, key, whichBoolexpr)
end

-- ===========================================================================

--- 'Save Sound Handle' - Save Handle Of`Sound` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Sound' actions to load this sound from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveSoundHandle use native instead.
---@param whichSound sound Sound.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveSoundHandleBJ(whichSound, key, missionKey, table)
    return SaveSoundHandle(table, missionKey, key, whichSound)
end

-- ===========================================================================

--- 'Save Effect Handle' - Save Handle Of`Effect` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Effect' actions to load this effect from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveEffectHandle use native instead.
---@param whichEffect effect Effect.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveEffectHandleBJ(whichEffect, key, missionKey, table)
    return SaveEffectHandle(table, missionKey, key, whichEffect)
end

-- ===========================================================================

--- 'Save Unitpool Handle' - Save Handle Of`Unitpool` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Unitpool' actions to load this unitpool from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveUnitPoolHandle use native instead.
---@param whichUnitpool unitpool Unitpool.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveUnitPoolHandleBJ(whichUnitpool, key, missionKey, table)
    return SaveUnitPoolHandle(table, missionKey, key, whichUnitpool)
end

-- ===========================================================================

--- 'Save Itempool Handle' - Save Handle Of`Itempool` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Itempool' actions to load this itempool from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveItemPoolHandle use native instead.
---@param whichItempool itempool Itempool.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveItemPoolHandleBJ(whichItempool, key, missionKey, table)
    return SaveItemPoolHandle(table, missionKey, key, whichItempool)
end

-- ===========================================================================

--- 'Save Quest Handle' - Save Handle Of`Quest` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Quest' actions to load this quest from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveQuestHandle use native instead.
---@param whichQuest quest Quest.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveQuestHandleBJ(whichQuest, key, missionKey, table)
    return SaveQuestHandle(table, missionKey, key, whichQuest)
end

-- ===========================================================================

--- 'Save Questitem Handle' - Save Handle Of`Questitem` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Questitem' actions to load this questitem from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveQuestItemHandle use native instead.
---@param whichQuestitem questitem Questitem.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveQuestItemHandleBJ(whichQuestitem, key, missionKey, table)
    return SaveQuestItemHandle(table, missionKey, key, whichQuestitem)
end

-- ===========================================================================

--- 'Save Defeatcondition Handle' - Save Handle
--- Of`Defeatcondition` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Defeatcondition' actions
--- to load this defeatcondition from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveDefeatConditionHandle use native instead.
---@param whichDefeatcondition defeatcondition Defeatcondition.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveDefeatConditionHandleBJ(whichDefeatcondition, key, missionKey, table)
    return SaveDefeatConditionHandle(table, missionKey, key, whichDefeatcondition)
end

-- ===========================================================================

--- 'Save Timerdialog Handle' - Save Handle Of`Timerdialog` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Timerdialog' actions to load this timerdialog from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveTimerDialogHandle use native instead.
---@param whichTimerdialog timerdialog Timerdialog.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveTimerDialogHandleBJ(whichTimerdialog, key, missionKey, table)
    return SaveTimerDialogHandle(table, missionKey, key, whichTimerdialog)
end

-- ===========================================================================

--- 'Save Leaderboard Handle' - Save Handle Of`Leaderboard` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Leaderboard' actions to load this leaderboard from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveLeaderboardHandle use native instead.
---@param whichLeaderboard leaderboard Leaderboard.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveLeaderboardHandleBJ(whichLeaderboard, key, missionKey, table)
    return SaveLeaderboardHandle(table, missionKey, key, whichLeaderboard)
end

-- ===========================================================================

--- 'Save Multiboard Handle' - Save Handle Of`Multiboard` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Multiboard' actions to load this multiboard from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveMultiboardHandle use native instead.
---@param whichMultiboard multiboard Multiboard.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveMultiboardHandleBJ(whichMultiboard, key, missionKey, table)
    return SaveMultiboardHandle(table, missionKey, key, whichMultiboard)
end

-- ===========================================================================

--- 'Save Multiboarditem Handle' - Save Handle
--- Of`Multiboarditem` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Multiboarditem' actions to load this multiboarditem from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveMultiboardItemHandle use native instead.
---@param whichMultiboarditem multiboarditem Multiboarditem.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveMultiboardItemHandleBJ(whichMultiboarditem, key, missionKey, table)
    return SaveMultiboardItemHandle(table, missionKey, key, whichMultiboarditem)
end

-- ===========================================================================

--- 'Save Trackable Handle' - Save Handle Of`Trackable` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Trackable' actions to load this trackable from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveTrackableHandle use native instead.
---@param whichTrackable trackable Trackable.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveTrackableHandleBJ(whichTrackable, key, missionKey, table)
    return SaveTrackableHandle(table, missionKey, key, whichTrackable)
end

-- ===========================================================================

--- 'Save Dialog Handle' - Save Handle Of`Dialog` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Dialog' actions to load this dialog from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveDialogHandle use native instead.
---@param whichDialog dialog Dialog.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveDialogHandleBJ(whichDialog, key, missionKey, table)
    return SaveDialogHandle(table, missionKey, key, whichDialog)
end

-- ===========================================================================

--- 'Save Button Handle' - Save Handle Of`Button` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Button' actions to load this button from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveButtonHandle use native instead.
---@param whichButton button Button.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveButtonHandleBJ(whichButton, key, missionKey, table)
    return SaveButtonHandle(table, missionKey, key, whichButton)
end

-- ===========================================================================

--- 'Save Texttag Handle' - Save Handle Of`Texttag` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Texttag' actions to load this texttag from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveTextTagHandle use native instead.
---@param whichTexttag texttag Texttag.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveTextTagHandleBJ(whichTexttag, key, missionKey, table)
    return SaveTextTagHandle(table, missionKey, key, whichTexttag)
end

-- ===========================================================================

--- 'Save Lightning Handle' - Save Handle Of`Lightning` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Lightning' actions to load this lightning from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveLightningHandle use native instead.
---@param whichLightning lightning Lightning.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveLightningHandleBJ(whichLightning, key, missionKey, table)
    return SaveLightningHandle(table, missionKey, key, whichLightning)
end

-- ===========================================================================

--- 'Save Image Handle' - Save Handle Of`Image` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Image' actions to load this image from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveImageHandle use native instead.
---@param whichImage image Image.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveImageHandleBJ(whichImage, key, missionKey, table)
    return SaveImageHandle(table, missionKey, key, whichImage)
end

-- ===========================================================================

--- 'Save Ubersplat Handle' - Save Handle Of`Ubersplat` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Ubersplat' actions to load this ubersplat from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveUbersplatHandle use native instead.
---@param whichUbersplat ubersplat Ubersplat.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveUbersplatHandleBJ(whichUbersplat, key, missionKey, table)
    return SaveUbersplatHandle(table, missionKey, key, whichUbersplat)
end

-- ===========================================================================

--- 'Save Region Handle' - Save Handle Of`Region` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Region' actions to load this region from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveRegionHandle use native instead.
---@param whichRegion region Region.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveRegionHandleBJ(whichRegion, key, missionKey, table)
    return SaveRegionHandle(table, missionKey, key, whichRegion)
end

-- ===========================================================================

--- 'Save Fogstate Handle' - Save Handle Of`Fogstate` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Fogstate' actions to load this fogstate from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveFogStateHandle use native instead.
---@param whichFogState fogState Fogstate.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveFogStateHandleBJ(whichFogState, key, missionKey, table)
    return SaveFogStateHandle(table, missionKey, key, whichFogState)
end

-- ===========================================================================

--- 'Save Fogmodifier Handle' - Save Handle Of`Fogmodifier` as `Value` of `Value` in `Hashtable`.
---
--- Use the 'Hashtable - Load Fogmodifier' actions to load this fogmodifier from a hashtable.
---
--- **Patch:** 1.24a.
---
---@see SaveFogModifierHandle use native instead.
---@param whichFogModifier fogmodifier Fogmodifier.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function SaveFogModifierHandleBJ(whichFogModifier, key, missionKey, table)
    return SaveFogModifierHandle(table, missionKey, key, whichFogModifier)
end

-- ===========================================================================

--- **Patch:** 1.24a.
---
---@see SaveAgentHandle use native instead.
---@param whichAgent agent
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveAgentHandleBJ(whichAgent, key, missionKey, table)
    return SaveAgentHandle(table, missionKey, key, whichAgent)
end

-- ===========================================================================

--- **Patch:** 1.24a.
---
---@see SaveHashtableHandle use native instead.
---@param whichHashtable hashtable
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveHashtableHandleBJ(whichHashtable, key, missionKey, table)
    return SaveHashtableHandle(table, missionKey, key, whichHashtable)
end

-- ===========================================================================

--- 'Load Real Value' - Load `Label` of `Category` from `Game Cache`.
---
--- If the label is not found, this function returns 0.
---
---@see GetStoredReal use native instead.
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@return number
function GetStoredRealBJ(key, missionKey, cache)
    -- call SyncStoredReal(cache, missionKey, key)
    return GetStoredReal(cache, missionKey, key)
end

-- ===========================================================================

--- 'Load Integer Value' - Load `Label` of `Category` from `Game Cache`.
---
--- If the label is not found, this function returns 0.
---
---@see GetStoredInteger use native instead.
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@return integer
function GetStoredIntegerBJ(key, missionKey, cache)
    -- call SyncStoredInteger(cache, missionKey, key)
    return GetStoredInteger(cache, missionKey, key)
end

-- ===========================================================================

--- 'Load Boolean Value' - Load `Label` of `Category` from `Game Cache`.
---
--- If the label is not found, this function returns False.
---
---@see GetStoredBoolean use native instead.
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@return boolean
function GetStoredBooleanBJ(key, missionKey, cache)
    -- call SyncStoredBoolean(cache, missionKey, key)
    return GetStoredBoolean(cache, missionKey, key)
end

-- ===========================================================================

--- 'Load String Value' - Load `Label` of `Category` from `Game Cache`.
---
--- If the label is not found, this function returns an empty string.
---
--- Returns `""` if the specified value's data is not found in the cache.
---
--- **Patch:** 1.07.
---
---@see GetStoredString
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@return string
function GetStoredStringBJ(key, missionKey, cache)
    local s

    -- call SyncStoredString(cache, missionKey, key)
    s = GetStoredString(cache, missionKey, key)
    if (s == nil) then
        return ""
    else
        return s
    end
end

-- ===========================================================================

--- 'Load Real Value (hashtable)' - Load `Value` of `Value` from `Hashtable`.
---
--- If the label is not found, this function returns 0.
---
--- **Patch:** 1.24a.
---
---@see LoadReal use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return number
function LoadRealBJ(key, missionKey, table)
    -- call SyncStoredReal(table, missionKey, key)
    return LoadReal(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Integer Value (hashtable)' - Load `Value` of `Value` from `Hashtable`.
---
--- If the label is not found, this function returns 0.
---
--- **Patch:** 1.24a.
---
---@see LoadInteger use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return integer
function LoadIntegerBJ(key, missionKey, table)
    -- call SyncStoredInteger(table, missionKey, key)
    return LoadInteger(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Boolean Value (hashtable)' - Load `Value` of `Value` from `Hashtable`.
---
--- If the label is not found, this function returns False.
---
--- **Patch:** 1.24a.
---
---@see LoadBoolean use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function LoadBooleanBJ(key, missionKey, table)
    -- call SyncStoredBoolean(table, missionKey, key)
    return LoadBoolean(table, missionKey, key)
end

-- ===========================================================================

--- 'Load String Value (hashtable)' - Load `Value` of `Value` from `Hashtable`.
---
--- If the label is not found, this function returns an empty string.
---
--- **Patch:** 1.24a.
---
---@see LoadStr
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return string
function LoadStringBJ(key, missionKey, table)
    local s

    -- call SyncStoredString(table, missionKey, key)
    s = LoadStr(table, missionKey, key)
    if (s == nil) then
        return ""
    else
        return s
    end
end

-- ===========================================================================

--- 'Load Player Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadPlayerHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return player?
function LoadPlayerHandleBJ(key, missionKey, table)
    return LoadPlayerHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Widget Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadWidgetHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return widget?
function LoadWidgetHandleBJ(key, missionKey, table)
    return LoadWidgetHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Destructable Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadDestructableHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return destructable?
function LoadDestructableHandleBJ(key, missionKey, table)
    return LoadDestructableHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Item Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadItemHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return item?
function LoadItemHandleBJ(key, missionKey, table)
    return LoadItemHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Unit Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadUnitHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return unit?
function LoadUnitHandleBJ(key, missionKey, table)
    return LoadUnitHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Ability Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadAbilityHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return ability?
function LoadAbilityHandleBJ(key, missionKey, table)
    return LoadAbilityHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Timer Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadTimerHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return timer?
function LoadTimerHandleBJ(key, missionKey, table)
    return LoadTimerHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Trigger Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadTriggerHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return trigger?
function LoadTriggerHandleBJ(key, missionKey, table)
    return LoadTriggerHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Triggercondition Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadTriggerConditionHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return triggercondition?
function LoadTriggerConditionHandleBJ(key, missionKey, table)
    return LoadTriggerConditionHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Triggeraction Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadTriggerActionHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return triggeraction?
function LoadTriggerActionHandleBJ(key, missionKey, table)
    return LoadTriggerActionHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Eventid Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadTriggerEventHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return event?
function LoadTriggerEventHandleBJ(key, missionKey, table)
    return LoadTriggerEventHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Force Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadForceHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return force?
function LoadForceHandleBJ(key, missionKey, table)
    return LoadForceHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Group Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadGroupHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return group?
function LoadGroupHandleBJ(key, missionKey, table)
    return LoadGroupHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Location Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadLocationHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return location?
function LoadLocationHandleBJ(key, missionKey, table)
    return LoadLocationHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Rect Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadRectHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return rect?
function LoadRectHandleBJ(key, missionKey, table)
    return LoadRectHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Boolexpr Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadBooleanExprHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolexpr?
function LoadBooleanExprHandleBJ(key, missionKey, table)
    return LoadBooleanExprHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Sound Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadSoundHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return sound?
function LoadSoundHandleBJ(key, missionKey, table)
    return LoadSoundHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Effect Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadEffectHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return effect?
function LoadEffectHandleBJ(key, missionKey, table)
    return LoadEffectHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Unitpool Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadUnitPoolHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return unitpool?
function LoadUnitPoolHandleBJ(key, missionKey, table)
    return LoadUnitPoolHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Itempool Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadItemPoolHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return itempool?
function LoadItemPoolHandleBJ(key, missionKey, table)
    return LoadItemPoolHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Quest Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadQuestHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return quest?
function LoadQuestHandleBJ(key, missionKey, table)
    return LoadQuestHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Questitem Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadQuestItemHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return questitem?
function LoadQuestItemHandleBJ(key, missionKey, table)
    return LoadQuestItemHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Defeatcondition Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadDefeatConditionHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return defeatcondition?
function LoadDefeatConditionHandleBJ(key, missionKey, table)
    return LoadDefeatConditionHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Timerdialog Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadTimerDialogHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return timerdialog?
function LoadTimerDialogHandleBJ(key, missionKey, table)
    return LoadTimerDialogHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Leaderboard Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadLeaderboardHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return leaderboard?
function LoadLeaderboardHandleBJ(key, missionKey, table)
    return LoadLeaderboardHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Multiboard Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadMultiboardHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return multiboard?
function LoadMultiboardHandleBJ(key, missionKey, table)
    return LoadMultiboardHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Multiboarditem Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadMultiboardItemHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return multiboarditem?
function LoadMultiboardItemHandleBJ(key, missionKey, table)
    return LoadMultiboardItemHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Trackable Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadTrackableHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return trackable?
function LoadTrackableHandleBJ(key, missionKey, table)
    return LoadTrackableHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Dialog Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadDialogHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return dialog?
function LoadDialogHandleBJ(key, missionKey, table)
    return LoadDialogHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Button Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadButtonHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return button?
function LoadButtonHandleBJ(key, missionKey, table)
    return LoadButtonHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Texttag Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadTextTagHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return texttag?
function LoadTextTagHandleBJ(key, missionKey, table)
    return LoadTextTagHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Lightning Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadLightningHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return lightning?
function LoadLightningHandleBJ(key, missionKey, table)
    return LoadLightningHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Image Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadImageHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return image?
function LoadImageHandleBJ(key, missionKey, table)
    return LoadImageHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Ubersplat Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadUbersplatHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return ubersplat?
function LoadUbersplatHandleBJ(key, missionKey, table)
    return LoadUbersplatHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Region Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadRegionHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return region?
function LoadRegionHandleBJ(key, missionKey, table)
    return LoadRegionHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Fogstate Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadFogStateHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return fogState?
function LoadFogStateHandleBJ(key, missionKey, table)
    return LoadFogStateHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Load Fogmodifier Handle' - Load `Value` of `Value` in `Hashtable`.
---
--- If the label is not found, this function returns NULL.
---
--- **Patch:** 1.24a.
---
---@see LoadFogModifierHandle use native instead.
---@param key integer Value.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return fogmodifier?
function LoadFogModifierHandleBJ(key, missionKey, table)
    return LoadFogModifierHandle(table, missionKey, key)
end

-- ===========================================================================

--- **Patch:** 1.24a.
---
---@see LoadHashtableHandle use native instead.
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return hashtable?
function LoadHashtableHandleBJ(key, missionKey, table)
    return LoadHashtableHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Restore Unit Facing Angle' - Restore `Label` of `Category`
--- from `Game Cache` for `Player` at `Location` facing `Angle`.
---
--- Use 'Last Restored Unit' to refer to the unit created by this action. If the label is not found,
--- no unit will be created, and 'Last Restored Unit' will have the value 'No Unit'.
---
---@see RestoreUnit
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@param forWhichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Location.
---@param facing number = `0`. Angle.
---@return unit
function RestoreUnitLocFacingAngleBJ(key, missionKey, cache, forWhichPlayer, loc, facing)
    -- call SyncStoredUnit(cache, missionKey, key)
    bj_lastLoadedUnit = RestoreUnit(cache, missionKey, key, forWhichPlayer, GetLocationX(loc), GetLocationY(loc),
        facing)
    return bj_lastLoadedUnit
end

-- ===========================================================================

--- 'Restore Unit Facing Point' - Restore `Label` of `Category`
--- from `Game Cache` for `Player` at `Location` facing `Point`.
---
--- Use 'Last Restored Unit' to refer to the unit created by this action. If the label is not found,
--- no unit will be created, and 'Last Restored Unit' will have the value 'No Unit'.
---@param key string Label.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@param forWhichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Location.
---@param lookAt location = `GetUnitLoc`. Point.
---@return unit
function RestoreUnitLocFacingPointBJ(key, missionKey, cache, forWhichPlayer, loc, lookAt)
    -- call SyncStoredUnit(cache, missionKey, key)
    return RestoreUnitLocFacingAngleBJ(key, missionKey, cache, forWhichPlayer, loc, AngleBetweenPoints(loc, lookAt))
end

-- ===========================================================================

--- 'Last Restored Unit' - Last restored unit.
---
--- This is the last unit restored via a 'Game Cache - Restore Unit' trigger action.
---@return unit
function GetLastRestoredUnitBJ()
    return bj_lastLoadedUnit
end

-- ===========================================================================

--- 'Clear Game Cache' - Clear `Game Cache`.
---
--- Clears all labels of all categories in a game cache.
---
--- **Patch:** 1.07.
---
---@see FlushGameCache use native instead.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
function FlushGameCacheBJ(cache)
    FlushGameCache(cache)
end

-- ===========================================================================

--- 'Clear Category' - Clear all labels of `Category` in `Game Cache`.
---
--- Clears all labels of a specific category in a game cache.
---
--- **Patch:** 1.07.
---
---@see FlushStoredMission use native instead.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
function FlushStoredMissionBJ(missionKey, cache)
    FlushStoredMission(cache, missionKey)
end

-- ===========================================================================

--- 'Clear Parent Hashtable' - Clear `Hashtable`.
---
--- Clears all parent and child hashtables.
---
--- **Patch:** 1.24a.
---
---@see FlushParentHashtable use native instead.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
function FlushParentHashtableBJ(table)
    FlushParentHashtable(table)
end

-- ===========================================================================

--- 'Clear Child Hashtable' - Clear all child hashtables of child `Value` in `Hashtable`.
---
--- Clears all childen of a specific parent in a hashtable.
---
--- **Patch:** 1.24a.
---
---@see FlushChildHashtable use native instead.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
function FlushChildHashtableBJ(missionKey, table)
    FlushChildHashtable(table, missionKey)
end

-- ===========================================================================

--- 'Cache Value Exists' - `Label` is stored as a `Type` of `Category` in `Game Cache`.
---
--- **Patch:** 1.07.
---@param key string Label.
---@param valueType cacheType = `bj_GAMECACHE_UNIT`. Type.
---@param missionKey string = `"Category"`. Category.
---@param cache gamecache = `GetLastCreatedGameCacheBJ()`. Game Cache.
---@return boolean
function HaveStoredValue(key, valueType, missionKey, cache)
    if (valueType == bj_GAMECACHE_BOOLEAN) then
        return HaveStoredBoolean(cache, missionKey, key)
    elseif (valueType == bj_GAMECACHE_INTEGER) then
        return HaveStoredInteger(cache, missionKey, key)
    elseif (valueType == bj_GAMECACHE_REAL) then
        return HaveStoredReal(cache, missionKey, key)
    elseif (valueType == bj_GAMECACHE_UNIT) then
        return HaveStoredUnit(cache, missionKey, key)
    elseif (valueType == bj_GAMECACHE_STRING) then
        return HaveStoredString(cache, missionKey, key)
    else
        --  Unrecognized value type - ignore the request.
        return false
    end
end

-- ===========================================================================

--- 'Hashtable Value Exists' - `Value` is stored as a `Type` of `Value` in `Hashtable`..
---
--- **Patch:** 1.24a.
---@param key integer Value.
---@param valueType htType = `bj_HASHTABLE_HANDLE`. Type.
---@param missionKey integer Value.
---@param table hashtable = `GetLastCreatedHashtableBJ()`. Hashtable.
---@return boolean
function HaveSavedValue(key, valueType, missionKey, table)
    if (valueType == bj_HASHTABLE_BOOLEAN) then
        return HaveSavedBoolean(table, missionKey, key)
    elseif (valueType == bj_HASHTABLE_INTEGER) then
        return HaveSavedInteger(table, missionKey, key)
    elseif (valueType == bj_HASHTABLE_REAL) then
        return HaveSavedReal(table, missionKey, key)
    elseif (valueType == bj_HASHTABLE_STRING) then
        return HaveSavedString(table, missionKey, key)
    elseif (valueType == bj_HASHTABLE_HANDLE) then
        return HaveSavedHandle(table, missionKey, key)
    else
        --  Unrecognized value type - ignore the request.
        return false
    end
end

-- ===========================================================================

--- 'Show/Hide Custom Campaign Button' - `Show/Hide` custom campaign button `Number`.
---
--- **Patch:** 1.07.
---
---@see SetCustomCampaignButtonVisible
---@param show boolean = `true`. Show/Hide.
---@param whichButton integer = `1`, lim: `[1,)`. Number.
function ShowCustomCampaignButton(show, whichButton)
    SetCustomCampaignButtonVisible(whichButton - 1, show)
end

-- ===========================================================================

--- 'Custom Campaign Button Is Visible' - Custom campaign button `Number` is visible.
---
--- **Patch:** 1.07.
---
---@see GetCustomCampaignButtonVisible
---@param whichButton integer = `1`, lim: `[1,)`. Number.
---@return boolean
function IsCustomCampaignButtonVisibile(whichButton)
    return GetCustomCampaignButtonVisible(whichButton - 1)
end

-- ===========================================================================

--- 'Create Save Checkpoint' - Create campaign checkpoint
--- with name `Filename` (`Show/Hide` checkpoint message).
---
--- This trigger creates a save file for the map as
--- pops up a "Checkpoint Reached" message. Max of 5.
---
--- Placeholder function for auto save feature.
---
--- **Patch:** 1.32.0.13369.
---
---@see SaveGameCheckpoint use native instead.
---@param mapSaveName string = `"MapSaveName"`. Filename.
---@param doCheckpointHint boolean = `true`. Show/Hide.
function SaveGameCheckPointBJ(mapSaveName, doCheckpointHint)
    SaveGameCheckpoint(mapSaveName, doCheckpointHint)
end

-- ===========================================================================

--- 'Load Game' - Load `Filename` (`Show/Skip` scores).
---
--- **Patch:** 1.07.
---
---@see LoadGame use native instead.
---@param loadFileName string = `"LoadFile.w3z"`. Filename.
---@param doScoreScreen boolean = `false`. Show/Skip.
function LoadGameBJ(loadFileName, doScoreScreen)
    LoadGame(loadFileName, doScoreScreen)
end

-- ===========================================================================

--- 'Save Game And Change Level' - Save game as `Filename`
--- and change level to `Filename` (`Show/Skip` scores).
---
--- **Patch:** 1.07.
---@param saveFileName string = `"SaveFile.w3z"`. Filename.
---@param newLevel string = `"Maps\\MapName.w3x"`. The path of the next level. The path is relative to the Warcraft III folder.
---@param doScoreScreen boolean = `false`. If set to true, the score screen will appear before the user progresses to the next level.
function SaveAndChangeLevelBJ(saveFileName, newLevel, doScoreScreen)
    SaveGame(saveFileName)
    ChangeLevel(newLevel, doScoreScreen)
end

-- ===========================================================================

--- 'Save Game And Load Game' - Save game as `Filename` and load `Filename` (`Show/Skip` scores).
---
--- **Patch:** 1.07.
---@param saveFileName string = `"SaveFile.w3z"`. Filename.
---@param loadFileName string = `"LoadFile.w3z"`. Filename.
---@param doScoreScreen boolean = `false`. Show/Skip.
function SaveAndLoadGameBJ(saveFileName, loadFileName, doScoreScreen)
    SaveGame(saveFileName)
    LoadGame(loadFileName, doScoreScreen)
end

-- ===========================================================================

--- 'Rename Saved-Game Folder' - Rename the `Folder` saved-game folder to `Folder`.
---
--- **Patch:** 1.07.
---
---@see RenameSaveDirectory use native instead.
---@param sourceDirName string Folder.
---@param destDirName string Folder.
---@return boolean
function RenameSaveDirectoryBJ(sourceDirName, destDirName)
    return RenameSaveDirectory(sourceDirName, destDirName)
end

-- ===========================================================================

--- 'Delete Saved-Game Folder' - Delete the `Folder` saved-game folder.
---
--- This deletes the specified saved-game folder and all of its contents.
---
--- **Patch:** 1.07.
---
---@see RemoveSaveDirectory use native instead.
---@param sourceDirName string Folder.
---@return boolean
function RemoveSaveDirectoryBJ(sourceDirName)
    return RemoveSaveDirectory(sourceDirName)
end

-- ===========================================================================

--- 'Copy Saved-Game' - Create a copy of the `Filename` saved-game and name it `Filename`.
---
--- This action only works in response to Game Load and Game
--- Save events, and can only be used up to 16 times per event.
---
--- **Patch:** 1.07.
---
---@see CopySaveGame use native instead.
---@param sourceSaveName string Filename.
---@param destSaveName string Filename.
---@return boolean
function CopySaveGameBJ(sourceSaveName, destSaveName)
    return CopySaveGame(sourceSaveName, destSaveName)
end

-- ***************************************************************************
-- *
-- *  Miscellaneous Utility Functions
-- *
-- ***************************************************************************

-- ===========================================================================

---@see GetStartLocationX
---@param whichPlayer player = `Player(0)`.
---@return number
function GetPlayerStartLocationX(whichPlayer)
    return GetStartLocationX(GetPlayerStartLocation(whichPlayer))
end

-- ===========================================================================

---@see GetStartLocationY
---@param whichPlayer player = `Player(0)`.
---@return number
function GetPlayerStartLocationY(whichPlayer)
    return GetStartLocationY(GetPlayerStartLocation(whichPlayer))
end

-- ===========================================================================

--- 'Player Start Location' - `Player` start location.
---
---@see GetStartLocationLoc
---@see GetPlayerStartLocation
---@param whichPlayer player = `Player(0)`. The player of which to return the starting location.
---@return location
function GetPlayerStartLocationLoc(whichPlayer)
    return GetStartLocationLoc(GetPlayerStartLocation(whichPlayer))
end

-- ===========================================================================

--- 'Center Of Region' - Center of `Region`.
---@param whichRect rect = `GetPlayableMapRect()`. Region.
---@return location
function GetRectCenter(whichRect)
    return Location(GetRectCenterX(whichRect), GetRectCenterY(whichRect))
end

-- ===========================================================================

---@see GetPlayerSlotState
---@param whichPlayer player = `Player(0)`. Player.
---@param whichState playerSlotState
---@return boolean
function IsPlayerSlotState(whichPlayer, whichState)
    return GetPlayerSlotState(whichPlayer) == whichState
end

-- ===========================================================================

---@param seconds number
---@return integer
function GetFadeFromSeconds(seconds)
    if (seconds ~= 0) then
        return 128 / R2I(seconds)
    end
    return 10000
end

-- ===========================================================================

--- **Patch:** 1.24a.
---@param seconds number
---@return number
function GetFadeFromSecondsAsReal(seconds)
    if (seconds ~= 0) then
        return 128.00 / seconds
    end
    return 10000.00
end

-- ===========================================================================

---@param whichPlayer player = `Player(0)`. Player.
---@param whichPlayerState playerState = `PLAYER_STATE_RESOURCE_GOLD`. Property.
---@param delta integer = `1000`. Value.
function AdjustPlayerStateSimpleBJ(whichPlayer, whichPlayerState, delta)
    SetPlayerState(whichPlayer, whichPlayerState, GetPlayerState(whichPlayer, whichPlayerState) + delta)
end

-- ===========================================================================

--- 'Add Property' - Add `Value` to `Player`.`Property`.
---
--- Use a negative number to subtract.
---@param delta integer = `1000`. Value.
---@param whichPlayer player = `Player(0)`. Player.
---@param whichPlayerState playerState = `PLAYER_STATE_RESOURCE_GOLD`. Property.
function AdjustPlayerStateBJ(delta, whichPlayer, whichPlayerState)
    --  If the change was positive, apply the difference to the player's
    --  gathered resources property as well.
    if (delta > 0) then
        if (whichPlayerState == PLAYER_STATE_RESOURCE_GOLD) then
            AdjustPlayerStateSimpleBJ(whichPlayer, PLAYER_STATE_GOLD_GATHERED, delta)
        elseif (whichPlayerState == PLAYER_STATE_RESOURCE_LUMBER) then
            AdjustPlayerStateSimpleBJ(whichPlayer, PLAYER_STATE_LUMBER_GATHERED, delta)
        end
    end

    AdjustPlayerStateSimpleBJ(whichPlayer, whichPlayerState, delta)
end

-- ===========================================================================

--- 'Set Property' - Set `Player`.`Property` to `Value`.
---
---@see SetPlayerState
---@param whichPlayer player = `Player(0)`. Player.
---@param whichPlayerState playerState = `PLAYER_STATE_RESOURCE_GOLD`. Property.
---@param value integer = `750`.
function SetPlayerStateBJ(whichPlayer, whichPlayerState, value)
    local oldValue = GetPlayerState(whichPlayer, whichPlayerState)
    AdjustPlayerStateBJ(value - oldValue, whichPlayer, whichPlayerState)
end

-- ===========================================================================

--- 'Turn Player Flag On/Off' - Turn `Player Flag` `On/Off` for `Player`.
---
---@see SetPlayerState
---@param whichPlayerFlag playerState = `PLAYER_STATE_GIVES_BOUNTY`. Player Flag.
---@param flag boolean = `false`. On/Off.
---@param whichPlayer player = `Player(PLAYER_NEUTRAL_AGGRESSIVE)`. Player.
function SetPlayerFlagBJ(whichPlayerFlag, flag, whichPlayer)
    SetPlayerState(whichPlayer, whichPlayerFlag, IntegerTertiaryOp(flag, 1, 0))
end

-- ===========================================================================

--- 'Divert Player Income (Tax)' - Divert `Rate`% of the `Resource` income of `Player` to `Player`.
---
--- Income lost in this way can be accessed using the 'Player
--- Score' function with 'Gold/Lumber Lost To Tax' values.
---
--- **Patch:** 1.15.
---
---@see SetPlayerTaxRate use native instead.
---@param rate integer = `0`, lim: `[0,100]`.
---@param whichResource playerState = `PLAYER_STATE_RESOURCE_GOLD`. Resource.
---@param sourcePlayer player = `Player(0)`. Player.
---@param otherPlayer player = `Player(1)`. Player.
function SetPlayerTaxRateBJ(rate, whichResource, sourcePlayer, otherPlayer)
    SetPlayerTaxRate(sourcePlayer, otherPlayer, whichResource, rate)
end

-- ===========================================================================

--- 'Player Tax Rate' - Tax rate of `Resource` from `Player` to `Player`.
---
--- The tax rate value is a percentage of total income (0-100).
---
--- **Patch:** 1.15.
---
---@see GetPlayerTaxRate use native instead.
---@param whichResource playerState = `PLAYER_STATE_RESOURCE_GOLD`. Resource.
---@param sourcePlayer player = `Player(0)`. Player.
---@param otherPlayer player = `Player(1)`. Player.
---@return integer
function GetPlayerTaxRateBJ(whichResource, sourcePlayer, otherPlayer)
    return GetPlayerTaxRate(sourcePlayer, otherPlayer, whichResource)
end

-- ===========================================================================

--- 'Player Flag Is On' - `Player Flag` is on for `Player`.
---
---@see GetPlayerState
---@param whichPlayerFlag playerState = `PLAYER_STATE_GIVES_BOUNTY`. Player Flag.
---@param whichPlayer player = `Player(PLAYER_NEUTRAL_AGGRESSIVE)`. Player.
---@return boolean
function IsPlayerFlagSetBJ(whichPlayerFlag, whichPlayer)
    return GetPlayerState(whichPlayer, whichPlayerFlag) == 1
end

-- ===========================================================================

--- 'Add Gold To Gold Mine' - Add `Quantity` gold to `Gold Mine`.
---
--- Use a negative number to subtract.
---
---@see AddResourceAmount use native instead.
---@param delta integer = `5000`. Quantity.
---@param whichUnit unit Gold Mine.
function AddResourceAmountBJ(delta, whichUnit)
    AddResourceAmount(whichUnit, delta)
end

-- ===========================================================================

--- 'Player Number' - Player number of `Player`.
---
--- Player numbers range from 1 to 28.
---
--- returns WorldEdit-type player ID for player (these start with 1; e.g. player red is 1).
---
---@see GetPlayerId for zero-based IDs.
---@see Player for zero-based IDs.
---@param whichPlayer player = `GetTriggerPlayer()`. Target player.
---@return integer
function GetConvertedPlayerId(whichPlayer)
    return GetPlayerId(whichPlayer) + 1
end

-- ===========================================================================

--- 'Convert Player Index To Player' - Player(`Player Index`).
---
--- Player indexes range from 1 to 28.
---
--- **Bug:** In old versions (which?) crashes the game if used with wrong
--- values, that is values greather than 15 or values lower than 0.
---
--- **Note:** Common.j: IDs start from 0, e.g. Player(0) is red, 1 is blue etc. -> `GetPlayerId`
--- Blizzard.j (WorldEdit): IDs start with 1 -> `GetConvertedPlayerId`.
---
---@see Player
---@param convertedPlayerId integer = `1`, lim: `[1,28]`. Player Index.
---@return player
function ConvertedPlayer(convertedPlayerId)
    return Player(convertedPlayerId - 1)
end

-- ===========================================================================

--- 'Width Of Region' - Width of `Region`.
---@param r rect = `GetPlayableMapRect()`. Region.
---@return number
function GetRectWidthBJ(r)
    return GetRectMaxX(r) - GetRectMinX(r)
end

-- ===========================================================================

--- 'Height Of Region' - Height of `Region`.
---@param r rect = `GetPlayableMapRect()`. Region.
---@return number
function GetRectHeightBJ(r)
    return GetRectMaxY(r) - GetRectMinY(r)
end

-- ===========================================================================

--- Replaces a gold mine with a blighted gold mine for the given player.
---
---@see BlightGoldMineForPlayer
---@see CreateBlightedGoldmine
---@param goldMine unit = `GetTriggerUnit()`. Unit.
---@param whichPlayer player = `Player(0)`. The player to create the goldmine for.
---@return unit?
function BlightGoldMineForPlayerBJ(goldMine, whichPlayer)
    local mineX
    local mineY
    local mineGold
    local newMine

    --  Make sure we're replacing a Gold Mine and not some other type of unit.
    if GetUnitTypeId(goldMine) ~= FourCC('ngol') then
        return nil
    end

    --  Save the Gold Mine's properties and remove it.
    mineX = GetUnitX(goldMine)
    mineY = GetUnitY(goldMine)
    mineGold = GetResourceAmount(goldMine)
    RemoveUnit(goldMine)

    --  Create a Haunted Gold Mine to replace the Gold Mine.
    newMine = CreateBlightedGoldmine(whichPlayer, mineX, mineY, bj_UNIT_FACING)
    SetResourceAmount(newMine, mineGold)
    return newMine
end

-- ===========================================================================

--- 'Haunt Gold Mine (Instantly)' - Haunt `Gold Mine` for `Player`.
---
--- This replaces the Gold Mine with a Haunted Gold Mine of equal resources.
---
---@see BlightGoldMineForPlayerBJ
---@param goldMine unit = `GetTriggerUnit()`. Gold Mine.
---@param whichPlayer player = `Player(0)`. Player.
---@return unit
function BlightGoldMineForPlayer(goldMine, whichPlayer)
    bj_lastHauntedGoldMine = BlightGoldMineForPlayerBJ(goldMine, whichPlayer)
    return bj_lastHauntedGoldMine
end

-- ===========================================================================

--- 'Last Haunted Gold Mine' - Last Haunted Gold Mine.
---
--- This is the last Haunted Gold Mine created via a 'Neutral
--- Building - Haunt Gold Mine (Instantly)' trigger action.
---@return unit
function GetLastHauntedGoldMine()
    return bj_lastHauntedGoldMine
end

-- ===========================================================================

--- 'Point Is Blighted' - `Point` is blighted.
---
--- **Patch:** 1.13.
---
---@see IsPointBlighted
---@param where location = `GetRectCenter`. Point.
---@return boolean
function IsPointBlightedBJ(where)
    return IsPointBlighted(GetLocationX(where), GetLocationY(where))
end

-- ===========================================================================

--- **Bug:** Visual bug (tested v1.32.10): if you create two units of the same type (Normal and
--- Colored) and set Colored's color to a different color, then clicking between the two units will
--- not change the portrait color. The portrait will only update correctly if you deselect the unit.
---
--- **Note:** If the unit has a special effect attached,
--- the new tinting is applied to the effect's model too.
---
---@see SetUnitColor
function SetPlayerColorBJEnum()
    SetUnitColor(GetEnumUnit(), bj_setPlayerTargetColor)
end

-- ===========================================================================

--- 'Change Color' - Change color of `Player` to `Color`,
--- `Changing/Retaining color` of existing units.
---
---@see SetPlayerColor
---@param whichPlayer player = `Player(0)`. Player.
---@param color playerColor = `PLAYER_COLOR_RED`.
---@param changeExisting boolean = `true`. Changing/Retaining color.
function SetPlayerColorBJ(whichPlayer, color, changeExisting)
    local g

    SetPlayerColor(whichPlayer, color)
    if changeExisting then
        bj_setPlayerTargetColor = color
        g = CreateGroup()
        GroupEnumUnitsOfPlayer(g, whichPlayer, nil)
        ForGroup(g, SetPlayerColorBJEnum)
        DestroyGroup(g)
    end
end

-- ===========================================================================

--- 'Set Training/Construction Availability Of Unit' - Make `Unit-Type`
--- `Available/Unavailable` for training/construction by `Player`.
---
--- This determines whether or not a type of unit can be trained or constructed by a player.
---@param unitId integer = `FourCC 'hfoo'`. Unit-Type.
---@param allowed boolean = `true`. Available/Unavailable.
---@param whichPlayer player = `Player(0)`. Player.
function SetPlayerUnitAvailableBJ(unitId, allowed, whichPlayer)
    if allowed then
        SetPlayerTechMaxAllowed(whichPlayer, unitId, -1)
    else
        SetPlayerTechMaxAllowed(whichPlayer, unitId, 0)
    end
end

-- ===========================================================================

--- 'Lock Game Speed' - Lock the game speed.
---
--- This prevents the game speed from being modified. Not even
--- triggers can modify the game speed when it is locked.
---
---@see SetMapFlag
function LockGameSpeedBJ()
    SetMapFlag(MAP_LOCK_SPEED, true)
end

-- ===========================================================================

--- 'Unlock Game Speed' - Unlock the game speed.
---
--- This allows the game speed to be modified again after a 'Game - Lock Game Speed' action is used.
function UnlockGameSpeedBJ()
    SetMapFlag(MAP_LOCK_SPEED, false)
end

-- ===========================================================================

--- 'Issue Order Targeting A Unit' - Order `Unit` to `Order` `Unit`.
---
---@see IssueTargetOrder use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param order string = `"attack"`.
---@param targetWidget widget Unit.
---@return boolean
function IssueTargetOrderBJ(whichUnit, order, targetWidget)
    return IssueTargetOrder(whichUnit, order, targetWidget)
end

-- ===========================================================================

--- 'Issue Order Targeting A Point' - Order `Unit` to `Order` `Point`.
---
---@see IssuePointOrderLoc use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param order string = `"move"`.
---@param whichLocation location = `GetRectCenter`. Point.
---@return boolean
function IssuePointOrderLocBJ(whichUnit, order, whichLocation)
    return IssuePointOrderLoc(whichUnit, order, whichLocation)
end

-- ===========================================================================

--- 'Issue Order Targeting A Destructible' - Order `Unit` to `Order` `Destructible`.
---
--- Two distinct trigger actions can't share the same function name, so
--- this dummy function simply mimics the behavior of an existing call.
---
---@see IssueTargetOrder use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param order string = `"harvest"`.
---@param targetWidget widget Destructible.
---@return boolean
function IssueTargetDestructableOrder(whichUnit, order, targetWidget)
    return IssueTargetOrder(whichUnit, order, targetWidget)
end

-- ===========================================================================

--- 'Issue Order Targeting An Item' - Order `Unit` to `Order` `Item`.
---
--- **Patch:** 1.15.
---
---@see IssueTargetOrder use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param order string = `"smart"`.
---@param targetWidget widget Item.
---@return boolean
function IssueTargetItemOrder(whichUnit, order, targetWidget)
    return IssueTargetOrder(whichUnit, order, targetWidget)
end

-- ===========================================================================

--- 'Issue Order With No Target' - Order `Unit` to `Order`.
---
---@see IssueImmediateOrder use native instead.
---@param whichUnit unit Unit.
---@param order string = `"stop"`.
---@return boolean
function IssueImmediateOrderBJ(whichUnit, order)
    return IssueImmediateOrder(whichUnit, order)
end

-- ===========================================================================

--- 'Issue Order Targeting A Unit' - Order `Unit Group` to `Order` `Unit`.
---
--- This will issue an order to at most 12 units from the specified
--- unit group. Note that 'Right-Click' orders issued this way do
--- not always behave as they do when issued to units in-game.
---
---@see GroupTargetOrder use native instead.
---@param whichGroup group = `GetUnitsInRectAll`. Unit Group.
---@param order string = `"attack"`.
---@param targetWidget widget Unit.
---@return boolean
function GroupTargetOrderBJ(whichGroup, order, targetWidget)
    return GroupTargetOrder(whichGroup, order, targetWidget)
end

-- ===========================================================================

--- 'Issue Order Targeting A Point' - Order `Unit Group` to `Order` `Point`.
---
--- This will issue an order to at most 12 units from the specified unit group.
---
---@see GroupPointOrderLoc use native instead.
---@param whichGroup group = `GetUnitsInRectAll`. Unit Group.
---@param order string = `"move"`.
---@param whichLocation location = `GetRectCenter`. Point.
---@return boolean
function GroupPointOrderLocBJ(whichGroup, order, whichLocation)
    return GroupPointOrderLoc(whichGroup, order, whichLocation)
end

-- ===========================================================================

--- 'Issue Order With No Target' - Order `Unit Group` to `Order`.
---
--- This will issue an order to at most 12 units from the specified unit group.
---
---@see GroupImmediateOrder use native instead.
---@param whichGroup group = `GetUnitsInRectAll`. Unit Group.
---@param order string = `"stop"`.
---@return boolean
function GroupImmediateOrderBJ(whichGroup, order)
    return GroupImmediateOrder(whichGroup, order)
end

-- ===========================================================================

--- 'Issue Order Targeting A Destructible' - Order `Unit Group` to `Order` `Destructible`.
---
--- This will issue an order to at most 12 units from the specified unit group.
---
--- Two distinct trigger actions can't share the same function name, so
--- this dummy function simply mimics the behavior of an existing call.
---
---@see GroupTargetOrder use native instead.
---@param whichGroup group = `GetUnitsInRectAll`. Unit Group.
---@param order string = `"harvest"`.
---@param targetWidget widget Destructible.
---@return boolean
function GroupTargetDestructableOrder(whichGroup, order, targetWidget)
    return GroupTargetOrder(whichGroup, order, targetWidget)
end

-- ===========================================================================

--- 'Issue Order Targeting An Item' - Order `Unit Group` to `Order` `Item`.
---
--- This will issue an order to at most 12 units from the specified unit group.
---
--- **Patch:** 1.15.
---
---@see GroupTargetOrder use native instead.
---@param whichGroup group = `GetUnitsInRectAll`. Unit Group.
---@param order string = `"attack"`.
---@param targetWidget widget Item.
---@return boolean
function GroupTargetItemOrder(whichGroup, order, targetWidget)
    return GroupTargetOrder(whichGroup, order, targetWidget)
end

-- ===========================================================================

--- 'Dying Destructible' - Dying destructible.
---
--- When responding to a 'Destructible Dies' event, this refers to the destructible that is dying.
---
---@see GetTriggerDestructable use native instead.
---@return destructable
function GetDyingDestructable()
    return GetTriggerDestructable()
end

-- ===========================================================================

--- 'Set Rally-Point To Point' - Set Rally-Point for `Unit` to `Point`.
---
--- Rally point setting.
---
--- **Patch:** 1.13.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param targPos location = `GetRectCenter`. Point.
function SetUnitRallyPoint(whichUnit, targPos)
    IssuePointOrderLocBJ(whichUnit, "setrally", targPos)
end

-- ===========================================================================

--- 'Set Rally-Point To Unit' - Set Rally-Point for `Unit` to `Unit`.
---
--- **Patch:** 1.13.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param targUnit unit Unit.
function SetUnitRallyUnit(whichUnit, targUnit)
    IssueTargetOrder(whichUnit, "setrally", targUnit)
end

-- ===========================================================================

--- 'Set Rally-Point To Destructible' - Set Rally-Point for `Unit` to `Destructible`.
---
--- **Patch:** 1.13.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param targDest destructable Destructible.
function SetUnitRallyDestructable(whichUnit, targDest)
    IssueTargetOrder(whichUnit, "setrally", targDest)
end

-- ===========================================================================

--- Utility function for use by editor-generated item drop table triggers.
--- This function is added as an action to all destructable drop triggers,
--- so that a widget drop may be differentiated from a unit drop.
---
--- **Patch:** 1.07.
---
---@see GetTriggerWidget use native instead.
function SaveDyingWidget()
    bj_lastDyingWidget = GetTriggerWidget()
end

-- ===========================================================================

--- 'Create/Remove Blight Region' - `Create/Remove` Blight for `Player` across `Region`.
---
---@see SetBlightRect use native instead.
---@param addBlight boolean = `true`. Create/Remove.
---@param whichPlayer player = `Player(0)`. Player.
---@param r rect = `GetPlayableMapRect()`. Region.
function SetBlightRectBJ(addBlight, whichPlayer, r)
    SetBlightRect(whichPlayer, r, addBlight)
end

-- ===========================================================================

--- 'Create/Remove Blight Circle' - `Create/Remove` Blight
--- for `Player` from `Point` to a radius of `Radius`.
---
---@see SetBlightLoc use native instead.
---@param addBlight boolean = `true`. Create/Remove.
---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetRectCenter`. Point.
---@param radius number = `512`, lim: `[0,)`.
function SetBlightRadiusLocBJ(addBlight, whichPlayer, loc, radius)
    SetBlightLoc(whichPlayer, loc, radius, addBlight)
end

-- ===========================================================================

--- 'Ability Name' - Name of `Ability`.
---
--- **Patch:** 1.13.
---
---@see GetObjectName use native instead.
---@param abilcode integer Ability.
---@return string
function GetAbilityName(abilcode)
    return GetObjectName(abilcode)
end

-- ***************************************************************************
-- *
-- *  Melee Template Visibility Settings
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Use Melee Time Of Day' - Use melee time of day (for all players).
---
--- **Note:** It is called directly by the default "Melee Initialization" trigger.
function MeleeStartingVisibility()
    --  Start by setting the ToD.
    SetFloatGameState(GAME_STATE_TIME_OF_DAY, bj_MELEE_STARTING_TOD)

    --  call FogMaskEnable(true)
    --  call FogEnable(true)
end

-- ***************************************************************************
-- *
-- *  Melee Template Starting Resources
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Set Starting Resources' - Set starting resources (for all players).
---
--- **Note:** It is called directly by the default "Melee Initialization" trigger.
---
--- **Note:** handle `v` is not nulled at the end, but it doesn't matter for
--- Jass leaks, because the version handle is constant and always reused.
function MeleeStartingResources()
    local index
    local indexPlayer
    local v
    local startingGold
    local startingLumber

    v = VersionGet()
    if (v == VERSION_REIGN_OF_CHAOS) then
        startingGold = bj_MELEE_STARTING_GOLD_V0
        startingLumber = bj_MELEE_STARTING_LUMBER_V0
    else
        startingGold = bj_MELEE_STARTING_GOLD_V1
        startingLumber = bj_MELEE_STARTING_LUMBER_V1
    end

    --  Set each player's starting resources.
    index = 0
    while true do
        indexPlayer = Player(index)
        if (GetPlayerSlotState(indexPlayer) == PLAYER_SLOT_STATE_PLAYING) then
            SetPlayerState(indexPlayer, PLAYER_STATE_RESOURCE_GOLD, startingGold)
            SetPlayerState(indexPlayer, PLAYER_STATE_RESOURCE_LUMBER, startingLumber)
        end

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end
end

-- ***************************************************************************
-- *
-- *  Melee Template Hero Limit
-- *
-- ***************************************************************************

-- ===========================================================================

---@param whichPlayer player = `Player(0)`.
---@param techId integer = `FourCC 'hfoo'`.
---@param limit integer = `bj_MELEE_HERO_TYPE_LIMIT`, lim: `[-1,)`.
function ReducePlayerTechMaxAllowed(whichPlayer, techId, limit)
    local oldMax = GetPlayerTechMaxAllowed(whichPlayer, techId)

    --  A value of -1 is used to indicate no limit, so check for that as well.
    if (oldMax < 0 or oldMax > limit) then
        SetPlayerTechMaxAllowed(whichPlayer, techId, limit)
    end
end

-- ===========================================================================

--- 'Hero Limits' - Limit Heroes to 1 per Hero-type (for all players).
---
--- **Note:** It is called directly by the default "Melee Initialization" trigger.
function MeleeStartingHeroLimit()
    local index

    index = 0
    while true do
        --  max heroes per player
        SetPlayerMaxHeroesAllowed(bj_MELEE_HERO_LIMIT, Player(index))

        --  each player is restricted to a limit per hero type as well
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Hamg'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Hmkg'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Hpal'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Hblm'), bj_MELEE_HERO_TYPE_LIMIT)

        ReducePlayerTechMaxAllowed(Player(index), FourCC('Obla'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Ofar'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Otch'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Oshd'), bj_MELEE_HERO_TYPE_LIMIT)

        ReducePlayerTechMaxAllowed(Player(index), FourCC('Edem'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Ekee'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Emoo'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Ewar'), bj_MELEE_HERO_TYPE_LIMIT)

        ReducePlayerTechMaxAllowed(Player(index), FourCC('Udea'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Udre'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Ulic'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Ucrl'), bj_MELEE_HERO_TYPE_LIMIT)

        ReducePlayerTechMaxAllowed(Player(index), FourCC('Npbm'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Nbrn'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Nngs'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Nplh'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Nbst'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Nalc'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Ntin'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Nfir'), bj_MELEE_HERO_TYPE_LIMIT)
        ReducePlayerTechMaxAllowed(Player(index), FourCC('Npal'), bj_MELEE_HERO_TYPE_LIMIT)

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end
end

-- ***************************************************************************
-- *
-- *  Melee Template Granted Hero Items
-- *
-- ***************************************************************************

-- ===========================================================================

--- **Note:** This native returns a boolean, which when typecasted to
--- integer might be greater than 1. It's probably implemented via a bitset.
---
--- **Note:** In past patches this native bugged when used in `conditionfunc`s.
--- The fix back then was to compare with true (`==true`). I cannot reproduce
--- the faulty behaviour in patch 1.27 so this is only a note.
---
---@see IsUnitType
---@return boolean
function MeleeTrainedUnitIsHeroBJFilter()
    return IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO)
end

-- ===========================================================================

--- The first N heroes trained or hired for each player start off with a
--- standard set of items.  This is currently:
--- - 1x Scroll of Town Portal
---
---@see MeleeGrantItemsToHiredHero
---@see MeleeGrantItemsToTrainedHero
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
function MeleeGrantItemsToHero(whichUnit)
    local owner = GetPlayerId(GetOwningPlayer(whichUnit))

    --  If we haven't twinked N heroes for this player yet, twink away.
    if (bj_meleeTwinkedHeroes[owner] < bj_MELEE_MAX_TWINKED_HEROES) then
        UnitAddItemById(whichUnit, FourCC('stwp'))
        bj_meleeTwinkedHeroes[owner] = bj_meleeTwinkedHeroes[owner] + 1
    end
end

-- ===========================================================================

---@see MeleeGrantItemsToHero
function MeleeGrantItemsToTrainedHero()
    MeleeGrantItemsToHero(GetTrainedUnit())
end

-- ===========================================================================

--- **Patch:** 1.07.
---
---@see MeleeGrantItemsToHero
function MeleeGrantItemsToHiredHero()
    MeleeGrantItemsToHero(GetSoldUnit())
end

-- ===========================================================================

--- 'Hero Starting Items' - Give trained Heroes a Scroll of Town Portal (for all players).
---
--- **Note:** It is called directly by the default "Melee Initialization" trigger.
function MeleeGrantHeroItems()
    local index
    local trig

    --  Initialize the twinked hero counts.
    index = 0
    while true do
        bj_meleeTwinkedHeroes[index] = 0

        index = index + 1
        if index == bj_MAX_PLAYER_SLOTS then break end
    end

    --  Register for an event whenever a hero is trained, so that we can give
    --  him/her their starting items.
    index = 0
    while true do
        trig = CreateTrigger()
        TriggerRegisterPlayerUnitEvent(trig, Player(index), EVENT_PLAYER_UNIT_TRAIN_FINISH,
            filterMeleeTrainedUnitIsHeroBJ)
        TriggerAddAction(trig, MeleeGrantItemsToTrainedHero)

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end

    --  Register for an event whenever a neutral hero is hired, so that we
    --  can give him/her their starting items.
    trig = CreateTrigger()
    TriggerRegisterPlayerUnitEvent(trig, Player(PLAYER_NEUTRAL_PASSIVE), EVENT_PLAYER_UNIT_SELL,
        filterMeleeTrainedUnitIsHeroBJ)
    TriggerAddAction(trig, MeleeGrantItemsToHiredHero)

    --  Flag that we are giving starting items to heroes, so that the melee
    --  starting units code can create them as necessary.
    bj_meleeGrantHeroItems = true
end

-- ***************************************************************************
-- *
-- *  Melee Template Clear Start Locations
-- *
-- ***************************************************************************

-- ===========================================================================

--- **Note:** It is called directly by the default "Melee Initialization" trigger.
function MeleeClearExcessUnit()
    local theUnit = GetEnumUnit()
    local owner = GetPlayerId(GetOwningPlayer(theUnit))

    if (owner == PLAYER_NEUTRAL_AGGRESSIVE) then
        --  Remove any Neutral Hostile units from the area.
        RemoveUnit(GetEnumUnit())
    elseif (owner == PLAYER_NEUTRAL_PASSIVE) then
        --  Remove non-structure Neutral Passive units from the area.
        if not IsUnitType(theUnit, UNIT_TYPE_STRUCTURE) then
            RemoveUnit(GetEnumUnit())
        end
    end
end

-- ===========================================================================

---@param x number X map coordinate.
---@param y number Y map coordinate.
---@param range number = `bj_MELEE_CLEAR_UNITS_RADIUS`. Radius in map units.
function MeleeClearNearbyUnits(x, y, range)
    local nearbyUnits

    nearbyUnits = CreateGroup()
    GroupEnumUnitsInRange(nearbyUnits, x, y, range, nil)
    ForGroup(nearbyUnits, MeleeClearExcessUnit)
    DestroyGroup(nearbyUnits)
end

-- ===========================================================================

--- 'Remove Excess Units' - Remove creeps and critters from used start locations (for all players).
---
--- Removes all Neutral Hostile units and non-building Neutral Passive
--- units within a radius of 1024 around each used start location.
function MeleeClearExcessUnits()
    local index
    local locX
    local locY
    local indexPlayer

    index = 0
    while true do
        indexPlayer = Player(index)

        --  If the player slot is being used, clear any nearby creeps.
        if (GetPlayerSlotState(indexPlayer) == PLAYER_SLOT_STATE_PLAYING) then
            locX = GetStartLocationX(GetPlayerStartLocation(indexPlayer))
            locY = GetStartLocationY(GetPlayerStartLocation(indexPlayer))

            MeleeClearNearbyUnits(locX, locY, bj_MELEE_CLEAR_UNITS_RADIUS)
        end

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end
end

-- ***************************************************************************
-- *
-- *  Melee Template Starting Units
-- *
-- ***************************************************************************

-- ===========================================================================

function MeleeEnumFindNearestMine()
    local enumUnit = GetEnumUnit()
    local dist
    local unitLoc

    if (GetUnitTypeId(enumUnit) == FourCC('ngol')) then
        unitLoc = GetUnitLoc(enumUnit)
        dist = DistanceBetweenPoints(unitLoc, bj_meleeNearestMineToLoc)
        RemoveLocation(unitLoc)

        --  If this is our first mine, or the closest thusfar, use it instead.
        if (bj_meleeNearestMineDist < 0) or (dist < bj_meleeNearestMineDist) then
            bj_meleeNearestMine = enumUnit
            bj_meleeNearestMineDist = dist
        end
    end
end

-- ===========================================================================

---@param src location = `GetRectCenter`. Point.
---@param range number = `bj_MELEE_MINE_SEARCH_RADIUS`, lim: `[0,)`. Radius in map units.
---@return unit?
function MeleeFindNearestMine(src, range)
    local nearbyMines

    bj_meleeNearestMine = nil
    bj_meleeNearestMineDist = -1
    bj_meleeNearestMineToLoc = src

    nearbyMines = CreateGroup()
    GroupEnumUnitsInRangeOfLoc(nearbyMines, src, range, nil)
    ForGroup(nearbyMines, MeleeEnumFindNearestMine)
    DestroyGroup(nearbyMines)

    return bj_meleeNearestMine
end

-- ===========================================================================

--- **Note:** It does not touch the passed `loc`
--- location, you must remove it manually to avoid leaks.
---
--- **Note:** handle `v` is not nulled at the end, but it doesn't matter for
--- Jass leaks, because the version handle is constant and always reused.
---@param p player = `Player(0)`. Player.
---@param id1 integer
---@param id2 integer
---@param id3 integer
---@param id4 integer
---@param loc location = `GetRectCenter`.
---@return unit?
function MeleeRandomHeroLoc(p, id1, id2, id3, id4, loc)
    local hero = nil
    local roll
    local pick
    local v

    --  The selection of heroes is dependant on the game version.
    v = VersionGet()
    if (v == VERSION_REIGN_OF_CHAOS) then
        roll = GetRandomInt(1, 3)
    else
        roll = GetRandomInt(1, 4)
    end

    --  Translate the roll into a unitid.
    if roll == 1 then
        pick = id1
    elseif roll == 2 then
        pick = id2
    elseif roll == 3 then
        pick = id3
    elseif roll == 4 then
        pick = id4
    else
        --  Unrecognized id index - pick the first hero in the list.
        pick = id1
    end

    --  Create the hero.
    hero = CreateUnitAtLoc(p, pick, loc, bj_UNIT_FACING)
    if bj_meleeGrantHeroItems then
        MeleeGrantItemsToHero(hero)
    end
    return hero
end

-- ===========================================================================

--- Returns a location which is (distance) away from (src) in the direction of (targ).
---
--- **Note:** It returns a new location, does not remove or alter location passed as `src` or
--- `targ`. It means you must call `RemoveLocation` yourself after calling this function.
---@param src location = `GetRectCenter`. Point.
---@param targ location = `GetRectCenter`. Point.
---@param distance number
---@param deltaAngle number
---@return location
function MeleeGetProjectedLoc(src, targ, distance, deltaAngle)
    local srcX = GetLocationX(src)
    local srcY = GetLocationY(src)
    local direction = Atan2(GetLocationY(targ) - srcY, GetLocationX(targ) - srcX) + deltaAngle
    return Location(srcX + distance * Cos(direction), srcY + distance * Sin(direction))
end

-- ===========================================================================

--- It's the typical math.clamp. Returns `val` if it's within the bounds, else min/maxVal.
---
--- `minVal` must be less than or equal <= `maxVal`.
---@param val number
---@param minVal number
---@param maxVal number
---@return number
function MeleeGetNearestValueWithin(val, minVal, maxVal)
    if (val < minVal) then
        return minVal
    elseif (val > maxVal) then
        return maxVal
    else
        return val
    end
end

-- ===========================================================================

--- **Note:** It returns a new location, does not remove or alter location passed as `src`. It means
--- you must call `RemoveLocation` yourself after calling this function.
---@param src location = `GetRectCenter`. Point.
---@param r rect = `GetPlayableMapRect()`. Region.
---@return location
function MeleeGetLocWithinRect(src, r)
    local withinX = MeleeGetNearestValueWithin(GetLocationX(src), GetRectMinX(r), GetRectMaxX(r))
    local withinY = MeleeGetNearestValueWithin(GetLocationY(src), GetRectMinY(r), GetRectMaxY(r))
    return Location(withinX, withinY)
end

-- ===========================================================================

--- Starting Units for Human Players
--- - 1 Town Hall, placed at start location
--- - 5 Peasants, placed between start location and nearest gold mine
---
--- Uncleared handle variables:
---
--- 1. `nearestMine`
--- 2. `nearMineLoc`
--- 3. `heroLoc`
--- 4. `townHall`
---
--- In Jass you must set local variables that hold agents (or any child type)
--- to `null` at the end of functions to avoid reference counter leaks.
---
--- Objects not removed (e.g. RemoveLocation):
---
--- 1. Loc, Loc `nearMineLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine)`
--- 2. Loc, Loc `heroLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine)`
--- 3. Loc `heroLoc = Location(peonX, peonY - 2.00 * unitSpacing)`
---
--- **Bug:** Leaks.
---@param whichPlayer player = `Player(0)`. Player.
---@param startLoc location = `GetRectCenter`. Point.
---@param doHeroes boolean = `true`. Include/Exclude.
---@param doCamera boolean = `true`.
---@param doPreload boolean = `true`.
function MeleeStartingUnitsHuman(whichPlayer, startLoc, doHeroes, doCamera, doPreload)
    local useRandomHero = IsMapFlagSet(MAP_RANDOM_HERO)
    local unitSpacing = 64.00
    local nearestMine
    local nearMineLoc
    local heroLoc
    local peonX
    local peonY
    local townHall = nil

    if (doPreload) then
        Preloader("scripts\\HumanMelee.pld")
    end

    nearestMine = MeleeFindNearestMine(startLoc, bj_MELEE_MINE_SEARCH_RADIUS)
    if (nearestMine ~= nil) then
        --  Spawn Town Hall at the start location.
        townHall = CreateUnitAtLoc(whichPlayer, FourCC('htow'), startLoc, bj_UNIT_FACING)

        --  Spawn Peasants near the mine.
        nearMineLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 320, 0)
        peonX = GetLocationX(nearMineLoc)
        peonY = GetLocationY(nearMineLoc)
        CreateUnit(whichPlayer, FourCC('hpea'), peonX + 0.00 * unitSpacing, peonY + 1.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('hpea'), peonX + 1.00 * unitSpacing, peonY + 0.15 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('hpea'), peonX - 1.00 * unitSpacing, peonY + 0.15 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('hpea'), peonX + 0.60 * unitSpacing, peonY - 1.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('hpea'), peonX - 0.60 * unitSpacing, peonY - 1.00 * unitSpacing, bj_UNIT_FACING)

        --  Set random hero spawn point to be off to the side of the start location.
        heroLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 384, 45)
    else
        --  Spawn Town Hall at the start location.
        townHall = CreateUnitAtLoc(whichPlayer, FourCC('htow'), startLoc, bj_UNIT_FACING)

        --  Spawn Peasants directly south of the town hall.
        peonX = GetLocationX(startLoc)
        peonY = GetLocationY(startLoc) - 224.00
        CreateUnit(whichPlayer, FourCC('hpea'), peonX + 2.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('hpea'), peonX + 1.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('hpea'), peonX + 0.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('hpea'), peonX - 1.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('hpea'), peonX - 2.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)

        --  Set random hero spawn point to be just south of the start location.
        heroLoc = Location(peonX, peonY - 2.00 * unitSpacing)
    end

    if (townHall ~= nil) then
        UnitAddAbilityBJ(FourCC('Amic'), townHall)
        UnitMakeAbilityPermanentBJ(true, FourCC('Amic'), townHall)
    end

    if (doHeroes) then
        --  If the "Random Hero" option is set, start the player with a random hero.
        --  Otherwise, give them a "free hero" token.
        if useRandomHero then
            MeleeRandomHeroLoc(whichPlayer, FourCC('Hamg'), FourCC('Hmkg'), FourCC('Hpal'), FourCC('Hblm'), heroLoc)
        else
            SetPlayerState(whichPlayer, PLAYER_STATE_RESOURCE_HERO_TOKENS, bj_MELEE_STARTING_HERO_TOKENS)
        end
    end

    if (doCamera) then
        --  Center the camera on the initial Peasants.
        SetCameraPositionForPlayer(whichPlayer, peonX, peonY)
        SetCameraQuickPositionForPlayer(whichPlayer, peonX, peonY)
    end
end

-- ===========================================================================

--- Starting Units for Orc Players
--- - 1 Great Hall, placed at start location
--- - 5 Peons, placed between start location and nearest gold mine
---
--- Uncleared handle variables:
---
--- 1. `nearestMine`
--- 2. `nearMineLoc`
--- 3. `heroLoc`
---
--- In Jass you must set local variables that hold agents (or any child type)
--- to `null` at the end of functions to avoid reference counter leaks.
---
--- Objects not removed (e.g. RemoveLocation):
---
--- 1. Loc, Loc `nearMineLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine)`
--- 2. Loc, Loc `heroLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine)`
--- 3. Loc `heroLoc = Location(peonX, peonY - 2.00 * unitSpacing)`
---
--- **Bug:** Leaks.
---@param whichPlayer player = `Player(0)`. Player.
---@param startLoc location = `GetRectCenter`. Point.
---@param doHeroes boolean = `true`. Include/Exclude.
---@param doCamera boolean = `true`.
---@param doPreload boolean = `true`.
function MeleeStartingUnitsOrc(whichPlayer, startLoc, doHeroes, doCamera, doPreload)
    local useRandomHero = IsMapFlagSet(MAP_RANDOM_HERO)
    local unitSpacing = 64.00
    local nearestMine
    local nearMineLoc
    local heroLoc
    local peonX
    local peonY

    if (doPreload) then
        Preloader("scripts\\OrcMelee.pld")
    end

    nearestMine = MeleeFindNearestMine(startLoc, bj_MELEE_MINE_SEARCH_RADIUS)
    if (nearestMine ~= nil) then
        --  Spawn Great Hall at the start location.
        CreateUnitAtLoc(whichPlayer, FourCC('ogre'), startLoc, bj_UNIT_FACING)

        --  Spawn Peons near the mine.
        nearMineLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 320, 0)
        peonX = GetLocationX(nearMineLoc)
        peonY = GetLocationY(nearMineLoc)
        CreateUnit(whichPlayer, FourCC('opeo'), peonX + 0.00 * unitSpacing, peonY + 1.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('opeo'), peonX + 1.00 * unitSpacing, peonY + 0.15 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('opeo'), peonX - 1.00 * unitSpacing, peonY + 0.15 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('opeo'), peonX + 0.60 * unitSpacing, peonY - 1.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('opeo'), peonX - 0.60 * unitSpacing, peonY - 1.00 * unitSpacing, bj_UNIT_FACING)

        --  Set random hero spawn point to be off to the side of the start location.
        heroLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 384, 45)
    else
        --  Spawn Great Hall at the start location.
        CreateUnitAtLoc(whichPlayer, FourCC('ogre'), startLoc, bj_UNIT_FACING)

        --  Spawn Peons directly south of the town hall.
        peonX = GetLocationX(startLoc)
        peonY = GetLocationY(startLoc) - 224.00
        CreateUnit(whichPlayer, FourCC('opeo'), peonX + 2.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('opeo'), peonX + 1.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('opeo'), peonX + 0.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('opeo'), peonX - 1.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('opeo'), peonX - 2.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)

        --  Set random hero spawn point to be just south of the start location.
        heroLoc = Location(peonX, peonY - 2.00 * unitSpacing)
    end

    if (doHeroes) then
        --  If the "Random Hero" option is set, start the player with a random hero.
        --  Otherwise, give them a "free hero" token.
        if useRandomHero then
            MeleeRandomHeroLoc(whichPlayer, FourCC('Obla'), FourCC('Ofar'), FourCC('Otch'), FourCC('Oshd'), heroLoc)
        else
            SetPlayerState(whichPlayer, PLAYER_STATE_RESOURCE_HERO_TOKENS, bj_MELEE_STARTING_HERO_TOKENS)
        end
    end

    if (doCamera) then
        --  Center the camera on the initial Peons.
        SetCameraPositionForPlayer(whichPlayer, peonX, peonY)
        SetCameraQuickPositionForPlayer(whichPlayer, peonX, peonY)
    end
end

-- ===========================================================================

--- Starting Units for Undead Players
--- - 1 Necropolis, placed at start location
--- - 1 Haunted Gold Mine, placed on nearest gold mine
--- - 3 Acolytes, placed between start location and nearest gold mine
--- - 1 Ghoul, placed between start location and nearest gold mine
--- - Blight, centered on nearest gold mine, spread across a "large area"
---
--- Uncleared handle variables:
---
--- 1. `nearestMine`
--- 2. `nearMineLoc`
--- 3. `nearTownLoc`
--- 4. `heroLoc`
---
--- In Jass you must set local variables that hold agents (or any child type)
--- to `null` at the end of functions to avoid reference counter leaks.
---
--- Objects not removed (e.g. RemoveLocation):
---
--- 1. Loc, Loc `nearTownLoc = MeleeGetProjectedLoc(startLoc, GetUnitLoc(nearestMine)`
--- 2. Loc, Loc `nearMineLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine)`
--- 3. Loc, Loc `heroLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine)`
--- 4. Loc, Loc `heroLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine)`
--- 5. Loc `heroLoc = Location(peonX, peonY - 2.00 * unitSpacing)`
---
--- **Bug:** Leaks.
---@param whichPlayer player = `Player(0)`. Player.
---@param startLoc location = `GetRectCenter`. Point.
---@param doHeroes boolean = `true`. Include/Exclude.
---@param doCamera boolean = `true`.
---@param doPreload boolean = `true`.
function MeleeStartingUnitsUndead(whichPlayer, startLoc, doHeroes, doCamera, doPreload)
    local useRandomHero = IsMapFlagSet(MAP_RANDOM_HERO)
    local unitSpacing = 64.00
    local nearestMine
    local nearMineLoc
    local nearTownLoc
    local heroLoc
    local peonX
    local peonY
    local ghoulX
    local ghoulY

    if (doPreload) then
        Preloader("scripts\\UndeadMelee.pld")
    end

    nearestMine = MeleeFindNearestMine(startLoc, bj_MELEE_MINE_SEARCH_RADIUS)
    if (nearestMine ~= nil) then
        --  Spawn Necropolis at the start location.
        CreateUnitAtLoc(whichPlayer, FourCC('unpl'), startLoc, bj_UNIT_FACING)

        --  Replace the nearest gold mine with a blighted version.
        nearestMine = BlightGoldMineForPlayerBJ(nearestMine, whichPlayer)

        --  Spawn Ghoul near the Necropolis.
        nearTownLoc = MeleeGetProjectedLoc(startLoc, GetUnitLoc(nearestMine), 288, 0)
        ghoulX = GetLocationX(nearTownLoc)
        ghoulY = GetLocationY(nearTownLoc)
        bj_ghoul[GetPlayerId(whichPlayer)] = CreateUnit(whichPlayer, FourCC('ugho'), ghoulX + 0.00 * unitSpacing,
            ghoulY + 0.00 * unitSpacing, bj_UNIT_FACING)

        --  Spawn Acolytes near the mine.
        nearMineLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 320, 0)
        peonX = GetLocationX(nearMineLoc)
        peonY = GetLocationY(nearMineLoc)
        CreateUnit(whichPlayer, FourCC('uaco'), peonX + 0.00 * unitSpacing, peonY + 0.50 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('uaco'), peonX + 0.65 * unitSpacing, peonY - 0.50 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('uaco'), peonX - 0.65 * unitSpacing, peonY - 0.50 * unitSpacing, bj_UNIT_FACING)

        --  Create a patch of blight around the gold mine.
        SetBlightLoc(whichPlayer, nearMineLoc, 768, true)

        --  Set random hero spawn point to be off to the side of the start location.
        heroLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 384, 45)
    else
        --  Spawn Necropolis at the start location.
        CreateUnitAtLoc(whichPlayer, FourCC('unpl'), startLoc, bj_UNIT_FACING)

        --  Spawn Acolytes and Ghoul directly south of the Necropolis.
        peonX = GetLocationX(startLoc)
        peonY = GetLocationY(startLoc) - 224.00
        CreateUnit(whichPlayer, FourCC('uaco'), peonX - 1.50 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('uaco'), peonX - 0.50 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('uaco'), peonX + 0.50 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('ugho'), peonX + 1.50 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)

        --  Create a patch of blight around the start location.
        SetBlightLoc(whichPlayer, startLoc, 768, true)

        --  Set random hero spawn point to be just south of the start location.
        heroLoc = Location(peonX, peonY - 2.00 * unitSpacing)
    end

    if (doHeroes) then
        --  If the "Random Hero" option is set, start the player with a random hero.
        --  Otherwise, give them a "free hero" token.
        if useRandomHero then
            MeleeRandomHeroLoc(whichPlayer, FourCC('Udea'), FourCC('Udre'), FourCC('Ulic'), FourCC('Ucrl'), heroLoc)
        else
            SetPlayerState(whichPlayer, PLAYER_STATE_RESOURCE_HERO_TOKENS, bj_MELEE_STARTING_HERO_TOKENS)
        end
    end

    if (doCamera) then
        --  Center the camera on the initial Acolytes.
        SetCameraPositionForPlayer(whichPlayer, peonX, peonY)
        SetCameraQuickPositionForPlayer(whichPlayer, peonX, peonY)
    end
end

-- ===========================================================================

--- Starting Units for Night Elf Players
--- - 1 Tree of Life, placed by nearest gold mine, already entangled
--- - 5 Wisps, placed between Tree of Life and nearest gold mine
---
--- Uncleared handle variables:
---
--- 1. `nearestMine`
--- 2. `nearMineLoc`
--- 3. `wispLoc`
--- 4. `heroLoc`
--- 5. `tree`
---
--- In Jass you must set local variables that hold agents (or any child type)
--- to `null` at the end of functions to avoid reference counter leaks.
---
--- Objects not removed (e.g. RemoveLocation):
---
--- 1. Location,Location `nearMineLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine)`
--- 2. Location, Rect, Location
---    `nearMineLoc = MeleeGetLocWithinRect(nearMineLoc, GetRectFromCircleBJ(GetUnitLoc(nearestMine), minTreeDist))`
--- 3. Loc, Loc `wispLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 320, 0)`
--- 4. Loc, Rect, Loc
---    `wispLoc = MeleeGetLocWithinRect(wispLoc, GetRectFromCircleBJ(GetUnitLoc(nearestMine`
--- 5. Loc, Loc `heroLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine)`
--- 6. Loc `heroLoc = Location(peonX, peonY - 2.00 * unitSpacing)`
---
--- **Bug:** Leaks.
---@param whichPlayer player = `Player(0)`. Player.
---@param startLoc location = `GetRectCenter`. Point.
---@param doHeroes boolean = `true`. Include/Exclude.
---@param doCamera boolean = `true`.
---@param doPreload boolean = `true`.
function MeleeStartingUnitsNightElf(whichPlayer, startLoc, doHeroes, doCamera, doPreload)
    local useRandomHero = IsMapFlagSet(MAP_RANDOM_HERO)
    local unitSpacing = 64.00
    local minTreeDist = 3.50 * bj_CELLWIDTH
    local minWispDist = 1.75 * bj_CELLWIDTH
    local nearestMine
    local nearMineLoc
    local wispLoc
    local heroLoc
    local peonX
    local peonY
    local tree

    if (doPreload) then
        Preloader("scripts\\NightElfMelee.pld")
    end

    nearestMine = MeleeFindNearestMine(startLoc, bj_MELEE_MINE_SEARCH_RADIUS)
    if (nearestMine ~= nil) then
        --  Spawn Tree of Life near the mine and have it entangle the mine.
        --  Project the Tree's coordinates from the gold mine, and then snap
        --  the X and Y values to within minTreeDist of the Gold Mine.
        nearMineLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 650, 0)
        nearMineLoc = MeleeGetLocWithinRect(nearMineLoc, GetRectFromCircleBJ(GetUnitLoc(nearestMine), minTreeDist))
        tree = CreateUnitAtLoc(whichPlayer, FourCC('etol'), nearMineLoc, bj_UNIT_FACING)
        IssueTargetOrder(tree, "entangleinstant", nearestMine)

        --  Spawn Wisps at the start location.
        wispLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 320, 0)
        wispLoc = MeleeGetLocWithinRect(wispLoc, GetRectFromCircleBJ(GetUnitLoc(nearestMine), minWispDist))
        peonX = GetLocationX(wispLoc)
        peonY = GetLocationY(wispLoc)
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX + 0.00 * unitSpacing, peonY + 1.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX + 1.00 * unitSpacing, peonY + 0.15 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX - 1.00 * unitSpacing, peonY + 0.15 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX + 0.58 * unitSpacing, peonY - 1.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX - 0.58 * unitSpacing, peonY - 1.00 * unitSpacing, bj_UNIT_FACING)

        --  Set random hero spawn point to be off to the side of the start location.
        heroLoc = MeleeGetProjectedLoc(GetUnitLoc(nearestMine), startLoc, 384, 45)
    else
        --  Spawn Tree of Life at the start location.
        CreateUnitAtLoc(whichPlayer, FourCC('etol'), startLoc, bj_UNIT_FACING)

        --  Spawn Wisps directly south of the town hall.
        peonX = GetLocationX(startLoc)
        peonY = GetLocationY(startLoc) - 224.00
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX - 2.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX - 1.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX + 0.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX + 1.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)
        CreateUnit(whichPlayer, FourCC('ewsp'), peonX + 2.00 * unitSpacing, peonY + 0.00 * unitSpacing, bj_UNIT_FACING)

        --  Set random hero spawn point to be just south of the start location.
        heroLoc = Location(peonX, peonY - 2.00 * unitSpacing)
    end

    if (doHeroes) then
        --  If the "Random Hero" option is set, start the player with a random hero.
        --  Otherwise, give them a "free hero" token.
        if useRandomHero then
            MeleeRandomHeroLoc(whichPlayer, FourCC('Edem'), FourCC('Ekee'), FourCC('Emoo'), FourCC('Ewar'), heroLoc)
        else
            SetPlayerState(whichPlayer, PLAYER_STATE_RESOURCE_HERO_TOKENS, bj_MELEE_STARTING_HERO_TOKENS)
        end
    end

    if (doCamera) then
        --  Center the camera on the initial Wisps.
        SetCameraPositionForPlayer(whichPlayer, peonX, peonY)
        SetCameraQuickPositionForPlayer(whichPlayer, peonX, peonY)
    end
end

-- ===========================================================================

--- Starting Units for Players Whose Race is Unknown
--- - 12 Sheep, placed randomly around the start location
---@param whichPlayer player = `Player(0)`. Player.
---@param startLoc location = `GetRectCenter`. Point.
---@param doHeroes boolean = `true`.
---@param doCamera boolean = `true`.
---@param doPreload boolean = `true`.
function MeleeStartingUnitsUnknownRace(whichPlayer, startLoc, doHeroes, doCamera, doPreload)
    local index

    if (doPreload) then
    end

    index = 0
    while true do
        CreateUnit(whichPlayer, FourCC('nshe'), GetLocationX(startLoc) + GetRandomReal(-256, 256),
            GetLocationY(startLoc) + GetRandomReal(-256, 256), GetRandomReal(0, 360))
        index = index + 1
        if index == 12 then break end
    end

    if (doHeroes) then
        --  Give them a "free hero" token, out of pity.
        SetPlayerState(whichPlayer, PLAYER_STATE_RESOURCE_HERO_TOKENS, bj_MELEE_STARTING_HERO_TOKENS)
    end

    if (doCamera) then
        --  Center the camera on the initial sheep.
        SetCameraPositionLocForPlayer(whichPlayer, startLoc)
        SetCameraQuickPositionLocForPlayer(whichPlayer, startLoc)
    end
end

-- ===========================================================================

--- 'Create Starting Units' - Create starting units (for all players).
---
--- **Note:** It is called directly by the default "Melee Initialization" trigger.
function MeleeStartingUnits()
    local index
    local indexPlayer
    local indexStartLoc
    local indexRace

    Preloader("scripts\\SharedMelee.pld")

    index = 0
    while true do
        indexPlayer = Player(index)
        if (GetPlayerSlotState(indexPlayer) == PLAYER_SLOT_STATE_PLAYING) then
            indexStartLoc = GetStartLocationLoc(GetPlayerStartLocation(indexPlayer))
            indexRace = GetPlayerRace(indexPlayer)

            --  Create initial race-specific starting units
            if (indexRace == RACE_HUMAN) then
                MeleeStartingUnitsHuman(indexPlayer, indexStartLoc, true, true, true)
            elseif (indexRace == RACE_ORC) then
                MeleeStartingUnitsOrc(indexPlayer, indexStartLoc, true, true, true)
            elseif (indexRace == RACE_UNDEAD) then
                MeleeStartingUnitsUndead(indexPlayer, indexStartLoc, true, true, true)
            elseif (indexRace == RACE_NIGHTELF) then
                MeleeStartingUnitsNightElf(indexPlayer, indexStartLoc, true, true, true)
            else
                MeleeStartingUnitsUnknownRace(indexPlayer, indexStartLoc, true, true, true)
            end
        end

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- 'Create Starting Units For Player' - Create `Race` starting
--- units for `Player` at `Point` (`Include/Exclude` Heroes).
---
--- This action creates the same starting units that are created for melee games.
---
--- **Patch:** 1.07.
---@param whichRace racePick = `RACE_HUMAN`. Race.
---@param whichPlayer player = `Player(0)`. Player.
---@param loc location = `GetPlayerStartLocationLoc`. Point.
---@param doHeroes boolean = `true`. Include/Exclude.
function MeleeStartingUnitsForPlayer(whichRace, whichPlayer, loc, doHeroes)
    --  Create initial race-specific starting units
    if (whichRace == RACE_HUMAN) then
        MeleeStartingUnitsHuman(whichPlayer, loc, doHeroes, false, false)
    elseif (whichRace == RACE_ORC) then
        MeleeStartingUnitsOrc(whichPlayer, loc, doHeroes, false, false)
    elseif (whichRace == RACE_UNDEAD) then
        MeleeStartingUnitsUndead(whichPlayer, loc, doHeroes, false, false)
    elseif (whichRace == RACE_NIGHTELF) then
        MeleeStartingUnitsNightElf(whichPlayer, loc, doHeroes, false, false)
    else
        --  Unrecognized race - ignore the request.
    end
end

-- ***************************************************************************
-- *
-- *  Melee Template Starting AI Scripts
-- *
-- ***************************************************************************

-- ===========================================================================

--- **Patch:** 1.07.
---
---@see StartMeleeAI
---@param num player = `Player(0)`. Player.
---@param s1 string = `"map.ai"`. Script.
---@param s2 string? = `"map.ai"`. Script.
---@param s3 string? = `"map.ai"`. Script.
function PickMeleeAI(num, s1, s2, s3)
    local pick

    --  easy difficulty never uses any custom AI scripts
    --  that are designed to be a bit more challenging
    -- 
    if GetAIDifficulty(num) == AI_DIFFICULTY_NEWBIE then
        StartMeleeAI(num, s1)
        return
    end

    if s2 == nil then
        pick = 1
    elseif s3 == nil then
        pick = GetRandomInt(1, 2)
    else
        pick = GetRandomInt(1, 3)
    end

    if pick == 1 then
        StartMeleeAI(num, s1)
    elseif pick == 2 then
        StartMeleeAI(num, s2)
    else
        StartMeleeAI(num, s3)
    end
end

-- ===========================================================================

--- 'Run AI' - Run melee AI scripts (for computer players).
---
--- Players should have starting units and resources before this action is run.
---
--- **Note:** It is called directly by the default "Melee Initialization" trigger.
function MeleeStartingAI()
    local index
    local indexPlayer
    local indexRace

    index = 0
    while true do
        indexPlayer = Player(index)
        if (GetPlayerSlotState(indexPlayer) == PLAYER_SLOT_STATE_PLAYING) then
            indexRace = GetPlayerRace(indexPlayer)
            if (GetPlayerController(indexPlayer) == MAP_CONTROL_COMPUTER) then
                --  Run a race-specific melee AI script.
                if (indexRace == RACE_HUMAN) then
                    PickMeleeAI(indexPlayer, "human.ai", nil, nil)
                elseif (indexRace == RACE_ORC) then
                    PickMeleeAI(indexPlayer, "orc.ai", nil, nil)
                elseif (indexRace == RACE_UNDEAD) then
                    PickMeleeAI(indexPlayer, "undead.ai", nil, nil)
                    RecycleGuardPosition(bj_ghoul[index])
                elseif (indexRace == RACE_NIGHTELF) then
                    PickMeleeAI(indexPlayer, "elf.ai", nil, nil)
                else
                    --  Unrecognized race.
                end
                ShareEverythingWithTeamAI(indexPlayer)
            end
        end

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- 'Lock Guard Position' - Lock guard position of `Unit`.
---
--- This action prevents the AI from changing the guard position of a unit.
---
--- **Patch:** 1.07.
---
---@see SetUnitCreepGuard
---@param targ unit Unit.
function LockGuardPosition(targ)
    SetUnitCreepGuard(targ, true)
end

-- ***************************************************************************
-- *
-- *  Melee Template Victory / Defeat Conditions
-- *
-- ***************************************************************************

-- ===========================================================================

---@param playerIndex integer = `0`, lim: `[0,27]`.
---@param opponentIndex integer = `0`, lim: `[0,27]`.
---@return boolean
function MeleePlayerIsOpponent(playerIndex, opponentIndex)
    local thePlayer = Player(playerIndex)
    local theOpponent = Player(opponentIndex)

    --  The player himself is not an opponent.
    if (playerIndex == opponentIndex) then
        return false
    end

    --  Unused player slots are not opponents.
    if (GetPlayerSlotState(theOpponent) ~= PLAYER_SLOT_STATE_PLAYING) then
        return false
    end

    --  Players who are already defeated are not opponents.
    if (bj_meleeDefeated[opponentIndex]) then
        return false
    end

    --  Allied players with allied victory set are not opponents.
    if GetPlayerAlliance(thePlayer, theOpponent, ALLIANCE_PASSIVE) then
        if GetPlayerAlliance(theOpponent, thePlayer, ALLIANCE_PASSIVE) then
            if (GetPlayerState(thePlayer, PLAYER_STATE_ALLIED_VICTORY) == 1) then
                if (GetPlayerState(theOpponent, PLAYER_STATE_ALLIED_VICTORY) == 1) then
                    return false
                end
            end
        end
    end

    return true
end

-- ===========================================================================

--- Count buildings currently owned by all allies, including the player themself.
---@param whichPlayer player = `GetTriggerPlayer()`.
---@return integer
function MeleeGetAllyStructureCount(whichPlayer)
    local playerIndex
    local buildingCount
    local indexPlayer

    --  Count the number of buildings controlled by all not-yet-defeated co-allies.
    buildingCount = 0
    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)

        --  uncomment to cause defeat even if you have control of ally structures, but yours have been nixed
        -- if (PlayersAreCoAllied(whichPlayer, indexPlayer) and not bj_meleeDefeated[playerIndex]) then
        if (PlayersAreCoAllied(whichPlayer, indexPlayer)) then
            buildingCount = buildingCount + GetPlayerStructureCount(indexPlayer, true)
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end

    return buildingCount
end

-- ===========================================================================

--- Count allies, excluding dead players and the player themself.
---@param whichPlayer player = `GetTriggerPlayer()`.
---@return integer
function MeleeGetAllyCount(whichPlayer)
    local playerIndex
    local playerCount
    local indexPlayer

    --  Count the number of not-yet-defeated co-allies.
    playerCount = 0
    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)
        if PlayersAreCoAllied(whichPlayer,
            indexPlayer) and not bj_meleeDefeated[playerIndex] and (whichPlayer ~= indexPlayer) then
            playerCount = playerCount + 1
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end

    return playerCount
end

-- ===========================================================================

--- Counts key structures owned by a player and his or her allies,
--- including structures currently upgrading or under construction.
---
--- Key structures: Town Hall, Great Hall, Tree of Life, Necropolis.
---
--- **Patch:** 1.07.
---@param whichPlayer player = `GetTriggerPlayer()`.
---@return integer
function MeleeGetAllyKeyStructureCount(whichPlayer)
    local playerIndex
    local indexPlayer
    local keyStructs

    --  Count the number of buildings controlled by all not-yet-defeated co-allies.
    keyStructs = 0
    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)
        if (PlayersAreCoAllied(whichPlayer, indexPlayer)) then
            keyStructs = keyStructs + BlzGetPlayerTownHallCount(indexPlayer)
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end

    return keyStructs
end

-- ===========================================================================

--- Enum: Draw out a specific player.
---
--- **Patch:** 1.07.
function MeleeDoDrawEnum()
    local thePlayer = GetEnumPlayer()

    CachePlayerHeroData(thePlayer)
    RemovePlayerPreserveUnitsBJ(thePlayer, PLAYER_GAME_RESULT_TIE, false)
end

-- ===========================================================================

--- Enum: Victory out a specific player.
function MeleeDoVictoryEnum()
    local thePlayer = GetEnumPlayer()
    local playerIndex = GetPlayerId(thePlayer)

    if (not bj_meleeVictoried[playerIndex]) then
        bj_meleeVictoried[playerIndex] = true
        CachePlayerHeroData(thePlayer)
        RemovePlayerPreserveUnitsBJ(thePlayer, PLAYER_GAME_RESULT_VICTORY, false)
    end
end

-- ===========================================================================

--- Defeat out a specific player.
---@param whichPlayer player = `GetTriggerPlayer()`.
function MeleeDoDefeat(whichPlayer)
    bj_meleeDefeated[GetPlayerId(whichPlayer)] = true
    RemovePlayerPreserveUnitsBJ(whichPlayer, PLAYER_GAME_RESULT_DEFEAT, false)
end

-- ===========================================================================

--- Enum: Defeat out a specific player.
function MeleeDoDefeatEnum()
    local thePlayer = GetEnumPlayer()

    --  needs to happen before ownership change
    CachePlayerHeroData(thePlayer)
    MakeUnitsPassiveForTeam(thePlayer)
    MeleeDoDefeat(thePlayer)
end

-- ===========================================================================

--- A specific player left the game.
---@param whichPlayer player = `Player(0)`.
function MeleeDoLeave(whichPlayer)
    if (GetIntegerGameState(GAME_STATE_DISCONNECTED) ~= 0) then
        GameOverDialogBJ(whichPlayer, true)
    else
        bj_meleeDefeated[GetPlayerId(whichPlayer)] = true
        RemovePlayerPreserveUnitsBJ(whichPlayer, PLAYER_GAME_RESULT_DEFEAT, true)
    end
end

-- ===========================================================================

--- Remove all observers.
function MeleeRemoveObservers()
    local playerIndex
    local indexPlayer

    --  Give all observers the game over dialog
    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)

        if (IsPlayerObserver(indexPlayer)) then
            RemovePlayerPreserveUnitsBJ(indexPlayer, PLAYER_GAME_RESULT_NEUTRAL, false)
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- Test all players to determine if a team has won.  For a team to win, all remaining (read:
--- undefeated) players need to be co-allied with all other remaining players.  If even one player
--- is not allied towards another, everyone must be denied victory.
---@return force
function MeleeCheckForVictors()
    local playerIndex
    local opponentIndex
    local opponentlessPlayers = CreateForce()
    local gameOver = false

    --  Check to see if any players have opponents remaining.
    playerIndex = 0
    while true do
        if (not bj_meleeDefeated[playerIndex]) then
            --  Determine whether or not this player has any remaining opponents.
            opponentIndex = 0
            while true do
                --  If anyone has an opponent, noone can be victorious yet.
                if MeleePlayerIsOpponent(playerIndex, opponentIndex) then
                    return CreateForce()
                end

                opponentIndex = opponentIndex + 1
                if opponentIndex == bj_MAX_PLAYERS then break end
            end

            --  Keep track of each opponentless player so that we can give
            --  them a victory later.
            ForceAddPlayer(opponentlessPlayers, Player(playerIndex))
            gameOver = true
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end

    --  Set the game over global flag
    bj_meleeGameOver = gameOver

    return opponentlessPlayers
end

-- ===========================================================================

--- Test each player to determine if anyone has been defeated.
function MeleeCheckForLosersAndVictors()
    local playerIndex
    local indexPlayer
    local defeatedPlayers = CreateForce()
    local victoriousPlayers
    local gameOver = false

    --  If the game is already over, do nothing
    if (bj_meleeGameOver) then
        return
    end

    --  If the game was disconnected then it is over, in this case we
    --  don't want to report results for anyone as they will most likely
    --  conflict with the actual game results
    if (GetIntegerGameState(GAME_STATE_DISCONNECTED) ~= 0) then
        bj_meleeGameOver = true
        return
    end

    --  Check each player to see if he or she has been defeated yet.
    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)

        if (not bj_meleeDefeated[playerIndex] and not bj_meleeVictoried[playerIndex]) then
            -- call DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, 60, "Player"+I2S(playerIndex)+" has "+I2S(MeleeGetAllyStructureCount(indexPlayer))+" ally buildings.")
            if (MeleeGetAllyStructureCount(indexPlayer) <= 0) then

                --  Keep track of each defeated player so that we can give
                --  them a defeat later.
                ForceAddPlayer(defeatedPlayers, Player(playerIndex))

                --  Set their defeated flag now so MeleeCheckForVictors
                --  can detect victors.
                bj_meleeDefeated[playerIndex] = true
            end
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end

    --  Now that the defeated flags are set, check if there are any victors
    victoriousPlayers = MeleeCheckForVictors()

    --  Defeat all defeated players
    ForForce(defeatedPlayers, MeleeDoDefeatEnum)

    --  Give victory to all victorious players
    ForForce(victoriousPlayers, MeleeDoVictoryEnum)

    --  If the game is over we should remove all observers
    if (bj_meleeGameOver) then
        MeleeRemoveObservers()
    end
end

-- ===========================================================================

--- Returns a race-specific "build X or be revealed" message.
---
--- **Patch:** 1.07.
---@param whichPlayer player = `Player(0)`. Player.
---@return string
function MeleeGetCrippledWarningMessage(whichPlayer)
    local r = GetPlayerRace(whichPlayer)

    if (r == RACE_HUMAN) then
        return GetLocalizedString("CRIPPLE_WARNING_HUMAN")
    elseif (r == RACE_ORC) then
        return GetLocalizedString("CRIPPLE_WARNING_ORC")
    elseif (r == RACE_NIGHTELF) then
        return GetLocalizedString("CRIPPLE_WARNING_NIGHTELF")
    elseif (r == RACE_UNDEAD) then
        return GetLocalizedString("CRIPPLE_WARNING_UNDEAD")
    else
        --  Unrecognized Race
        return ""
    end
end

-- ===========================================================================

--- Returns a race-specific "build X" label for cripple timers.
---
--- **Patch:** 1.07.
---@param whichPlayer player = `Player(0)`. Player.
---@return string
function MeleeGetCrippledTimerMessage(whichPlayer)
    local r = GetPlayerRace(whichPlayer)

    if (r == RACE_HUMAN) then
        return GetLocalizedString("CRIPPLE_TIMER_HUMAN")
    elseif (r == RACE_ORC) then
        return GetLocalizedString("CRIPPLE_TIMER_ORC")
    elseif (r == RACE_NIGHTELF) then
        return GetLocalizedString("CRIPPLE_TIMER_NIGHTELF")
    elseif (r == RACE_UNDEAD) then
        return GetLocalizedString("CRIPPLE_TIMER_UNDEAD")
    else
        --  Unrecognized Race
        return ""
    end
end

-- ===========================================================================

--- Returns a race-specific "build X" label for cripple timers.
---
--- **Patch:** 1.07.
---@param whichPlayer player = `GetTriggerPlayer()`. Player.
---@return string
function MeleeGetCrippledRevealedMessage(whichPlayer)
    return GetLocalizedString("CRIPPLE_REVEALING_PREFIX") .. GetPlayerName(whichPlayer) .. GetLocalizedString("CRIPPLE_REVEALING_POSTFIX")
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param whichPlayer player = `GetTriggerPlayer()`.
---@param expose boolean = `true`. If true, the buildings will be revealed. If false, the buildings will not be revealed. Note that if you set it to false, it will not hide the buildings with a black mask.
function MeleeExposePlayer(whichPlayer, expose)
    local playerIndex
    local indexPlayer
    local toExposeTo = CreateForce()

    CripplePlayer(whichPlayer, toExposeTo, false)

    bj_playerIsExposed[GetPlayerId(whichPlayer)] = expose
    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)
        if (not PlayersAreCoAllied(whichPlayer, indexPlayer)) then
            ForceAddPlayer(toExposeTo, indexPlayer)
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end

    CripplePlayer(whichPlayer, toExposeTo, expose)
    DestroyForce(toExposeTo)
end

-- ===========================================================================

--- **Patch:** 1.07.
function MeleeExposeAllPlayers()
    local playerIndex
    local indexPlayer
    local playerIndex2
    local indexPlayer2
    local toExposeTo = CreateForce()

    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)

        ForceClear(toExposeTo)
        CripplePlayer(indexPlayer, toExposeTo, false)

        playerIndex2 = 0
        while true do
            indexPlayer2 = Player(playerIndex2)

            if playerIndex ~= playerIndex2 then
                if (not PlayersAreCoAllied(indexPlayer, indexPlayer2)) then
                    ForceAddPlayer(toExposeTo, indexPlayer2)
                end
            end

            playerIndex2 = playerIndex2 + 1
            if playerIndex2 == bj_MAX_PLAYERS then break end
        end

        CripplePlayer(indexPlayer, toExposeTo, true)

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end

    DestroyForce(toExposeTo)
end

-- ===========================================================================

--- **Patch:** 1.07.
function MeleeCrippledPlayerTimeout()
    local expiredTimer = GetExpiredTimer()
    local playerIndex
    local exposedPlayer

    --  Determine which player's timer expired.
    playerIndex = 0
    while true do
        if (bj_crippledTimer[playerIndex] == expiredTimer) then
            if true then break end
        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end
    if (playerIndex == bj_MAX_PLAYERS) then
        return
    end
    exposedPlayer = Player(playerIndex)

    if (GetLocalPlayer() == exposedPlayer) then
        --  Use only local code (no net traffic) within this block to avoid desyncs.

        --  Hide the timer window for this player.
        TimerDialogDisplay(bj_crippledTimerWindows[playerIndex], false)
    end

    --  Display a text message to all players, explaining the exposure.
    DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_MELEE_CRIPPLE_MSG_DURATION,
        MeleeGetCrippledRevealedMessage(exposedPlayer))

    --  Expose the player.
    MeleeExposePlayer(exposedPlayer, true)
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param whichPlayer player = `Player(0)`. Player.
---@return boolean
function MeleePlayerIsCrippled(whichPlayer)
    local playerStructures = GetPlayerStructureCount(whichPlayer, true)
    local playerKeyStructures = BlzGetPlayerTownHallCount(whichPlayer)

    --  Dead players are not considered to be crippled.
    return (playerStructures > 0) and (playerKeyStructures <= 0)
end

-- ===========================================================================

--- Test each player to determine if anyone has become crippled.
---
--- **Patch:** 1.07.
function MeleeCheckForCrippledPlayers()
    local playerIndex
    local indexPlayer
    local crippledPlayers = CreateForce()
    local isNowCrippled
    local indexRace

    --  The "finish soon" exposure of all players overrides any "crippled" exposure
    if bj_finishSoonAllExposed then
        return
    end

    --  Check each player to see if he or she has been crippled or uncrippled.
    playerIndex = 0
    while true do
        indexPlayer = Player(playerIndex)
        isNowCrippled = MeleePlayerIsCrippled(indexPlayer)

        if (not bj_playerIsCrippled[playerIndex] and isNowCrippled) then

            --  Player became crippled; start their cripple timer.
            bj_playerIsCrippled[playerIndex] = true
            TimerStart(bj_crippledTimer[playerIndex], bj_MELEE_CRIPPLE_TIMEOUT, false, MeleeCrippledPlayerTimeout)

            if (GetLocalPlayer() == indexPlayer) then
                --  Use only local code (no net traffic) within this block to avoid desyncs.

                --  Show the timer window.
                TimerDialogDisplay(bj_crippledTimerWindows[playerIndex], true)

                --  Display a warning message.
                DisplayTimedTextToPlayer(indexPlayer, 0, 0, bj_MELEE_CRIPPLE_MSG_DURATION,
                    MeleeGetCrippledWarningMessage(indexPlayer))
            end

        elseif (bj_playerIsCrippled[playerIndex] and not isNowCrippled) then

            --  Player became uncrippled; stop their cripple timer.
            bj_playerIsCrippled[playerIndex] = false
            PauseTimer(bj_crippledTimer[playerIndex])

            if (GetLocalPlayer() == indexPlayer) then
                --  Use only local code (no net traffic) within this block to avoid desyncs.

                --  Hide the timer window for this player.
                TimerDialogDisplay(bj_crippledTimerWindows[playerIndex], false)

                --  Display a confirmation message if the player's team is still alive.
                if (MeleeGetAllyStructureCount(indexPlayer) > 0) then
                    if (bj_playerIsExposed[playerIndex]) then
                        DisplayTimedTextToPlayer(indexPlayer, 0, 0, bj_MELEE_CRIPPLE_MSG_DURATION,
                            GetLocalizedString("CRIPPLE_UNREVEALED"))
                    else
                        DisplayTimedTextToPlayer(indexPlayer, 0, 0, bj_MELEE_CRIPPLE_MSG_DURATION,
                            GetLocalizedString("CRIPPLE_UNCRIPPLED"))
                    end
                end
            end

            --  If the player granted shared vision, deny that vision now.
            MeleeExposePlayer(indexPlayer, false)

        end

        playerIndex = playerIndex + 1
        if playerIndex == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- Determine if the lost unit should result in any defeats or victories.
---
---@see MeleeTriggerActionConstructCancel
---@param lostUnit unit = `GetTriggerUnit()`. Unit.
function MeleeCheckLostUnit(lostUnit)
    local lostUnitOwner = GetOwningPlayer(lostUnit)

    --  We only need to check for mortality if this was the last building.
    if (GetPlayerStructureCount(lostUnitOwner, true) <= 0) then
        MeleeCheckForLosersAndVictors()
    end

    --  Check if the lost unit has crippled or uncrippled the player.
    --  (A team with 0 units is dead, and thus considered uncrippled.)
    MeleeCheckForCrippledPlayers()
end

-- ===========================================================================

--- Determine if the gained unit should result in any defeats, victories, or cripple-status changes.
---
--- **Patch:** 1.07.
---
---@see MeleeTriggerActionUnitConstructionStart
---@param addedUnit unit = `GetTriggerUnit()`. Unit.
function MeleeCheckAddedUnit(addedUnit)
    local addedUnitOwner = GetOwningPlayer(addedUnit)

    --  If the player was crippled, this unit may have uncrippled him/her.
    if (bj_playerIsCrippled[GetPlayerId(addedUnitOwner)]) then
        MeleeCheckForCrippledPlayers()
    end
end

-- ===========================================================================

---@see MeleeCheckLostUnit
function MeleeTriggerActionConstructCancel()
    MeleeCheckLostUnit(GetCancelledStructure())
end

-- ===========================================================================

function MeleeTriggerActionUnitDeath()
    if (IsUnitType(GetDyingUnit(), UNIT_TYPE_STRUCTURE)) then
        MeleeCheckLostUnit(GetDyingUnit())
    end
end

-- ===========================================================================

--- **Patch:** 1.07.
---
---@see MeleeCheckAddedUnit
function MeleeTriggerActionUnitConstructionStart()
    MeleeCheckAddedUnit(GetConstructingStructure())
end

-- ===========================================================================

function MeleeTriggerActionPlayerDefeated()
    local thePlayer = GetTriggerPlayer()
    CachePlayerHeroData(thePlayer)

    if (MeleeGetAllyCount(thePlayer) > 0) then
        --  If at least one ally is still alive and kicking, share units with
        --  them and proceed with death.
        ShareEverythingWithTeam(thePlayer)
        if (not bj_meleeDefeated[GetPlayerId(thePlayer)]) then
            MeleeDoDefeat(thePlayer)
        end
    else
        --  If no living allies remain, swap all units and buildings over to
        --  neutral_passive and proceed with death.
        MakeUnitsPassiveForTeam(thePlayer)
        if (not bj_meleeDefeated[GetPlayerId(thePlayer)]) then
            MeleeDoDefeat(thePlayer)
        end
    end
    MeleeCheckForLosersAndVictors()
end

-- ===========================================================================

function MeleeTriggerActionPlayerLeft()
    local thePlayer = GetTriggerPlayer()

    --  Just show game over for observers when they leave
    if (IsPlayerObserver(thePlayer)) then
        RemovePlayerPreserveUnitsBJ(thePlayer, PLAYER_GAME_RESULT_NEUTRAL, false)
        return
    end

    CachePlayerHeroData(thePlayer)

    --  This is the same as defeat except the player generates the message
    --  "player left the game" as opposed to "player was defeated".

    if (MeleeGetAllyCount(thePlayer) > 0) then
        --  If at least one ally is still alive and kicking, share units with
        --  them and proceed with death.
        ShareEverythingWithTeam(thePlayer)
        MeleeDoLeave(thePlayer)
    else
        --  If no living allies remain, swap all units and buildings over to
        --  neutral_passive and proceed with death.
        MakeUnitsPassiveForTeam(thePlayer)
        MeleeDoLeave(thePlayer)
    end
    MeleeCheckForLosersAndVictors()
end

-- ===========================================================================

function MeleeTriggerActionAllianceChange()
    MeleeCheckForLosersAndVictors()
    MeleeCheckForCrippledPlayers()
end

-- ===========================================================================

--- **Patch:** 1.07.
function MeleeTriggerTournamentFinishSoon()
    --  Note: We may get this trigger multiple times
    local playerIndex
    local indexPlayer
    local timeRemaining = GetTournamentFinishSoonTimeRemaining()

    if not bj_finishSoonAllExposed then
        bj_finishSoonAllExposed = true

        --  Reset all crippled players and their timers, and hide the local crippled timer dialog
        playerIndex = 0
        while true do
            indexPlayer = Player(playerIndex)
            if bj_playerIsCrippled[playerIndex] then
                --  Uncripple the player
                bj_playerIsCrippled[playerIndex] = false
                PauseTimer(bj_crippledTimer[playerIndex])

                if (GetLocalPlayer() == indexPlayer) then
                    --  Use only local code (no net traffic) within this block to avoid desyncs.

                    --  Hide the timer window.
                    TimerDialogDisplay(bj_crippledTimerWindows[playerIndex], false)
                end

            end
            playerIndex = playerIndex + 1
            if playerIndex == bj_MAX_PLAYERS then break end
        end

        --  Expose all players
        MeleeExposeAllPlayers()
    end

    --  Show the "finish soon" timer dialog and set the real time remaining
    TimerDialogDisplay(bj_finishSoonTimerDialog, true)
    TimerDialogSetRealTimeRemaining(bj_finishSoonTimerDialog, timeRemaining)
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param whichPlayer player = `Player(0)`. Player.
---@return boolean
function MeleeWasUserPlayer(whichPlayer)
    local slotState

    if (GetPlayerController(whichPlayer) ~= MAP_CONTROL_USER) then
        return false
    end

    slotState = GetPlayerSlotState(whichPlayer)

    return (slotState == PLAYER_SLOT_STATE_PLAYING or slotState == PLAYER_SLOT_STATE_LEFT)
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param multiplier integer
function MeleeTournamentFinishNowRuleA(multiplier)
    local playerScore = {}
    local teamScore = {}
    local teamForce = {}
    local teamCount
    local index
    local indexPlayer
    local index2
    local indexPlayer2
    local bestTeam
    local bestScore
    local draw

    --  Compute individual player scores
    index = 0
    while true do
        indexPlayer = Player(index)
        if MeleeWasUserPlayer(indexPlayer) then
            playerScore[index] = GetTournamentScore(indexPlayer)
            if playerScore[index] <= 0 then
                playerScore[index] = 1
            end
        else
            playerScore[index] = 0
        end
        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end

    --  Compute team scores and team forces
    teamCount = 0
    index = 0
    while true do
        if playerScore[index] ~= 0 then
            indexPlayer = Player(index)

            teamScore[teamCount] = 0
            teamForce[teamCount] = CreateForce()

            index2 = index
            while true do
                if playerScore[index2] ~= 0 then
                    indexPlayer2 = Player(index2)

                    if PlayersAreCoAllied(indexPlayer, indexPlayer2) then
                        teamScore[teamCount] = teamScore[teamCount] + playerScore[index2]
                        ForceAddPlayer(teamForce[teamCount], indexPlayer2)
                        playerScore[index2] = 0
                    end
                end

                index2 = index2 + 1
                if index2 == bj_MAX_PLAYERS then break end
            end

            teamCount = teamCount + 1
        end

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end

    --  The game is now over
    bj_meleeGameOver = true

    --  There should always be at least one team, but continue to work if not
    if teamCount ~= 0 then

        --  Find best team score
        bestTeam = -1
        bestScore = -1
        index = 0
        while true do
            if teamScore[index] > bestScore then
                bestTeam = index
                bestScore = teamScore[index]
            end

            index = index + 1
            if index == teamCount then break end
        end

        --  Check whether the best team's score is 'multiplier' times better than
        --  every other team. In the case of multiplier == 1 and exactly equal team
        --  scores, the first team (which was randomly chosen by the server) will win.
        draw = false
        index = 0
        while true do
            if index ~= bestTeam then
                if bestScore < (multiplier * teamScore[index]) then
                    draw = true
                end
            end

            index = index + 1
            if index == teamCount then break end
        end

        if draw then
            --  Give draw to all players on all teams
            index = 0
            while true do
                ForForce(teamForce[index], MeleeDoDrawEnum)

                index = index + 1
                if index == teamCount then break end
            end
        else
            --  Give defeat to all players on teams other than the best team
            index = 0
            while true do
                if index ~= bestTeam then
                    ForForce(teamForce[index], MeleeDoDefeatEnum)
                end

                index = index + 1
                if index == teamCount then break end
            end

            --  Give victory to all players on the best team
            ForForce(teamForce[bestTeam], MeleeDoVictoryEnum)
        end
    end
end

-- ===========================================================================

--- **Patch:** 1.07.
function MeleeTriggerTournamentFinishNow()
    local rule = GetTournamentFinishNowRule()

    --  If the game is already over, do nothing
    if bj_meleeGameOver then
        return
    end

    if (rule == 1) then
        --  Finals games
        MeleeTournamentFinishNowRuleA(1)
    else
        --  Preliminary games
        MeleeTournamentFinishNowRuleA(3)
    end

    --  Since the game is over we should remove all observers
    MeleeRemoveObservers()
end

-- ===========================================================================

--- 'Victory/Defeat Conditions' - Enforce victory/defeat conditions (for all players).
---
--- Players should have starting units before this action is run.
---
--- **Note:** It is called directly by the default "Melee Initialization" trigger.
function MeleeInitVictoryDefeat()
    local trig
    local index
    local indexPlayer

    --  Create a timer window for the "finish soon" timeout period, it has no timer
    --  because it is driven by real time (outside of the game state to avoid desyncs)
    bj_finishSoonTimerDialog = CreateTimerDialog(nil)

    --  Set a trigger to fire when we receive a "finish soon" game event
    trig = CreateTrigger()
    TriggerRegisterGameEvent(trig, EVENT_GAME_TOURNAMENT_FINISH_SOON)
    TriggerAddAction(trig, MeleeTriggerTournamentFinishSoon)

    --  Set a trigger to fire when we receive a "finish now" game event
    trig = CreateTrigger()
    TriggerRegisterGameEvent(trig, EVENT_GAME_TOURNAMENT_FINISH_NOW)
    TriggerAddAction(trig, MeleeTriggerTournamentFinishNow)

    --  Set up each player's mortality code.
    index = 0
    while true do
        indexPlayer = Player(index)

        --  Make sure this player slot is playing.
        if (GetPlayerSlotState(indexPlayer) == PLAYER_SLOT_STATE_PLAYING) then
            bj_meleeDefeated[index] = false
            bj_meleeVictoried[index] = false

            --  Create a timer and timer window in case the player is crippled.
            bj_playerIsCrippled[index] = false
            bj_playerIsExposed[index] = false
            bj_crippledTimer[index] = CreateTimer()
            bj_crippledTimerWindows[index] = CreateTimerDialog(bj_crippledTimer[index])
            TimerDialogSetTitle(bj_crippledTimerWindows[index], MeleeGetCrippledTimerMessage(indexPlayer))

            --  Set a trigger to fire whenever a building is cancelled for this player.
            trig = CreateTrigger()
            TriggerRegisterPlayerUnitEvent(trig, indexPlayer, EVENT_PLAYER_UNIT_CONSTRUCT_CANCEL, nil)
            TriggerAddAction(trig, MeleeTriggerActionConstructCancel)

            --  Set a trigger to fire whenever a unit dies for this player.
            trig = CreateTrigger()
            TriggerRegisterPlayerUnitEvent(trig, indexPlayer, EVENT_PLAYER_UNIT_DEATH, nil)
            TriggerAddAction(trig, MeleeTriggerActionUnitDeath)

            --  Set a trigger to fire whenever a unit begins construction for this player
            trig = CreateTrigger()
            TriggerRegisterPlayerUnitEvent(trig, indexPlayer, EVENT_PLAYER_UNIT_CONSTRUCT_START, nil)
            TriggerAddAction(trig, MeleeTriggerActionUnitConstructionStart)

            --  Set a trigger to fire whenever this player defeats-out
            trig = CreateTrigger()
            TriggerRegisterPlayerEvent(trig, indexPlayer, EVENT_PLAYER_DEFEAT)
            TriggerAddAction(trig, MeleeTriggerActionPlayerDefeated)

            --  Set a trigger to fire whenever this player leaves
            trig = CreateTrigger()
            TriggerRegisterPlayerEvent(trig, indexPlayer, EVENT_PLAYER_LEAVE)
            TriggerAddAction(trig, MeleeTriggerActionPlayerLeft)

            --  Set a trigger to fire whenever this player changes his/her alliances.
            trig = CreateTrigger()
            TriggerRegisterPlayerAllianceChange(trig, indexPlayer, ALLIANCE_PASSIVE)
            TriggerRegisterPlayerStateEvent(trig, indexPlayer, PLAYER_STATE_ALLIED_VICTORY, EQUAL, 1)
            TriggerAddAction(trig, MeleeTriggerActionAllianceChange)
        else
            bj_meleeDefeated[index] = true
            bj_meleeVictoried[index] = false

            --  Handle leave events for observers
            if (IsPlayerObserver(indexPlayer)) then
                --  Set a trigger to fire whenever this player leaves
                trig = CreateTrigger()
                TriggerRegisterPlayerEvent(trig, indexPlayer, EVENT_PLAYER_LEAVE)
                TriggerAddAction(trig, MeleeTriggerActionPlayerLeft)
            end
        end

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end

    --  Test for victory / defeat at startup, in case the user has already won / lost.
    --  Allow for a short time to pass first, so that the map can finish loading.
    TimerStart(CreateTimer(), 2.0, false, MeleeTriggerActionAllianceChange)
end

-- ***************************************************************************
-- *
-- *  Player Slot Availability
-- *
-- ***************************************************************************

-- ===========================================================================

--- This function will pre-initialize `bj_slotControlUsed` and `bj_slotControl` arrays, representing
--- player slots, with default values of `false` and `MAP_CONTROL_USER`.
---
--- **Note:** It is safe to call this function repeatedly,
--- it will only ever run the initialization once.
function CheckInitPlayerSlotAvailability()
    local index

    if (not bj_slotControlReady) then
        index = 0
        while true do
            bj_slotControlUsed[index] = false
            bj_slotControl[index] = MAP_CONTROL_USER
            index = index + 1
            if index == bj_MAX_PLAYERS then break end
        end
        bj_slotControlReady = true
    end
end

-- ===========================================================================

--- This function is called in the scope of `config` to save map's slots settings in two arrays:
---
--- - `bj_slotControlUsed` (index playerId, zero-based): `true`
---   if player is defined in config (defaults to `false`).
--- - `bj_slotControl` (index playerId, zero-based): value is of type `mapcontrol` for
--- user/computer-controlled player (defaults to `MAP_CONTROL_USER`).
---@param whichPlayer player = `GetTriggerPlayer()`. Initialize target player.
---@param control mapControl Player's slot type.
function SetPlayerSlotAvailable(whichPlayer, control)
    local playerIndex = GetPlayerId(whichPlayer)

    CheckInitPlayerSlotAvailability()
    bj_slotControlUsed[playerIndex] = true
    bj_slotControl[playerIndex] = control
end

-- ***************************************************************************
-- *
-- *  Generic Template Player-slot Initialization
-- *
-- ***************************************************************************

-- ===========================================================================

--- Assign all players to a team (force) in a "pseudo-random" fashion.
---
--- **Note:** Players aren't assigned to teams randomly, but in a
--- round-robin way. This means if `teamCount == 2` with 4 players:
---
--- - player 0 -> team 0
--- - player 1 -> team 1
--- - player 2 -> team 0
--- - player 3 -> team 1
--- - etc.
---
--- **Note:** This function is called in the scope of `config` by `InitGenericPlayerSlots` etc. to
--- set up the map based on chosen *default game type*.
---@param teamCount integer = `2`.
function TeamInitPlayerSlots(teamCount)
    local index
    local indexPlayer
    local team

    SetTeams(teamCount)

    CheckInitPlayerSlotAvailability()
    index = 0
    team = 0
    while true do
        if (bj_slotControlUsed[index]) then
            indexPlayer = Player(index)
            SetPlayerTeam(indexPlayer, team)
            team = team + 1
            if (team >= teamCount) then
                team = 0
            end
        end

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- This function is called in the scope of `config` by `InitGenericPlayerSlots`
--- to set up the map based on chosen game type `GAME_TYPE_MELEE`.
function MeleeInitPlayerSlots()
    TeamInitPlayerSlots(bj_MAX_PLAYERS)
end

-- ===========================================================================

--- This function is called in the scope of `config` by `InitGenericPlayerSlots`
--- to set up the map based on chosen game type `GAME_TYPE_FFA`.
function FFAInitPlayerSlots()
    TeamInitPlayerSlots(bj_MAX_PLAYERS)
end

-- ===========================================================================

--- This function is called in the scope of `config` by `InitGenericPlayerSlots` to set up the map
--- based on chosen game type `GAME_TYPE_ONE_ON_ONE`.
function OneOnOneInitPlayerSlots()
    --  Limit the game to 2 players.
    SetTeams(2)
    SetPlayers(2)
    TeamInitPlayerSlots(2)
end

-- ===========================================================================

--- This function is called in the scope of `config` to set up the map
--- based on game type. Specifically, this assigns players into teams,
--- unless the game type is `GAME_TYPE_USE_MAP_SETTINGS` (then map-specific
--- code does this) or unknown (nothing is done in that case).
function InitGenericPlayerSlots()
    local gType = GetGameTypeSelected()

    if (gType == GAME_TYPE_MELEE) then
        MeleeInitPlayerSlots()
    elseif (gType == GAME_TYPE_FFA) then
        FFAInitPlayerSlots()
    elseif (gType == GAME_TYPE_USE_MAP_SETTINGS) then
        --  Do nothing; the map-specific script handles this.
    elseif (gType == GAME_TYPE_ONE_ON_ONE) then
        OneOnOneInitPlayerSlots()
    elseif (gType == GAME_TYPE_TWO_TEAM_PLAY) then
        TeamInitPlayerSlots(2)
    elseif (gType == GAME_TYPE_THREE_TEAM_PLAY) then
        TeamInitPlayerSlots(3)
    elseif (gType == GAME_TYPE_FOUR_TEAM_PLAY) then
        TeamInitPlayerSlots(4)
    else
        --  Unrecognized Game Type
    end
end

-- ***************************************************************************
-- *
-- *  Blizzard.j Initialization
-- *
-- ***************************************************************************

-- ===========================================================================

function SetDNCSoundsDawn()
    if bj_useDawnDuskSounds then
        StartSound(bj_dawnSound)
    end
end

-- ===========================================================================

function SetDNCSoundsDusk()
    if bj_useDawnDuskSounds then
        StartSound(bj_duskSound)
    end
end

-- ===========================================================================

function SetDNCSoundsDay()
    local ToD = GetTimeOfDay()

    if (ToD >= bj_TOD_DAWN and ToD < bj_TOD_DUSK) and not bj_dncIsDaytime then
        bj_dncIsDaytime = true

        --  change ambient sounds
        StopSound(bj_nightAmbientSound, false, true)
        StartSound(bj_dayAmbientSound)
    end
end

-- ===========================================================================

function SetDNCSoundsNight()
    local ToD = GetTimeOfDay()

    if (ToD < bj_TOD_DAWN or ToD >= bj_TOD_DUSK) and bj_dncIsDaytime then
        bj_dncIsDaytime = false

        --  change ambient sounds
        StopSound(bj_dayAmbientSound, false, true)
        StartSound(bj_nightAmbientSound)
    end
end

-- ===========================================================================

--- Initializes day-night cycle sounds, global "bj_" variables and triggers.
function InitDNCSounds()
    --  Create sounds to be played at dawn and dusk.
    bj_dawnSound = CreateSoundFromLabel("RoosterSound", false, false, false, 10000, 10000)
    bj_duskSound = CreateSoundFromLabel("WolfSound", false, false, false, 10000, 10000)

    --  Set up triggers to respond to dawn and dusk.
    bj_dncSoundsDawn = CreateTrigger()
    TriggerRegisterGameStateEvent(bj_dncSoundsDawn, GAME_STATE_TIME_OF_DAY, EQUAL, bj_TOD_DAWN)
    TriggerAddAction(bj_dncSoundsDawn, SetDNCSoundsDawn)

    bj_dncSoundsDusk = CreateTrigger()
    TriggerRegisterGameStateEvent(bj_dncSoundsDusk, GAME_STATE_TIME_OF_DAY, EQUAL, bj_TOD_DUSK)
    TriggerAddAction(bj_dncSoundsDusk, SetDNCSoundsDusk)

    --  Set up triggers to respond to changes from day to night or vice-versa.
    bj_dncSoundsDay = CreateTrigger()
    TriggerRegisterGameStateEvent(bj_dncSoundsDay, GAME_STATE_TIME_OF_DAY, GREATER_THAN_OR_EQUAL, bj_TOD_DAWN)
    TriggerRegisterGameStateEvent(bj_dncSoundsDay, GAME_STATE_TIME_OF_DAY, LESS_THAN, bj_TOD_DUSK)
    TriggerAddAction(bj_dncSoundsDay, SetDNCSoundsDay)

    bj_dncSoundsNight = CreateTrigger()
    TriggerRegisterGameStateEvent(bj_dncSoundsNight, GAME_STATE_TIME_OF_DAY, LESS_THAN, bj_TOD_DAWN)
    TriggerRegisterGameStateEvent(bj_dncSoundsNight, GAME_STATE_TIME_OF_DAY, GREATER_THAN_OR_EQUAL, bj_TOD_DUSK)
    TriggerAddAction(bj_dncSoundsNight, SetDNCSoundsNight)
end

-- ===========================================================================

--- **Note:** handle `v` is not nulled at the end, but it doesn't matter for
--- Jass leaks, because the version handle is constant and always reused.
function InitBlizzardGlobals()
    local index
    local userControlledPlayers
    local v

    --  Init filter function vars
    filterIssueHauntOrderAtLocBJ = Filter(IssueHauntOrderAtLocBJFilter)
    filterEnumDestructablesInCircleBJ = Filter(EnumDestructablesInCircleBJFilter)
    filterGetUnitsInRectOfPlayer = Filter(GetUnitsInRectOfPlayerFilter)
    filterGetUnitsOfTypeIdAll = Filter(GetUnitsOfTypeIdAllFilter)
    filterGetUnitsOfPlayerAndTypeId = Filter(GetUnitsOfPlayerAndTypeIdFilter)
    filterMeleeTrainedUnitIsHeroBJ = Filter(MeleeTrainedUnitIsHeroBJFilter)
    filterLivingPlayerUnitsOfTypeId = Filter(LivingPlayerUnitsOfTypeIdFilter)

    --  Init force presets
    index = 0
    while true do
        if index == bj_MAX_PLAYER_SLOTS then break end
        bj_FORCE_PLAYER[index] = CreateForce()
        ForceAddPlayer(bj_FORCE_PLAYER[index], Player(index))
        index = index + 1
    end

    bj_FORCE_ALL_PLAYERS = CreateForce()
    ForceEnumPlayers(bj_FORCE_ALL_PLAYERS, nil)

    --  Init Cinematic Mode history
    bj_cineModePriorSpeed = GetGameSpeed()
    bj_cineModePriorFogSetting = IsFogEnabled()
    bj_cineModePriorMaskSetting = IsFogMaskEnabled()

    --  Init Trigger Queue
    index = 0
    while true do
        if index >= bj_MAX_QUEUED_TRIGGERS then break end
        bj_queuedExecTriggers[index] = nil
        bj_queuedExecUseConds[index] = false
        index = index + 1
    end

    --  Init singleplayer check
    bj_isSinglePlayer = false
    userControlledPlayers = 0
    index = 0
    while true do
        if index >= bj_MAX_PLAYERS then break end
        if (GetPlayerController(Player(index)) == MAP_CONTROL_USER and GetPlayerSlotState(Player(index)) == PLAYER_SLOT_STATE_PLAYING) then
            userControlledPlayers = userControlledPlayers + 1
        end
        index = index + 1
    end
    bj_isSinglePlayer = (userControlledPlayers == 1)

    --  Init sounds
    -- set bj_pingMinimapSound = CreateSoundFromLabel("AutoCastButtonClick", false, false, false, 10000, 10000)
    bj_rescueSound = CreateSoundFromLabel("Rescue", false, false, false, 10000, 10000)
    bj_questDiscoveredSound = CreateSoundFromLabel("QuestNew", false, false, false, 10000, 10000)
    bj_questUpdatedSound = CreateSoundFromLabel("QuestUpdate", false, false, false, 10000, 10000)
    bj_questCompletedSound = CreateSoundFromLabel("QuestCompleted", false, false, false, 10000, 10000)
    bj_questFailedSound = CreateSoundFromLabel("QuestFailed", false, false, false, 10000, 10000)
    bj_questHintSound = CreateSoundFromLabel("Hint", false, false, false, 10000, 10000)
    bj_questSecretSound = CreateSoundFromLabel("SecretFound", false, false, false, 10000, 10000)
    bj_questItemAcquiredSound = CreateSoundFromLabel("ItemReward", false, false, false, 10000, 10000)
    bj_questWarningSound = CreateSoundFromLabel("Warning", false, false, false, 10000, 10000)
    bj_victoryDialogSound = CreateSoundFromLabel("QuestCompleted", false, false, false, 10000, 10000)
    bj_defeatDialogSound = CreateSoundFromLabel("QuestFailed", false, false, false, 10000, 10000)

    --  Init corpse creation triggers.
    DelayedSuspendDecayCreate()

    --  Init version-specific data
    v = VersionGet()
    if (v == VERSION_REIGN_OF_CHAOS) then
        bj_MELEE_MAX_TWINKED_HEROES = bj_MELEE_MAX_TWINKED_HEROES_V0
    else
        bj_MELEE_MAX_TWINKED_HEROES = bj_MELEE_MAX_TWINKED_HEROES_V1
    end
end

-- ===========================================================================

function InitQueuedTriggers()
    bj_queuedExecTimeout = CreateTrigger()
    TriggerRegisterTimerExpireEvent(bj_queuedExecTimeout, bj_queuedExecTimeoutTimer)
    TriggerAddAction(bj_queuedExecTimeout, QueuedTriggerDoneBJ)
end

-- ===========================================================================

function InitMapRects()
    bj_mapInitialPlayableArea = Rect(GetCameraBoundMinX() - GetCameraMargin(CAMERA_MARGIN_LEFT),
        GetCameraBoundMinY() - GetCameraMargin(CAMERA_MARGIN_BOTTOM), GetCameraBoundMaxX() + GetCameraMargin(CAMERA_MARGIN_RIGHT), GetCameraBoundMaxY() + GetCameraMargin(CAMERA_MARGIN_TOP))
    bj_mapInitialCameraBounds = GetCurrentCameraBoundsMapRectBJ()
end

-- ===========================================================================

function InitSummonableCaps()
    local index

    index = 0
    while true do
        --  upgraded units
        --  Note: Only do this if the corresponding upgrade is not yet researched
        --  Barrage - Siege Engines
        if (not GetPlayerTechResearched(Player(index), FourCC('Rhrt'), true)) then
            SetPlayerTechMaxAllowed(Player(index), FourCC('hrtt'), 0)
        end

        --  Berserker Upgrade - Troll Berserkers
        if (not GetPlayerTechResearched(Player(index), FourCC('Robk'), true)) then
            SetPlayerTechMaxAllowed(Player(index), FourCC('otbk'), 0)
        end

        --  max skeletons per player
        SetPlayerTechMaxAllowed(Player(index), FourCC('uske'), bj_MAX_SKELETONS)

        index = index + 1
        if index == bj_MAX_PLAYERS then break end
    end
end

-- ===========================================================================

--- Update the per-class stock limits.
---
--- **Patch:** 1.07.
---@param whichItem item = `GetLastCreatedItem()`. Item.
function UpdateStockAvailability(whichItem)
    local iType = GetItemType(whichItem)
    local iLevel = GetItemLevel(whichItem)

    --  Update allowed type/level combinations.
    if (iType == ITEM_TYPE_PERMANENT) then
        bj_stockAllowedPermanent[iLevel] = true
    elseif (iType == ITEM_TYPE_CHARGED) then
        bj_stockAllowedCharged[iLevel] = true
    elseif (iType == ITEM_TYPE_ARTIFACT) then
        bj_stockAllowedArtifact[iLevel] = true
    else
        --  Not interested in this item type - ignore the item.
    end
end

-- ===========================================================================

--- Find a sellable item of the given type and level, and then add it.
---
--- **Patch:** 1.07.
function UpdateEachStockBuildingEnum()
    local iteration = 0
    local pickedItemId

    while true do
        pickedItemId = ChooseRandomItemEx(bj_stockPickedItemType, bj_stockPickedItemLevel)
        if IsItemIdSellable(pickedItemId) then break end

        --  If we get hung up on an entire class/level combo of unsellable
        --  items, or a very unlucky series of random numbers, give up.
        iteration = iteration + 1
        if (iteration > bj_STOCK_MAX_ITERATIONS) then
            return
        end
    end
    AddItemToStock(GetEnumUnit(), pickedItemId, 1, 1)
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param iType itemType
---@param iLevel integer
function UpdateEachStockBuilding(iType, iLevel)
    local g

    bj_stockPickedItemType = iType
    bj_stockPickedItemLevel = iLevel

    g = CreateGroup()
    GroupEnumUnitsOfType(g, "marketplace", nil)
    ForGroup(g, UpdateEachStockBuildingEnum)
    DestroyGroup(g)
end

-- ===========================================================================

--- Update stock inventory.
---
--- **Patch:** 1.07.
function PerformStockUpdates()
    local pickedItemId
    local pickedItemType
    local pickedItemLevel = 0
    local allowedCombinations = 0
    local iLevel

    --  Give each type/level combination a chance of being picked.
    iLevel = 1
    while true do
        if (bj_stockAllowedPermanent[iLevel]) then
            allowedCombinations = allowedCombinations + 1
            if (GetRandomInt(1, allowedCombinations) == 1) then
                pickedItemType = ITEM_TYPE_PERMANENT
                pickedItemLevel = iLevel
            end
        end
        if (bj_stockAllowedCharged[iLevel]) then
            allowedCombinations = allowedCombinations + 1
            if (GetRandomInt(1, allowedCombinations) == 1) then
                pickedItemType = ITEM_TYPE_CHARGED
                pickedItemLevel = iLevel
            end
        end
        if (bj_stockAllowedArtifact[iLevel]) then
            allowedCombinations = allowedCombinations + 1
            if (GetRandomInt(1, allowedCombinations) == 1) then
                pickedItemType = ITEM_TYPE_ARTIFACT
                pickedItemLevel = iLevel
            end
        end

        iLevel = iLevel + 1
        if iLevel > bj_MAX_ITEM_LEVEL then break end
    end

    --  Make sure we found a valid item type to add.
    if (allowedCombinations == 0) then
        return
    end

    UpdateEachStockBuilding(pickedItemType, pickedItemLevel)
end

-- ===========================================================================

--- Perform the first update, and then arrange future updates.
---
--- **Patch:** 1.07.
function StartStockUpdates()
    PerformStockUpdates()
    TimerStart(bj_stockUpdateTimer, bj_STOCK_RESTOCK_INTERVAL, true, PerformStockUpdates)
end

-- ===========================================================================

--- **Patch:** 1.07.
function RemovePurchasedItem()
    RemoveItemFromStock(GetSellingUnit(), GetItemTypeId(GetSoldItem()))
end

-- ===========================================================================

--- **Patch:** 1.07.
function InitNeutralBuildings()
    local iLevel

    --  Chart of allowed stock items.
    iLevel = 0
    while true do
        bj_stockAllowedPermanent[iLevel] = false
        bj_stockAllowedCharged[iLevel] = false
        bj_stockAllowedArtifact[iLevel] = false
        iLevel = iLevel + 1
        if iLevel > bj_MAX_ITEM_LEVEL then break end
    end

    --  Limit stock inventory slots.
    SetAllItemTypeSlots(bj_MAX_STOCK_ITEM_SLOTS)
    SetAllUnitTypeSlots(bj_MAX_STOCK_UNIT_SLOTS)

    --  Arrange the first update.
    bj_stockUpdateTimer = CreateTimer()
    TimerStart(bj_stockUpdateTimer, bj_STOCK_RESTOCK_INITIAL_DELAY, false, StartStockUpdates)

    --  Set up a trigger to fire whenever an item is sold.
    bj_stockItemPurchased = CreateTrigger()
    TriggerRegisterPlayerUnitEvent(bj_stockItemPurchased, Player(PLAYER_NEUTRAL_PASSIVE), EVENT_PLAYER_UNIT_SELL_ITEM,
        nil)
    TriggerAddAction(bj_stockItemPurchased, RemovePurchasedItem)
end

-- ===========================================================================

function MarkGameStarted()
    bj_gameStarted = true
    DestroyTimer(bj_gameStartedTimer)
end

-- ===========================================================================

function DetectGameStarted()
    bj_gameStartedTimer = CreateTimer()
    TimerStart(bj_gameStartedTimer, bj_GAME_STARTED_THRESHOLD, false, MarkGameStarted)
end

-- ===========================================================================

function InitBlizzard()
    --  Set up the Neutral Victim player slot, to torture the abandoned units
    --  of defeated players.  Since some triggers expect this player slot to
    --  exist, this is performed for all maps.
    ConfigureNeutralVictim()

    InitBlizzardGlobals()
    InitQueuedTriggers()
    InitRescuableBehaviorBJ()
    InitDNCSounds()
    InitMapRects()
    InitSummonableCaps()
    InitNeutralBuildings()
    DetectGameStarted()
end

-- ***************************************************************************
-- *
-- *  Random distribution
-- *
-- *  Used to select a random object from a given distribution of chances
-- *
-- *  - RandomDistReset clears the distribution list
-- *
-- *  - RandomDistAddItem adds a new object to the distribution list
-- *    with a given identifier and an integer chance to be chosen
-- *
-- *  - RandomDistChoose will use the current distribution list to choose
-- *    one of the objects randomly based on the chance distribution
-- *
-- *  Note that the chances are effectively normalized by their sum,
-- *  so only the relative values of each chance are important
-- *
-- ***************************************************************************

-- ===========================================================================

function RandomDistReset()
    bj_randDistCount = 0
end

-- ===========================================================================

---@param inID integer
---@param inChance integer
function RandomDistAddItem(inID, inChance)
    bj_randDistID[bj_randDistCount] = inID
    bj_randDistChance[bj_randDistCount] = inChance
    bj_randDistCount = bj_randDistCount + 1
end

-- ===========================================================================

--- **Note:** **Desyncs!** The random number generator is a global, shared
--- resource. Do not change its state in local blocks asynchronously.
---
---@see GetRandomInt
---@return integer
function RandomDistChoose()
    local sum = 0
    local chance = 0
    local index
    local foundID = -1
    local done

    --  No items?
    if (bj_randDistCount == 0) then
        return -1
    end

    --  Find sum of all chances
    index = 0
    while true do
        sum = sum + bj_randDistChance[index]

        index = index + 1
        if index == bj_randDistCount then break end
    end

    --  Choose random number within the total range
    chance = GetRandomInt(1, sum)

    --  Find ID which corresponds to this chance
    index = 0
    sum = 0
    done = false
    while true do
        sum = sum + bj_randDistChance[index]

        if (chance <= sum) then
            foundID = bj_randDistID[index]
            done = true
        end

        index = index + 1
        if (index == bj_randDistCount) then
            done = true
        end

        if done == true then break end
    end

    return foundID
end

-- ***************************************************************************
-- *
-- *  Drop item
-- *
-- *  Makes the given unit drop the given item
-- *
-- *  Note: This could potentially cause problems if the unit is standing
-- *        right on the edge of an unpathable area and happens to drop the
-- *        item into the unpathable area where nobody can get it...
-- *
-- ***************************************************************************

-- ===========================================================================

---@param inUnit unit = `GetTriggerUnit()`. Unit.
---@param inItemID integer = `FourCC 'texp'`. The rawcode of the item.
---@return item?
function UnitDropItem(inUnit, inItemID)
    local x
    local y
    local radius = 32
    local unitX
    local unitY
    local droppedItem

    if (inItemID == -1) then
        return nil
    end

    unitX = GetUnitX(inUnit)
    unitY = GetUnitY(inUnit)

    x = GetRandomReal(unitX - radius, unitX + radius)
    y = GetRandomReal(unitY - radius, unitY + radius)

    droppedItem = CreateItem(inItemID, x, y)

    SetItemDropID(droppedItem, GetUnitTypeId(inUnit))
    UpdateStockAvailability(droppedItem)

    return droppedItem
end

-- ===========================================================================

--- **Patch:** 1.07.
---@param inWidget widget
---@param inItemID integer = `FourCC 'texp'`. The rawcode of the item.
---@return item?
function WidgetDropItem(inWidget, inItemID)
    local x
    local y
    local radius = 32
    local widgetX
    local widgetY

    if (inItemID == -1) then
        return nil
    end

    widgetX = GetWidgetX(inWidget)
    widgetY = GetWidgetY(inWidget)

    x = GetRandomReal(widgetX - radius, widgetX + radius)
    y = GetRandomReal(widgetY - radius, widgetY + radius)

    return CreateItem(inItemID, x, y)
end

-- ***************************************************************************
-- *
-- *  Instanced Object Operation Functions
-- *
-- *  Get/Set specific fields for single unit/item/ability instance
-- *
-- ***************************************************************************

-- ===========================================================================

--- 'Is Last Instance Based Function Successful' - Is Last Instance Based Function Successful.
---
--- **Patch:** 1.31.0.11889.
---@return boolean
function BlzIsLastInstanceObjectFunctionSuccessful()
    return bj_lastInstObjFuncSuccessful
end

-- ===========================================================================

--- 'Set Ability Boolean Field' - Set Ability: `Ability`'s Boolean Field: `BooleanField` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityBooleanField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityBooleanField BooleanField.
---@param value boolean = `true`.
function BlzSetAbilityBooleanFieldBJ(whichAbility, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityBooleanField(whichAbility, whichField, value)
end

-- ===========================================================================

--- 'Set Ability Integer Field' - Set Ability: `Ability`'s Integer Field: `IntegerField` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityIntegerField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityIntegerField IntegerField.
---@param value integer = `0`, lim: `[0,)`.
function BlzSetAbilityIntegerFieldBJ(whichAbility, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityIntegerField(whichAbility, whichField, value)
end

-- ===========================================================================

--- 'Set Ability Real Field' - Set Ability: `Ability`'s Real Field: `RealField` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityRealField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityRealField RealField.
---@param value number = `0`.
function BlzSetAbilityRealFieldBJ(whichAbility, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityRealField(whichAbility, whichField, value)
end

-- ===========================================================================

--- 'Set Ability String Field' - Set Ability: `Ability`'s String Field: `StringField` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityStringField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityStringField StringField.
---@param value string
function BlzSetAbilityStringFieldBJ(whichAbility, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityStringField(whichAbility, whichField, value)
end

-- ===========================================================================

--- 'Set Ability Boolean Level Field' - Set Ability: `Ability`'s Boolean Level Field:
--- `BooleanLevelField` of Level: `Level` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityBooleanLevelField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityBooleanLevelField BooleanLevelField.
---@param level integer = `0`, lim: `[0,)`.
---@param value boolean = `true`.
function BlzSetAbilityBooleanLevelFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityBooleanLevelField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Set Ability Integer Level Field' - Set Ability: `Ability`'s Integer Level Field:
--- `IntegerLevelField` of Level: `Level` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityIntegerLevelField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityIntegerLevelField IntegerLevelField.
---@param level integer = `0`, lim: `[0,)`.
---@param value integer = `50`, lim: `[0,)`.
function BlzSetAbilityIntegerLevelFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityIntegerLevelField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Set Ability Real Level Field' - Set Ability: `Ability`'s Real
--- Level Field: `RealLevelField` of Level: `Level` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityRealLevelField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityRealLevelField RealLevelField.
---@param level integer = `0`, lim: `[0,)`.
---@param value number = `10`, lim: `[0,)`.
function BlzSetAbilityRealLevelFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityRealLevelField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Set Ability String Level Field' - Set Ability: `Ability`'s String Level Field:
--- `StringLevelField` of Level: `Level` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityStringLevelField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityStringLevelField StringLevelField.
---@param level integer = `0`, lim: `[0,)`.
---@param value string
function BlzSetAbilityStringLevelFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityStringLevelField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Set Ability Boolean Level Array Field' - Set Ability: `Ability`'s Boolean Level Array Field:
--- `BooleanLevelArrayField` of Level: `Level` and Index: `Index` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityBooleanLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityBooleanLevelArrayField BooleanLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param index integer = `0`, lim: `[0,)`.
---@param value boolean = `true`.
function BlzSetAbilityBooleanLevelArrayFieldBJ(whichAbility, whichField, level, index, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityBooleanLevelArrayField(whichAbility, whichField, level, index, value)
end

-- ===========================================================================

--- 'Set Ability Integer Level Array Field' - Set Ability: `Ability`'s Integer Level Array Field:
--- `IntegerLevelArrayField` of Level: `Level` and Index: `Index` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityIntegerLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityIntegerLevelArrayField IntegerLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param index integer = `0`, lim: `[0,)`.
---@param value integer = `FourCC 'Brej'`.
function BlzSetAbilityIntegerLevelArrayFieldBJ(whichAbility, whichField, level, index, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityIntegerLevelArrayField(whichAbility, whichField, level, index, value)
end

-- ===========================================================================

--- 'Set Ability Real Level Array Field' - Set Ability: `Ability`'s Real Level Array Field:
--- `RealLevelArrayField` of Level: `Level` and Index: `Index` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityRealLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityRealLevelArrayField RealLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param index integer = `0`.
---@param value number = `0`.
function BlzSetAbilityRealLevelArrayFieldBJ(whichAbility, whichField, level, index, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityRealLevelArrayField(whichAbility, whichField, level, index, value)
end

-- ===========================================================================

--- 'Set Ability String Level Array Field' - Set Ability: `Ability`'s String Level Array Field:
--- `StringLevelArrayField` of Level: `Level` and Index: `Index` to `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetAbilityStringLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityStringLevelArrayField StringLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param index integer = `0`.
---@param value string
function BlzSetAbilityStringLevelArrayFieldBJ(whichAbility, whichField, level, index, value)
    bj_lastInstObjFuncSuccessful = BlzSetAbilityStringLevelArrayField(whichAbility, whichField, level, index, value)
end

-- ===========================================================================

--- 'Ability Boolean Level Array Field - Add Element' - For Ability: `Ability`'s Boolean Level Array
--- Field: `BooleanLevelArrayField` of Level: `Level`, Add Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzAddAbilityBooleanLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityBooleanLevelArrayField BooleanLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param value boolean = `true`.
function BlzAddAbilityBooleanLevelArrayFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzAddAbilityBooleanLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability Integer Level Array Field - Add Element' - For Ability: `Ability`'s Integer Level Array
--- Field: `IntegerLevelArrayField` of Level: `Level`, Add Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzAddAbilityIntegerLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityIntegerLevelArrayField IntegerLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param value integer = `0`.
function BlzAddAbilityIntegerLevelArrayFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzAddAbilityIntegerLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability Real Level Array Field - Add Element' - For Ability: `Ability`'s Real Level Array
--- Field: `RealLevelArrayField` of Level: `Level`, Add Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzAddAbilityRealLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityRealLevelArrayField RealLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param value number = `0`.
function BlzAddAbilityRealLevelArrayFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzAddAbilityRealLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability String Level Array Field - Add Element' - For Ability: `Ability`'s String Level Array
--- Field: `StringLevelArrayField` of Level: `Level`, Add Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzAddAbilityStringLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityStringLevelArrayField StringLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param value string
function BlzAddAbilityStringLevelArrayFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzAddAbilityStringLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability Boolean Level Array Field - Remove Element' - For Ability: `Ability`'s Boolean Level
--- Array Field: `BooleanLevelArrayField` of Level: `Level`, Remove Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzRemoveAbilityBooleanLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityBooleanLevelArrayField BooleanLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param value boolean = `true`.
function BlzRemoveAbilityBooleanLevelArrayFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzRemoveAbilityBooleanLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability Integer Level Array Field - Remove Element' - For Ability: `Ability`'s Integer Level
--- Array Field: `IntegerLevelArrayField` of Level: `Level`, Remove Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzRemoveAbilityIntegerLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityIntegerLevelArrayField IntegerLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param value integer = `FourCC 'Brej'`.
function BlzRemoveAbilityIntegerLevelArrayFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzRemoveAbilityIntegerLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability Real Level Array Field - Remove Element' - For Ability: `Ability`'s Real Level Array
--- Field: `RealLevelArrayField` of Level: `Level`, Remove Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzRemoveAbilityRealLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityRealLevelArrayField RealLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param value number = `0`.
function BlzRemoveAbilityRealLevelArrayFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzRemoveAbilityRealLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability String Level Array Field - Remove Element' - For Ability: `Ability`'s String Level
--- Array Field: `StringLevelArrayField` of Level: `Level`, Remove Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzRemoveAbilityStringLevelArrayField use native instead.
---@param whichAbility ability Ability.
---@param whichField abilityStringLevelArrayField StringLevelArrayField.
---@param level integer = `0`, lim: `[0,)`.
---@param value string
function BlzRemoveAbilityStringLevelArrayFieldBJ(whichAbility, whichField, level, value)
    bj_lastInstObjFuncSuccessful = BlzRemoveAbilityStringLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Item Add Ability' - For Item: `Item`, Add Ability: `AbilityCode`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzItemAddAbility use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param abilCode integer AbilityCode.
function BlzItemAddAbilityBJ(whichItem, abilCode)
    bj_lastInstObjFuncSuccessful = BlzItemAddAbility(whichItem, abilCode)
end

-- ===========================================================================

--- 'Item Remove Ability' - For Item: `Item`, Remove Ability: `AbilityCode`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzItemRemoveAbility use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param abilCode integer AbilityCode.
function BlzItemRemoveAbilityBJ(whichItem, abilCode)
    bj_lastInstObjFuncSuccessful = BlzItemRemoveAbility(whichItem, abilCode)
end

-- ===========================================================================

--- 'Set Item Boolean Field' - Set Item: `Item`'s Boolean Field: `BooleanField` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetItemBooleanField use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param whichField itemBooleanField BooleanField.
---@param value boolean = `true`.
function BlzSetItemBooleanFieldBJ(whichItem, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetItemBooleanField(whichItem, whichField, value)
end

-- ===========================================================================

--- 'Set Item Integer Field' - Set Item: `Item`'s Integer Field: `IntegerField` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetItemIntegerField use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param whichField itemIntegerField IntegerField.
---@param value integer = `1`.
function BlzSetItemIntegerFieldBJ(whichItem, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetItemIntegerField(whichItem, whichField, value)
end

-- ===========================================================================

--- 'Set Item Real Field' - Set Item: `Item`'s Real Field: `RealField` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetItemRealField use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param whichField itemRealField RealField.
---@param value number = `100`.
function BlzSetItemRealFieldBJ(whichItem, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetItemRealField(whichItem, whichField, value)
end

-- ===========================================================================

--- 'Set Item String Field' - Set Item: `Item`'s String Field: `StringField` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetItemStringField use native instead.
---@param whichItem item = `GetLastCreatedItem()`. Item.
---@param whichField itemStringField StringField.
---@param value string
function BlzSetItemStringFieldBJ(whichItem, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetItemStringField(whichItem, whichField, value)
end

-- ===========================================================================

--- 'Set Unit Boolean Field' - Set Unit: `Unit`'s Boolean Field: `BooleanField` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetUnitBooleanField use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichField unitBooleanField BooleanField.
---@param value boolean = `true`.
function BlzSetUnitBooleanFieldBJ(whichUnit, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetUnitBooleanField(whichUnit, whichField, value)
end

-- ===========================================================================

--- 'Set Unit Integer Field' - Set Unit: `Unit`'s Integer Field: `IntegerField` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetUnitIntegerField use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichField unitIntegerField IntegerField.
---@param value integer = `1`.
function BlzSetUnitIntegerFieldBJ(whichUnit, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetUnitIntegerField(whichUnit, whichField, value)
end

-- ===========================================================================

--- 'Set Unit Real Field' - Set Unit: `Unit`'s Real Field: `RealField` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetUnitRealField use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichField unitRealField RealField.
---@param value number = `300`.
function BlzSetUnitRealFieldBJ(whichUnit, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetUnitRealField(whichUnit, whichField, value)
end

-- ===========================================================================

--- 'Set Unit String Field' - Set Unit: `Unit`'s String Field: `StringField` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetUnitStringField use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichField unitStringField StringField.
---@param value string
function BlzSetUnitStringFieldBJ(whichUnit, whichField, value)
    bj_lastInstObjFuncSuccessful = BlzSetUnitStringField(whichUnit, whichField, value)
end

-- ===========================================================================

--- 'Set Unit Weapon Boolean Field' - Set Unit: `Unit`'s Weapon
--- Boolean Field: `BooleanField`at Index:`Index` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetUnitWeaponBooleanField use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichField unitWeaponBooleanField BooleanField.
---@param index integer = `0`.
---@param value boolean = `true`.
function BlzSetUnitWeaponBooleanFieldBJ(whichUnit, whichField, index, value)
    bj_lastInstObjFuncSuccessful = BlzSetUnitWeaponBooleanField(whichUnit, whichField, index, value)
end

-- ===========================================================================

--- 'Set Unit Weapon Integer Field' - Set Unit: `Unit`'s Weapon
--- Integer Field: `IntegerField`at Index:`Index` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetUnitWeaponIntegerField use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichField unitWeaponIntegerField IntegerField.
---@param index integer = `0`.
---@param value integer = `1`.
function BlzSetUnitWeaponIntegerFieldBJ(whichUnit, whichField, index, value)
    bj_lastInstObjFuncSuccessful = BlzSetUnitWeaponIntegerField(whichUnit, whichField, index, value)
end

-- ===========================================================================

--- 'Set Unit Weapon Real Field' - Set Unit: `Unit`'s Weapon
--- Real Field: `RealField`at Index:`Index` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetUnitWeaponRealField use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichField unitWeaponRealField RealField.
---@param index integer = `0`.
---@param value number = `300`.
function BlzSetUnitWeaponRealFieldBJ(whichUnit, whichField, index, value)
    bj_lastInstObjFuncSuccessful = BlzSetUnitWeaponRealField(whichUnit, whichField, index, value)
end

-- ===========================================================================

--- 'Set Unit Weapon String Field' - Set Unit: `Unit`'s Weapon
--- String Field: `StringField`at Index:`Index` to Value: `Value`.
---
--- **Patch:** 1.31.0.11889.
---
---@see BlzSetUnitWeaponStringField use native instead.
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param whichField unitWeaponStringField StringField.
---@param index integer = `0`.
---@param value string
function BlzSetUnitWeaponStringFieldBJ(whichUnit, whichField, index, value)
    bj_lastInstObjFuncSuccessful = BlzSetUnitWeaponStringField(whichUnit, whichField, index, value)
end

-- ===========================================================================

--- **Patch:** 3.0.0.24268.
---
---@see BlzUnitEnableAuras
---@param whichUnit unit = `GetTriggerUnit()`. Unit.
---@param enable boolean = `false`. Enabled/Disabled.
function BlzEnableAuras(whichUnit, enable)
    BlzUnitEnableAuras(whichUnit, enable, false)
end
