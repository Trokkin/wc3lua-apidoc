--[[
	Attached to https://www.hiveworkshop.com/threads/a-comprehensive-guide-to-mapping-in-lua.341880/
	Compiled from Blizzard.j of Warcraft version 1.33.0.19308 using cjass2lua v1.12 https://github.com/goshante/cjass2lua
]]

---@meta
---@diagnostic disable

-- ===========================================================================
--  Blizzard.j ( define Jass2 functions that need to be in every map script )
-- ===========================================================================

-- -----------------------------------------------------------------------
--  Constants
--
--  Misc constants
bj_PI = 3.14159	---@type number
bj_E = 2.71828	---@type number
bj_CELLWIDTH = 128.0	---@type number
bj_CLIFFHEIGHT = 128.0	---@type number
bj_UNIT_FACING = 270.0	---@type number
bj_RADTODEG = 180.0 / bj_PI	---@type number
bj_DEGTORAD = bj_PI / 180.0	---@type number
bj_TEXT_DELAY_QUEST = 20.00	---@type number
bj_TEXT_DELAY_QUESTUPDATE = 20.00	---@type number
bj_TEXT_DELAY_QUESTDONE = 20.00	---@type number
bj_TEXT_DELAY_QUESTFAILED = 20.00	---@type number
bj_TEXT_DELAY_QUESTREQUIREMENT = 20.00	---@type number
bj_TEXT_DELAY_MISSIONFAILED = 20.00	---@type number
bj_TEXT_DELAY_ALWAYSHINT = 12.00	---@type number
bj_TEXT_DELAY_HINT = 12.00	---@type number
bj_TEXT_DELAY_SECRET = 10.00	---@type number
bj_TEXT_DELAY_UNITACQUIRED = 15.00	---@type number
bj_TEXT_DELAY_UNITAVAILABLE = 10.00	---@type number
bj_TEXT_DELAY_ITEMACQUIRED = 10.00	---@type number
bj_TEXT_DELAY_WARNING = 12.00	---@type number
bj_QUEUE_DELAY_QUEST = 5.00	---@type number
bj_QUEUE_DELAY_HINT = 5.00	---@type number
bj_QUEUE_DELAY_SECRET = 3.00	---@type number
bj_HANDICAP_EASY = 60.00	---@type number
bj_HANDICAP_NORMAL = 90.00	---@type number
bj_HANDICAPDAMAGE_EASY = 50.00	---@type number
bj_HANDICAPDAMAGE_NORMAL = 90.00	---@type number
bj_HANDICAPREVIVE_NOTHARD = 50.00	---@type number
bj_GAME_STARTED_THRESHOLD = 0.01	---@type number
bj_WAIT_FOR_COND_MIN_INTERVAL = 0.10	---@type number
bj_POLLED_WAIT_INTERVAL = 0.10	---@type number
bj_POLLED_WAIT_SKIP_THRESHOLD = 2.00	---@type number
--  Game constants
bj_MAX_INVENTORY = 6	---@type integer
bj_MAX_PLAYERS = GetBJMaxPlayers()	---@type integer
bj_PLAYER_NEUTRAL_VICTIM = GetBJPlayerNeutralVictim()	---@type integer
bj_PLAYER_NEUTRAL_EXTRA = GetBJPlayerNeutralExtra()	---@type integer
bj_MAX_PLAYER_SLOTS = GetBJMaxPlayerSlots()	---@type integer
bj_MAX_SKELETONS = 25	---@type integer
bj_MAX_STOCK_ITEM_SLOTS = 11	---@type integer
bj_MAX_STOCK_UNIT_SLOTS = 11	---@type integer
bj_MAX_ITEM_LEVEL = 10	---@type integer
--  Auto Save constants
bj_MAX_CHECKPOINTS = 5	---@type integer
--  Ideally these would be looked up from Units/MiscData.txt,
--  but there is currently no script functionality exposed to do that
bj_TOD_DAWN = 6.00	---@type number
bj_TOD_DUSK = 18.00	---@type number
--  Melee game settings:
--    - Starting Time of Day (TOD)
--    - Starting Gold
--    - Starting Lumber
--    - Starting Hero Tokens (free heroes)
--    - Max heroes allowed per player
--    - Max heroes allowed per hero type
--    - Distance from start loc to search for nearby mines
--
bj_MELEE_STARTING_TOD = 8.00	---@type number
bj_MELEE_STARTING_GOLD_V0 = 750	---@type integer
bj_MELEE_STARTING_GOLD_V1 = 500	---@type integer
bj_MELEE_STARTING_LUMBER_V0 = 200	---@type integer
bj_MELEE_STARTING_LUMBER_V1 = 150	---@type integer
bj_MELEE_STARTING_HERO_TOKENS = 1	---@type integer
bj_MELEE_HERO_LIMIT = 3	---@type integer
bj_MELEE_HERO_TYPE_LIMIT = 1	---@type integer
bj_MELEE_MINE_SEARCH_RADIUS = 2000	---@type number
bj_MELEE_CLEAR_UNITS_RADIUS = 1500	---@type number
bj_MELEE_CRIPPLE_TIMEOUT = 120.00	---@type number
bj_MELEE_CRIPPLE_MSG_DURATION = 20.00	---@type number
bj_MELEE_MAX_TWINKED_HEROES_V0 = 3	---@type integer
bj_MELEE_MAX_TWINKED_HEROES_V1 = 1	---@type integer
--  Delay between a creep's death and the time it may drop an item.
bj_CREEP_ITEM_DELAY = 0.50	---@type number
--  Timing settings for Marketplace inventories.
bj_STOCK_RESTOCK_INITIAL_DELAY = 120	---@type number
bj_STOCK_RESTOCK_INTERVAL = 30	---@type number
bj_STOCK_MAX_ITERATIONS = 20	---@type integer
--  Max events registered by a single "dest dies in region" event.
bj_MAX_DEST_IN_REGION_EVENTS = 64	---@type integer
--  Camera settings
bj_CAMERA_MIN_FARZ = 100	---@type integer
bj_CAMERA_DEFAULT_DISTANCE = 1650	---@type integer
bj_CAMERA_DEFAULT_FARZ = 5000	---@type integer
bj_CAMERA_DEFAULT_AOA = 304	---@type integer
bj_CAMERA_DEFAULT_FOV = 70	---@type integer
bj_CAMERA_DEFAULT_ROLL = 0	---@type integer
bj_CAMERA_DEFAULT_ROTATION = 90	---@type integer
--  Rescue
bj_RESCUE_PING_TIME = 2.00	---@type number
--  Transmission behavior settings
bj_NOTHING_SOUND_DURATION = 5.00	---@type number
bj_TRANSMISSION_PING_TIME = 1.00	---@type number
bj_TRANSMISSION_IND_RED = 255	---@type integer
bj_TRANSMISSION_IND_BLUE = 255	---@type integer
bj_TRANSMISSION_IND_GREEN = 255	---@type integer
bj_TRANSMISSION_IND_ALPHA = 255	---@type integer
bj_TRANSMISSION_PORT_HANGTIME = 1.50	---@type number
--  Cinematic mode settings
bj_CINEMODE_INTERFACEFADE = 0.50	---@type number
bj_CINEMODE_GAMESPEED = MAP_SPEED_NORMAL	---@type gamespeed
--  Cinematic mode volume levels
bj_CINEMODE_VOLUME_UNITMOVEMENT = 0.40	---@type number
bj_CINEMODE_VOLUME_UNITSOUNDS = 0.00	---@type number
bj_CINEMODE_VOLUME_COMBAT = 0.40	---@type number
bj_CINEMODE_VOLUME_SPELLS = 0.40	---@type number
bj_CINEMODE_VOLUME_UI = 0.00	---@type number
bj_CINEMODE_VOLUME_MUSIC = 0.55	---@type number
bj_CINEMODE_VOLUME_AMBIENTSOUNDS = 1.00	---@type number
bj_CINEMODE_VOLUME_FIRE = 0.60	---@type number
--  Speech mode volume levels
bj_SPEECH_VOLUME_UNITMOVEMENT = 0.25	---@type number
bj_SPEECH_VOLUME_UNITSOUNDS = 0.00	---@type number
bj_SPEECH_VOLUME_COMBAT = 0.25	---@type number
bj_SPEECH_VOLUME_SPELLS = 0.25	---@type number
bj_SPEECH_VOLUME_UI = 0.00	---@type number
bj_SPEECH_VOLUME_MUSIC = 0.55	---@type number
bj_SPEECH_VOLUME_AMBIENTSOUNDS = 1.00	---@type number
bj_SPEECH_VOLUME_FIRE = 0.60	---@type number
--  Smart pan settings
bj_SMARTPAN_TRESHOLD_PAN = 500	---@type number
bj_SMARTPAN_TRESHOLD_SNAP = 3500	---@type number
--  QueuedTriggerExecute settings
bj_MAX_QUEUED_TRIGGERS = 100	---@type integer
bj_QUEUED_TRIGGER_TIMEOUT = 180.00	---@type number
--  Campaign indexing constants
bj_CAMPAIGN_INDEX_T = 0	---@type integer
bj_CAMPAIGN_INDEX_H = 1	---@type integer
bj_CAMPAIGN_INDEX_U = 2	---@type integer
bj_CAMPAIGN_INDEX_O = 3	---@type integer
bj_CAMPAIGN_INDEX_N = 4	---@type integer
bj_CAMPAIGN_INDEX_XN = 5	---@type integer
bj_CAMPAIGN_INDEX_XH = 6	---@type integer
bj_CAMPAIGN_INDEX_XU = 7	---@type integer
bj_CAMPAIGN_INDEX_XO = 8	---@type integer
---@alias campIndex
---|0 # bj_CAMPAIGN_INDEX_T
---|1 # bj_CAMPAIGN_INDEX_H
---|2 # bj_CAMPAIGN_INDEX_U
---|3 # bj_CAMPAIGN_INDEX_O
---|4 # bj_CAMPAIGN_INDEX_N
---|5 # bj_CAMPAIGN_INDEX_XN
---|6 # bj_CAMPAIGN_INDEX_XH
---|7 # bj_CAMPAIGN_INDEX_XU
---|8 # bj_CAMPAIGN_INDEX_XO

--  Campaign offset constants (for mission indexing)
bj_CAMPAIGN_OFFSET_T = 0	---@type integer
bj_CAMPAIGN_OFFSET_H = 1	---@type integer
bj_CAMPAIGN_OFFSET_U = 2	---@type integer
bj_CAMPAIGN_OFFSET_O = 3	---@type integer
bj_CAMPAIGN_OFFSET_N = 4	---@type integer
bj_CAMPAIGN_OFFSET_XN = 5	---@type integer
bj_CAMPAIGN_OFFSET_XH = 6	---@type integer
bj_CAMPAIGN_OFFSET_XU = 7	---@type integer
bj_CAMPAIGN_OFFSET_XO = 8	---@type integer
--  Mission indexing constants
--  Tutorial
bj_MISSION_INDEX_T00 = bj_CAMPAIGN_OFFSET_T * 1000 + 0	---@type integer
bj_MISSION_INDEX_T01 = bj_CAMPAIGN_OFFSET_T * 1000 + 1	---@type integer
bj_MISSION_INDEX_T02 = bj_CAMPAIGN_OFFSET_T * 1000 + 2	---@type integer
bj_MISSION_INDEX_T03 = bj_CAMPAIGN_OFFSET_T * 1000 + 3	---@type integer
bj_MISSION_INDEX_T04 = bj_CAMPAIGN_OFFSET_T * 1000 + 4	---@type integer
--  Human
bj_MISSION_INDEX_H00 = bj_CAMPAIGN_OFFSET_H * 1000 + 0	---@type integer
bj_MISSION_INDEX_H01 = bj_CAMPAIGN_OFFSET_H * 1000 + 1	---@type integer
bj_MISSION_INDEX_H02 = bj_CAMPAIGN_OFFSET_H * 1000 + 2	---@type integer
bj_MISSION_INDEX_H03 = bj_CAMPAIGN_OFFSET_H * 1000 + 3	---@type integer
bj_MISSION_INDEX_H04 = bj_CAMPAIGN_OFFSET_H * 1000 + 4	---@type integer
bj_MISSION_INDEX_H05 = bj_CAMPAIGN_OFFSET_H * 1000 + 5	---@type integer
bj_MISSION_INDEX_H06 = bj_CAMPAIGN_OFFSET_H * 1000 + 6	---@type integer
bj_MISSION_INDEX_H07 = bj_CAMPAIGN_OFFSET_H * 1000 + 7	---@type integer
bj_MISSION_INDEX_H08 = bj_CAMPAIGN_OFFSET_H * 1000 + 8	---@type integer
bj_MISSION_INDEX_H09 = bj_CAMPAIGN_OFFSET_H * 1000 + 9	---@type integer
bj_MISSION_INDEX_H10 = bj_CAMPAIGN_OFFSET_H * 1000 + 10	---@type integer
bj_MISSION_INDEX_H11 = bj_CAMPAIGN_OFFSET_H * 1000 + 11	---@type integer
--  Undead
bj_MISSION_INDEX_U00 = bj_CAMPAIGN_OFFSET_U * 1000 + 0	---@type integer
bj_MISSION_INDEX_U01 = bj_CAMPAIGN_OFFSET_U * 1000 + 1	---@type integer
bj_MISSION_INDEX_U02 = bj_CAMPAIGN_OFFSET_U * 1000 + 2	---@type integer
bj_MISSION_INDEX_U03 = bj_CAMPAIGN_OFFSET_U * 1000 + 3	---@type integer
bj_MISSION_INDEX_U05 = bj_CAMPAIGN_OFFSET_U * 1000 + 4	---@type integer
bj_MISSION_INDEX_U07 = bj_CAMPAIGN_OFFSET_U * 1000 + 5	---@type integer
bj_MISSION_INDEX_U08 = bj_CAMPAIGN_OFFSET_U * 1000 + 6	---@type integer
bj_MISSION_INDEX_U09 = bj_CAMPAIGN_OFFSET_U * 1000 + 7	---@type integer
bj_MISSION_INDEX_U10 = bj_CAMPAIGN_OFFSET_U * 1000 + 8	---@type integer
bj_MISSION_INDEX_U11 = bj_CAMPAIGN_OFFSET_U * 1000 + 9	---@type integer
--  Orc
bj_MISSION_INDEX_O00 = bj_CAMPAIGN_OFFSET_O * 1000 + 0	---@type integer
bj_MISSION_INDEX_O01 = bj_CAMPAIGN_OFFSET_O * 1000 + 1	---@type integer
bj_MISSION_INDEX_O02 = bj_CAMPAIGN_OFFSET_O * 1000 + 2	---@type integer
bj_MISSION_INDEX_O03 = bj_CAMPAIGN_OFFSET_O * 1000 + 3	---@type integer
bj_MISSION_INDEX_O04 = bj_CAMPAIGN_OFFSET_O * 1000 + 4	---@type integer
bj_MISSION_INDEX_O05 = bj_CAMPAIGN_OFFSET_O * 1000 + 5	---@type integer
bj_MISSION_INDEX_O06 = bj_CAMPAIGN_OFFSET_O * 1000 + 6	---@type integer
bj_MISSION_INDEX_O07 = bj_CAMPAIGN_OFFSET_O * 1000 + 7	---@type integer
bj_MISSION_INDEX_O08 = bj_CAMPAIGN_OFFSET_O * 1000 + 8	---@type integer
bj_MISSION_INDEX_O09 = bj_CAMPAIGN_OFFSET_O * 1000 + 9	---@type integer
bj_MISSION_INDEX_O10 = bj_CAMPAIGN_OFFSET_O * 1000 + 10	---@type integer
--  Night Elf
bj_MISSION_INDEX_N00 = bj_CAMPAIGN_OFFSET_N * 1000 + 0	---@type integer
bj_MISSION_INDEX_N01 = bj_CAMPAIGN_OFFSET_N * 1000 + 1	---@type integer
bj_MISSION_INDEX_N02 = bj_CAMPAIGN_OFFSET_N * 1000 + 2	---@type integer
bj_MISSION_INDEX_N03 = bj_CAMPAIGN_OFFSET_N * 1000 + 3	---@type integer
bj_MISSION_INDEX_N04 = bj_CAMPAIGN_OFFSET_N * 1000 + 4	---@type integer
bj_MISSION_INDEX_N05 = bj_CAMPAIGN_OFFSET_N * 1000 + 5	---@type integer
bj_MISSION_INDEX_N06 = bj_CAMPAIGN_OFFSET_N * 1000 + 6	---@type integer
bj_MISSION_INDEX_N07 = bj_CAMPAIGN_OFFSET_N * 1000 + 7	---@type integer
bj_MISSION_INDEX_N08 = bj_CAMPAIGN_OFFSET_N * 1000 + 8	---@type integer
bj_MISSION_INDEX_N09 = bj_CAMPAIGN_OFFSET_N * 1000 + 9	---@type integer
--  Expansion Night Elf
bj_MISSION_INDEX_XN00 = bj_CAMPAIGN_OFFSET_XN * 1000 + 0	---@type integer
bj_MISSION_INDEX_XN01 = bj_CAMPAIGN_OFFSET_XN * 1000 + 1	---@type integer
bj_MISSION_INDEX_XN02 = bj_CAMPAIGN_OFFSET_XN * 1000 + 2	---@type integer
bj_MISSION_INDEX_XN03 = bj_CAMPAIGN_OFFSET_XN * 1000 + 3	---@type integer
bj_MISSION_INDEX_XN04 = bj_CAMPAIGN_OFFSET_XN * 1000 + 4	---@type integer
bj_MISSION_INDEX_XN05 = bj_CAMPAIGN_OFFSET_XN * 1000 + 5	---@type integer
bj_MISSION_INDEX_XN06 = bj_CAMPAIGN_OFFSET_XN * 1000 + 6	---@type integer
bj_MISSION_INDEX_XN07 = bj_CAMPAIGN_OFFSET_XN * 1000 + 7	---@type integer
bj_MISSION_INDEX_XN08 = bj_CAMPAIGN_OFFSET_XN * 1000 + 8	---@type integer
bj_MISSION_INDEX_XN09 = bj_CAMPAIGN_OFFSET_XN * 1000 + 9	---@type integer
bj_MISSION_INDEX_XN10 = bj_CAMPAIGN_OFFSET_XN * 1000 + 10	---@type integer
--  Expansion Human
bj_MISSION_INDEX_XH00 = bj_CAMPAIGN_OFFSET_XH * 1000 + 0	---@type integer
bj_MISSION_INDEX_XH01 = bj_CAMPAIGN_OFFSET_XH * 1000 + 1	---@type integer
bj_MISSION_INDEX_XH02 = bj_CAMPAIGN_OFFSET_XH * 1000 + 2	---@type integer
bj_MISSION_INDEX_XH03 = bj_CAMPAIGN_OFFSET_XH * 1000 + 3	---@type integer
bj_MISSION_INDEX_XH04 = bj_CAMPAIGN_OFFSET_XH * 1000 + 4	---@type integer
bj_MISSION_INDEX_XH05 = bj_CAMPAIGN_OFFSET_XH * 1000 + 5	---@type integer
bj_MISSION_INDEX_XH06 = bj_CAMPAIGN_OFFSET_XH * 1000 + 6	---@type integer
bj_MISSION_INDEX_XH07 = bj_CAMPAIGN_OFFSET_XH * 1000 + 7	---@type integer
bj_MISSION_INDEX_XH08 = bj_CAMPAIGN_OFFSET_XH * 1000 + 8	---@type integer
bj_MISSION_INDEX_XH09 = bj_CAMPAIGN_OFFSET_XH * 1000 + 9	---@type integer
--  Expansion Undead
bj_MISSION_INDEX_XU00 = bj_CAMPAIGN_OFFSET_XU * 1000 + 0	---@type integer
bj_MISSION_INDEX_XU01 = bj_CAMPAIGN_OFFSET_XU * 1000 + 1	---@type integer
bj_MISSION_INDEX_XU02 = bj_CAMPAIGN_OFFSET_XU * 1000 + 2	---@type integer
bj_MISSION_INDEX_XU03 = bj_CAMPAIGN_OFFSET_XU * 1000 + 3	---@type integer
bj_MISSION_INDEX_XU04 = bj_CAMPAIGN_OFFSET_XU * 1000 + 4	---@type integer
bj_MISSION_INDEX_XU05 = bj_CAMPAIGN_OFFSET_XU * 1000 + 5	---@type integer
bj_MISSION_INDEX_XU06 = bj_CAMPAIGN_OFFSET_XU * 1000 + 6	---@type integer
bj_MISSION_INDEX_XU07 = bj_CAMPAIGN_OFFSET_XU * 1000 + 7	---@type integer
bj_MISSION_INDEX_XU08 = bj_CAMPAIGN_OFFSET_XU * 1000 + 8	---@type integer
bj_MISSION_INDEX_XU09 = bj_CAMPAIGN_OFFSET_XU * 1000 + 9	---@type integer
bj_MISSION_INDEX_XU10 = bj_CAMPAIGN_OFFSET_XU * 1000 + 10	---@type integer
bj_MISSION_INDEX_XU11 = bj_CAMPAIGN_OFFSET_XU * 1000 + 11	---@type integer
bj_MISSION_INDEX_XU12 = bj_CAMPAIGN_OFFSET_XU * 1000 + 12	---@type integer
bj_MISSION_INDEX_XU13 = bj_CAMPAIGN_OFFSET_XU * 1000 + 13	---@type integer
--  Expansion Orc
bj_MISSION_INDEX_XO00 = bj_CAMPAIGN_OFFSET_XO * 1000 + 0	---@type integer
bj_MISSION_INDEX_XO01 = bj_CAMPAIGN_OFFSET_XO * 1000 + 1	---@type integer
bj_MISSION_INDEX_XO02 = bj_CAMPAIGN_OFFSET_XO * 1000 + 2	---@type integer
bj_MISSION_INDEX_XO03 = bj_CAMPAIGN_OFFSET_XO * 1000 + 3	---@type integer
--  Cinematic indexing constants
bj_CINEMATICINDEX_TOP = 0	---@type integer
bj_CINEMATICINDEX_HOP = 1	---@type integer
bj_CINEMATICINDEX_HED = 2	---@type integer
bj_CINEMATICINDEX_OOP = 3	---@type integer
bj_CINEMATICINDEX_OED = 4	---@type integer
bj_CINEMATICINDEX_UOP = 5	---@type integer
bj_CINEMATICINDEX_UED = 6	---@type integer
bj_CINEMATICINDEX_NOP = 7	---@type integer
bj_CINEMATICINDEX_NED = 8	---@type integer
bj_CINEMATICINDEX_XOP = 9	---@type integer
bj_CINEMATICINDEX_XED = 10	---@type integer
---@alias cineIndex
---|0 # bj_CINEMATICINDEX_TOP
---|1 # bj_CINEMATICINDEX_HOP
---|2 # bj_CINEMATICINDEX_HED
---|3 # bj_CINEMATICINDEX_OOP
---|4 # bj_CINEMATICINDEX_OED
---|5 # bj_CINEMATICINDEX_UOP
---|6 # bj_CINEMATICINDEX_UED
---|7 # bj_CINEMATICINDEX_NOP
---|8 # bj_CINEMATICINDEX_NED
---|9 # bj_CINEMATICINDEX_XOP
---|10 # bj_CINEMATICINDEX_XED

--  Alliance settings
bj_ALLIANCE_UNALLIED = 0	---@type integer
bj_ALLIANCE_UNALLIED_VISION = 1	---@type integer
bj_ALLIANCE_ALLIED = 2	---@type integer
bj_ALLIANCE_ALLIED_VISION = 3	---@type integer
bj_ALLIANCE_ALLIED_UNITS = 4	---@type integer
bj_ALLIANCE_ALLIED_ADVUNITS = 5	---@type integer
bj_ALLIANCE_NEUTRAL = 6	---@type integer
bj_ALLIANCE_NEUTRAL_VISION = 7	---@type integer
---@alias allianceState
---|0 # bj_ALLIANCE_UNALLIED
---|1 # bj_ALLIANCE_UNALLIED_VISION
---|2 # bj_ALLIANCE_ALLIED
---|3 # bj_ALLIANCE_ALLIED_VISION
---|4 # bj_ALLIANCE_ALLIED_UNITS
---|5 # bj_ALLIANCE_ALLIED_ADVUNITS
---|6 # bj_ALLIANCE_NEUTRAL
---|7 # bj_ALLIANCE_NEUTRAL_VISION

--  Keyboard Event Types
bj_KEYEVENTTYPE_DEPRESS = 0	---@type integer
bj_KEYEVENTTYPE_RELEASE = 1	---@type integer
---@alias keyEventType
---|0 # bj_KEYEVENTTYPE_DEPRESS
---|1 # bj_KEYEVENTTYPE_RELEASE

--  Keyboard Event Keys
bj_KEYEVENTKEY_LEFT = 0	---@type integer
bj_KEYEVENTKEY_RIGHT = 1	---@type integer
bj_KEYEVENTKEY_DOWN = 2	---@type integer
bj_KEYEVENTKEY_UP = 3	---@type integer
---@alias keyEventKey
---|0 # bj_KEYEVENTKEY_LEFT
---|1 # bj_KEYEVENTKEY_RIGHT
---|2 # bj_KEYEVENTKEY_DOWN
---|3 # bj_KEYEVENTKEY_UP

--  Mouse Event Types
bj_MOUSEEVENTTYPE_DOWN = 0	---@type integer
bj_MOUSEEVENTTYPE_UP = 1	---@type integer
bj_MOUSEEVENTTYPE_MOVE = 2	---@type integer
---@alias mouseEvent
---|0 # bj_MOUSEEVENTTYPE_DOWN
---|1 # bj_MOUSEEVENTTYPE_UP
---|2 # bj_MOUSEEVENTTYPE_MOVE

--  Transmission timing methods
bj_TIMETYPE_ADD = 0	---@type integer
bj_TIMETYPE_SET = 1	---@type integer
bj_TIMETYPE_SUB = 2	---@type integer
---@alias timeType
---| 0 # bj_TIMETYPE_ADD - If the transmission is extending beyond the sound's length, wait for it to finish, and then wait the additional time.
---| 1 # bj_TIMETYPE_SET - If we have a static duration wait, just perform the wait.
---| 2 # bj_TIMETYPE_SUB - If the transmission is cutting off the sound, wait for the sound to be mostly finished.

--  Camera bounds adjustment methods
bj_CAMERABOUNDS_ADJUST_ADD = 0	---@type integer
bj_CAMERABOUNDS_ADJUST_SUB = 1	---@type integer
---@alias boundsAdjust
---| 0 # bj_CAMERABOUNDS_ADJUST_ADD
---| 1 # bj_CAMERABOUNDS_ADJUST_SUB

--  Quest creation states
bj_QUESTTYPE_REQ_DISCOVERED = 0	---@type integer
bj_QUESTTYPE_REQ_UNDISCOVERED = 1	---@type integer
bj_QUESTTYPE_OPT_DISCOVERED = 2	---@type integer
bj_QUESTTYPE_OPT_UNDISCOVERED = 3	---@type integer
---@alias questState
---|0 # bj_QUESTTYPE_REQ_DISCOVERED
---|1 # bj_QUESTTYPE_REQ_UNDISCOVERED
---|2 # bj_QUESTTYPE_OPT_DISCOVERED
---|3 # bj_QUESTTYPE_OPT_UNDISCOVERED

--  Quest message types
bj_QUESTMESSAGE_DISCOVERED = 0	---@type integer
bj_QUESTMESSAGE_UPDATED = 1	---@type integer
bj_QUESTMESSAGE_COMPLETED = 2	---@type integer
bj_QUESTMESSAGE_FAILED = 3	---@type integer
bj_QUESTMESSAGE_REQUIREMENT = 4	---@type integer
bj_QUESTMESSAGE_MISSIONFAILED = 5	---@type integer
bj_QUESTMESSAGE_ALWAYSHINT = 6	---@type integer
bj_QUESTMESSAGE_HINT = 7	---@type integer
bj_QUESTMESSAGE_SECRET = 8	---@type integer
bj_QUESTMESSAGE_UNITACQUIRED = 9	---@type integer
bj_QUESTMESSAGE_UNITAVAILABLE = 10	---@type integer
bj_QUESTMESSAGE_ITEMACQUIRED = 11	---@type integer
bj_QUESTMESSAGE_WARNING = 12	---@type integer
---@alias questMsgType
---|0 # bj_QUESTMESSAGE_DISCOVERED
---|1 # bj_QUESTMESSAGE_UPDATED
---|2 # bj_QUESTMESSAGE_COMPLETED
---|3 # bj_QUESTMESSAGE_FAILED
---|4 # bj_QUESTMESSAGE_REQUIREMENT
---|5 # bj_QUESTMESSAGE_MISSIONFAILED
---|6 # bj_QUESTMESSAGE_ALWAYSHINT
---|7 # bj_QUESTMESSAGE_HINT
---|8 # bj_QUESTMESSAGE_SECRET
---|9 # bj_QUESTMESSAGE_UNITACQUIRED
---|10 # bj_QUESTMESSAGE_UNITAVAILABLE
---|11 # bj_QUESTMESSAGE_ITEMACQUIRED
---|12 # bj_QUESTMESSAGE_WARNING

--  Leaderboard sorting methods
bj_SORTTYPE_SORTBYVALUE = 0	---@type integer
bj_SORTTYPE_SORTBYPLAYER = 1	---@type integer
bj_SORTTYPE_SORTBYLABEL = 2	---@type integer
---@alias sortType
---|0 # bj_SORTTYPE_SORTBYVALUE
---|1 # bj_SORTTYPE_SORTBYPLAYER
---|2 # bj_SORTTYPE_SORTBYLABEL

--  Cinematic fade filter methods
bj_CINEFADETYPE_FADEIN = 0	---@type integer
bj_CINEFADETYPE_FADEOUT = 1	---@type integer
bj_CINEFADETYPE_FADEOUTIN = 2	---@type integer
---@alias fadeType
---| 0 # bj_CINEFADETYPE_FADEIN - Fade in from the requested color.
---| 1 # bj_CINEFADETYPE_FADEOUT - Fade out to the requested color.
---| 2 # bj_CINEFADETYPE_FADEOUTIN - Fade out to the requested color, and then fade back in from it.

--  Buff removal methods
bj_REMOVEBUFFS_POSITIVE = 0	---@type integer
bj_REMOVEBUFFS_NEGATIVE = 1	---@type integer
bj_REMOVEBUFFS_ALL = 2	---@type integer
bj_REMOVEBUFFS_NONTLIFE = 3	---@type integer
---@alias removeBuffs
---|0 # bj_REMOVEBUFFS_POSITIVE
---|1 # bj_REMOVEBUFFS_NEGATIVE
---|2 # bj_REMOVEBUFFS_ALL
---|3 # bj_REMOVEBUFFS_NONTLIFE

--  Buff properties - polarity
bj_BUFF_POLARITY_POSITIVE = 0	---@type integer
bj_BUFF_POLARITY_NEGATIVE = 1	---@type integer
bj_BUFF_POLARITY_EITHER = 2	---@type integer
---@alias buffPolarity
---|0 # bj_BUFF_POLARITY_POSITIVE
---|1 # bj_BUFF_POLARITY_NEGATIVE
---|2 # bj_BUFF_POLARITY_EITHER

--  Buff properties - resist type
bj_BUFF_RESIST_MAGIC = 0	---@type integer
bj_BUFF_RESIST_PHYSICAL = 1	---@type integer
bj_BUFF_RESIST_EITHER = 2	---@type integer
bj_BUFF_RESIST_BOTH = 3	---@type integer
---@alias buffResist
---|0 # bj_BUFF_RESIST_MAGIC
---|1 # bj_BUFF_RESIST_PHYSICAL
---|2 # bj_BUFF_RESIST_EITHER
---|3 # bj_BUFF_RESIST_BOTH

--  Hero stats
bj_HEROSTAT_STR = 0	---@type integer
bj_HEROSTAT_AGI = 1	---@type integer
bj_HEROSTAT_INT = 2	---@type integer
---@alias heroStat
---|0 # bj_HEROSTAT_STR
---|1 # bj_HEROSTAT_AGI
---|2 # bj_HEROSTAT_INT

--  Hero skill point modification methods
bj_MODIFYMETHOD_ADD = 0	---@type integer
bj_MODIFYMETHOD_SUB = 1	---@type integer
bj_MODIFYMETHOD_SET = 2	---@type integer
---@alias modifyMethod
---|0 # bj_MODIFYMETHOD_ADD
---|1 # bj_MODIFYMETHOD_SUB
---|2 # bj_MODIFYMETHOD_SET

--  Unit state adjustment methods (for replaced units)
bj_UNIT_STATE_METHOD_ABSOLUTE = 0	---@type integer
bj_UNIT_STATE_METHOD_RELATIVE = 1	---@type integer
bj_UNIT_STATE_METHOD_DEFAULTS = 2	---@type integer
bj_UNIT_STATE_METHOD_MAXIMUM = 3	---@type integer
---@alias unitStateAdjMethod
---|0 # bj_UNIT_STATE_METHOD_ABSOLUTE
---|1 # bj_UNIT_STATE_METHOD_RELATIVE
---|2 # bj_UNIT_STATE_METHOD_DEFAULTS
---|3 # bj_UNIT_STATE_METHOD_MAXIMUM

--  Gate operations
bj_GATEOPERATION_CLOSE = 0	---@type integer
bj_GATEOPERATION_OPEN = 1	---@type integer
bj_GATEOPERATION_DESTROY = 2	---@type integer
---@alias gateOp
---|0 # bj_GATEOPERATION_CLOSE
---|1 # bj_GATEOPERATION_OPEN
---|2 # bj_GATEOPERATION_DESTROY

--  Game cache value types
bj_GAMECACHE_BOOLEAN = 0	---@type integer
bj_GAMECACHE_INTEGER = 1	---@type integer
bj_GAMECACHE_REAL = 2	---@type integer
bj_GAMECACHE_UNIT = 3	---@type integer
bj_GAMECACHE_STRING = 4	---@type integer
---@alias cacheType
---|0 # bj_GAMECACHE_BOOLEAN
---|1 # bj_GAMECACHE_INTEGER
---|2 # bj_GAMECACHE_REAL
---|3 # bj_GAMECACHE_UNIT
---|4 # bj_GAMECACHE_STRING

--  Hashtable value types
bj_HASHTABLE_BOOLEAN = 0	---@type integer
bj_HASHTABLE_INTEGER = 1	---@type integer
bj_HASHTABLE_REAL = 2	---@type integer
bj_HASHTABLE_STRING = 3	---@type integer
bj_HASHTABLE_HANDLE = 4	---@type integer
---@alias htType
---|0 # bj_HASHTABLE_BOOLEAN
---|1 # bj_HASHTABLE_INTEGER
---|2 # bj_HASHTABLE_REAL
---|3 # bj_HASHTABLE_STRING
---|4 # bj_HASHTABLE_HANDLE

--  Item status types
---@see IsItemVisible
bj_ITEM_STATUS_HIDDEN = 0	---@type integer
---@see IsItemOwned
bj_ITEM_STATUS_OWNED = 1	---@type integer
---@see IsItemInvulnerable
bj_ITEM_STATUS_INVULNERABLE = 2	---@type integer
---@see IsItemPowerup
bj_ITEM_STATUS_POWERUP = 3	---@type integer
---@see IsItemSellable
bj_ITEM_STATUS_SELLABLE = 4	---@type integer
---@see IsItemPawnable
bj_ITEM_STATUS_PAWNABLE = 5	---@type integer
---@alias itemStatus
---|0 # bj_ITEM_STATUS_HIDDEN
---|1 # bj_ITEM_STATUS_OWNED
---|2 # bj_ITEM_STATUS_INVULNERABLE
---|3 # bj_ITEM_STATUS_POWERUP
---|4 # bj_ITEM_STATUS_SELLABLE
---|5 # bj_ITEM_STATUS_PAWNABLE

--  Itemcode status types
---@see IsItemIdPawnable
bj_ITEMCODE_STATUS_POWERUP = 0	---@type integer
---@see IsItemIdSellable
bj_ITEMCODE_STATUS_SELLABLE = 1	---@type integer
---@see IsItemIdPowerup
bj_ITEMCODE_STATUS_PAWNABLE = 2	---@type integer
---@alias itemCodeStatus
---|0 # bj_ITEMCODE_STATUS_POWERUP
---|1 # bj_ITEMCODE_STATUS_SELLABLE
---|2 # bj_ITEMCODE_STATUS_PAWNABLE

--  Minimap ping styles
bj_MINIMAPPINGSTYLE_SIMPLE = 0	---@type integer
bj_MINIMAPPINGSTYLE_FLASHY = 1	---@type integer
bj_MINIMAPPINGSTYLE_ATTACK = 2	---@type integer
---@alias pingStyle
---|0 # bj_MINIMAPPINGSTYLE_SIMPLE default shape of a rotating circle with 4 arrows pointing inwards and periodically emitting a growing circle that fades out like a pulse. There is also a dot in the center.
---|1 # bj_MINIMAPPINGSTYLE_FLASHY adds some extra effects
---|2 # bj_MINIMAPPINGSTYLE_ATTACK is always red

--  Campaign Minimap icon styles
bj_CAMPPINGSTYLE_PRIMARY = 0	---@type integer
bj_CAMPPINGSTYLE_PRIMARY_GREEN = 1	---@type integer
bj_CAMPPINGSTYLE_PRIMARY_RED = 2	---@type integer
bj_CAMPPINGSTYLE_BONUS = 3	---@type integer
bj_CAMPPINGSTYLE_TURNIN = 4	---@type integer
bj_CAMPPINGSTYLE_BOSS = 5	---@type integer
bj_CAMPPINGSTYLE_CONTROL_ALLY = 6	---@type integer
bj_CAMPPINGSTYLE_CONTROL_NEUTRAL = 7	---@type integer
bj_CAMPPINGSTYLE_CONTROL_ENEMY = 8	---@type integer
---@alias campIconStyle
---|0 # bj_CAMPPINGSTYLE_PRIMARY
---|1 # bj_CAMPPINGSTYLE_PRIMARY_GREEN
---|2 # bj_CAMPPINGSTYLE_PRIMARY_RED
---|3 # bj_CAMPPINGSTYLE_BONUS
---|4 # bj_CAMPPINGSTYLE_TURNIN
---|5 # bj_CAMPPINGSTYLE_BOSS
---|6 # bj_CAMPPINGSTYLE_CONTROL_ALLY
---|7 # bj_CAMPPINGSTYLE_CONTROL_NEUTRAL
---|8 # bj_CAMPPINGSTYLE_CONTROL_ENEMY

--  Corpse creation settings
bj_CORPSE_MAX_DEATH_TIME = 8.00	---@type number
--  Corpse creation styles
bj_CORPSETYPE_FLESH = 0	---@type integer
bj_CORPSETYPE_BONE = 1	---@type integer
---@alias corpseCreation
---|0 # bj_CORPSETYPE_FLESH
---|1 # bj_CORPSETYPE_BONE

--  Elevator pathing-blocker destructable code
bj_ELEVATOR_BLOCKER_CODE = FourCC('DTep')	---@type integer
bj_ELEVATOR_CODE01 = FourCC('DTrf')	---@type integer
bj_ELEVATOR_CODE02 = FourCC('DTrx')	---@type integer
--  Elevator wall codes
bj_ELEVATOR_WALL_TYPE_ALL = 0	---@type integer
bj_ELEVATOR_WALL_TYPE_EAST = 1	---@type integer
bj_ELEVATOR_WALL_TYPE_NORTH = 2	---@type integer
bj_ELEVATOR_WALL_TYPE_SOUTH = 3	---@type integer
bj_ELEVATOR_WALL_TYPE_WEST = 4	---@type integer
---@alias elevatorWall
---|0 # bj_ELEVATOR_WALL_TYPE_ALL
---|1 # bj_ELEVATOR_WALL_TYPE_EAST
---|2 # bj_ELEVATOR_WALL_TYPE_NORTH
---|3 # bj_ELEVATOR_WALL_TYPE_SOUTH
---|4 # bj_ELEVATOR_WALL_TYPE_WEST

-- -----------------------------------------------------------------------
--  Variables
--

--  Force predefs

--- 'Nothing - All Players'. Includes unused and neutral players.
--- Better loop over [ 0; bj_MAX_PLAYER_SLOTS ) to enumerate this force.
bj_FORCE_ALL_PLAYERS = nil	---@type force
bj_FORCE_PLAYER = {}	---@type force
bj_MELEE_MAX_TWINKED_HEROES = 0	---@type integer

--  Map area rects

--- This is the area to which units are restricted.
--- This area typically extends just beyond the camera bounds.
---@see GetCameraMargin
bj_mapInitialPlayableArea = nil	---@type rect
--- This is the area to which the camera target is restricted at map initialization.
bj_mapInitialCameraBounds = nil	---@type rect
--  Utility function vars
bj_forLoopAIndex = 0	---@type integer
bj_forLoopBIndex = 0	---@type integer
bj_forLoopAIndexEnd = 0	---@type integer
bj_forLoopBIndexEnd = 0	---@type integer
bj_slotControlReady = false	---@type boolean
bj_slotControlUsed = {}	---@type { [integer]: boolean }
bj_slotControl = {}	---@type { [integer]: mapControl }
--  Game started detection vars
bj_gameStartedTimer = nil	---@type timer
bj_gameStarted = false	---@type boolean
bj_volumeGroupsTimer = CreateTimer()	---@type timer
--  Singleplayer check
bj_isSinglePlayer = false	---@type boolean
--  Day/Night Cycle vars
bj_dncSoundsDay = nil	---@type trigger
bj_dncSoundsNight = nil	---@type trigger
bj_dayAmbientSound = nil	---@type sound
bj_nightAmbientSound = nil	---@type sound
bj_dncSoundsDawn = nil	---@type trigger
bj_dncSoundsDusk = nil	---@type trigger
bj_dawnSound = nil	---@type sound
bj_duskSound = nil	---@type sound
bj_useDawnDuskSounds = true	---@type boolean
bj_dncIsDaytime = false	---@type boolean
--  Triggered sounds
-- sound              bj_pingMinimapSound         = null
bj_rescueSound = nil	---@type sound
bj_questDiscoveredSound = nil	---@type sound
bj_questUpdatedSound = nil	---@type sound
bj_questCompletedSound = nil	---@type sound
bj_questFailedSound = nil	---@type sound
bj_questHintSound = nil	---@type sound
bj_questSecretSound = nil	---@type sound
bj_questItemAcquiredSound = nil	---@type sound
bj_questWarningSound = nil	---@type sound
bj_victoryDialogSound = nil	---@type sound
bj_defeatDialogSound = nil	---@type sound
--  Marketplace vars
bj_stockItemPurchased = nil	---@type trigger
bj_stockUpdateTimer = nil	---@type timer
bj_stockAllowedPermanent = {}	---@type boolean
bj_stockAllowedCharged = {}	---@type boolean
bj_stockAllowedArtifact = {}	---@type boolean
bj_stockPickedItemLevel = 0	---@type integer
-- bj_stockPickedItemType	---@type itemType
--  Melee vars
bj_meleeVisibilityTrained = nil	---@type trigger
bj_meleeVisibilityIsDay = true	---@type boolean
bj_meleeGrantHeroItems = false	---@type boolean
bj_meleeNearestMineToLoc = nil	---@type location
bj_meleeNearestMine = nil	---@type unit
bj_meleeNearestMineDist = 0.00	---@type number
bj_meleeGameOver = false	---@type boolean
bj_meleeDefeated = {}	---@type boolean
bj_meleeVictoried = {}	---@type boolean
bj_ghoul = {}	---@type unit
bj_crippledTimer = {}	---@type timer
bj_crippledTimerWindows = {}	---@type timerdialog
bj_playerIsCrippled = {}	---@type boolean
bj_playerIsExposed = {}	---@type boolean
bj_finishSoonAllExposed = false	---@type boolean
bj_finishSoonTimerDialog = nil	---@type timerdialog
bj_meleeTwinkedHeroes = {}	---@type integer
--  Rescue behavior vars
bj_rescueUnitBehavior = nil	---@type trigger
bj_rescueChangeColorUnit = true	---@type boolean
bj_rescueChangeColorBldg = true	---@type boolean
--  Transmission vars
bj_cineSceneEndingTimer = nil	---@type timer
bj_cineSceneLastSound = nil	---@type sound
bj_cineSceneBeingSkipped = nil	---@type trigger
--  Cinematic mode vars
bj_cineModePriorSpeed = MAP_SPEED_NORMAL	---@type gamespeed
bj_cineModePriorFogSetting = false	---@type boolean
bj_cineModePriorMaskSetting = false	---@type boolean
bj_cineModeAlreadyIn = false	---@type boolean
bj_cineModePriorDawnDusk = false	---@type boolean
bj_cineModeSavedSeed = 0	---@type integer
--  Cinematic fade vars
bj_cineFadeFinishTimer = nil	---@type timer
bj_cineFadeContinueTimer = nil	---@type timer
bj_cineFadeContinueRed = 0	---@type number
bj_cineFadeContinueGreen = 0	---@type number
bj_cineFadeContinueBlue = 0	---@type number
bj_cineFadeContinueTrans = 0	---@type number
bj_cineFadeContinueDuration = 0	---@type number
bj_cineFadeContinueTex = ""	---@type string
--  QueuedTriggerExecute vars
bj_queuedExecTotal = 0	---@type integer
bj_queuedExecTriggers = {}	---@type trigger
bj_queuedExecUseConds = {}	---@type boolean
bj_queuedExecTimeoutTimer = CreateTimer()	---@type timer
bj_queuedExecTimeout = nil	---@type trigger
--  Helper vars (for Filter and Enum funcs)
bj_destInRegionDiesCount = 0	---@type integer
bj_destInRegionDiesTrig = nil	---@type trigger
bj_groupCountUnits = 0	---@type integer
bj_forceCountPlayers = 0	---@type integer
bj_groupEnumTypeId = 0	---@type integer
bj_groupEnumOwningPlayer = nil	---@type player
bj_groupAddGroupDest = nil	---@type group
bj_groupRemoveGroupDest = nil	---@type group
bj_groupRandomConsidered = 0	---@type integer
bj_groupRandomCurrentPick = nil	---@type unit
bj_groupLastCreatedDest = nil	---@type group
bj_randomSubGroupGroup = nil	---@type group
bj_randomSubGroupWant = 0	---@type integer
bj_randomSubGroupTotal = 0	---@type integer
bj_randomSubGroupChance = 0	---@type number
bj_destRandomConsidered = 0	---@type integer
bj_destRandomCurrentPick = nil	---@type destructable
bj_elevatorWallBlocker = nil	---@type destructable
bj_elevatorNeighbor = nil	---@type destructable
bj_itemRandomConsidered = 0	---@type integer
bj_itemRandomCurrentPick = nil	---@type item
bj_forceRandomConsidered = 0	---@type integer
bj_forceRandomCurrentPick = nil	---@type player
bj_makeUnitRescuableUnit = nil	---@type unit
bj_makeUnitRescuableFlag = true	---@type boolean
bj_pauseAllUnitsFlag = true	---@type boolean
bj_enumDestructableCenter = nil	---@type location
bj_enumDestructableRadius = 0	---@type number
bj_setPlayerTargetColor = nil	---@type playerColor
bj_isUnitGroupDeadResult = true	---@type boolean
bj_isUnitGroupEmptyResult = true	---@type boolean
bj_isUnitGroupInRectResult = true	---@type boolean
bj_isUnitGroupInRectRect = nil	---@type rect
bj_changeLevelShowScores = false	---@type boolean
bj_changeLevelMapName = nil	---@type string
bj_suspendDecayFleshGroup = CreateGroup()	---@type group
bj_suspendDecayBoneGroup = CreateGroup()	---@type group
bj_delayedSuspendDecayTimer = CreateTimer()	---@type timer
bj_delayedSuspendDecayTrig = nil	---@type trigger
bj_livingPlayerUnitsTypeId = 0	---@type integer
bj_lastDyingWidget = nil	---@type widget
--  Random distribution vars
bj_randDistCount = 0	---@type integer
bj_randDistID = {}	---@type integer
bj_randDistChance = {}	---@type integer
--  Last X'd vars
bj_lastCreatedUnit = nil	---@type unit
bj_lastCreatedItem = nil	---@type item
bj_lastRemovedItem = nil	---@type item
bj_lastHauntedGoldMine = nil	---@type unit
bj_lastCreatedDestructable = nil	---@type destructable
bj_lastCreatedGroup = CreateGroup()	---@type group
bj_lastCreatedFogModifier = nil	---@type fogmodifier
bj_lastCreatedEffect = nil	---@type effect
bj_lastCreatedWeatherEffect = nil	---@type weathereffect
bj_lastCreatedTerrainDeformation = nil	---@type terraindeformation
bj_lastCreatedQuest = nil	---@type quest
bj_lastCreatedQuestItem = nil	---@type questitem
bj_lastCreatedDefeatCondition = nil	---@type defeatcondition
bj_lastStartedTimer = CreateTimer()	---@type timer
bj_lastCreatedTimerDialog = nil	---@type timerdialog
bj_lastCreatedLeaderboard = nil	---@type leaderboard
bj_lastCreatedMultiboard = nil	---@type multiboard
bj_lastPlayedSound = nil	---@type sound
bj_lastPlayedMusic = ""	---@type string
bj_lastTransmissionDuration = 0	---@type number
bj_lastCreatedGameCache = nil	---@type gamecache
bj_lastCreatedHashtable = nil	---@type hashtable
bj_lastLoadedUnit = nil	---@type unit
bj_lastCreatedButton = nil	---@type button
bj_lastReplacedUnit = nil	---@type unit
bj_lastCreatedTextTag = nil	---@type texttag
bj_lastCreatedLightning = nil	---@type lightning
bj_lastCreatedImage = nil	---@type image
bj_lastCreatedUbersplat = nil	---@type ubersplat
bj_lastCreatedMinimapIcon = nil	---@type minimapicon
bj_lastCreatedCommandButtonEffect = nil	---@type commandbuttoneffect
--  Filter function vars
filterIssueHauntOrderAtLocBJ = nil	---@type boolexpr
filterEnumDestructablesInCircleBJ = nil	---@type boolexpr
filterGetUnitsInRectOfPlayer = nil	---@type boolexpr
filterGetUnitsOfTypeIdAll = nil	---@type boolexpr
filterGetUnitsOfPlayerAndTypeId = nil	---@type boolexpr
filterMeleeTrainedUnitIsHeroBJ = nil	---@type boolexpr
filterLivingPlayerUnitsOfTypeId = nil	---@type boolexpr
--  Memory cleanup vars
bj_wantDestroyGroup = false	---@type boolean
--  Instanced Operation Results
bj_lastInstObjFuncSuccessful = true	---@type boolean
-- ***************************************************************************
--
-- *  Debugging Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param msg string
function BJDebugMsg(msg)
	local i = 0
	while true do
		DisplayTimedTextToPlayer(Player(i), 0, 0, 60, msg)
		i = i + 1
		if i == bj_MAX_PLAYERS then break end
	end
end
-- ***************************************************************************
--
-- *  Math Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param a number
---@param b number
---@return number
function RMinBJ(a, b)
	if (a < b) then
		return a
	else
		return b
	end
end

-- ===========================================================================

---@param a number
---@param b number
---@return number
function RMaxBJ(a, b)
	if (a < b) then
		return b
	else
		return a
	end
end

-- ===========================================================================

---@param a number
---@return number
function RAbsBJ(a)
	if (a >= 0) then
		return a
	else
		return -a
	end
end

-- ===========================================================================

---@param a number
---@return number
function RSignBJ(a)
	if (a >= 0.0) then
		return 1.0
	else
		return -1.0
	end
end

-- ===========================================================================

--- 'Math - Min'. <br> "Min(`Value 1`, `Value 2`)"
---@param a integer
---@param b integer
---@return integer min
function IMinBJ(a, b)
	if (a < b) then
		return a
	else
		return b
	end
end

-- ===========================================================================

--- 'Math - Max'. <br> "Max(`Value 1`, `Value 2`)"
---@param a integer
---@param b integer
---@return integer max
function IMaxBJ(a, b)
	if (a < b) then
		return b
	else
		return a
	end
end

-- ===========================================================================

--- 'Math - Abs'. Calculates the absolute value of a number.
--- <br> "Abs(`Value`)"
---@param a integer
---@return integer abs
function IAbsBJ(a)
	if (a >= 0) then
		return a
	else
		return -a
	end
end

-- ===========================================================================

--- 'Math - Sign'. Calculates the sign of a number.
--- The sign of a negative number is -1. The sign of a nonnegative number is 1.
--- <br> "Sign(`Value`)"
---@param a integer
---@return integer sign limits: `1` or `-1`
function ISignBJ(a)
	if (a >= 0) then
		return 1
	else
		return -1
	end
end

-- ===========================================================================

---@param degrees number
---@return number
function SinBJ(degrees)
	return Sin(degrees * bj_DEGTORAD)
end

-- ===========================================================================

--- 'Math - Cosine'. The angle specified is expected to be in degrees.
---@see Cos
---@param degrees number default: `GetUnitFacing()`
---@return number
function CosBJ(degrees)
	return Cos(degrees * bj_DEGTORAD)
end

-- ===========================================================================

---@param degrees number
---@return number
function TanBJ(degrees)
	return Tan(degrees * bj_DEGTORAD)
end

-- ===========================================================================

--- 'Math - Arcsine'. The angle returned is in degrees.
---@see Asin
---@param degrees number limits: `[-1,1]`
---@return number `0` for invalid input
function AsinBJ(degrees)
	return Asin(degrees) * bj_RADTODEG
end

-- ===========================================================================

--- 'Math - Arccosine'. The angle returned is in degrees.
---@see Acos
---@param degrees number limits: [-1,1]
---@return number `0` for invalid input
function AcosBJ(degrees)
	return Acos(degrees) * bj_RADTODEG
end

-- ===========================================================================

--- 'Math - Arctangent (From Angle)'. The angle returned is in degrees.
---@see Atan
---@param degrees number
---@return number
function AtanBJ(degrees)
	return Atan(degrees) * bj_RADTODEG
end

-- ===========================================================================

--- 'Math - Arctangent (From Deltas)'. The angle returned is in degrees.
---@see Atan2
---@see AngleBetweenPoints
---@param y number
---@param x number
---@return number `0`, if `x=0` and `y=0`
function Atan2BJ(y, x)
	return Atan2(y, x) * bj_RADTODEG
end

-- ===========================================================================

--- 'Math - Angle Between Points'. Returns the angle of a line from one point to another.
--- The angle is in degrees counting counter-clockwise from East.
--- <br> "Angle from `Point` to `Point`"
---@see Atan2
---@param locA location default: `GetUnitLoc`
---@param locB location default: `GetUnitLoc`
---@return number `0`, if `locA=locB`
function AngleBetweenPoints(locA, locB)
	return bj_RADTODEG * Atan2(GetLocationY(locB) - GetLocationY(locA), GetLocationX(locB) - GetLocationX(locA))
end

-- ===========================================================================

--- 'Math - Distance Between Points'.
--- Returns the Euclidean distance between two points, ignoring height.
--- <br> "Distance between `Point` and `Point`"
---@param locA location default: `GetUnitLoc`
---@param locB location default: `GetUnitLoc`
---@return number
---@see SquareRoot
function DistanceBetweenPoints(locA, locB)
	local dx = GetLocationX(locB) - GetLocationX(locA)
	local dy = GetLocationY(locB) - GetLocationY(locA)
	return SquareRoot(dx * dx + dy * dy)
end

-- ===========================================================================

---@param source location
---@param dist number
---@param angle number
---@return location
function PolarProjectionBJ(source, dist, angle)
	local x = GetLocationX(source) + dist * Cos(angle * bj_DEGTORAD)
	local y = GetLocationY(source) + dist * Sin(angle * bj_DEGTORAD)
	return Location(x, y)
end

-- ===========================================================================

--- 'Math - Random Angle'. This is a random real number in the range of 0 to 360, for use as an angle or a unit facing.
--- <br> "Random angle"
---@see GetRandomReal
---@return number degree limits: `[0;360]`
function GetRandomDirectionDeg()
	return GetRandomReal(0, 360)
end

-- ===========================================================================

--- 'Math - Random Percentage'. This is a random real number in the range of 0 to 100, for use as a percentage.
--- <br> "Random percentage"
---@see GetRandomReal
---@return number randomPercent limits: `[0;100]`
function GetRandomPercentageBJ()
	return GetRandomReal(0, 100)
end

-- ===========================================================================

--- 'Nothing - Random Point In Region'. <br> "Random point in `Region`"
---@see RemoveLocation
---@param whichRect rect default: `GetPlayableMapRect`
---@return location randomLoc
function GetRandomLocInRect(whichRect)
	return Location(GetRandomReal(GetRectMinX(whichRect), GetRectMaxX(whichRect)), GetRandomReal(GetRectMinY(whichRect), GetRectMaxY(whichRect)))
end

-- ===========================================================================

--- 'Math - Modulo'. Calculates the modulus/remainder of a division.
--- Examples: 18 mod 5 = 3. 15 mod 5 = 0. 12 mod 5 = 2. -8 mod 5 = 2.
--- <br> "`Dividend` mod `Divisor`"
--- > If the dividend was negative, the above modulus calculation will
--- > be negative, but within (-divisor..0).  We can add (divisor) to
--- > shift this result into the desired range of (0..divisor).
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

--- 'Math - Modulo'. Calculates the modulus/remainder of a division.
--- Examples: 13.000 mod 2.500 = 0.500. 9.0 mod 2.5 = 1.5. -6.000 mod 2.500 = 1.500.
--- <br> "`Dividend` mod `Divisor`"
--- > If the dividend was negative, the above modulus calculation will
--- > be negative, but within (-divisor..0).  We can add (divisor) to
--- > shift this result into the desired range of (0..divisor).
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

--- 'Nothing - Point With Offset'. The offset values are (X, Y).
--- <br> "`Point` offset by (`X`, `Y`)"
---@param loc location default: `GetRectCenter`
---@param dx number default: `0`
---@param dy number default: `0`
---@return location
function OffsetLocation(loc, dx, dy)
	return Location(GetLocationX(loc) + dx, GetLocationY(loc) + dy)
end

-- ===========================================================================

--- 'Nothing - Region With Offset'. The offset values are (X, Y).,"."
--- <br> "`Region` offset by (`X`, `Y`)","."
---@see OffsetRect
---@param r rect
---@param dx number default: `0`
---@param dy number default: `0`
---@return rect
function OffsetRectBJ(r, dx, dy)
	return Rect(GetRectMinX(r) + dx, GetRectMinY(r) + dy, GetRectMaxX(r) + dx, GetRectMaxY(r) + dy)
end

-- ===========================================================================

---@param center location
---@param width number
---@param height number
---@return rect
function RectFromCenterSizeBJ(center, width, height)
	local x = GetLocationX(center)
	local y = GetLocationY(center)
	return Rect(x - width * 0.5, y - height * 0.5, x + width * 0.5, y + height * 0.5)
end

-- ===========================================================================

---@param r rect
---@param x number
---@param y number
---@return boolean
function RectContainsCoords(r, x, y)
	return (GetRectMinX(r) <= x) and (x <= GetRectMaxX(r)) and (GetRectMinY(r) <= y) and (y <= GetRectMaxY(r))
end

-- ===========================================================================

---@param r rect
---@param loc location
---@return boolean
function RectContainsLoc(r, loc)
	return RectContainsCoords(r, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

---@param r rect
---@param whichUnit unit
---@return boolean
function RectContainsUnit(r, whichUnit)
	return RectContainsCoords(r, GetUnitX(whichUnit), GetUnitY(whichUnit))
end

-- ===========================================================================

---@param whichItem item
---@param r rect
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
--
-- *  Utility Constructs
--
-- ***************************************************************************

-- ===========================================================================

--- 'Trigger - Run (Checking Conditions)'.
--  Runs the trigger's actions if the trigger's conditions evaluate to true.
--- <br> "Run `Trigger` (checking conditions)"
---@see TriggerEvaluate
---@see TriggerExecute
---@param trig trigger
function ConditionalTriggerExecute(trig)
	if TriggerEvaluate(trig) then
		TriggerExecute(trig)
	end
end

-- ===========================================================================

--  Runs the trigger's actions if the trigger's conditions evaluate to true.
---@param trig trigger
---@param checkConditions boolean
---@return boolean
function TriggerExecuteBJ(trig, checkConditions)
	if checkConditions then
		if  not (TriggerEvaluate(trig)) then
			return false
		end
	end
	TriggerExecute(trig)
	return true
end

-- ===========================================================================

--  Arranges for a trigger to fire almost immediately, except that the calling
--  trigger is not interrupted as is the case with a TriggerExecute call.
--  Since the trigger executes normally, its conditions are still evaluated.
---@param trig trigger
---@param checkConditions boolean
---@return boolean
function PostTriggerExecuteBJ(trig, checkConditions)
	if checkConditions then
		if  not (TriggerEvaluate(trig)) then
			return false
		end
	end
	TriggerRegisterTimerEvent(trig, 0, false)
	return true
end

-- ===========================================================================

--  Debug - Display the contents of the trigger queue (as either null or "x"
--  for each entry).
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

--- 'Trigger - Index Of Queued Trigger.'
--- Searches the queue for a given trigger, returning the index of the
--- trigger within the queue if it is found, or -1 if it is not found.
--- <br> "Index of `whichTrigger` in the trigger queue."
---@see QueuedTriggerAddBJ
---@see QueuedTriggerRemoveBJ
---@param trig trigger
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

--  Removes a trigger from the trigger queue, shifting other triggers down
--  to fill the unused space.  If the currently running trigger is removed
--  in this manner, this function does NOT attempt to run the next trigger.
---@param trigIndex integer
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

--  Attempt to execute the first trigger in the queue.  If it fails, remove
--  it and execute the next one.  Continue this cycle until a trigger runs,
--  or until the queue is empty.
--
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

--  Queues a trigger to be executed, assuring that such triggers are not
--  executed at the same time.
---@param trig trigger
---@param checkConditions boolean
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

--  Denotes the end of a queued trigger. Be sure to call this only once per
--  queued trigger, or risk stepping on the toes of other queued triggers.
---@param trig trigger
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

--  Denotes the end of a queued trigger. Be sure to call this only once per
--  queued trigger, lest you step on the toes of other queued triggers.
--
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

--  Empty the trigger queue.
--
function QueuedTriggerClearBJ()
	PauseTimer(bj_queuedExecTimeoutTimer)
	bj_queuedExecTotal = 0
end

-- ===========================================================================

--  Remove all but the currently executing trigger from the trigger queue.
--
function QueuedTriggerClearInactiveBJ()
	bj_queuedExecTotal = IMinBJ(bj_queuedExecTotal, 1)
end

-- ===========================================================================

---@return integer
function QueuedTriggerCountBJ()
	return bj_queuedExecTotal
end

-- ===========================================================================

--- 'Trigger - Trigger Queue Is Empty'. Use 'Trigger - Add To Trigger Queue'
--- and 'Trigger - Remove From Trigger Queue' to manipulate the trigger queue.
--- <br> "The trigger queue is empty"
---@see QueuedTriggerAddBJ
---@see QueuedTriggerRemoveBJ
---@return boolean
function IsTriggerQueueEmptyBJ()
	return bj_queuedExecTotal <= 0
end

-- ===========================================================================

--- 'Trigger - Trigger Is Queued'. Use 'Trigger - Add To Trigger Queue' and
--- 'Trigger - Remove From Trigger Queue' to manipulate the trigger queue.
--- <br> "`Trigger` is queued"
---@see QueuedTriggerGetIndex
---@see QueuedTriggerAddBJ
---@see QueuedTriggerRemoveBJ
---@param trig trigger
---@return boolean
function IsTriggerQueuedBJ(trig)
	return QueuedTriggerGetIndex(trig) ~= -1
end

-- ===========================================================================

--- 'For Loop - For Loop Integer A'. <br> "Integer A"
---@return integer
---@see bj_forLoopAIndex
function GetForLoopIndexA()
	return bj_forLoopAIndex
end

-- ===========================================================================

---@param newIndex integer
function SetForLoopIndexA(newIndex)
	bj_forLoopAIndex = newIndex
end

-- ===========================================================================

--- 'For Loop - For Loop Integer B'. <br> "Integer B"
---@return integer
---@see bj_forLoopBIndex
function GetForLoopIndexB()
	return bj_forLoopBIndex
end

-- ===========================================================================

---@param newIndex integer
function SetForLoopIndexB(newIndex)
	bj_forLoopBIndex = newIndex
end

-- ===========================================================================

--- 'Wait (Game-Time)'. The duration of this wait is specified in game-time seconds.
--- Simulates game-time wait by starting a timer and polling until it expires.
--- This is a polled wait, so it may last slightly longer than requested.
--- <br>"Wait `Time` game-time seconds."
---@param duration number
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
--
-- *  General Utility Functions
-- *  These functions exist purely to make the trigger dialogs cleaner and
-- *  more comprehensible.
--
-- ***************************************************************************

-- ===========================================================================

--- 'Nothing - Do Nothing'. <br> "Do nothing"
function DoNothing()
end

-- ===========================================================================

--- 'Comment - Comment'.
--  This function does nothing.  WorldEdit should should eventually ignore
--  CommentString triggers during script generation, but until such a time,
--  this function will serve as a stub.
--- <br>"-------- `commentString Text` --------"
---@param commentString string
function CommentString(commentString)
end

-- ===========================================================================

--  This function returns the input string, converting it from the localized text, if necessary
---@param theString string
---@return string
function StringIdentity(theString)
	return GetLocalizedString(theString)
end

-- ===========================================================================

--- 'Condition - And'. <br> "`Condition 1` and `Condition 2`"
---@param valueA boolean
---@param valueB boolean
---@return boolean
function GetBooleanAnd(valueA, valueB)
	return valueA and valueB
end

-- ===========================================================================

--- 'Condition - Or'. <br> "`Condition 1` or `Condition 2`"
---@param valueA boolean
---@param valueB boolean
---@return boolean
function GetBooleanOr(valueA, valueB)
	return valueA or valueB
end

-- ===========================================================================

--  Converts a percentage (real, 0..100) into a scaled integer (0..max),
--  clipping the result to 0..max in case the input is invalid.
---@param percentage number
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

---@param percentage number
---@return integer
function PercentTo255(percentage)
	return PercentToInt(percentage, 255)
end

-- ===========================================================================

--- 'Game - Time Of Day'. This is in game time, not real time.
--- <br> "In-game time of day"
---@see SetTimeOfDay
---@see GAME_STATE_TIME_OF_DAY
---@return number time
function GetTimeOfDay()
	return GetFloatGameState(GAME_STATE_TIME_OF_DAY)
end

-- ===========================================================================

---@param whatTime number
function SetTimeOfDay(whatTime)
	SetFloatGameState(GAME_STATE_TIME_OF_DAY, whatTime)
end

-- ===========================================================================

---@param scalePercent number
function SetTimeOfDayScalePercentBJ(scalePercent)
	SetTimeOfDayScale(scalePercent * 0.01)
end

-- ===========================================================================

--- 'Game - Time Of Day Speed'.
--- This returns the time of day speed as a percentage of the default time of day speed.
--- <br> "Current time of day speed"
---@see GetTimeOfDayScale
---@see GAME_STATE_TIME_OF_DAY
---@return number timeScale
function GetTimeOfDayScalePercentBJ()
	return GetTimeOfDayScale() * 100
end

-- ===========================================================================

---@param soundName string
function PlaySound(soundName)
	local soundHandle = CreateSound(soundName, false, false, true, 12700, 12700, "")
	StartSound(soundHandle)
	KillSoundWhenDone(soundHandle)
end

-- ===========================================================================

---@param A location
---@param B location
---@return boolean
function CompareLocationsBJ(A, B)
	return GetLocationX(A) == GetLocationX(B) and GetLocationY(A) == GetLocationY(B)
end

-- ===========================================================================

---@param A rect
---@param B rect
---@return boolean
function CompareRectsBJ(A, B)
	return GetRectMinX(A) == GetRectMinX(B) and GetRectMinY(A) == GetRectMinY(B) and GetRectMaxX(A) == GetRectMaxX(B) and GetRectMaxY(A) == GetRectMaxY(B)
end

-- ===========================================================================

--  Returns a square rect that exactly encompasses the specified circle.
---@param center location
---@param radius number
---@return rect
function GetRectFromCircleBJ(center, radius)
	local centerX = GetLocationX(center)
	local centerY = GetLocationY(center)
	return Rect(centerX - radius, centerY - radius, centerX + radius, centerY + radius)
end
-- ***************************************************************************
--
-- *  Camera Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Nothing - Current Camera'. Creates a camera setup matching the current camera.
--- <br> "Current camera"
---@return camerasetup
---@see CreateCameraSetup
function GetCurrentCameraSetup()
	local theCam = CreateCameraSetup()
	local duration = 0
	CameraSetupSetField(theCam, CAMERA_FIELD_TARGET_DISTANCE, GetCameraField(CAMERA_FIELD_TARGET_DISTANCE), duration)
	CameraSetupSetField(theCam, CAMERA_FIELD_FARZ, GetCameraField(CAMERA_FIELD_FARZ), duration)
	CameraSetupSetField(theCam, CAMERA_FIELD_ZOFFSET, GetCameraField(CAMERA_FIELD_ZOFFSET), duration)
	CameraSetupSetField(theCam, CAMERA_FIELD_ANGLE_OF_ATTACK, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ANGLE_OF_ATTACK), duration)
	CameraSetupSetField(theCam, CAMERA_FIELD_FIELD_OF_VIEW, bj_RADTODEG * GetCameraField(CAMERA_FIELD_FIELD_OF_VIEW), duration)
	CameraSetupSetField(theCam, CAMERA_FIELD_ROLL, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ROLL), duration)
	CameraSetupSetField(theCam, CAMERA_FIELD_ROTATION, bj_RADTODEG * GetCameraField(CAMERA_FIELD_ROTATION), duration)
	CameraSetupSetField(theCam, CAMERA_FIELD_LOCAL_PITCH, bj_RADTODEG * GetCameraField(CAMERA_FIELD_LOCAL_PITCH), duration)
	CameraSetupSetField(theCam, CAMERA_FIELD_LOCAL_YAW, bj_RADTODEG * GetCameraField(CAMERA_FIELD_LOCAL_YAW), duration)
	CameraSetupSetField(theCam, CAMERA_FIELD_LOCAL_ROLL, bj_RADTODEG * GetCameraField(CAMERA_FIELD_LOCAL_ROLL), duration)
	CameraSetupSetDestPosition(theCam, GetCameraTargetPositionX(), GetCameraTargetPositionY(), duration)
	return theCam
end

-- ===========================================================================

--- 'Camera - Apply Camera Object (Timed)'.
--- <br> "`Apply Method` `Camera Object` for `Player` over `Time` seconds"
---@see CameraSetupApplyForceDuration
---@param doPan boolean default: `true`
---@param whichSetup camerasetup
---@param whichPlayer player default: `Player(0)`
---@param duration number default: `0`, limits: `[0,-)`
function CameraSetupApplyForPlayer(doPan, whichSetup, whichPlayer, duration)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		CameraSetupApplyForceDuration(whichSetup, doPan, duration)
	end
end

-- ===========================================================================

--- 'Camera - Apply Camera Object (Timed with Ease in/out)'.
--- Camera will accelerate over the specified ease in time, and decelerate
--- over the specified ease out time, smooth factor is the ratio between
--- the Primary coefficient and quadratic coefficient in the velocity equation
--- <br> "`Apply Method` `Camera Object` for `Player` over `Time` seconds
--- with ease in time: `Ease In Time` seconds, ease out time: `Ease Out Time` seconds, and smooth factor: `Smooth Factor`"
---@see BlzCameraSetupApplyForceDurationSmooth
---@param doPan boolean default: `true`
---@param whichSetup camerasetup
---@param whichPlayer player default: `Player(0)`
---@param forcedDuration number default: `0`, limits: `[0,-)`
---@param easeInDuration number default: `0`, limits: `[0,-)`
---@param easeOutDuration number default: `0`, limits: `[0,-)`
---@param smoothFactor number default: `0`, limits: `[-1,-)`
function CameraSetupApplyForPlayerSmooth(doPan, whichSetup, whichPlayer, forcedDuration, easeInDuration, easeOutDuration, smoothFactor)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		BlzCameraSetupApplyForceDurationSmooth(whichSetup, doPan, forcedDuration, easeInDuration, easeOutDuration, smoothFactor)
	end
end

-- ===========================================================================

--- 'Camera - Camera Field Of Camera Object'. <br> "`Camera Field` of `Camera Object`"
---@param whichField cameraField default: `CAMERA_FIELD_TARGET_DISTANCE `
---@param whichSetup camerasetup
---@return number
function CameraSetupGetFieldSwap(whichField, whichSetup)
	return CameraSetupGetField(whichSetup, whichField)
end

-- ===========================================================================

--- 'Set Camera Field (Timed)'. <br> "Set `Player`'s camera `Field` to `Value` over `Time` seconds."
---@see SetCameraField
---@param whichPlayer player
---@param whichField cameraField
---@param value number
---@param duration number
function SetCameraFieldForPlayer(whichPlayer, whichField, value, duration)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCameraField(whichField, value, duration)
	end
end

-- ===========================================================================

--- 'Lock Camera Target To Unit'. The camera target is offset by (X, Y) from the center of the unit's feet.
--- <br>"Lock camera target for `Player` to `Unit`, offset by (`X`, `Y`) using `Rotation Source`."
---@see SetCameraTargetController
---@param whichPlayer player
---@param whichUnit unit
---@param xoffset number
---@param yoffset number
---@param inheritOrientation boolean
function SetCameraTargetControllerNoZForPlayer(whichPlayer, whichUnit, xoffset, yoffset, inheritOrientation)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCameraTargetController(whichUnit, xoffset, yoffset, inheritOrientation)
	end
end

-- ===========================================================================

---@param whichPlayer player
---@param x number
---@param y number
function SetCameraPositionForPlayer(whichPlayer, x, y)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCameraPosition(x, y)
	end
end

-- ===========================================================================

---@param whichPlayer player
---@param loc location
function SetCameraPositionLocForPlayer(whichPlayer, loc)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCameraPosition(GetLocationX(loc), GetLocationY(loc))
	end
end

-- ===========================================================================

--- 'Rotate Camera Around Point'. <br> "Rotate camera `Angle` degrees around `Point` for `Player` over `Time` seconds."
---@see SetCameraRotateMode
---@param degrees number
---@param loc location
---@param whichPlayer player
---@param duration number
function RotateCameraAroundLocBJ(degrees, loc, whichPlayer, duration)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCameraRotateMode(GetLocationX(loc), GetLocationY(loc), bj_DEGTORAD * degrees, duration)
	end
end

-- ===========================================================================

---@param whichPlayer player
---@param x number
---@param y number
function PanCameraToForPlayer(whichPlayer, x, y)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		PanCameraTo(x, y)
	end
end

-- ===========================================================================

---@param whichPlayer player
---@param loc location
function PanCameraToLocForPlayer(whichPlayer, loc)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		PanCameraTo(GetLocationX(loc), GetLocationY(loc))
	end
end

-- ===========================================================================

---@param whichPlayer player
---@param x number
---@param y number
---@param duration number
function PanCameraToTimedForPlayer(whichPlayer, x, y, duration)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		PanCameraToTimed(x, y, duration)
	end
end

-- ===========================================================================

--- 'Camera - Pan Camera (Timed)'. <br> "Pan camera for `Player` to `Point` over `Time` seconds"
---@see PanCameraToTimed
---@param whichPlayer player default: `Player(0)`
---@param loc location default: `GetRectCenter`
---@param duration number default: `0`, limits: `[0,-)`
function PanCameraToTimedLocForPlayer(whichPlayer, loc, duration)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		PanCameraToTimed(GetLocationX(loc), GetLocationY(loc), duration)
	end
end

-- ===========================================================================

--- 'Camera - Pan Camera With Interpolated Height (Timed)'. The camera will not drop below the terrain height during its camera path.
--- <br> "Pan camera for `Player` to `Point` with height `Z` above the terrain over `Time` seconds"
---@see PanCameraToTimedWithZ
---@param whichPlayer player default: `Player(0)`
---@param loc location default: `GetRectCenter`
---@param zOffset number default: `0`
---@param duration number default: `0`, limits: `[0,-)`
function PanCameraToTimedLocWithZForPlayer(whichPlayer, loc, zOffset, duration)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		PanCameraToTimedWithZ(GetLocationX(loc), GetLocationY(loc), zOffset, duration)
	end
end

-- ===========================================================================

--- 'Pan Camera As Necessary (Timed)'.
--- - If the camera is very far from the destination, it will snap instead of pan.
--- - If the camera is very close to the destination, the pan request will be skipped.
---
--- "Pan camera as necessary for `Player` to `Point` over `Time` seconds."
---@see PanCameraToTimed
---@see bj_SMARTPAN_TRESHOLD_PAN
---@see bj_SMARTPAN_TRESHOLD_SNAP
---@param whichPlayer player
---@param loc location
---@param duration number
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

--- 'Play Cinematic Camera'. <br> "Run camera for `Player` through `Camera File` cinematic camera."
---@see SetCinematicCamera
---@param whichPlayer player
---@param cameraModelFile string
function SetCinematicCameraForPlayer(whichPlayer, cameraModelFile)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCinematicCamera(cameraModelFile)
	end
end

-- ===========================================================================

--- 'Reset Game Camera'. <br> "Reset camera for `Player` to standard game-view over `Time` seconds."
---@see ResetToGameCamera
---@param whichPlayer player
---@param duration number
function ResetToGameCameraForPlayer(whichPlayer, duration)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		ResetToGameCamera(duration)
	end
end

-- ===========================================================================

--- 'Camera - Sway Camera Source'. This constantly sways the camera source until
--- it is reset with 'Camera - Reset Game Camera' or 'Camera - Stop Swaying Camera'.
--- <br> "Sway the camera source for `Player` with magnitude `Magnitude` and velocity `Velocity`"
---@see CameraSetSourceNoise
---@see CameraClearNoiseForPlayer
---@param whichPlayer player default: `Players(0)`
---@param magnitude number default: `10`
---@param velocity number default: `0.1`
function CameraSetSourceNoiseForPlayer(whichPlayer, magnitude, velocity)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		CameraSetSourceNoise(magnitude, velocity)
	end
end

-- ===========================================================================

--- 'Camera - Sway Camera Target'. This constantly sways the camera target until
--- it is reset with 'Camera - Reset Game Camera' or 'Camera - Stop Swaying Camera'.
--- <br> "Sway the camera target for `Player` with magnitude `Magnitude` and velocity `Velocity`"
---@see CameraSetTargetNoise
---@see CameraClearNoiseForPlayer
---@param whichPlayer player default: `Players(0)`
---@param magnitude number default: `10`
---@param velocity number default: `0.1`
function CameraSetTargetNoiseForPlayer(whichPlayer, magnitude, velocity)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		CameraSetTargetNoise(magnitude, velocity)
	end
end

-- ===========================================================================

--- 'Camera - Shake Camera'. This constantly shakes the camera until it is reset
--- with 'Camera - Reset Game Camera' or 'Camera - Stop Swaying/Shaking Camera'.
--- <br> "Shake the camera for `Player` with magnitude `Magnitude`"
---@see CameraSetTargetNoiseEx
---@see CameraSetSourceNoiseEx
---@see CameraClearNoiseForPlayer
---@param whichPlayer player default: `Player(0)`
---@param magnitude number default: `3`, limits:  `[0,-)`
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

--- 'Camera - Stop Swaying/Shaking Camera'. This stops the camera from swaying
--- after a 'Camera - Sway Camera' or 'Camera - Shake Camera' action is used.
--- <br> "Stop swaying/shaking the camera for `Player`."
---@see CameraSetSourceNoise
---@see CameraSetTargetNoise
---@param whichPlayer player default: `Player(0)`
function CameraClearNoiseForPlayer(whichPlayer)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		CameraSetSourceNoise(0, 0)
		CameraSetTargetNoise(0, 0)
	end
end

-- ===========================================================================

--- 'Nothing - Current Camera Bounds'. Query the current bounds of the local player's camera.
--- This is the area to which the camera target is currently restricted.
--- <br> "Current camera bounds"
---@see GetCameraBoundMinX
---@see GetCameraBoundMinY
---@see GetCameraBoundMaxX
---@see GetCameraBoundMaxY
---@return rect cameraBounds
function GetCurrentCameraBoundsMapRectBJ()
	return Rect(GetCameraBoundMinX(), GetCameraBoundMinY(), GetCameraBoundMaxX(), GetCameraBoundMaxY())
end

-- ===========================================================================

--- 'Nothing - Initial Camera Bounds'. Query the initial camera bounds, as defined at map init.
--- This is the area to which the camera target is restricted at map initialization.
--- <br> "Initial camera bounds"
---@see GetCurrentCameraBoundsMapRectBJ
---@see bj_mapInitialCameraBounds
---@return rect bj_mapInitialCameraBounds
function GetCameraBoundsMapRect()
	return bj_mapInitialCameraBounds
end

-- ===========================================================================

--- 'Nothing - Playable Map Area'. Query the playable map area, as defined at map init.
--- This is the area to which units are restricted.
--- This area typically extends just beyond the camera bounds.
--- <br> "Playable map area"
---@see GetCurrentCameraBoundsMapRectBJ the Camera Bounds rect
---@see GetCameraMargin increased by the Camera margins
---@see bj_mapInitialPlayableArea
---@return rect bj_mapInitialPlayableArea
function GetPlayableMapRect()
	return bj_mapInitialPlayableArea
end

-- ===========================================================================

--- 'Nothing - Entire Map'. Query the entire map area, as defined at map init.
--- This is the entire map, including areas which cannot normally be reached by units.
--- <br> "Entire map"
---@return rect
---@see GetWorldBounds
function GetEntireMapRect()
	return GetWorldBounds()
end

-- ===========================================================================

--- 'Set Camera Bounds'. This restricts the game camera to the specified region.
--- Changing the camera bounds does not change the scale of the minimap.
--- This should only be called while the camera is facing north.
--- <br>"Set the camera bounds to `Region`."
---@see SetCameraBounds
---@param r rect
function SetCameraBoundsToRect(r)
	local minX = GetRectMinX(r)
	local minY = GetRectMinY(r)
	local maxX = GetRectMaxX(r)
	local maxY = GetRectMaxY(r)
	SetCameraBounds(minX, minY, minX, maxY, maxX, maxY, maxX, minY)
end

-- ===========================================================================

--- 'Set Camera Bounds'. This restricts the game camera to the specified region.
--- Changing the camera bounds does not change the scale of the minimap.
--- This should only be called while the camera is facing north.
--- <br>"Set the camera bounds for `Player` to `Region`."
---@see SetCameraBoundsToRect
---@param whichPlayer player
---@param r rect
function SetCameraBoundsToRectForPlayerBJ(whichPlayer, r)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCameraBoundsToRect(r)
	end
end

-- ===========================================================================

--- 'Camera - Extend/Shrink Camera Bounds'. <br> "`Extend/Shrink` the camera bounds
--- west by `West`, east by `East`, north by `North`, and south by `South`"
---@see SetCameraBounds
---@param adjustMethod boundsAdjust default: `0` (add)
---@param dxWest number default: `0`
---@param dxEast number default: `0`
---@param dyNorth number default: `0`
---@param dySouth number default: `0`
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

--- 'Camera - Extend/Shrink Camera Bounds'. <br> "`Extend/Shrink` the camera bounds
--- for `Player` west by `West`, east by `East`, north by `North`, and south by `South`"
---@see AdjustCameraBoundsBJ
---@see SetCameraBounds
---@param adjustMethod boundsAdjust default: `0` (add)
---@param whichPlayer player default: `Player(0)`
---@param dxWest number default: `0`
---@param dxEast number default: `0`
---@param dyNorth number default: `0`
---@param dySouth number default: `0`
function AdjustCameraBoundsForPlayerBJ(adjustMethod, whichPlayer, dxWest, dxEast, dyNorth, dySouth)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		AdjustCameraBoundsBJ(adjustMethod, dxWest, dxEast, dyNorth, dySouth)
	end
end

-- ===========================================================================

---@param whichPlayer player
---@param x number
---@param y number
function SetCameraQuickPositionForPlayer(whichPlayer, x, y)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCameraQuickPosition(x, y)
	end
end

-- ===========================================================================

--- 'Set Spacebar-Point'. A spacebar-point is a location that the game camera jumps to when the player presses the spacebar.
--- <br>"Set a spacebar-point for `Player` at `Point`."
---@see SetCameraQuickPosition
---@param whichPlayer player
---@param loc location
function SetCameraQuickPositionLocForPlayer(whichPlayer, loc)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCameraQuickPosition(GetLocationX(loc), GetLocationY(loc))
	end
end

-- ===========================================================================

---@param loc location
function SetCameraQuickPositionLoc(loc)
	SetCameraQuickPosition(GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

--- 'Stop Camera'. <br> "Stop the camera for `Player`."
---@see StopCamera
---@param whichPlayer player
function StopCameraForPlayerBJ(whichPlayer)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		StopCamera()
	end
end

-- ===========================================================================

--- 'Lock Camera Orientation To Unit'. <br> "Lock camera orientation for `Player` to `Unit`, offset by (`X`, `Y`)."
---@see SetCameraOrientController
---@param whichPlayer player
---@param whichUnit unit
---@param xoffset number
---@param yoffset number
function SetCameraOrientControllerForPlayerBJ(whichPlayer, whichUnit, xoffset, yoffset)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetCameraOrientController(whichUnit, xoffset, yoffset)
	end
end

-- ===========================================================================

--- 'Camera - Change Camera Smoothing Factor'. <br> "Change camera smoothing factor to `Factor`"
--- 'Change Camera Smoothing Factor'. <br> "Change camera smoothing factor to `Factor`."
---@see CameraSetSmoothingFactor
---@param factor number default: `1`, limits: `[0,-)`
function CameraSetSmoothingFactorBJ(factor)
	CameraSetSmoothingFactor(factor)
end

-- ===========================================================================

--- 'Camera - Reset Camera Smoothing Factor'. <br> "Reset camera smoothing factor to 0."
---@see CameraSetSmoothingFactor
---@see CinematicModeExBJ usage example
function CameraResetSmoothingFactorBJ()
	CameraSetSmoothingFactor(0)
end
-- ***************************************************************************
--
-- *  Text Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Game - Text Message (Auto-Timed)'.
--- The text is shown for an amount of time that automatically increases with the text length.
--- Always shows fully opaque text, regardless of alpha value set.
--- <br> "Display to `Player Group` the text: `Text`"
---@param toForce force default: `GetPlayersAll`
---@param message string
---@see DisplayTextToPlayer
function DisplayTextToForce(toForce, message)
	if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		DisplayTextToPlayer(GetLocalPlayer(), 0, 0, message)
	end
end

-- ===========================================================================

--- 'Game - Text Message (Explicitly Timed)'.
--- Always shows fully opaque text, regardless of alpha value set.
--- <br> "Display to `Player Group` for `Time` seconds the text: `Text`"
---@param toForce force default: `GetPlayersAll`
---@param duration number default: `30`, limits: `[0,-)`
---@param message string
---@see DisplayTimedTextToPlayer
function DisplayTimedTextToForce(toForce, duration, message)
	if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, duration, message)
	end
end

-- ===========================================================================

--- 'Cinematic - Clear Text Messages'. <br> "Clear the screen of text messages for `Player Group`."
---@see ClearTextMessages
---@param toForce force default: `GetPlayersAll()`
function ClearTextMessagesBJ(toForce)
	if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		ClearTextMessages()
	end
end

-- ===========================================================================

--  The parameters for the API Substring function are unintuitive, so this
--  merely performs a translation for the starting index.
---@param source string
---@param start integer
---@param end_ integer
---@return string
function SubStringBJ(source, start, end_)
	return SubString(source, start - 1, end_)
end

--- 'Hashtable - Get Handle ID'. Creates a key from a handle for use in the hashtable.
--- <br> "Key `Handle`."
---@param h handle
---@return integer
---@see GetHandleId
function GetHandleIdBJ(h)
	return GetHandleId(h)
end

---@param s string
---@return integer
function StringHashBJ(s)
	return StringHash(s)
end
-- ***************************************************************************
--
-- *  Event Registration Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Periodic Event'. Creates it's own timer and triggers when it expires.
--- <br>"Every `Time` seconds of game time."
---@see TriggerRegisterTimerEventSingle
---@param trig trigger
---@param timeout number
---@return event
function TriggerRegisterTimerEventPeriodic(trig, timeout)
	return TriggerRegisterTimerEvent(trig, timeout, true)
end

-- ===========================================================================

--- 'Time Elapsed'. Creates it's own timer and triggers when it expires.
--- <br>"Elapsed game time is `Time` seconds."
---@see TriggerRegisterTimerEvent
---@see TriggerRegisterTimerEventPeriodic
---@param trig trigger
---@param timeout number
---@return event
function TriggerRegisterTimerEventSingle(trig, timeout)
	return TriggerRegisterTimerEvent(trig, timeout, false)
end

-- ===========================================================================

--- 'Timer Expires'. A timer expires when it reaches 0. Repeating timers expire every time they reach 0.
--- Use 'Event Response - Expiring Timer' to refer to the timer that is expiring.
--- <br>"`Timer` expires"
---@see TriggerRegisterTimerExpireEvent
---@param trig trigger
---@param t timer
---@return event
function TriggerRegisterTimerExpireEventBJ(trig, t)
	return TriggerRegisterTimerExpireEvent(trig, t)
end

-- ===========================================================================

--- 'Player-Owned Unit Event'. <br> "A unit owned by `Player` `Event`."
---@see TriggerRegisterPlayerUnitEvent
---@see ConvertPlayerUnitEvent
---@param trig trigger
---@param whichPlayer player
---@param whichEvent playerUnitEvent
---@return event
function TriggerRegisterPlayerUnitEventSimple(trig, whichPlayer, whichEvent)
	return TriggerRegisterPlayerUnitEvent(trig, whichPlayer, whichEvent, nil)
end

-- ===========================================================================

--- 'Generic Unit Event'. <br> "A unit `Event`."
---@see TriggerRegisterPlayerUnitEvent
---@see ConvertPlayerUnitEvent
---@param trig trigger
---@param whichEvent playerUnitEvent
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

--- 'Selection Event'. Use 'Event Response - Triggering Unit' to refer to the unit being selected or deselected.
--- <br>"`Player` `Selects/Deselects` a unit"
---@see EVENT_PLAYER_UNIT_SELECTED
---@see EVENT_PLAYER_UNIT_DESELECTED
---@param trig trigger
---@param whichPlayer player
---@param selected boolean
---@return event
function TriggerRegisterPlayerSelectionEventBJ(trig, whichPlayer, selected)
	if selected then
		return TriggerRegisterPlayerUnitEvent(trig, whichPlayer, EVENT_PLAYER_UNIT_SELECTED, nil)
	else
		return TriggerRegisterPlayerUnitEvent(trig, whichPlayer, EVENT_PLAYER_UNIT_DESELECTED, nil)
	end
end

-- ===========================================================================

--- 'Keyboard Event'. <br> "`Player` `Presses/Releases` the `Key` key"
---@param trig trigger
---@param whichPlayer player
---@param keType keyEventType
---@param keKey keyEventKey
---@return event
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

---@param trig trigger
---@param whichPlayer player
---@param meType mouseEvent
---@return event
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

--- 'Victory'. <br> "`Player` leaves the game with a victory"
---@see EVENT_PLAYER_VICTORY
---@param trig trigger
---@param whichPlayer player
---@return event
function TriggerRegisterPlayerEventVictory(trig, whichPlayer)
	return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_VICTORY)
end

-- ===========================================================================

--- 'Defeat'. <br> "`Player` leaves the game with a defeat"
---@see EVENT_PLAYER_DEFEAT
---@param trig trigger
---@param whichPlayer player
---@return event
function TriggerRegisterPlayerEventDefeat(trig, whichPlayer)
	return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_DEFEAT)
end

-- ===========================================================================

--- 'Leaves Game'. This event occurs regardless of how the player left the game.
--- <br>"`Player` leaves the game"
---@see EVENT_PLAYER_LEAVE
---@param trig trigger
---@param whichPlayer player
---@return event
function TriggerRegisterPlayerEventLeave(trig, whichPlayer)
	return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_LEAVE)
end

-- ===========================================================================

--- 'Alliance Change (Any)'. <br> "`Player` changes alliance settings"
---@see TriggerRegisterPlayerAllianceChange "'Alliacnce Change (specific)'"
---@see EVENT_PLAYER_ALLIANCE_CHANGED
---@param trig trigger
---@param whichPlayer player
---@return event
function TriggerRegisterPlayerEventAllianceChanged(trig, whichPlayer)
	return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_ALLIANCE_CHANGED)
end

-- ===========================================================================

--- 'Cinematic Skipped'. This event occurs whenever the player presses the 'Escape' key (regardless of whether or not they are viewing a cinematic).
--- <br>"`Player` skips a cinematic sequence"
---@see EVENT_PLAYER_END_CINEMATIC
---@param trig trigger
---@param whichPlayer player
---@return event
function TriggerRegisterPlayerEventEndCinematic(trig, whichPlayer)
	return TriggerRegisterPlayerEvent(trig, whichPlayer, EVENT_PLAYER_END_CINEMATIC)
end

-- ===========================================================================

--- 'Time Of Day'. A game day is 24 hours long.  Six a.m. is 6.00, and six p.m. is 18.00.
--- <br>"The in-game time of day becomes `Operation` `Time`."
---@see GAME_STATE_TIME_OF_DAY
---@see ConvertLimitOp
---@param trig trigger
---@param opcode limitOp
---@param limitval number
---@return event
function TriggerRegisterGameStateEventTimeOfDay(trig, opcode, limitval)
	return TriggerRegisterGameStateEvent(trig, GAME_STATE_TIME_OF_DAY, opcode, limitval)
end

-- ===========================================================================

---@param trig trigger
---@param whichRegion region
---@return event
function TriggerRegisterEnterRegionSimple(trig, whichRegion)
	return TriggerRegisterEnterRegion(trig, whichRegion, nil)
end

-- ===========================================================================

---@param trig trigger
---@param whichRegion region
---@return event
function TriggerRegisterLeaveRegionSimple(trig, whichRegion)
	return TriggerRegisterLeaveRegion(trig, whichRegion, nil)
end

-- ===========================================================================

--- 'Unit Enters Region'. Use 'Event Response - Entering Unit' to refer to the unit entering the region.
--- Converts a rect to region.
--- <br>"A unit enters `Region`."
---@see TriggerRegisterEnterRegion
---@see EVENT_GAME_ENTER_REGION
---@param trig trigger
---@param r rect
---@return event
function TriggerRegisterEnterRectSimple(trig, r)
	local rectRegion = CreateRegion()
	RegionAddRect(rectRegion, r)
	return TriggerRegisterEnterRegion(trig, rectRegion, nil)
end

-- ===========================================================================

--- 'Unit Leaves Region'. Use 'Event Response - Leaving Unit' to refer to the unit leaving the region.
--- Converts a rect to region.
--- <br>"A unit leaves `Region`."
---@see TriggerRegisterLeaveRegion
---@see EVENT_GAME_LEAVE_REGION
---@param trig trigger
---@param r rect
---@return event
function TriggerRegisterLeaveRectSimple(trig, r)
	local rectRegion = CreateRegion()
	RegionAddRect(rectRegion, r)
	return TriggerRegisterLeaveRegion(trig, rectRegion, nil)
end

-- ===========================================================================

---@param trig trigger
---@param whichUnit unit
---@param condition? boolexpr
---@param range number
---@return event
function TriggerRegisterDistanceBetweenUnits(trig, whichUnit, condition, range)
	return TriggerRegisterUnitInRange(trig, whichUnit, range, condition)
end

-- ===========================================================================

--- 'Unit Within Range'. Use 'Event Response - Triggering Unit' to refer to the unit that is entering within range.
--- <br>"A unit comes within `Range` of `Unit`."
---@see TriggerRegisterUnitInRange
---@param trig trigger
---@param range number
---@param whichUnit unit
---@return event
function TriggerRegisterUnitInRangeSimple(trig, range, whichUnit)
	return TriggerRegisterUnitInRange(trig, whichUnit, range, nil)
end

-- ===========================================================================

--- 'Life'. <br> "`Unit`'s life becomes `Operation` `Value`"
---@see UNIT_STATE_LIFE
---@see ConvertLimitOp
---@param trig trigger
---@param whichUnit unit
---@param opcode limitOp
---@param limitval number
---@return event
function TriggerRegisterUnitLifeEvent(trig, whichUnit, opcode, limitval)
	return TriggerRegisterUnitStateEvent(trig, whichUnit, UNIT_STATE_LIFE, opcode, limitval)
end

-- ===========================================================================

--- 'Mana'. <br> "`Unit`'s mana becomes `Operation` `Value`"
---@see UNIT_STATE_LIFE
---@see ConvertLimitOp
---@param trig trigger
---@param whichUnit unit
---@param opcode limitOp
---@param limitval number
---@return event
function TriggerRegisterUnitManaEvent(trig, whichUnit, opcode, limitval)
	return TriggerRegisterUnitStateEvent(trig, whichUnit, UNIT_STATE_MANA, opcode, limitval)
end

-- ===========================================================================

--- 'Dialog Button Click'. <br> "A dialog button is clicked for `Dialog`."
---@see TriggerRegisterDialogEvent
---@param trig trigger
---@param whichDialog dialog
---@return event
function TriggerRegisterDialogEventBJ(trig, whichDialog)
	return TriggerRegisterDialogEvent(trig, whichDialog)
end

-- ===========================================================================

--- 'Hero Abilities Button Clicked'. This event should only be used in single-player maps.
--- <br>"The 'Hero Abilities' button is clicked."
---@see EVENT_GAME_SHOW_SKILL
---@param trig trigger
---@return event
function TriggerRegisterShowSkillEventBJ(trig)
	return TriggerRegisterGameEvent(trig, EVENT_GAME_SHOW_SKILL)
end

-- ===========================================================================

--- 'Build Structure Button Clicked'. This event should only be used in single-player maps.
--- <br>"The 'Build Structure' button is clicked."
---@see EVENT_GAME_BUILD_SUBMENU
---@param trig trigger
---@return event
function TriggerRegisterBuildSubmenuEventBJ(trig)
	return TriggerRegisterGameEvent(trig, EVENT_GAME_BUILD_SUBMENU)
end

-- ===========================================================================

---@param trig trigger
---@param unitId integer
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

---@param trig trigger
---@param unitId integer
---@return event
function TriggerRegisterTrainCommandEventBJ(trig, unitId)
	return TriggerRegisterCommandEvent(trig, FourCC('Aque'), UnitId2String(unitId))
end

-- ===========================================================================

---@param trig trigger
---@param techId integer
---@return event
function TriggerRegisterUpgradeCommandEventBJ(trig, techId)
	return TriggerRegisterUpgradeCommandEvent(trig, techId)
end

-- ===========================================================================

---@param trig trigger
---@param order string
---@return event
function TriggerRegisterCommonCommandEventBJ(trig, order)
	return TriggerRegisterCommandEvent(trig, 0, order)
end

-- ===========================================================================

--- 'Game Load'. This fires immediately after the saved game is finished loading.
--- <br>"A saved game is loaded."
---@see EVENT_GAME_LOADED
---@param trig trigger
---@return event
function TriggerRegisterGameLoadedEventBJ(trig)
	return TriggerRegisterGameEvent(trig, EVENT_GAME_LOADED)
end

-- ===========================================================================

--- 'Game Save'. This fires immediately before the game is saved.
--- <br>"The game is about to be saved."
---@see EVENT_GAME_SAVE
---@see GetSaveBasicFilename refers to the name of the file being saved.
---@param trig trigger
---@return event
function TriggerRegisterGameSavedEventBJ(trig)
	return TriggerRegisterGameEvent(trig, EVENT_GAME_SAVE)
end

-- ===========================================================================

function RegisterDestDeathInRegionEnum()
	bj_destInRegionDiesCount = bj_destInRegionDiesCount + 1
	if (bj_destInRegionDiesCount <= bj_MAX_DEST_IN_REGION_EVENTS) then
		TriggerRegisterDeathEvent(bj_destInRegionDiesTrig, GetEnumDestructable())
	end
end

-- ===========================================================================

--- 'Destructible Within Region Dies'. Only the first 64 destructibles
--- within the region when this event is registered are monitored for death.
--- It is best to use this event for regions containing only a few destructibles.
--- <br>"A destructible within `Region` dies."
---@see TriggerRegisterDeathEvent
---@param trig trigger
---@param r rect
function TriggerRegisterDestDeathInRegionEvent(trig, r)
	bj_destInRegionDiesTrig = trig
	bj_destInRegionDiesCount = 0
	EnumDestructablesInRect(r, nil, RegisterDestDeathInRegionEnum)
end
-- ***************************************************************************
--
-- *  Environment Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Environment - Create Weather Effect'.
--- <br> "Create at `Region` the weather effect `Weather Id`"
---@see AddWeatherEffect
---@see GetLastCreatedWeatherEffect
---@param where rect default: `GetPlayableMapRect()`
---@param effectID weathereffectId default: `FourCC 'RAhr'`
---@return weathereffect
function AddWeatherEffectSaveLast(where, effectID)
	bj_lastCreatedWeatherEffect = AddWeatherEffect(where, effectID)
	return bj_lastCreatedWeatherEffect
end

-- ===========================================================================

--- 'Last - Last Created Weather Effect'. This is the last weather effect created via an 'Environment - Create Weather Effect' trigger action.
--- <br> "Last created weather effect"
---@see AddWeatherEffectSaveLast
---@return weathereffect
function GetLastCreatedWeatherEffect()
	return bj_lastCreatedWeatherEffect
end

-- ===========================================================================

---@param whichWeatherEffect weathereffect
function RemoveWeatherEffectBJ(whichWeatherEffect)
	RemoveWeatherEffect(whichWeatherEffect)
end

-- ===========================================================================

---@see GetLastCreatedTerrainDeformation
---@param duration number
---@param permanent boolean
---@param where location
---@param radius number
---@param depth number
---@return terraindeformation
function TerrainDeformationCraterBJ(duration, permanent, where, radius, depth)
	bj_lastCreatedTerrainDeformation = TerrainDeformCrater(GetLocationX(where), GetLocationY(where), radius, depth, R2I(duration * 1000), permanent)
	return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

---@see GetLastCreatedTerrainDeformation
---@param duration number
---@param limitNeg boolean
---@param where location
---@param startRadius number
---@param endRadius number
---@param depth number
---@param wavePeriod number
---@param waveWidth number
---@return terraindeformation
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

	bj_lastCreatedTerrainDeformation = TerrainDeformRipple(GetLocationX(where), GetLocationY(where), endRadius, depth, R2I(duration * 1000), 1, spaceWave, timeWave, radiusRatio, limitNeg)
	return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

---@see GetLastCreatedTerrainDeformation
---@param duration number
---@param source location
---@param target location
---@param radius number
---@param depth number
---@param trailDelay number
---@return terraindeformation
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

	bj_lastCreatedTerrainDeformation = TerrainDeformWave(GetLocationX(source), GetLocationY(source), dirX, dirY, distance, speed, radius, depth, R2I(trailDelay * 1000), 1)
	return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

---@see GetLastCreatedTerrainDeformation
---@param duration number
---@param where location
---@param radius number
---@param minDelta number
---@param maxDelta number
---@param updateInterval number
---@return terraindeformation
function TerrainDeformationRandomBJ(duration, where, radius, minDelta, maxDelta, updateInterval)
	bj_lastCreatedTerrainDeformation = TerrainDeformRandom(GetLocationX(where), GetLocationY(where), radius, minDelta, maxDelta, R2I(duration * 1000), R2I(updateInterval * 1000))
	return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

---@param deformation terraindeformation
---@param duration number
function TerrainDeformationStopBJ(deformation, duration)
	TerrainDeformStop(deformation, R2I(duration * 1000))
end

-- ===========================================================================

--- 'Last - Last Created Terrain Deformation'. This is the last terrain deformation created via any of the 'Environment - Create Terrain Deformation' trigger actions.
--- <br> "Last created terrain deformation"
---@see TerrainDeformationRandomBJ
---@see TerrainDeformationCraterBJ
---@see TerrainDeformationRippleBJ
---@see TerrainDeformationWaveBJ
---@return terraindeformation
function GetLastCreatedTerrainDeformation()
	return bj_lastCreatedTerrainDeformation
end

-- ===========================================================================

--- 'Lightning - Create Lightning Effect'.
--- <br> "Create a `Type` lightning effect from source `Point` to target `Point`"
---@see AddLightningEx
---@see GetLastCreatedLightningBJ
---@param codeName lightningCode  default: `'CLPB'`
---@param where1 location default: `GetUnitLoc`
---@param where2 location default: `GetRectCenter`
---@return lightning
function AddLightningLoc(codeName, where1, where2)
	bj_lastCreatedLightning = AddLightningEx(codeName, true, GetLocationX(where1), GetLocationY(where1), GetLocationZ(where1), GetLocationX(where2), GetLocationY(where2), GetLocationZ(where2))
	return bj_lastCreatedLightning
end

-- ===========================================================================

--- 'Lightning - Destroy Lightning Effect'. <br> "Destroy `Lightning`"
---@see DestroyLightning
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@return boolean
function DestroyLightningBJ(whichBolt)
	return DestroyLightning(whichBolt)
end

-- ===========================================================================

--- 'Lightning - Move Lightning Effect'. <br> "Move `Lightning` to source `Point` and target `Point`"
---@see MoveLightningEx
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@param where1 location default: `GetUnitLoc`
---@param where2 location default: `GetRectCenter`
---@return boolean
function MoveLightningLoc(whichBolt, where1, where2)
	return MoveLightningEx(whichBolt, true, GetLocationX(where1), GetLocationY(where1), GetLocationZ(where1), GetLocationX(where2), GetLocationY(where2), GetLocationZ(where2))
end

-- ===========================================================================

--- 'Lightning - Alpha Value of Lightning'. <br> "Alpha value of `Lightning`"
---@see GetLightningColorA
---@see SetLightningColor Use 'Lightning - Set Lightning Effect Color' to change the alpha value of a Lightning Effect.
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@return number alpha limits: `[0;1]`. A value of 0 corresponds to a completely invisible lightning effect.
function GetLightningColorABJ(whichBolt)
	return GetLightningColorA(whichBolt)
end

-- ===========================================================================

--- 'Lightning - Red Color of Lightning'. <br> "Red color of `Lightning`"
---@see GetLightningColorR
---@see SetLightningColor Use 'Lightning - Set Lightning Effect Color' to change the color of a Lightning Effect.
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@return number red limits: `[0;1]`
function GetLightningColorRBJ(whichBolt)
	return GetLightningColorR(whichBolt)
end

-- ===========================================================================

--- 'Lightning - Green Color of Lightning'. <br> "Green color of `Lightning`"
---@see GetLightningColorG
---@see SetLightningColor Use 'Lightning - Set Lightning Effect Color' to change the color of a Lightning Effect.
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@return number green limits: `[0;1]`
function GetLightningColorGBJ(whichBolt)
	return GetLightningColorG(whichBolt)
end

-- ===========================================================================

--- 'Lightning - Blue Color of Lightning'. <br> "Blue Color of `Lightning`"
---@see GetLightningColorB
---@see SetLightningColor Use 'Lightning - Set Lightning Effect Color' to change the color of a Lightning Effect.
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@return number blue limits: `[0;1]`
function GetLightningColorBBJ(whichBolt)
	return GetLightningColorB(whichBolt)
end

-- ===========================================================================

---@param whichBolt lightning
---@param r number
---@param g number
---@param b number
---@param a number
---@return boolean
function SetLightningColorBJ(whichBolt, r, g, b, a)
	return SetLightningColor(whichBolt, r, g, b, a)
end

-- ===========================================================================

--- 'Last - Last Created Lightning Effect'. <br> "Last created lightning effect"
---@see AddLightningLoc
---@return lightning
function GetLastCreatedLightningBJ()
	return bj_lastCreatedLightning
end

-- ===========================================================================

--- 'Game - Ability Effect Art Path'. This returns the model file path of an ability's effect art.
--- <br> "Art path of `Ability`.`EffectType` (index `Index`)"
---@param abilcode integer
---@param t effectType default: `EffectTypeEffect`
---@param index integer default: `0`
---@return string
---@see GetAbilityEffectById
function GetAbilityEffectBJ(abilcode, t, index)
	return GetAbilityEffectById(abilcode, t, index)
end

-- ===========================================================================

--- 'Game - Ability Effect Sound Name'. <br> "Name of `Ability`.`SoundType`"
---@param abilcode integer
---@param t soundType default: `SoundTypeEffect`
---@return string
---@see GetAbilitySoundById
function GetAbilitySoundBJ(abilcode, t)
	return GetAbilitySoundById(abilcode, t)
end

-- ===========================================================================

--- 'Environment - Terrain Cliff Level'. Cliff level values start at zero.
--- <br> "Terrain cliff level at `Location`"
---@see GetTerrainCliffLevel
---@param where location default: `GetRectCenter`
---@return integer cliffLevel
function GetTerrainCliffLevelBJ(where)
	return GetTerrainCliffLevel(GetLocationX(where), GetLocationY(where))
end

-- ===========================================================================

--- 'Environment - Terrain Type'. <br> "Terrain type at `Location`"
---@see GetTerrainType
---@param where location default: `GetRectCenter`
---@return integer terrainType
function GetTerrainTypeBJ(where)
	return GetTerrainType(GetLocationX(where), GetLocationY(where))
end

-- ===========================================================================

--- 'Environment - Terrain Variance'. <br> "Terrain variance at `Location`"
---@see GetTerrainVariance
---@param where location default: `GetRectCenter`
---@return integer
function GetTerrainVarianceBJ(where)
	return GetTerrainVariance(GetLocationX(where), GetLocationY(where))
end

-- ===========================================================================

---@param where location
---@param terrainType integer
---@param variation integer
---@param area integer
---@param shape integer
function SetTerrainTypeBJ(where, terrainType, variation, area, shape)
	SetTerrainType(GetLocationX(where), GetLocationY(where), terrainType, variation, area, shape)
end

-- ===========================================================================

--- 'Environment - Terrain Pathing Is Off'.
--- Terrain pathing is off if it is not pathable to the given pathing type.
--- For example, 'Buildability' is off if the pathing cell is unbuildable.
--- <br> "Terrain pathing at `Location` of type `Pathing Type` is off"
---@see SetTerrainPathable Use 'Environment - Turn Terrain Pathing On/Off' to change terrain pathing.
---@param where location default: `GetRectCenter`
---@param t pathingType default: `PathingTypeWalkability`
---@return boolean
function IsTerrainPathableBJ(where, t)
	return IsTerrainPathable(GetLocationX(where), GetLocationY(where), t)
end

-- ===========================================================================

---@param where location
---@param t pathingType
---@param flag boolean
function SetTerrainPathableBJ(where, t, flag)
	SetTerrainPathable(GetLocationX(where), GetLocationY(where), t, flag)
end

-- ===========================================================================

---@param red number
---@param green number
---@param blue number
---@param transparency number
function SetWaterBaseColorBJ(red, green, blue, transparency)
	SetWaterBaseColor(PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

---@param whichPlayer player
---@param whichFogState fogState
---@param r rect
---@param afterUnits boolean
---@return fogmodifier
function CreateFogModifierRectSimple(whichPlayer, whichFogState, r, afterUnits)
	bj_lastCreatedFogModifier = CreateFogModifierRect(whichPlayer, whichFogState, r, true, afterUnits)
	return bj_lastCreatedFogModifier
end

-- ===========================================================================

---@param whichPlayer player
---@param whichFogState fogState
---@param center location
---@param radius number
---@param afterUnits boolean
---@return fogmodifier
function CreateFogModifierRadiusLocSimple(whichPlayer, whichFogState, center, radius, afterUnits)
	bj_lastCreatedFogModifier = CreateFogModifierRadiusLoc(whichPlayer, whichFogState, center, radius, true, afterUnits)
	return bj_lastCreatedFogModifier
end

-- ===========================================================================

--- 'Visibility - Create Visibility Modifier Region'.
--- <br> "Create an initially `Enabled/Disabled` visibility modifier for `Player` emitting `Visibility State` across `Region`"
--  Version of CreateFogModifierRect that assumes use of sharedVision and
--  gives the option of immediately enabling the modifier, so that triggers
--  can default to modifiers that are immediately enabled.
---@see CreateFogModifierRect
---@param enabled boolean default: `EnabledDisabledEnabled`
---@param whichPlayer player default: `Player(0)`
---@param whichFogState fogState default: `FogStateVisible`
---@param r rect default: `GetPlayableMapRect`
---@return fogmodifier
function CreateFogModifierRectBJ(enabled, whichPlayer, whichFogState, r)
	bj_lastCreatedFogModifier = CreateFogModifierRect(whichPlayer, whichFogState, r, true, false)
	if enabled then
		FogModifierStart(bj_lastCreatedFogModifier)
	end
	return bj_lastCreatedFogModifier
end

-- ===========================================================================

--- 'Visibility - Create Visibility Modifier Circle'.
--  Version of CreateFogModifierRadius that assumes use of sharedVision and
--  gives the option of immediately enabling the modifier, so that triggers
--  can default to modifiers that are immediately enabled.
--- <br> "Create an initially `Enabled/Disabled` visibility modifier for `Player`
--- emitting `Visibility State` from `Point` to a radius of `Radius`."
---@see CreateFogModifierRadiusLoc
---@param enabled boolean default: `true`
---@param whichPlayer player default: `Player(0)`
---@param whichFogState fogState default: `FOG_OF_WAR_VISIBLE`
---@param center location default: `GetRectCenter()`
---@param radius number default: `512.0`, limits: `[0,-)`
---@return fogmodifier
function CreateFogModifierRadiusLocBJ(enabled, whichPlayer, whichFogState, center, radius)
	bj_lastCreatedFogModifier = CreateFogModifierRadiusLoc(whichPlayer, whichFogState, center, radius, true, false)
	if enabled then
		FogModifierStart(bj_lastCreatedFogModifier)
	end
	return bj_lastCreatedFogModifier
end

-- ===========================================================================

--- 'Last - Last Created Visibility Modifier'. This is the last visibility modifier created via a 'Visibility - Create Visibility Modifier' trigger action.
--- <br> "Last created visibility modifier"
---@see CreateFogModifierRect
---@return fogmodifier
function GetLastCreatedFogModifier()
	return bj_lastCreatedFogModifier
end

-- ===========================================================================

--- 'Visibility - Enable Fog Of War'. <br> "Enable fog of war"
---@see FogEnable
function FogEnableOn()
	FogEnable(true)
end

-- ===========================================================================

--- 'Visibility - Disable Fog Of War'. <br> "Disable fog of war"
---@see FogEnable
function FogEnableOff()
	FogEnable(false)
end

-- ===========================================================================

--- 'Visibility - Enable Black Mask'. <br> "Enable black mask"
---@see FogMaskEnable
function FogMaskEnableOn()
	FogMaskEnable(true)
end

-- ===========================================================================

--- 'Visibility - Disable Black Mask'. <br> "Disable black mask"
---@see FogMaskEnable
function FogMaskEnableOff()
	FogMaskEnable(false)
end

-- ===========================================================================

---@param flag boolean
function UseTimeOfDayBJ(flag)
	SuspendTimeOfDay( not flag)
end

-- ===========================================================================

---@param style integer
---@param zstart number
---@param zend number
---@param density number
---@param red number
---@param green number
---@param blue number
function SetTerrainFogExBJ(style, zstart, zend, density, red, green, blue)
	SetTerrainFogEx(style, zstart, zend, density, red * 0.01, green * 0.01, blue * 0.01)
end

-- ===========================================================================

function ResetTerrainFogBJ()
	ResetTerrainFog()
end

-- ===========================================================================

--- 'Animation - Play Animation For Doodads In Circle'. Special animation names: 'show', 'hide', 'soundon', 'soundoff'
--- <br>"Play the `Animation Name` animation for all doodads of type `Doodad Type` within `Radius` of `Point`."
---@see SetDoodadAnimation
---@param animName string
---@param doodadID integer
---@param radius number
---@param center location
function SetDoodadAnimationBJ(animName, doodadID, radius, center)
	SetDoodadAnimation(GetLocationX(center), GetLocationY(center), radius, doodadID, false, animName, false)
end

-- ===========================================================================

--- 'Animation - Play Animation For Doodads In Region'. Special animation names: 'show', 'hide', 'soundon', 'soundoff'
--- <br>"Play the `Animation Name` animation for all doodads of type `Doodad Type` within `Rect`."
---@see SetDoodadAnimationRect
---@param animName string
---@param doodadID integer
---@param r rect
function SetDoodadAnimationRectBJ(animName, doodadID, r)
	SetDoodadAnimationRect(r, doodadID, animName, false)
end

-- ===========================================================================

--- 'Animation - Add/Remove Unit Animation Tag'. <br> "`Add/Remove` the `Tag` animation tag to `Unit`"
---@see AddUnitAnimationProperties
---@param add boolean default: `true`
---@param animProperties string default: `'gold'`
---@param whichUnit unit
function AddUnitAnimationPropertiesBJ(add, animProperties, whichUnit)
	AddUnitAnimationProperties(whichUnit, animProperties, add)
end

-- ============================================================================

--- 'Image - Create'. Use 'Image - Change Render Always State' to toggle display of this image.
--- By default, images are not rendered.  The point specified is used as the bottom-left corner of the image.
--- Images need an alpha channel in order to be displayed properly.
--- <br> "Create an image using `Image` of size `Size` at `Point` with Z offset `Z` using image type `Type`"
---@see CreateImage
---@see GetLastCreatedImage
---@param file string default: `"ReplaceableTextures\Splats\AuraRune9b.blp"`
---@param size number default: `256`
---@param where location default: `GetRectCenter`
---@param zOffset number default: `0`
---@param imageType integer default: `ImageTypeIndicator`
---@return image
function CreateImageBJ(file, size, where, zOffset, imageType)
	bj_lastCreatedImage = CreateImage(file, size, size, size, GetLocationX(where), GetLocationY(where), zOffset, 0, 0, 0, imageType)
	return bj_lastCreatedImage
end

-- ============================================================================

---@param flag boolean
---@param whichImage image
function ShowImageBJ(flag, whichImage)
	ShowImage(whichImage, flag)
end

-- ============================================================================

---@param whichImage image
---@param where location
---@param zOffset number
function SetImagePositionBJ(whichImage, where, zOffset)
	SetImagePosition(whichImage, GetLocationX(where), GetLocationY(where), zOffset)
end

-- ============================================================================

---@param whichImage image
---@param red number
---@param green number
---@param blue number
---@param alpha number
function SetImageColorBJ(whichImage, red, green, blue, alpha)
	SetImageColor(whichImage, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - alpha))
end

-- ============================================================================

--- 'Last - Last Created Image'. <br> "Last created image"
---@see CreateImageBJ
---@return image
function GetLastCreatedImage()
	return bj_lastCreatedImage
end

-- ============================================================================

--- 'Ubersplat - Create'. The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- Use 'Ubersplat - Change Render Always State' to toggle display of this ubersplat.
--- By default, ubersplats are not rendered.
--- <br> "Create ubersplat at `Location` of type `Type` with color (`Red`%, `Green`%, `Blue`%)
--- and `Transparency`% transparency (`Enable/Disable` paused state, `Enble/Disable` skipping birth time)"
---@see CreateUbersplat
---@see GetLastCreatedUbersplat
---@param where location default: `GetRectCenter`
---@param name string default: `UbersplatTypeNGOL`
---@param red integer default: `100`
---@param green integer default: `100`
---@param blue integer default: `100`
---@param alpha integer default: `0`
---@param forcePaused boolean default: `EnableDisableDisable`
---@param noBirthTime boolean default: `EnableDisableDisable`
---@return ubersplat
function CreateUbersplatBJ(where, name, red, green, blue, alpha, forcePaused, noBirthTime)
	bj_lastCreatedUbersplat = CreateUbersplat(GetLocationX(where), GetLocationY(where), name, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - alpha), forcePaused, noBirthTime)
	return bj_lastCreatedUbersplat
end

-- ============================================================================

---@param flag boolean
---@param whichSplat ubersplat
function ShowUbersplatBJ(flag, whichSplat)
	ShowUbersplat(whichSplat, flag)
end

-- ============================================================================

--- 'Last - Last Created Ubersplat'. <br> "Last created ubersplat"
---@see CreateUbersplatBJ
---@return ubersplat
function GetLastCreatedUbersplat()
	return bj_lastCreatedUbersplat
end

-- ============================================================================

--- 'Last - Last Created Minimap Icon'. This is the last minimap icon created via a Create Minimap Icon trigger action.
--- <br> "Last created minimap icon"
---@see CreateMinimapIconBJ
---@see CreateMinimapIconAtLocBJ
---@see CreateMinimapIconOnUnitBJ
---@return minimapicon
function GetLastCreatedMinimapIcon()
	return bj_lastCreatedMinimapIcon
end

-- ============================================================================

--- 'Cinematic - Create Minimap Icon On Unit'.
--- <br> "Create Minimap Icon on `Unit` of color (`Red`, `Green`, `Blue`)
--- using `Model File` and fog visibility `Hidden in Fog`"
---@see CreateMinimapIconOnUnit
---@see GetLastCreatedMinimapIcon
---@param whichUnit unit default: `GetTriggerUnit`
---@param red integer default: `255`
---@param green integer default: `255`
---@param blue integer default: `255`
---@param pingPath string
---@param fogVisibility fogState
---@return minimapicon
function CreateMinimapIconOnUnitBJ(whichUnit, red, green, blue, pingPath, fogVisibility)
	bj_lastCreatedMinimapIcon = CreateMinimapIconOnUnit(whichUnit, red, green, blue, pingPath, fogVisibility)
	return bj_lastCreatedMinimapIcon
end

-- ============================================================================

--- 'Cinematic - Create Minimap Icon At Point'.
--- <br> "Create Minimap Icon at `Location` of color (`Red`, `Green`, `Blue`)
--- using `Model File` and fog visibility `Hidden in Fog`"
---@see CreateMinimapIconAtLoc
---@see GetLastCreatedMinimapIcon
---@param where location
---@param red integer default: `255`
---@param green integer default: `255`
---@param blue integer default: `255`
---@param pingPath string
---@param fogVisibility fogState
---@return minimapicon
function CreateMinimapIconAtLocBJ(where, red, green, blue, pingPath, fogVisibility)
	bj_lastCreatedMinimapIcon = CreateMinimapIconAtLoc(where, red, green, blue, pingPath, fogVisibility)
	return bj_lastCreatedMinimapIcon
end

-- ============================================================================

--- 'Cinematic - Create Minimap Icon'.
--- <br> "Create Minimap Icon at (`X`, `Y`) of color (`Red`, `Green`, `Blue`)
--- using `Model File` and fog visibility `Hidden in Fog`"
---@see CreateMinimapIcon
---@see GetLastCreatedMinimapIcon
---@param x number
---@param y number
---@param red integer default: `255`
---@param green integer default: `255`
---@param blue integer default: `255`
---@param pingPath string
---@param fogVisibility fogState
---@return minimapicon
function CreateMinimapIconBJ(x, y, red, green, blue, pingPath, fogVisibility)
	bj_lastCreatedMinimapIcon = CreateMinimapIcon(x, y, red, green, blue, pingPath, fogVisibility)
	return bj_lastCreatedMinimapIcon
end

-- ============================================================================

--- 'Quest - Create Campaign Quest Ping On Unit'.
--- <br> "Create Campaign Quest Icon on `Unit` using `Style` style"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param style campIconStyle default: `bj_CAMPPINGSTYLE_BONUS`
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

--- 'Quest - Create Campaign Quest Ping At Point'.
--- <br> "Create Campaign Quest Icon at `Location` using `Style` style"
---@param where location
---@param style campIconStyle default: `bj_CAMPPINGSTYLE_BONUS`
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
--
-- *  Sound Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param soundHandle sound
function PlaySoundBJ(soundHandle)
	bj_lastPlayedSound = soundHandle
	if (soundHandle ~= nil) then
		StartSound(soundHandle)
	end
end

-- ===========================================================================

---@param soundHandle sound
---@param fadeOut boolean
function StopSoundBJ(soundHandle, fadeOut)
	StopSound(soundHandle, false, fadeOut)
end

-- ===========================================================================

---@param soundHandle sound
---@param volumePercent number
function SetSoundVolumeBJ(soundHandle, volumePercent)
	SetSoundVolume(soundHandle, PercentToInt(volumePercent, 127))
end

-- ===========================================================================

---@param newOffset number
---@param soundHandle sound
function SetSoundOffsetBJ(newOffset, soundHandle)
	SetSoundPlayPosition(soundHandle, R2I(newOffset * 1000))
end

-- ===========================================================================

---@param soundHandle sound
---@param cutoff number
function SetSoundDistanceCutoffBJ(soundHandle, cutoff)
	SetSoundDistanceCutoff(soundHandle, cutoff)
end

-- ===========================================================================

---@param soundHandle sound
---@param pitch number
function SetSoundPitchBJ(soundHandle, pitch)
	SetSoundPitch(soundHandle, pitch)
end

-- ===========================================================================

---@param soundHandle sound
---@param loc location
---@param z number
function SetSoundPositionLocBJ(soundHandle, loc, z)
	SetSoundPosition(soundHandle, GetLocationX(loc), GetLocationY(loc), z)
end

-- ===========================================================================

--- 'Sound - Attach 3D Sound To Unit'.
--- This should only be used on sounds that have the '3D Sound' flag set in the Sound Editor.
--- <br> "Attach `3D Sound` to `Unit`"
---@see AttachSoundToUnit
---@param soundHandle sound
---@param whichUnit unit
function AttachSoundToUnitBJ(soundHandle, whichUnit)
	AttachSoundToUnit(soundHandle, whichUnit)
end

-- ===========================================================================

---@param soundHandle sound
---@param inside number
---@param outside number
---@param outsideVolumePercent number
function SetSoundConeAnglesBJ(soundHandle, inside, outside, outsideVolumePercent)
	SetSoundConeAngles(soundHandle, inside, outside, PercentToInt(outsideVolumePercent, 127))
end

-- ===========================================================================

--- 'Sound - Destroy Sound'. If the sound is already playing, it will be destroyed upon finishing.
--- <br> "Destroy `Sound`"
---@see StopSound to stop the sound in case it is playing
---@see KillSoundWhenDone
---@param soundHandle sound
function KillSoundWhenDoneBJ(soundHandle)
	KillSoundWhenDone(soundHandle)
end

-- ===========================================================================

---@param soundHandle sound
---@param volumePercent number
---@param loc location
---@param z number
function PlaySoundAtPointBJ(soundHandle, volumePercent, loc, z)
	SetSoundPositionLocBJ(soundHandle, loc, z)
	SetSoundVolumeBJ(soundHandle, volumePercent)
	PlaySoundBJ(soundHandle)
end

-- ===========================================================================

---@param soundHandle sound
---@param volumePercent number
---@param whichUnit unit
function PlaySoundOnUnitBJ(soundHandle, volumePercent, whichUnit)
	AttachSoundToUnitBJ(soundHandle, whichUnit)
	SetSoundVolumeBJ(soundHandle, volumePercent)
	PlaySoundBJ(soundHandle)
end

-- ===========================================================================

---@param soundHandle sound
---@param volumePercent number
---@param startingOffset number
function PlaySoundFromOffsetBJ(soundHandle, volumePercent, startingOffset)
	SetSoundVolumeBJ(soundHandle, volumePercent)
	PlaySoundBJ(soundHandle)
	SetSoundOffsetBJ(startingOffset, soundHandle)
end

-- ===========================================================================

--- 'Sound - Play Music'. <br> "Play `Music`"
---@see PlayMusic
---@see GetLastPlayedMusic
---@param musicFileName string
function PlayMusicBJ(musicFileName)
	bj_lastPlayedMusic = musicFileName
	PlayMusic(musicFileName)
end

-- ===========================================================================

---@see PlayMusic
---@see GetLastPlayedMusic
---@param musicFileName string
---@param startingOffset number
---@param fadeInTime number
function PlayMusicExBJ(musicFileName, startingOffset, fadeInTime)
	bj_lastPlayedMusic = musicFileName
	PlayMusicEx(musicFileName, R2I(startingOffset * 1000), R2I(fadeInTime * 1000))
end

-- ===========================================================================

---@param newOffset number
function SetMusicOffsetBJ(newOffset)
	SetMusicPlayPosition(R2I(newOffset * 1000))
end

-- ===========================================================================

---@param musicName string
function PlayThematicMusicBJ(musicName)
	PlayThematicMusic(musicName)
end

-- ===========================================================================

---@param musicName string
---@param startingOffset number
function PlayThematicMusicExBJ(musicName, startingOffset)
	PlayThematicMusicEx(musicName, R2I(startingOffset * 1000))
end

-- ===========================================================================

---@param newOffset number
function SetThematicMusicOffsetBJ(newOffset)
	SetThematicMusicPlayPosition(R2I(newOffset * 1000))
end

-- ===========================================================================

--- 'Sound - Stop Music Theme'. <br> "Stop the currently playing music theme"
---@see EndThematicMusic
function EndThematicMusicBJ()
	EndThematicMusic()
end

-- ===========================================================================

---@param fadeOut boolean
function StopMusicBJ(fadeOut)
	StopMusic(fadeOut)
end

-- ===========================================================================

function ResumeMusicBJ()
	ResumeMusic()
end

-- ===========================================================================

---@param volumePercent number
function SetMusicVolumeBJ(volumePercent)
	SetMusicVolume(PercentToInt(volumePercent, 127))
end

-- ===========================================================================

---@param volumePercent number
function SetThematicMusicVolumeBJ(volumePercent)
	SetThematicMusicVolume(PercentToInt(volumePercent, 127))
end

-- ===========================================================================

--- 'Sound - Sound Length'. This returns the duration of a sound, in seconds.
--- <br> "Length of `Sound`"
---@see bj_NOTHING_SOUND_DURATION in case the handle is nil
---@see GetSoundDuration in milliseconds
---@param soundHandle sound default: `GetLastPlayedSound`
---@return number durationSeconds
function GetSoundDurationBJ(soundHandle)
	if (soundHandle == nil) then
		return bj_NOTHING_SOUND_DURATION
	else
		return I2R(GetSoundDuration(soundHandle)) * 0.001
	end
end

-- ===========================================================================

--- 'Sound - Music Length'. This returns the duration of a music score, in seconds.
--- <br> "Length of `Music`"
---@see GetSoundFileDuration in milliseconds
---@param musicFileName string default: `GetLastPlayedMusic`
---@return number durationSeconds
function GetSoundFileDurationBJ(musicFileName)
	return I2R(GetSoundFileDuration(musicFileName)) * 0.001
end

-- ===========================================================================

--- 'Last - Last Played Sound'. This is the last sound played via a 'Sound - Play Sound' or 'Cinematic - Transmission' trigger action.
--- <br> "Last played sound"
---@see PlaySoundBJ
---@see PlayDialogueFromSpeakerEx
---@see PlayDialogueFromSpeakerTypeEx
---@see TransmissionFromUnitWithNameBJ
---@see TransmissionFromUnitTypeWithNameBJ
---@return sound
function GetLastPlayedSound()
	return bj_lastPlayedSound
end

-- ===========================================================================

--- 'Last - Last Played Music'. This is the last music played via a 'Sound - Play Music' trigger action.
--- <br> "Last played music"
---@see PlayMusicBJ
---@see PlayMusicExBJ
---@return string
function GetLastPlayedMusic()
	return bj_lastPlayedMusic
end

-- ===========================================================================

---@param vgroup volumeGroup
---@param percent number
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

---@see CinematicModeExBJ usage example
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

function SetSpeechVolumeGroupsBJ()
	--  Delay the request if it occurs at map init.
	if bj_gameStarted then
		SetSpeechVolumeGroupsImmediateBJ()
	else
		TimerStart(bj_volumeGroupsTimer, bj_GAME_STARTED_THRESHOLD, false, SetSpeechVolumeGroupsImmediateBJ)
	end
end

-- ===========================================================================

function VolumeGroupResetImmediateBJ()
	VolumeGroupReset()
end

-- ===========================================================================

function VolumeGroupResetBJ()
	--  Delay the request if it occurs at map init.
	if bj_gameStarted then
		VolumeGroupResetImmediateBJ()
	else
		TimerStart(bj_volumeGroupsTimer, bj_GAME_STARTED_THRESHOLD, false, VolumeGroupResetImmediateBJ)
	end
end

-- ===========================================================================

---@param soundHandle sound
---@return boolean
function GetSoundIsPlayingBJ(soundHandle)
	return GetSoundIsLoading(soundHandle) or GetSoundIsPlaying(soundHandle)
end

-- ===========================================================================

--- 'Wait For Sound'. This action only waits if the sound is currently playing.
--- If the sound has not yet started, or has already finished, this action does nothing.
--- <br>"Wait for `Sound` to be `Time` seconds from finished playing."
---@see TriggerWaitForSound
---@param soundHandle sound
---@param offset number
function WaitForSoundBJ(soundHandle, offset)
	TriggerWaitForSound(soundHandle, offset)
end

-- ===========================================================================

---@param musicName string
---@param index integer
function SetMapMusicIndexedBJ(musicName, index)
	SetMapMusic(musicName, false, index)
end

-- ===========================================================================

---@param musicName string
function SetMapMusicRandomBJ(musicName)
	SetMapMusic(musicName, true, 0)
end

-- ===========================================================================

--- 'Sound - Clear Music List'.
--- Clearing the music list will cause music to cease after the currently playing music ends.
---@see ClearMapMusic
function ClearMapMusicBJ()
	ClearMapMusic()
end

-- ===========================================================================

---@param add boolean
---@param soundHandle sound
---@param r rect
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

---@param whichPlayer player
---@param soundHandle sound
function StartSoundForPlayerBJ(whichPlayer, soundHandle)
	if (whichPlayer == GetLocalPlayer()) then
		StartSound(soundHandle)
	end
end

-- ===========================================================================

---@param whichPlayer player
---@param vgroup volumeGroup
---@param scale number
function VolumeGroupSetVolumeForPlayerBJ(whichPlayer, vgroup, scale)
	if (GetLocalPlayer() == whichPlayer) then
		VolumeGroupSetVolume(vgroup, scale)
	end
end

-- ===========================================================================

--- 'Sound - Enable/Disable Dawn And Dusk Sounds'.
--- Refers to the sound of Dawn/Dusk transition (wolf/rooster)
--- <br> "`Enable/Disable` dawn and dusk sounds"
---@see CinematicModeExBJ usage example
---@param flag boolean default: `EnableDisableEnable`
function EnableDawnDusk(flag)
	bj_useDawnDuskSounds = flag
end

-- ===========================================================================

---@return boolean
function IsDawnDuskEnabled()
	return bj_useDawnDuskSounds
end
-- ***************************************************************************
--
-- *  Day/Night ambient sounds
--
-- ***************************************************************************

-- ===========================================================================

---@param inLabel string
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

---@param inLabel string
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
--
-- *  Special Effect Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Special Effect - Create Special Effect At Point'.
--- <br> "Create a special effect at `Point` using `Model File`"
---@see AddSpecialEffectLoc
---@param where location default: `GetRectCenter`
---@param modelName string default: `"Abilities\Spells\Human\ThunderClap\ThunderClapCaster.mdl"`
---@return effect
function AddSpecialEffectLocBJ(where, modelName)
	bj_lastCreatedEffect = AddSpecialEffectLoc(modelName, where)
	return bj_lastCreatedEffect
end

-- ===========================================================================

--- 'Special Effect - Create Special Effect On Unit'.
--- <br> "Create a special effect attached to the `Attachment Point` of `Unit` using `Model File`"
---@see AddSpecialEffectTarget
---@param attachPointName string default: `'overhead'`
---@param targetWidget widget default: `GetTriggerUnit`
---@param modelName string default: `"Abilities\Spells\Other\TalkToMe\TalkToMe.mdl"`
---@return effect
function AddSpecialEffectTargetUnitBJ(attachPointName, targetWidget, modelName)
	bj_lastCreatedEffect = AddSpecialEffectTarget(modelName, targetWidget, attachPointName)
	return bj_lastCreatedEffect
end

-- ===========================================================================

--  Two distinct trigger actions can't share the same function name, so this
--  dummy function simply mimics the behavior of an existing call.
--
--  Commented out - Destructibles have no attachment points.
--
-- function AddSpecialEffectTargetDestructableBJ takes string attachPointName, widget targetWidget, string modelName returns effect
--     return AddSpecialEffectTargetUnitBJ(attachPointName, targetWidget, modelName)
-- endfunction

-- ===========================================================================

--  Two distinct trigger actions can't share the same function name, so this
--  dummy function simply mimics the behavior of an existing call.
--
--  Commented out - Items have no attachment points.
--
-- function AddSpecialEffectTargetItemBJ takes string attachPointName, widget targetWidget, string modelName returns effect
--     return AddSpecialEffectTargetUnitBJ(attachPointName, targetWidget, modelName)
-- endfunction

-- ===========================================================================

--- 'Special Effect - Destroy Special Effect'.  <br> "Destroy `Special Effect`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ`
---@see DestroyEffect
function DestroyEffectBJ(whichEffect)
	DestroyEffect(whichEffect)
end

-- ===========================================================================

--- 'Last - Last Created Special Effect'. <br> "Last created special effect"
---@return effect
---@see AddSpecialEffect
---@see AddSpecialEffectTarget
function GetLastCreatedEffectBJ()
	return bj_lastCreatedEffect
end
-- ***************************************************************************
--
-- *  Command Button Effect Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Game - Create Ability Button Effect'.
--- <br> "Create Ability Button Effect for `Ability` and `OrderID`"
---@param abilityId integer
---@param order string
---@return commandbuttoneffect
---@see CreateCommandButtonEffect
function CreateCommandButtonEffectBJ(abilityId, order)
	bj_lastCreatedCommandButtonEffect = CreateCommandButtonEffect(abilityId, order)
	return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Game - Create Train Button Effect'. <br> "Create Train Button Effect for `unitcode`"
---@param unitId integer
---@return commandbuttoneffect
---@see CreateCommandButtonEffect
function CreateTrainCommandButtonEffectBJ(unitId)
	bj_lastCreatedCommandButtonEffect = CreateCommandButtonEffect(FourCC('Aque'), UnitId2String(unitId))
	return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Game - Create Research Button Effect'. <br> "Create Research Button Effect for `techcode`"
---@param techId integer
---@return commandbuttoneffect
---@see CreateUpgradeCommandButtonEffect
function CreateUpgradeCommandButtonEffectBJ(techId)
	bj_lastCreatedCommandButtonEffect = CreateUpgradeCommandButtonEffect(techId)
	return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Game - Create Common Button Effect'. <br> "Create Common Button Effect for `skill`"
---@param order string
---@return commandbuttoneffect
---@see CreateCommandButtonEffect
function CreateCommonCommandButtonEffectBJ(order)
	bj_lastCreatedCommandButtonEffect = CreateCommandButtonEffect(0, order)
	return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Game - Create Learn Button Effect'.  <br> "Create Learn Button Effect for `skill`"
---@param abilityId integer
---@return commandbuttoneffect
---@see CreateLearnCommandButtonEffect
function CreateLearnCommandButtonEffectBJ(abilityId)
	bj_lastCreatedCommandButtonEffect = CreateLearnCommandButtonEffect(abilityId)
	return bj_lastCreatedCommandButtonEffect
end

-- ===========================================================================

--- 'Game - Create Build Button Effect'. <br> "Create Build Button Effect for `unitcode`"
---@param unitId integer
---@return commandbuttoneffect
---@see CreateCommandButtonEffect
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

--- 'Last - Last Created Button Effect'. <br> "Last created Button effect"
---@return commandbuttoneffect
---@see CreateCommandButtonEffectBJ
function GetLastCreatedCommandButtonEffectBJ()
	return bj_lastCreatedCommandButtonEffect
end
-- ***************************************************************************
--
-- *  Hero and Item Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Item - Position Of Item'. <br> "Position of `Item`"
---@param whichItem item default: `GetLastCreatedItem`
---@return location
---@see GetItemX
---@see GetItemY
function GetItemLoc(whichItem)
	return Location(GetItemX(whichItem), GetItemY(whichItem))
end

-- ===========================================================================

--- 'Item - Item Life'. <br> "Current life of `Item`"
---@param whichWidget widget default: `GetLastCreatedItem`
---@return number
---@see GetWidgetLife
function GetItemLifeBJ(whichWidget)
	return GetWidgetLife(whichWidget)
end

-- ===========================================================================

---@param whichWidget widget
---@param life number
function SetItemLifeBJ(whichWidget, life)
	SetWidgetLife(whichWidget, life)
end

-- ===========================================================================

--- 'Hero - Add Experience'. <br> "Add `Quantity` experience to `Hero`, `Show/Hide` level-up graphics"
---@see AddHeroXP
---@param xpToAdd integer default: 1000
---@param whichHero unit default: `GetTriggerUnit()`
---@param showEyeCandy boolean default: false
function AddHeroXPSwapped(xpToAdd, whichHero, showEyeCandy)
	AddHeroXP(whichHero, xpToAdd, showEyeCandy)
end

-- ===========================================================================

---@param whichHero unit
---@param newLevel integer default: `0`, limits: `[0,-)`
---@param showEyeCandy boolean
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

--- 'Unit - Decrease Level Of Ability For Unit'.
--- If the unit does not have the ability, this does nothing.
--- <br> "Decrease level of `Ability` for `Unit`"
---@see DecUnitAbilityLevel
---@param abilcode integer
---@param whichUnit unit default: `GetTriggerUnit`
---@return integer
function DecUnitAbilityLevelSwapped(abilcode, whichUnit)
	return DecUnitAbilityLevel(whichUnit, abilcode)
end

-- ===========================================================================

--- 'Unit - Increase Level Of Ability For Unit'.
--- If the unit does not have the ability, this does nothing.
--- <br> "Increase level of `Ability` for `Unit`"
---@see IncUnitAbilityLevel
---@param abilcode integer
---@param whichUnit unit default: `GetTriggerUnit`
---@return integer
function IncUnitAbilityLevelSwapped(abilcode, whichUnit)
	return IncUnitAbilityLevel(whichUnit, abilcode)
end

-- ===========================================================================

---@param abilcode integer
---@param whichUnit unit
---@param level integer default: `0`, limits: `[0,-)`
---@return integer
function SetUnitAbilityLevelSwapped(abilcode, whichUnit, level)
	return SetUnitAbilityLevel(whichUnit, abilcode, level)
end

-- ===========================================================================

--- 'Unit - Level Of Ability For Unit'. <br> "Level of `Ability` for `Unit`"
---@see GetUnitAbilityLevel
---@param abilcode integer
---@param whichUnit unit default: `GetTriggerUnit`
---@return integer level default: `0`, if the unit does not have the ability.
function GetUnitAbilityLevelSwapped(abilcode, whichUnit)
	return GetUnitAbilityLevel(whichUnit, abilcode)
end

-- ===========================================================================

---@param whichUnit unit
---@param buffcode integer
---@return boolean
function UnitHasBuffBJ(whichUnit, buffcode)
	return (GetUnitAbilityLevel(whichUnit, buffcode) > 0)
end

-- ===========================================================================

---@param buffcode integer
---@param whichUnit unit
---@return boolean
function UnitRemoveBuffBJ(buffcode, whichUnit)
	return UnitRemoveAbility(whichUnit, buffcode)
end

-- ===========================================================================

---@param whichItem item
---@param whichHero unit
---@return boolean
function UnitAddItemSwapped(whichItem, whichHero)
	return UnitAddItem(whichHero, whichItem)
end

-- ===========================================================================

---@param itemId integer
---@param whichHero unit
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

---@see GetLastRemovedItem
---@param whichItem item
---@param whichHero unit
function UnitRemoveItemSwapped(whichItem, whichHero)
	bj_lastRemovedItem = whichItem
	UnitRemoveItem(whichHero, whichItem)
end

-- ===========================================================================

--  Translates 0-based slot indices to 1-based slot indices.
---@see GetLastRemovedItem
---@param itemSlot integer
---@param whichHero unit
---@return item
function UnitRemoveItemFromSlotSwapped(itemSlot, whichHero)
	bj_lastRemovedItem = UnitRemoveItemFromSlot(whichHero, itemSlot - 1)
	return bj_lastRemovedItem
end

-- ===========================================================================

--- 'Item - Create'.  <br> "Create `Item` at `Point`"
---@see CreateItem
---@see GetLastCreatedItem
---@param itemId integer default: `texp`
---@param loc location default: `GetRectCenter`
---@return item
function CreateItemLoc(itemId, loc)
	bj_lastCreatedItem = CreateItem(itemId, GetLocationX(loc), GetLocationY(loc))
	return bj_lastCreatedItem
end

-- ===========================================================================

--- 'Last - Last Created Item'. This is the last item created via an 'Item - Create' or 'Hero - Create Item For Hero' trigger action.
--- <br> "Last created item"
---@see CreateItemLoc
---@return item
function GetLastCreatedItem()
	return bj_lastCreatedItem
end

-- ===========================================================================

--- 'Last - Last Dropped Item'. This is the last item dropped via a 'Hero - Drop Item' trigger action.
--- <br> "Last dropped item"
---@see UnitRemoveItemSwapped
---@see UnitRemoveItemFromSlotSwapped
---@return item
function GetLastRemovedItem()
	return bj_lastRemovedItem
end

-- ===========================================================================

---@param whichItem item
---@param loc location
function SetItemPositionLoc(whichItem, loc)
	SetItemPosition(whichItem, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

--- 'Event Response - Learned Hero Skill'. <br> "Learned Hero Skill"
---@see GetLearnedSkill
---@see EVENT_PLAYER_HERO_SKILL
---@see EVENT_UNIT_HERO_SKILL
---@return integer
function GetLearnedSkillBJ()
	return GetLearnedSkill()
end

-- ===========================================================================

---@param flag boolean
---@param whichHero unit
function SuspendHeroXPBJ(flag, whichHero)
	SuspendHeroXP(whichHero,  not flag)
end

-- ===========================================================================

---@param whichPlayer player
---@param handicapPercent number
function SetPlayerHandicapDamageBJ(whichPlayer, handicapPercent)
	SetPlayerHandicapDamage(whichPlayer, handicapPercent * 0.01)
end

-- ===========================================================================

--- 'Player - Damage Handicap'. Damage rates are specified as percentages, with 100% being normal.
--- <br> "`Player` percentage of normal damage"
---@see GetPlayerHandicapDamage
---@see SetPlayerHandicapDamage
---@param whichPlayer player default: `Player(0)`
---@return number damagePercent
function GetPlayerHandicapDamageBJ(whichPlayer)
	return GetPlayerHandicapDamage(whichPlayer) * 100
end

-- ===========================================================================

---@param whichPlayer player
---@param handicapPercent number
function SetPlayerHandicapReviveTimeBJ(whichPlayer, handicapPercent)
	SetPlayerHandicapReviveTime(whichPlayer, handicapPercent * 0.01)
end

-- ===========================================================================

--- 'Player - Revive Time Rate'. Revive Time rates are specified as percentages, with 100% being normal.
--- <br> "`Player` revive time rate"
---@see GetPlayerHandicapReviveTime
---@param whichPlayer player default: `Player(0)`
---@return number reviveTimePercent
function GetPlayerHandicapReviveTimeBJ(whichPlayer)
	return GetPlayerHandicapReviveTime(whichPlayer) * 100
end

-- ===========================================================================

---@param whichPlayer player
---@param handicapPercent number
function SetPlayerHandicapXPBJ(whichPlayer, handicapPercent)
	SetPlayerHandicapXP(whichPlayer, handicapPercent * 0.01)
end

-- ===========================================================================

--- 'Player - Experience Rate'. Experience rates are specified as percentages, with 100% being normal.
--- <br> "`Player` experience rate"
---@see GetPlayerHandicapXP
---@param whichPlayer player default: `Player(0)`
---@return number xpPercent
function GetPlayerHandicapXPBJ(whichPlayer)
	return GetPlayerHandicapXP(whichPlayer) * 100
end

-- ===========================================================================

---@param whichPlayer player
---@param handicapPercent number
function SetPlayerHandicapBJ(whichPlayer, handicapPercent)
	SetPlayerHandicap(whichPlayer, handicapPercent * 0.01)
end

-- ===========================================================================

--- 'Player - Handicap'. Handicap values are specified as percentages, with 100% being normal.
--- This refers to the Max HP values of player's units.
--- <br> "`Player` handicap"
---@see GetPlayerHandicap
---@see SetPlayerHandicap
---@param whichPlayer player default: `Player(0)`
---@return number handicapPercent
function GetPlayerHandicapBJ(whichPlayer)
	return GetPlayerHandicap(whichPlayer) * 100
end

-- ===========================================================================

--- 'Hero - Hero Attribute'. <br> "`Attribute` of `Hero` (`Include/Exclude` bonuses)"
---@see GetHeroStr
---@see GetHeroAgi
---@see GetHeroInt
---@param whichStat heroStat default: `HeroStatStr`
---@param whichHero unit
---@param includeBonuses boolean default: `InclusionExclude`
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

--- 'Hero - Set Hero Attribute'.
--- If the new strength property is less than current value, the hero will lose HP.
--- Hero cannot lose HP below 1.0, which means that removing X strength and then adding X strength back can result in healing.
--- <br> "Set `Attribute` of `Hero` to `Value`."
---@see SetHeroStr
---@see SetHeroAgi
---@see SetHeroInt
---@param whichHero unit
---@param whichStat heroStat default: `HeroStatStr`
---@param value integer limits: `[1,)` ignores incorrect values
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

--- 'Hero - Modify Hero Attribute'.
--- If the new strength property is less than current value, the hero will lose HP.
--- Hero cannot lose HP below 1.0, which means that removing X strength and then adding X strength back can result in healing.
--- <br> "Modify `Attribute` of `Hero`: `Modify` `Value`."
---@see SetHeroStat
---@param whichStat heroStat default: `HeroStatStr`
---@param whichHero unit
---@param modifyMethod modifyMethod default: `ModifyMethodAdd`
---@param value integer default: `10`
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

--- 'Hero - Modify Hero Skill Points'.
--- <br> "Modify unspent skill points of `Hero`: `Modify` `Value` points"
---@see UnitModifySkillPoints
---@param whichHero unit
---@param modifyMethod modifyMethod default: `ModifyMethodAdd`
---@param value integer default: `1`
---@return boolean isSuccess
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

---@param whichUnit unit
---@param whichItem item
---@param x number
---@param y number
---@return boolean
function UnitDropItemPointBJ(whichUnit, whichItem, x, y)
	return UnitDropItemPoint(whichUnit, whichItem, x, y)
end

-- ===========================================================================

---@param whichUnit unit
---@param whichItem item
---@param loc location
---@return boolean
function UnitDropItemPointLoc(whichUnit, whichItem, loc)
	return UnitDropItemPoint(whichUnit, whichItem, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

---@param whichUnit unit
---@param whichItem item
---@param slot integer
---@return boolean
function UnitDropItemSlotBJ(whichUnit, whichItem, slot)
	return UnitDropItemSlot(whichUnit, whichItem, slot - 1)
end

-- ===========================================================================

---@param whichUnit unit
---@param whichItem item
---@param target widget
---@return boolean
function UnitDropItemTargetBJ(whichUnit, whichItem, target)
	return UnitDropItemTarget(whichUnit, whichItem, target)
end

-- ===========================================================================

--  Two distinct trigger actions can't share the same function name, so this
--  dummy function simply mimics the behavior of an existing call.
---@param whichUnit unit
---@param whichItem item
---@param target widget
---@return boolean
function UnitUseItemDestructable(whichUnit, whichItem, target)
	return UnitUseItemTarget(whichUnit, whichItem, target)
end

-- ===========================================================================

---@param whichUnit unit
---@param whichItem item
---@param loc location
---@return boolean
function UnitUseItemPointLoc(whichUnit, whichItem, loc)
	return UnitUseItemPoint(whichUnit, whichItem, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

--  Translates 0-based slot indices to 1-based slot indices.
---@param whichUnit unit
---@param itemSlot integer
---@return item
function UnitItemInSlotBJ(whichUnit, itemSlot)
	return UnitItemInSlot(whichUnit, itemSlot - 1)
end

-- ===========================================================================

--  Translates 0-based slot indices to 1-based slot indices.
---@param whichUnit unit
---@param itemId integer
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

--- 'Nothing - Item Carried By Hero Of Type'. <br> "Item carried by `Hero` of type `Item-Type`"
---@see GetInventoryIndexOfItemTypeBJ
---@see UnitItemInSlot
---@param whichUnit unit
---@param itemId integer default: `texp`
---@return item
function GetItemOfTypeFromUnitBJ(whichUnit, itemId)
	local index = GetInventoryIndexOfItemTypeBJ(whichUnit, itemId)

	if (index == 0) then
		return nil
	else
		return UnitItemInSlot(whichUnit, index - 1)
	end
end

-- ===========================================================================

---@param whichUnit unit
---@param itemId integer
---@return boolean
function UnitHasItemOfTypeBJ(whichUnit, itemId)
	return GetInventoryIndexOfItemTypeBJ(whichUnit, itemId) > 0
end

-- ===========================================================================

---@param whichUnit unit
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

---@param whichUnit unit
---@return integer
function UnitInventorySizeBJ(whichUnit)
	return UnitInventorySize(whichUnit)
end

-- ===========================================================================

---@param whichItem item
---@param flag boolean
function SetItemInvulnerableBJ(whichItem, flag)
	SetItemInvulnerable(whichItem, flag)
end

-- ===========================================================================

---@param whichItem item
---@param flag boolean
function SetItemDropOnDeathBJ(whichItem, flag)
	SetItemDropOnDeath(whichItem, flag)
end

-- ===========================================================================

---@param whichItem item
---@param flag boolean
function SetItemDroppableBJ(whichItem, flag)
	SetItemDroppable(whichItem, flag)
end

-- ===========================================================================

---@param whichItem item
---@param whichPlayer player
---@param changeColor boolean
function SetItemPlayerBJ(whichItem, whichPlayer, changeColor)
	SetItemPlayer(whichItem, whichPlayer, changeColor)
end

-- ===========================================================================

---@param show boolean
---@param whichItem item
function SetItemVisibleBJ(show, whichItem)
	SetItemVisible(whichItem, show)
end

-- ===========================================================================

--- 'Item - Item Is Hidden'. Items held by units are considered hidden.
--- <br> "`Item` is hidden"
---@see IsItemVisible
---@param whichItem item default: `GetLastCreatedItem`
---@return boolean
function IsItemHiddenBJ(whichItem)
	return  not IsItemVisible(whichItem)
end

-- ===========================================================================

--- 'Nothing - Random Item-Type'. This function corresponds to the original
--- unclassified item system with levels 0-10. Use -1 for any level.
--- <br> "Random level `Level` item-type"
---@see ChooseRandomItem
---@param level integer default: `1`, limits: `[-1,10]`
---@return integer
function ChooseRandomItemBJ(level)
	return ChooseRandomItem(level)
end

-- ===========================================================================

--- 'Nothing - Random Item-Type Of Class'. This function corresponds to the
--- newer item classification system with levels 0-8. Use -1 for any level.
--- <br> "Random level `Level`.`Class` item-type"
---@see ChooseRandomItemEx
---@param level integer default: `1`, limits: `[-1,8]`
---@param whichType itemType default: `ITEM_TYPE_ANY`
---@return integer
function ChooseRandomItemExBJ(level, whichType)
	return ChooseRandomItemEx(whichType, level)
end

-- ===========================================================================

--- 'Nothing - Random Neutral Building Unit-Type'. <br> "Random neutral building unit-type"
---@see ChooseRandomNPBuilding
---@return integer
function ChooseRandomNPBuildingBJ()
	return ChooseRandomNPBuilding()
end

-- ===========================================================================

--- 'Nothing - Random Creep Unit-Type'. Use -1 for any level.
--- <br> "Random level `Level` creep unit-type"
---@see ChooseRandomCreep
---@param level integer default: `1`, limits: `[-1,10]`
---@return integer
function ChooseRandomCreepBJ(level)
	return ChooseRandomCreep(level)
end

-- ===========================================================================

--- 'Item - Pick Every Item In Region And Do Action'.
--- <br> "Pick every item in `Region` and do `Action`"
---@param r rect default: `GetPlayableMapRect`
---@param actionFunc function default: `DoNothing` Wait actions should not be used within this function.
---@see GetEnumItem Use 'Picked Item' to refer each item as it is picked.
---@see EnumItemsInRect
function EnumItemsInRectBJ(r, actionFunc)
	EnumItemsInRect(r, nil, actionFunc)
end

-- ===========================================================================

--  See GroupPickRandomUnitEnum for the details of this algorithm.
--
function RandomItemInRectBJEnum()
	bj_itemRandomConsidered = bj_itemRandomConsidered + 1
	if (GetRandomInt(1, bj_itemRandomConsidered) == 1) then
		bj_itemRandomCurrentPick = GetEnumItem()
	end
end

-- ===========================================================================

--  Picks a random item from within a rect, matching a condition
---@param r rect
---@param filter? boolexpr is destroyed after use.
---@return item
function RandomItemInRectBJ(r, filter)
	bj_itemRandomConsidered = 0
	bj_itemRandomCurrentPick = nil
	EnumItemsInRect(r, filter, RandomItemInRectBJEnum)
	DestroyBoolExpr(filter)
	return bj_itemRandomCurrentPick
end

-- ===========================================================================

--  Picks a random item from within a rect
---@param r rect
---@return item
function RandomItemInRectSimpleBJ(r)
	return RandomItemInRectBJ(r, nil)
end

-- ===========================================================================

---@see IsItemVisible
---@see IsItemOwned
---@see IsItemInvulnerable
---@see IsItemPowerup
---@see IsItemSellable
---@see IsItemPawnable
---@param whichItem item
---@param status itemStatus
---@return boolean
function CheckItemStatus(whichItem, status)
	if (status == bj_ITEM_STATUS_HIDDEN) then
		return  not IsItemVisible(whichItem)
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

--- 'Item - Item-Type Status Check'. <br> "`Item-Type` is `Status`."
---@see IsItemIdPowerup
---@see IsItemIdSellable
---@see IsItemIdPawnable
---@param itemId integer default: `GetItemTypeId`
---@param status itemCodeStatus default: `bj_ITEMCODE_STATUS_POWERUP`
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
--
-- *  Unit Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param unitId integer
---@return integer
function UnitId2OrderIdBJ(unitId)
	return unitId
end

-- ===========================================================================

---@param unitIdString string
---@return integer
function String2UnitIdBJ(unitIdString)
	return UnitId(unitIdString)
end

-- ===========================================================================

---@param unitId integer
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

---@param orderIdString string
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

--- 'Conversion - Convert Order To String'. Example order strings: 'harvest', 'move', 'smart', 'attack'.
--- <br> "String(`Order`)"
---@see OrderId2String for generic orders
---@see UnitId2String for Train unit order
---@param orderId integer default: `GetIssuedOrderIdBJ`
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

--- 'Event Response - Issued Order'. When responding to 'Is Issued An Order' unit events,
--- this refers to the order being issued.
--- <br> "Issued order"
---@see GetIssuedOrderId
---@see EVENT_PLAYER_UNIT_ISSUED_ORDER
---@see EVENT_PLAYER_UNIT_ISSUED_POINT_ORDER
---@see EVENT_PLAYER_UNIT_ISSUED_UNIT_ORDER
---@see EVENT_PLAYER_UNIT_ISSUED_TARGET_ORDER
---@return integer
function GetIssuedOrderIdBJ()
	return GetIssuedOrderId()
end

-- ===========================================================================

--- 'Event Response - Killing Unit'. When responding to a 'Dies' unit event,
--- this refers to the killer of the dying unit.
--- <br> "Killing unit"
---@see GetKillingUnit
---@see EVENT_PLAYER_UNIT_DEATH
---@return unit killer default: `nil` if a unit dies from a source other than a killing unit.
function GetKillingUnitBJ()
	return GetKillingUnit()
end

-- ===========================================================================

--- 'Unit - Create Unit Facing Angle'. The facing angle is expected in degrees,
--- with 0 being east and 90 being north. Has specific case for a blighted gold mine.
--- Use 'Last Created Unit' to refer to exactly one of these units.
--- <br> "Create `Unit` for `Player` at `Point` facing `Direction` degrees"
---@see CreateUnit
---@param id player default: `Player(0)`
---@param unitId integer default: `hfoo`
---@param loc location default: `GetRectCenter`
---@param face number default: `RealUnitFacing`, limits: `[0,360]`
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

--- 'Last - Last Created Unit'. This is the last unit created via a 'Unit - Create' trigger action.
--- <br> "Last created unit"
---@see CreateUnitAtLocSaveLast
---@see CreateNUnitsAtLoc
---@return unit
function GetLastCreatedUnit()
	return bj_lastCreatedUnit
end

-- ===========================================================================

--- 'Unit - Create Units Facing Angle'. The facing angle is expected in degrees,
--- with 0 being east and 90 being north.
--- Use 'Last Created Unit Group' to refer to these created units.
--- Use 'Last Created Unit' to refer to exactly one of these units.
--- <br> "Create `Number` `Unit` for `Player` at `Point` facing `Direction` degrees"
---@see CreateUnit
---@param count integer default: `1`, limits: `[1,-)`
---@param unitId integer default: `hfoo`
---@param whichPlayer player default: `Player(0)`
---@param loc location default: `GetRectCenter`
---@param face number default: `RealUnitFacing`, limits: `[0,360]`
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

--- 'Unit - Create Units Facing Point'. Use 'Last Created Unit Group' to refer to these created units.
--- Use 'Last Created Unit Group' to refer to these created units.
--- Use 'Last Created Unit' to refer to exactly one of these units.
--- <br> "Create `Number` `Unit` for `Player` at `Point` facing `Point`"
---@see CreateUnit
---@param count integer default: `1`, limits: `[1,-)`
---@param unitId integer default: `hfoo`
---@param whichPlayer player default: `Player(0)`
---@param loc location default: `GetRectCenter`
---@param lookAt location default: `GetUnitLoc`
---@return group
function CreateNUnitsAtLocFacingLocBJ(count, unitId, whichPlayer, loc, lookAt)
	return CreateNUnitsAtLoc(count, unitId, whichPlayer, loc, AngleBetweenPoints(loc, lookAt))
end

-- ===========================================================================

function GetLastCreatedGroupEnum()
	GroupAddUnit(bj_groupLastCreatedDest, GetEnumUnit())
end

-- ===========================================================================

--- 'Last - Last Created Unit Group'. This is a copy of the last set of units created via a 'Unit - Create' trigger action.
--- <br> "Last created unit group"
---@see CreateNUnitsAtLoc
---@see bj_groupLastCreatedDest
---@see bj_wantDestroyGroup
---@return group
function GetLastCreatedGroup()
	bj_groupLastCreatedDest = CreateGroup()
	ForGroup(bj_lastCreatedGroup, GetLastCreatedGroupEnum)
	return bj_groupLastCreatedDest
end

-- ===========================================================================

--- 'Unit - Create Corpse'. Not all units have corpse forms. Use 'Last Created Unit' to refer to this unit.
--- <br> "Create a `Unit` corpse for `Player` at `Point`"
---@see CreateCorpse
---@param unitid integer default: `FourCC 'hfoo'`
---@param whichPlayer player default: `Player(0)`
---@param loc location default: `GetRectCenter()`
---@return unit
function CreateCorpseLocBJ(unitid, whichPlayer, loc)
	bj_lastCreatedUnit = CreateCorpse(whichPlayer, unitid, GetLocationX(loc), GetLocationY(loc), GetRandomReal(0, 360))
	return bj_lastCreatedUnit
end

-- ===========================================================================

---@param suspend boolean
---@param whichUnit unit
function UnitSuspendDecayBJ(suspend, whichUnit)
	UnitSuspendDecay(whichUnit, suspend)
end

-- ===========================================================================

function DelayedSuspendDecayStopAnimEnum()
	local enumUnit = GetEnumUnit()

	if (GetUnitState(enumUnit, UNIT_STATE_LIFE) <= 0) then
		SetUnitTimeScale(enumUnit, 0.0001)
	end
end

-- ===========================================================================

function DelayedSuspendDecayBoneEnum()
	local enumUnit = GetEnumUnit()

	if (GetUnitState(enumUnit, UNIT_STATE_LIFE) <= 0) then
		UnitSuspendDecay(enumUnit, true)
		SetUnitTimeScale(enumUnit, 0.0001)
	end
end

-- ===========================================================================

--  Game code explicitly sets the animation back to "decay bone" after the
--  initial corpse fades away, so we reset it now.  It's best not to show
--  off corpses thus created until after this grace period has passed.
--
function DelayedSuspendDecayFleshEnum()
	local enumUnit = GetEnumUnit()

	if (GetUnitState(enumUnit, UNIT_STATE_LIFE) <= 0) then
		UnitSuspendDecay(enumUnit, true)
		SetUnitTimeScale(enumUnit, 10.0)
		SetUnitAnimation(enumUnit, "decay flesh")
	end
end

-- ===========================================================================

--  Waits a short period of time to ensure that the corpse is decaying, and
--  then suspend the animation and corpse decay.
--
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

function DelayedSuspendDecayCreate()
	bj_delayedSuspendDecayTrig = CreateTrigger()
	TriggerRegisterTimerExpireEvent(bj_delayedSuspendDecayTrig, bj_delayedSuspendDecayTimer)
	TriggerAddAction(bj_delayedSuspendDecayTrig, DelayedSuspendDecay)
end

-- ===========================================================================

--- 'Unit - Create Permanent Corpse'.
--- Fleshy corpses will often appear skeletal for the first 8 seconds of their existence.
--- <br> "Create a permanent `Style` `Unit` corpse for `Player` at `Point` facing `Direction` degrees"
---@see CreateCorpse
---@param style corpseCreation default: `1` (bone)
---@param unitid integer default: `hfoo`
---@param whichPlayer player default: `Player(0)`
---@param loc location default: `GetRectCenter`
---@param facing number default: `GetRandomDirectionDeg`, limits: `[0,360]`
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

--- 'Unit - Property'. <br> "`Property` of `Unit`"
---@see GetUnitState
---@param whichState unitState default: `UnitStateLife`
---@param whichUnit unit default: `GetTriggerUnit`
---@return number stateValue
function GetUnitStateSwap(whichState, whichUnit)
	return GetUnitState(whichUnit, whichState)
end

-- ===========================================================================

---@param whichUnit unit
---@param whichState unitState
---@param whichMaxState unitState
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

--- 'Unit - Percentage Life'. <br> "Percentage life of `Unit`"
---@see GetUnitState
---@see UNIT_STATE_LIFE
---@see UNIT_STATE_MAX_LIFE
---@param whichUnit unit default: `GetTriggerUnit`
---@return number lifePercent limits: [0, 100]
function GetUnitLifePercent(whichUnit)
	return GetUnitStatePercent(whichUnit, UNIT_STATE_LIFE, UNIT_STATE_MAX_LIFE)
end

-- ===========================================================================

--- 'Unit - Percentage Mana'. <br> "Percentage mana of `Unit`"
---@see GetUnitState
---@see UNIT_STATE_MANA
---@see UNIT_STATE_MAX_MANA
---@param whichUnit unit default: `GetTriggerUnit`
---@return number manaPercent limits: [0, 100]
function GetUnitManaPercent(whichUnit)
	return GetUnitStatePercent(whichUnit, UNIT_STATE_MANA, UNIT_STATE_MAX_MANA)
end

-- ===========================================================================

---@param whichUnit unit
function SelectUnitSingle(whichUnit)
	ClearSelection()
	SelectUnit(whichUnit, true)
end

-- ===========================================================================

function SelectGroupBJEnum()
	SelectUnit(GetEnumUnit(), true)
end

-- ===========================================================================

---@param g group
function SelectGroupBJ(g)
	ClearSelection()
	ForGroup(g, SelectGroupBJEnum)
end

-- ===========================================================================

---@param whichUnit unit
function SelectUnitAdd(whichUnit)
	SelectUnit(whichUnit, true)
end

-- ===========================================================================

---@param whichUnit unit
function SelectUnitRemove(whichUnit)
	SelectUnit(whichUnit, false)
end

-- ===========================================================================

--- 'Selection - Clear Selection For Player'. Forces a player to deselect all units.
--- <br> "Clear selection for `Player`."
---@see ClearSelection
---@param whichPlayer player default: `Player(0)`
function ClearSelectionForPlayer(whichPlayer)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		ClearSelection()
	end
end

-- ===========================================================================

---@param whichUnit unit
---@param whichPlayer player
function SelectUnitForPlayerSingle(whichUnit, whichPlayer)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		ClearSelection()
		SelectUnit(whichUnit, true)
	end
end

-- ===========================================================================

---@param g group
---@param whichPlayer player
function SelectGroupForPlayerBJ(g, whichPlayer)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		ClearSelection()
		ForGroup(g, SelectGroupBJEnum)
	end
end

-- ===========================================================================

---@param whichUnit unit
---@param whichPlayer player
function SelectUnitAddForPlayer(whichUnit, whichPlayer)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SelectUnit(whichUnit, true)
	end
end

-- ===========================================================================

---@param whichUnit unit
---@param whichPlayer player
function SelectUnitRemoveForPlayer(whichUnit, whichPlayer)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SelectUnit(whichUnit, false)
	end
end

-- ===========================================================================

---@param whichUnit unit
---@param newValue number
function SetUnitLifeBJ(whichUnit, newValue)
	SetUnitState(whichUnit, UNIT_STATE_LIFE, RMaxBJ(0, newValue))
end

-- ===========================================================================

---@param whichUnit unit
---@param newValue number
function SetUnitManaBJ(whichUnit, newValue)
	SetUnitState(whichUnit, UNIT_STATE_MANA, RMaxBJ(0, newValue))
end

-- ===========================================================================

---@param whichUnit unit
---@param percent number
function SetUnitLifePercentBJ(whichUnit, percent)
	SetUnitState(whichUnit, UNIT_STATE_LIFE, GetUnitState(whichUnit, UNIT_STATE_MAX_LIFE) * RMaxBJ(0, percent) * 0.01)
end

-- ===========================================================================

---@param whichUnit unit
---@param percent number
function SetUnitManaPercentBJ(whichUnit, percent)
	SetUnitState(whichUnit, UNIT_STATE_MANA, GetUnitState(whichUnit, UNIT_STATE_MAX_MANA) * RMaxBJ(0, percent) * 0.01)
end

-- ===========================================================================

--- 'Unit - Unit Is Dead'. Warning: this method is prone to errors.
--- <br> "`Unit` is dead"
---@see GetUnitState
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitDeadBJ(whichUnit)
	return GetUnitState(whichUnit, UNIT_STATE_LIFE) <= 0
end

-- ===========================================================================

--- 'Unit - Unit Is Alive'. Warning: this method is prone to errors.
--- <br> "`Unit` is alive"
---@see GetUnitState
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitAliveBJ(whichUnit)
	return  not IsUnitDeadBJ(whichUnit)
end

-- ===========================================================================

function IsUnitGroupDeadBJEnum()
	if  not IsUnitDeadBJ(GetEnumUnit()) then
		bj_isUnitGroupDeadResult = false
	end
end

-- ===========================================================================

--- 'Unit Group - Units Of Unit Group Are Dead'.
--- This is true if every unit in the unit group is dead.
--- Warning: this method is prone to errors.
--- <br> "All units of `Unit Group` are dead"
---@see IsUnitDeadBJ
---@param g group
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

--- 'Unit Group - Unit Group Is Empty'. This is true if the unit group contains no units.
--- <br> "`Unit Group` is empty"
---@see IsUnitGroupEmptyBJEnum
---@param g group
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
	if  not RectContainsUnit(bj_isUnitGroupInRectRect, GetEnumUnit()) then
		bj_isUnitGroupInRectResult = false
	end
end

-- ===========================================================================

--- 'Unit Group - Units Of Unit Group Are In Region'.
--- This is true if every unit in the unit group is in the given region.
--- <br> "All units of `Unit Group` are in `Region`"
---@see IsUnitGroupInRectBJ
---@param g group
---@param r rect
---@return boolean
function IsUnitGroupInRectBJ(g, r)
	bj_isUnitGroupInRectResult = true
	bj_isUnitGroupInRectRect = r
	ForGroup(g, IsUnitGroupInRectBJEnum)
	return bj_isUnitGroupInRectResult
end

-- ===========================================================================

--- 'Unit - Unit Is Hidden'. A unit can be hidden with the 'Unit - Hide' trigger action,
--- or by placing the unit into a transport, Soul Gem, altar, etc.
--- <br> "`Unit` is hidden"
---@see IsUnitHidden
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitHiddenBJ(whichUnit)
	return IsUnitHidden(whichUnit)
end

-- ===========================================================================

---@param whichUnit unit
function ShowUnitHide(whichUnit)
	ShowUnit(whichUnit, false)
end

-- ===========================================================================

---@param whichUnit unit
function ShowUnitShow(whichUnit)
	--  Prevent dead heroes from being unhidden.
	if (IsUnitType(whichUnit, UNIT_TYPE_HERO) and IsUnitDeadBJ(whichUnit)) then
		return
	end

	ShowUnit(whichUnit, true)
end

-- ===========================================================================

---@return boolean
function IssueHauntOrderAtLocBJFilter()
	return GetUnitTypeId(GetFilterUnit()) == FourCC('ngol')
end

-- ===========================================================================

--- 'Unit - Issue Haunt Order'. Seeks for a `'ngol'` to issue an `'ugol'` target order to.
--- <br> "Order `Unit` to build a blighted gold mine at `Point`"
---@see IssueTargetOrderById
---@param whichPeon unit
---@param loc location default: `GetRectCenter`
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

--- 'Unit - Issue Build Order'. <br> "Order `Unit` to build a `Unit-Type` at `Point`"
---@see IssueHauntOrderAtLocBJ in case of `'ugol'`, searches for the gold mine
---@see IssueBuildOrderById
---@param whichPeon unit
---@param unitId integer default: `hbar`
---@param loc location default: `GetRectCenter`
---@return boolean
function IssueBuildOrderByIdLocBJ(whichPeon, unitId, loc)
	if (unitId == FourCC('ugol')) then
		return IssueHauntOrderAtLocBJ(whichPeon, loc)
	else
		return IssueBuildOrderById(whichPeon, unitId, GetLocationX(loc), GetLocationY(loc))
	end
end

-- ===========================================================================

--- 'Unit - Issue Train/Upgrade Order'.
--- This action can be used to order a unit to upgrade itself.
--- A Town Hall, for example, can be upgraded by ordering it to train a Keep.
--- <br> "Order `Unit` to train/upgrade to a `Unit-Type`"
---@see IssueImmediateOrderById
---@param whichUnit unit
---@param unitId integer default: `hfoo`
---@return boolean
function IssueTrainOrderByIdBJ(whichUnit, unitId)
	return IssueImmediateOrderById(whichUnit, unitId)
end

-- ===========================================================================

--- 'Unit Group - Issue Train Order'.
--- This action can also be used to order a unit to upgrade itself.
--- A Town Hall, for example, can be upgraded by ordering it to train a Keep.
--- This will issue an order to at most 12 units from the specified unit group.
--- <br> "Order `Unit Group` to train a `Unit-Type`"
---@see GroupImmediateOrderById
---@param g group default: `GetUnitsInRectAll`
---@param unitId integer default: `hfoo`
---@return boolean
function GroupTrainOrderByIdBJ(g, unitId)
	return GroupImmediateOrderById(g, unitId)
end

-- ===========================================================================

--- 'Unit - Issue Research Order'.
--- Weapons and armor upgrades can be researched multiple times via this trigger action.
--- <br> "Order `Unit` to research `Tech-Type`"
---@see IssueImmediateOrderById
---@param whichUnit unit
---@param techId integer default: `Rhde`
---@return boolean
function IssueUpgradeOrderByIdBJ(whichUnit, techId)
	return IssueImmediateOrderById(whichUnit, techId)
end

-- ===========================================================================

--- 'Event Response - Attacked Unit'. When responding to an 'Is Attacked' unit event, this refers to the unit that is being attacked.
--- <br> "Attacked unit"
---@return unit
---@see GetTriggerUnit
---@see EVENT_PLAYER_UNIT_ATTACKED
function GetAttackedUnitBJ()
	return GetTriggerUnit()
end

-- ===========================================================================

--- 'Change Unit Flying Height'. Only flying units use flying heights.
--- The unit has to be either flying or a morph ability into a flying unit.
--- <br>"Change `Unit` flying height to `Height` at `Rate`."
---@see SetUnitFlyHeight
---@param whichUnit unit
---@param newHeight number
---@param rate number
function SetUnitFlyHeightBJ(whichUnit, newHeight, rate)
	SetUnitFlyHeight(whichUnit, newHeight, rate)
end

-- ===========================================================================

--- 'Change Unit Turn Speed'. A unit's turn speed determines how quickly the unit changes direction.
--- Turn speed values are expected to be between 0 and 1, with smaller numbers indicating slower turning rates.
--- <br>"Change `Unit` turn speed to `Value`."
---@see SetUnitTurnSpeed
---@param whichUnit unit
---@param turnSpeed number
function SetUnitTurnSpeedBJ(whichUnit, turnSpeed)
	SetUnitTurnSpeed(whichUnit, turnSpeed)
end

-- ===========================================================================

--- 'Change Unit Prop Window Angle'. The angle is cropped between 1 and 359,
--- <br> "Change `Unit` prop window angle to `Angle` degrees."
---@see SetUnitPropWindow
---@param whichUnit unit
---@param propWindow number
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

--- 'Unit - Prop Window Angle (Current)'. <br> "Current prop window angle of `Unit`"
---@see GetUnitPropWindow
---@see GetUnitDefaultPropWindow
---@param whichUnit unit default: `GetTriggerUnit`
---@return number propWindow
function GetUnitPropWindowBJ(whichUnit)
	return GetUnitPropWindow(whichUnit) * bj_RADTODEG
end

-- ===========================================================================

--- 'Unit - Prop Window Angle (Default)'. <br> "Default prop window angle of `Unit`"
---@see GetUnitPropWindow
---@see GetUnitDefaultPropWindow
---@param whichUnit unit default: `GetTriggerUnit`
---@return number defaultPropWindow
function GetUnitDefaultPropWindowBJ(whichUnit)
	return GetUnitDefaultPropWindow(whichUnit)
end

-- ===========================================================================

--- 'Change Unit Blend Time'. A unit's blend time determines how quickly the unit's body parts turn to face a direction.
--- <br>"Change `Unit` blend time to `Value`."
---@see SetUnitBlendTime
---@param whichUnit unit
---@param blendTime number
function SetUnitBlendTimeBJ(whichUnit, blendTime)
	SetUnitBlendTime(whichUnit, blendTime)
end

-- ===========================================================================

---@param whichUnit unit
---@param acquireRange number
function SetUnitAcquireRangeBJ(whichUnit, acquireRange)
	SetUnitAcquireRange(whichUnit, acquireRange)
end

-- ===========================================================================

---@param whichUnit unit
---@param canSleep boolean
function UnitSetCanSleepBJ(whichUnit, canSleep)
	UnitAddSleep(whichUnit, canSleep)
end

-- ===========================================================================

---@param whichUnit unit
---@return boolean
function UnitCanSleepBJ(whichUnit)
	return UnitCanSleep(whichUnit)
end

-- ===========================================================================

---@param whichUnit unit
function UnitWakeUpBJ(whichUnit)
	UnitWakeUp(whichUnit)
end

-- ===========================================================================

---@param whichUnit unit
---@return boolean
function UnitIsSleepingBJ(whichUnit)
	return UnitIsSleeping(whichUnit)
end

-- ===========================================================================

function WakePlayerUnitsEnum()
	UnitWakeUp(GetEnumUnit())
end

-- ===========================================================================

---@param whichPlayer player
function WakePlayerUnits(whichPlayer)
	local g = CreateGroup()
	GroupEnumUnitsOfPlayer(g, whichPlayer, nil)
	ForGroup(g, WakePlayerUnitsEnum)
	DestroyGroup(g)
end

-- ===========================================================================

--- 'Player - Enable/Disable Sleeping For All Creeps'.
--- This affects nocturnal sleep, not magical sleep.
--- <br> "`Enable/Disable` sleeping for all creeps"
---@param enable boolean default: `Disable`
---@see PLAYER_STATE_NO_CREEP_SLEEP
---@see UnitWakeUp
function EnableCreepSleepBJ(enable)
	SetPlayerState(Player(PLAYER_NEUTRAL_AGGRESSIVE), PLAYER_STATE_NO_CREEP_SLEEP, IntegerTertiaryOp(enable, 0, 1))

	--  If we're disabling, attempt to wake any already-sleeping creeps.
	if ( not enable) then
		WakePlayerUnits(Player(PLAYER_NEUTRAL_AGGRESSIVE))
	end
end

-- ===========================================================================

---@param whichUnit unit
---@param generate boolean
---@return boolean
function UnitGenerateAlarms(whichUnit, generate)
	return UnitIgnoreAlarm(whichUnit,  not generate)
end

-- ===========================================================================

--- 'Unit - Unit Generates Alarms'. <br> "`Unit` generates alarms"
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
---@see UnitIgnoreAlarmToggled
function DoesUnitGenerateAlarms(whichUnit)
	return  not UnitIgnoreAlarmToggled(whichUnit)
end

-- ===========================================================================

---@see PauseAllUnitsBJ
function PauseAllUnitsBJEnum()
	PauseUnit(GetEnumUnit(), bj_pauseAllUnitsFlag)
end

-- ===========================================================================

--- 'Unit - Pause/Unpause All Units'. A paused unit stops and performs no orders,
--- but remembers its orders and continues them upon being unpaused.
--- This action only affects units that exist when this action is run.
--- - Buffs/effects are suspended
--- - Orders are stored when paused and fired on unpause
--- - The paused unit does not accept powerups. `UnitAddItem` returns true but the item is not picked up
--- <br> "`Pause/Unpause` all units"
---@see PauseUnit
---@param pause boolean default: `PauseUnpauseOptionPause`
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

--- 'Unit - Pause/Unpause'. A paused unit stops and performs no orders,
--- but remembers its orders and continues them upon being unpaused.
--- - Buffs/effects are suspended
--- - Orders are stored when paused and fired on unpause
--- - The paused unit does not accept powerups. `UnitAddItem` returns true but the item is not picked up
--- <br> "`Pause/Unpause` `Unit`"
---@see PauseUnit
---@param pause boolean default: `PauseUnpauseOptionPause`
---@param whichUnit unit default: `GetTriggerUnit`
function PauseUnitBJ(pause, whichUnit)
	PauseUnit(whichUnit, pause)
end

-- ===========================================================================

--- 'Unit - Unit Is Paused'. <br> "`Unit` is paused"
---@see IsUnitPaused
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitPausedBJ(whichUnit)
	return IsUnitPaused(whichUnit)
end

-- ===========================================================================

---@param flag boolean
---@param whichUnit unit
function UnitPauseTimedLifeBJ(flag, whichUnit)
	UnitPauseTimedLife(whichUnit, flag)
end

-- ===========================================================================

---@param duration number
---@param buffId integer
---@param whichUnit unit
function UnitApplyTimedLifeBJ(duration, buffId, whichUnit)
	UnitApplyTimedLife(whichUnit, buffId, duration)
end

-- ===========================================================================

---@param share boolean
---@param whichUnit unit
---@param whichPlayer player
function UnitShareVisionBJ(share, whichUnit, whichPlayer)
	UnitShareVision(whichUnit, whichPlayer, share)
end

-- ===========================================================================

---@param buffType buffType
---@param whichUnit unit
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

---@param polarity buffPolarity
---@param resist buffResist
---@param whichUnit unit
---@param bTLife boolean
---@param bAura boolean
function UnitRemoveBuffsExBJ(polarity, resist, whichUnit, bTLife, bAura)
	local bPos = (polarity == bj_BUFF_POLARITY_EITHER) or (polarity == bj_BUFF_POLARITY_POSITIVE)
	local bNeg = (polarity == bj_BUFF_POLARITY_EITHER) or (polarity == bj_BUFF_POLARITY_NEGATIVE)
	local bMagic = (resist == bj_BUFF_RESIST_BOTH) or (resist == bj_BUFF_RESIST_MAGIC)
	local bPhys = (resist == bj_BUFF_RESIST_BOTH) or (resist == bj_BUFF_RESIST_PHYSICAL)

	UnitRemoveBuffsEx(whichUnit, bPos, bNeg, bMagic, bPhys, bTLife, bAura, false)
end

-- ===========================================================================

---@param polarity buffPolarity
---@param resist buffResist
---@param whichUnit unit
---@param bTLife boolean
---@param bAura boolean
---@return integer
function UnitCountBuffsExBJ(polarity, resist, whichUnit, bTLife, bAura)
	local bPos = (polarity == bj_BUFF_POLARITY_EITHER) or (polarity == bj_BUFF_POLARITY_POSITIVE)
	local bNeg = (polarity == bj_BUFF_POLARITY_EITHER) or (polarity == bj_BUFF_POLARITY_NEGATIVE)
	local bMagic = (resist == bj_BUFF_RESIST_BOTH) or (resist == bj_BUFF_RESIST_MAGIC)
	local bPhys = (resist == bj_BUFF_RESIST_BOTH) or (resist == bj_BUFF_RESIST_PHYSICAL)

	return UnitCountBuffsEx(whichUnit, bPos, bNeg, bMagic, bPhys, bTLife, bAura, false)
end

-- ===========================================================================

---@param abilityId integer
---@param whichUnit unit
---@return boolean
function UnitRemoveAbilityBJ(abilityId, whichUnit)
	return UnitRemoveAbility(whichUnit, abilityId)
end

-- ===========================================================================

---@param abilityId integer
---@param whichUnit unit
---@return boolean
function UnitAddAbilityBJ(abilityId, whichUnit)
	return UnitAddAbility(whichUnit, abilityId)
end

-- ===========================================================================

---@param whichType unitType
---@param whichUnit unit
---@return boolean
function UnitRemoveTypeBJ(whichType, whichUnit)
	return UnitRemoveType(whichUnit, whichType)
end

-- ===========================================================================

---@param whichType unitType
---@param whichUnit unit
---@return boolean
function UnitAddTypeBJ(whichType, whichUnit)
	return UnitAddType(whichUnit, whichType)
end

-- ===========================================================================

---@param permanent boolean
---@param abilityId integer
---@param whichUnit unit
---@return boolean
function UnitMakeAbilityPermanentBJ(permanent, abilityId, whichUnit)
	return UnitMakeAbilityPermanent(whichUnit, permanent, abilityId)
end

-- ===========================================================================

---@param whichUnit unit
---@param exploded boolean
function SetUnitExplodedBJ(whichUnit, exploded)
	SetUnitExploded(whichUnit, exploded)
end

-- ===========================================================================

--- 'Unit - Explode'. Kills the unit, triggering the Explode animation and leaving no corpse.
--- <br> "Explode `Unit`."
---@see SetUnitExploded
---@see KillUnit
---@param whichUnit unit default: `GetTriggerUnit`
function ExplodeUnitBJ(whichUnit)
	SetUnitExploded(whichUnit, true)
	KillUnit(whichUnit)
end

-- ===========================================================================

--- 'Event Response - Transporting Unit'. When responding to an 'Is Loaded Into A Transport' unit event,
--- this refers to the transport that loaded the unit.
--- <br> "Transporting unit"
---@see EVENT_PLAYER_UNIT_LOADED
---@return unit
function GetTransportUnitBJ()
	return GetTransportUnit()
end

-- ===========================================================================

--- 'Event Response - Loading Unit'. When responding to an 'Is Loaded Into A Transport' unit event,
--- this refers to the unit that is being loaded.
--- <br> "Loading unit"
---@see GetLoadedUnit
---@see EVENT_PLAYER_UNIT_LOADED
---@return unit
function GetLoadedUnitBJ()
	return GetLoadedUnit()
end

-- ===========================================================================

--- 'Unit - Unit Is In Transport'. <br> "`Unit` is loaded into `Transport`."
---@see IsUnitInTransport
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichTransport unit
---@return boolean
function IsUnitInTransportBJ(whichUnit, whichTransport)
	return IsUnitInTransport(whichUnit, whichTransport)
end

-- ===========================================================================

--- 'Unit - Unit Is Being Transported'. <br> "`Unit` is being transported"
---@see IsUnitLoaded
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitLoadedBJ(whichUnit)
	return IsUnitLoaded(whichUnit)
end

-- ===========================================================================

--- 'Unit - Unit Is An Illusion'. <br> "`Unit` is an illusion"
---@see IsUnitIllusion
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitIllusionBJ(whichUnit)
	return IsUnitIllusion(whichUnit)
end

-- ===========================================================================

--  This attempts to replace a unit with a new unit type by creating a new
--  unit of the desired type using the old unit's location, facing, etc.
---@see GetLastReplacedUnitBJ
---@param whichUnit unit
---@param newUnitId integer
---@param unitStateMethod unitStateAdjMethod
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
		newUnit = CreateBlightedGoldmine(GetOwningPlayer(oldUnit), GetUnitX(oldUnit), GetUnitY(oldUnit), GetUnitFacing(oldUnit))
	else
		newUnit = CreateUnit(GetOwningPlayer(oldUnit), newUnitId, GetUnitX(oldUnit), GetUnitY(oldUnit), GetUnitFacing(oldUnit))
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

--- 'Last - Last Replaced Unit'. This is the last unit created via a 'Unit - Replace' trigger action.
--- <br> "Last replaced unit"
---@see ReplaceUnitBJ
---@return unit
function GetLastReplacedUnitBJ()
	return bj_lastReplacedUnit
end

-- ===========================================================================

---@param whichUnit unit
---@param loc location
---@param facing number
function SetUnitPositionLocFacingBJ(whichUnit, loc, facing)
	SetUnitPositionLoc(whichUnit, loc)
	SetUnitFacing(whichUnit, facing)
end

-- ===========================================================================

---@param whichUnit unit
---@param loc location
---@param lookAt location
function SetUnitPositionLocFacingLocBJ(whichUnit, loc, lookAt)
	SetUnitPositionLoc(whichUnit, loc)
	SetUnitFacing(whichUnit, AngleBetweenPoints(loc, lookAt))
end

-- ===========================================================================

--- 'Neutral Building - Add Item-Type (To Marketplace)'.
--- This only affects a building if it has the 'Sell Items' ability.
--- <br> "Add `Item-Type` to `Marketplace` with `Count` in stock and a max stock of `Max`"
---@see AddItemToStock
---@param itemId integer default: `FourCC 'texp'`
---@param whichUnit unit default: `GetTriggerUnit()`
---@param currentStock integer default: 0
---@param stockMax integer default: 1
function AddItemToStockBJ(itemId, whichUnit, currentStock, stockMax)
	AddItemToStock(whichUnit, itemId, currentStock, stockMax)
end

-- ===========================================================================

--- 'Neutral Building - Add Unit-Type (To Marketplace)'.
--- This only affects a building if it has the 'Sell Units' ability.
--- <br> "Add `Unit-Type` to `Marketplace` with `Count` in stock and a max stock of `Max`"
---@see AddUnitToStock
---@param unitId integer default: `FourCC 'hfoo'`
---@param whichUnit unit default: `GetTriggerUnit()`
---@param currentStock integer default: `0`
---@param stockMax integer default: `1`
function AddUnitToStockBJ(unitId, whichUnit, currentStock, stockMax)
	AddUnitToStock(whichUnit, unitId, currentStock, stockMax)
end

-- ===========================================================================

---@param itemId integer
---@param whichUnit unit
function RemoveItemFromStockBJ(itemId, whichUnit)
	RemoveItemFromStock(whichUnit, itemId)
end

-- ===========================================================================

---@param unitId integer
---@param whichUnit unit
function RemoveUnitFromStockBJ(unitId, whichUnit)
	RemoveUnitFromStock(whichUnit, unitId)
end

-- ===========================================================================

---@param enable boolean
---@param whichUnit unit
function SetUnitUseFoodBJ(enable, whichUnit)
	SetUnitUseFood(whichUnit, enable)
end

-- ===========================================================================

---@param whichUnit unit
---@param delay number
---@param radius number
---@param loc location
---@param amount number
---@param whichAttack attackType
---@param whichDamage damageType
---@return boolean
function UnitDamagePointLoc(whichUnit, delay, radius, loc, amount, whichAttack, whichDamage)
	return UnitDamagePoint(whichUnit, delay, radius, GetLocationX(loc), GetLocationY(loc), amount, true, false, whichAttack, whichDamage, WEAPON_TYPE_WHOKNOWS)
end

-- ===========================================================================

---@param whichUnit unit
---@param target unit
---@param amount number
---@param whichAttack attackType
---@param whichDamage damageType
---@return boolean
function UnitDamageTargetBJ(whichUnit, target, amount, whichAttack, whichDamage)
	return UnitDamageTarget(whichUnit, target, amount, true, false, whichAttack, whichDamage, WEAPON_TYPE_WHOKNOWS)
end
-- ***************************************************************************
--
-- *  Destructable Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Destructible - Create'. The facing angle is expected in degrees, with 0 being east
--- and 90 being north. Use 'Last Created Destructible' to refer to this destructible.
--- <br> "Create a `Destructible-Type` at `Point` facing `Direction` with scale `Scale` and variation `Variation`"
---@see CreateDestructable
---@param objectid integer default: `FourCC 'LTlt'`
---@param loc location default: `GetRectCenter()`
---@param facing number default: `GetRandomReal(0, 360)`
---@param scale number default: `1`, limits: `[0,-)`
---@param variation integer default: `0`, limits: `[0,-)`
---@return destructable
function CreateDestructableLoc(objectid, loc, facing, scale, variation)
	bj_lastCreatedDestructable = CreateDestructable(objectid, GetLocationX(loc), GetLocationY(loc), facing, scale, variation)
	return bj_lastCreatedDestructable
end

-- ===========================================================================

--- 'Destructible - Create (Dead)'.
--- <br> "Create a dead `Destructible-Type` at `Point` facing `Direction` with scale `Scale` and variation `Variation`"
---@param objectid integer default: `FourCC 'LTlt'`
---@param loc location default: `GetRectCenter()`
---@param facing number default: `GetRandomReal(0, 360)` expected in degrees, with 0 being east and 90 being north.
---@param scale number default: `1`, limits: `[0,-)`
---@param variation integer default: `0`, limits: `[0,-)`
---@return destructable
---@see CreateDeadDestructable
---@see GetLastCreatedDestructable Use 'Last Created Destructible' to refer to this destructible.
function CreateDeadDestructableLocBJ(objectid, loc, facing, scale, variation)
	bj_lastCreatedDestructable = CreateDeadDestructable(objectid, GetLocationX(loc), GetLocationY(loc), facing, scale, variation)
	return bj_lastCreatedDestructable
end

-- ===========================================================================

--- 'Last - Last Created Destructible'. This is the last destructible created via a 'Destructible - Create' trigger action.
--- <br> "Last created destructible"
---@return destructable
---@see CreateDestructableLoc
function GetLastCreatedDestructable()
	return bj_lastCreatedDestructable
end

-- ===========================================================================

---@param flag boolean
---@param d destructable
function ShowDestructableBJ(flag, d)
	ShowDestructable(d, flag)
end

-- ===========================================================================

---@param d destructable
---@param flag boolean
function SetDestructableInvulnerableBJ(d, flag)
	SetDestructableInvulnerable(d, flag)
end

-- ===========================================================================

--- 'Destructible - Destructible Is Invulnerable'. <br> "`Destructible` is invulnerable"
---@see IsDestructableInvulnerable
---@param d destructable default: `GetLastCreatedDestructable`
---@return boolean
function IsDestructableInvulnerableBJ(d)
	return IsDestructableInvulnerable(d)
end

-- ===========================================================================

--- 'Destructible - Position Of Destructible'. <br> "Position of `Destructible`"
---@param whichDestructable destructable default: `GetLastCreatedDestructable`
---@return location
---@see GetDestructableX
---@see GetDestructableY
function GetDestructableLoc(whichDestructable)
	return Location(GetDestructableX(whichDestructable), GetDestructableY(whichDestructable))
end

-- ===========================================================================

--- 'Destructible - Pick Every Destructible In Region And Do Action'.
--- This works for every destructible in the region, including dead destructibles.
--- <br> "Pick every destructible in `Region` and do `Action`"
---@param r rect default: `GetPlayableMapRect`
---@param actionFunc function default: `DoNothing` Wait actions should not be used within this function.
---@see GetEnumDestructable Use 'Picked Destructible' to refer each destructible as it is picked.
---@see EnumDestructablesInRect
function EnumDestructablesInRectAll(r, actionFunc)
	EnumDestructablesInRect(r, nil, actionFunc)
end

-- ===========================================================================

--- Checks if the Matching Desctuctible is inside the circle
---@return boolean
---@see EnumDestructablesInCircleBJ
function EnumDestructablesInCircleBJFilter()
	local destLoc = GetDestructableLoc(GetFilterDestructable())
	local result

	result = DistanceBetweenPoints(destLoc, bj_enumDestructableCenter) <= bj_enumDestructableRadius
	RemoveLocation(destLoc)
	return result
end

-- ===========================================================================

--- 'Destructible - Destructible Is Dead'. <br> "`Destructible` is dead"
---@see GetDestructableLife `<= 0`
---@param d destructable default: `GetLastCreatedDestructable`
---@return boolean
function IsDestructableDeadBJ(d)
	return GetDestructableLife(d) <= 0
end

-- ===========================================================================

--- 'Destructible - Destructible Is Alive'. <br> "`Destructible` is alive"
---@see GetDestructableLife `> 0`
---@param d destructable default: `GetLastCreatedDestructable`
---@return boolean
function IsDestructableAliveBJ(d)
	return  not IsDestructableDeadBJ(d)
end

-- ===========================================================================

--  See GroupPickRandomUnitEnum for the details of this algorithm.
--
function RandomDestructableInRectBJEnum()
	bj_destRandomConsidered = bj_destRandomConsidered + 1
	if (GetRandomInt(1, bj_destRandomConsidered) == 1) then
		bj_destRandomCurrentPick = GetEnumDestructable()
	end
end

-- ===========================================================================

--  Picks a random destructable from within a rect, matching a condition
---@param r rect
---@param filter? boolexpr is destroyed after use.
---@return destructable
function RandomDestructableInRectBJ(r, filter)
	bj_destRandomConsidered = 0
	bj_destRandomCurrentPick = nil
	EnumDestructablesInRect(r, filter, RandomDestructableInRectBJEnum)
	DestroyBoolExpr(filter)
	return bj_destRandomCurrentPick
end

-- ===========================================================================

--  Picks a random destructable from within a rect
---@param r rect
---@return destructable
function RandomDestructableInRectSimpleBJ(r)
	return RandomDestructableInRectBJ(r, nil)
end

-- ===========================================================================

--- 'Destructible - Pick Every Destructible In Circle And Do Action'.
--- This works for every destructible in the circle, including dead destructibles.
--- Uses a filter to narrow the enumeration down within a circular area.
--- <br> "Pick every destructible within `Radius` of `Point` and do `Action`"
---@param radius number default: `256`
---@param loc location default: `GetRectCenter`
---@param actionFunc function default: `DoNothing` Wait actions should not be used within this function.
---@see GetEnumDestructable Use 'Picked Destructible' to refer each destructible as it is picked.
---@see EnumDestructablesInRect
---@see EnumDestructablesInCircleBJFilter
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

---@param d destructable
---@param percent number
function SetDestructableLifePercentBJ(d, percent)
	SetDestructableLife(d, GetDestructableMaxLife(d) * percent * 0.01)
end

-- ===========================================================================

---@param d destructable
---@param max number
function SetDestructableMaxLifeBJ(d, max)
	SetDestructableMaxLife(d, max)
end

-- ===========================================================================

--- 'Destructible - Open/Close/Destroy Gate'.
--- Kills or restores the gate and sets the appropriate gate animation.
--- <br> "`Open/Close/Destroy` `Gate`"
---@see SetDestructableAnimation
---@param gateOperation gateOp
---@param d destructable default: `GateOperationOpen`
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

--- 'Destructible - Elevator Height'. Determine the elevator's height from its occlusion height.
--- <br> "Height of `Elevator`"
---@param d destructable
---@return integer
---@see ChangeElevatorHeight An elevator's height can be changed using the 'Destructible - Set Elevator Height' action.
function GetElevatorHeight(d)
	local height

	height = 1 + R2I(GetDestructableOccluderHeight(d) / bj_CLIFFHEIGHT)
	if (height < 1) or (height > 3) then
		height = 1
	end
	return height
end

-- ===========================================================================

--- 'Destructible - Set Elevator Height'.
--  To properly animate an elevator, we must know not only what height we
--  want to change to, but also what height we are currently at. This code
--  determines the elevator's current height from its occlusion height.
--  Arbitrarily changing an elevator's occlusion height is thus inadvisable.
--- <br> "Set height of `Elevator` to `Height`"
---@param d destructable
---@param newHeight integer default: `1`, limits: `[1,3]`
---@see GetElevatorHeight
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

--  Grab the unit and throw his own coords in his face, forcing him to push
--  and shove until he finds a spot where noone will bother him.
--
function NudgeUnitsInRectEnum()
	local nudgee = GetEnumUnit()

	SetUnitPosition(nudgee, GetUnitX(nudgee), GetUnitY(nudgee))
end

-- ===========================================================================

function NudgeItemsInRectEnum()
	local nudgee = GetEnumItem()

	SetItemPosition(nudgee, GetItemX(nudgee), GetItemY(nudgee))
end

-- ===========================================================================

--  Nudge the items and units within a given rect ever so gently, so as to
--  encourage them to find locations where they can peacefully coexist with
--  pathing restrictions and live happy, fruitful lives.
---@param nudgeArea rect
function NudgeObjectsInRect(nudgeArea)
	local g

	g = CreateGroup()
	GroupEnumUnitsInRect(g, nudgeArea, nil)
	ForGroup(g, NudgeUnitsInRectEnum)
	DestroyGroup(g)

	EnumItemsInRect(nudgeArea, nil, NudgeItemsInRectEnum)
end

-- ===========================================================================

function NearbyElevatorExistsEnum()
	local d = GetEnumDestructable()
	local dType = GetDestructableTypeId(d)

	if (dType == bj_ELEVATOR_CODE01) or (dType == bj_ELEVATOR_CODE02) then
		bj_elevatorNeighbor = d
	end
end

-- ===========================================================================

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

function FindElevatorWallBlockerEnum()
	bj_elevatorWallBlocker = GetEnumDestructable()
end

-- ===========================================================================

--  This toggles pathing on or off for one wall of an elevator by killing
--  or reviving a pathing blocker at the appropriate location (and creating
--  the pathing blocker in the first place, if it does not yet exist).
---@param x number
---@param y number
---@param facing number
---@param open boolean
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

--- 'Destructible - Open/Close Elevator Walls'. <br> "`Open/Close` `Walls` of `Elevator`"
---@param open boolean default: `false`
---@param walls elevatorWall default: `bj_ELEVATOR_WALL_TYPE_ALL`
---@param d destructable
function ChangeElevatorWalls(open, walls, d)
	local x = GetDestructableX(d)
	local y = GetDestructableY(d)
	local distToBlocker = 192
	local distToNeighbor = 256

	if (walls == bj_ELEVATOR_WALL_TYPE_ALL) or (walls == bj_ELEVATOR_WALL_TYPE_EAST) then
		if ( not NearbyElevatorExists(x + distToNeighbor, y)) then
			ChangeElevatorWallBlocker(x + distToBlocker, y, 0, open)
		end
	end

	if (walls == bj_ELEVATOR_WALL_TYPE_ALL) or (walls == bj_ELEVATOR_WALL_TYPE_NORTH) then
		if ( not NearbyElevatorExists(x, y + distToNeighbor)) then
			ChangeElevatorWallBlocker(x, y + distToBlocker, 90, open)
		end
	end

	if (walls == bj_ELEVATOR_WALL_TYPE_ALL) or (walls == bj_ELEVATOR_WALL_TYPE_SOUTH) then
		if ( not NearbyElevatorExists(x, y - distToNeighbor)) then
			ChangeElevatorWallBlocker(x, y - distToBlocker, 90, open)
		end
	end

	if (walls == bj_ELEVATOR_WALL_TYPE_ALL) or (walls == bj_ELEVATOR_WALL_TYPE_WEST) then
		if ( not NearbyElevatorExists(x - distToNeighbor, y)) then
			ChangeElevatorWallBlocker(x - distToBlocker, y, 0, open)
		end
	end
end
-- ***************************************************************************
--
-- *  Neutral Building Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param activate boolean
---@param waygate unit
function WaygateActivateBJ(activate, waygate)
	WaygateActivate(waygate, activate)
end

-- ===========================================================================

---@param waygate unit
---@return boolean
function WaygateIsActiveBJ(waygate)
	return WaygateIsActive(waygate)
end

-- ===========================================================================

---@param waygate unit
---@param loc location
function WaygateSetDestinationLocBJ(waygate, loc)
	WaygateSetDestination(waygate, GetLocationX(loc), GetLocationY(loc))
end

-- ===========================================================================

---@param waygate unit
---@return location
function WaygateGetDestinationLocBJ(waygate)
	return Location(WaygateGetDestinationX(waygate), WaygateGetDestinationY(waygate))
end

-- ===========================================================================

---@param flag boolean
---@param whichUnit unit
function UnitSetUsesAltIconBJ(flag, whichUnit)
	UnitSetUsesAltIcon(whichUnit, flag)
end
-- ***************************************************************************
--
-- *  UI Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Game - Force UI Key'. <br> "Force `Player` to press the key `Key`."
---@param whichPlayer player default: `Player(0)`
---@param key string default: `"A"`
---@see ForceUIKey
function ForceUIKeyBJ(whichPlayer, key)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		ForceUIKey(key)
	end
end

-- ===========================================================================

--- 'Game - Force UI Cancel'. <br> "Force `Player` to press Escape/Cancel"
---@param whichPlayer player default: `Player(0)`
---@see ForceUICancel
function ForceUICancelBJ(whichPlayer)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		ForceUICancel()
	end
end
-- ***************************************************************************
--
-- *  Group and Force Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param whichGroup group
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

--- 'Unit Group - Add Unit'. This adds a unit to a Unit Group variable. This does not affect the unit itself.
--- <br> "Add `Unit` to `Unit Group`"
---@see GroupAddUnit
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichGroup group
function GroupAddUnitSimple(whichUnit, whichGroup)
	GroupAddUnit(whichGroup, whichUnit)
end

-- ===========================================================================

--- 'Unit Group - Remove Unit'. This removes a unit from a Unit Group variable.
--- This does not affect the unit itself.
--- <br> "Remove `Unit` from `Unit Group`."
---@see GroupRemoveUnit
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichGroup group
function GroupRemoveUnitSimple(whichUnit, whichGroup)
	GroupRemoveUnit(whichGroup, whichUnit)
end

-- ===========================================================================

function GroupAddGroupEnum()
	GroupAddUnit(bj_groupAddGroupDest, GetEnumUnit())
end

-- ===========================================================================

--- 'Unit Group - Add Unit Group'. Adds all units of a unit group to a Unit Group variable.
--- This does not affect the units themselves.
--- <br> "Add all units of `Unit Group` to `Unit Group`"
---@see GroupAddGroupEnum
---@param sourceGroup group
---@param destGroup group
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

--- 'Unit Group - Remove Unit Group'.
--- This removes all units of a unit group from a Unit Group variable.
--- This does not affect the units themselves.
--- <br> "Remove all units of `Unit Group` from `Unit Group`."
---@see GroupRemoveGroupEnum
---@param sourceGroup group
---@param destGroup group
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

--- 'Player Group - Add Player'. This adds a player to a Player Group variable. This does not affect the player.
--- <br> "Add `Player` to `Player Group`"
---@param whichPlayer player default: `Player(0)`
---@param whichForce force
---@see ForceAddPlayer
function ForceAddPlayerSimple(whichPlayer, whichForce)
	ForceAddPlayer(whichForce, whichPlayer)
end

-- ===========================================================================

--- 'Player Group - Remove Player'. This removes a player from a Player Group variable. This does not affect the player.
--- <br> "Remove `Player` from `Player Group`."
---@param whichPlayer player default: `Player(0)`
---@param whichForce force
---@see ForceRemovePlayer
function ForceRemovePlayerSimple(whichPlayer, whichForce)
	ForceRemovePlayer(whichForce, whichPlayer)
end

-- ===========================================================================

--  Consider each unit, one at a time, keeping a "current pick".   Once all units
--  are considered, this "current pick" will be the resulting random unit.
--
--  The chance of picking a given unit over the "current pick" is 1/N, where N is
--  the number of units considered thusfar (including the current consideration).
--
function GroupPickRandomUnitEnum()
	bj_groupRandomConsidered = bj_groupRandomConsidered + 1
	if (GetRandomInt(1, bj_groupRandomConsidered) == 1) then
		bj_groupRandomCurrentPick = GetEnumUnit()
	end
end

-- ===========================================================================

--- 'Nothing - Random Unit From Unit Group'. Picks a random unit from a group.
--- <br> "Random unit from `Unit Group`"
---@see GroupPickRandomUnitEnum
---@param whichGroup group
---@return unit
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

--- 'Nothing - Random Player From Player Group'. Picks a random player from a force.
--- <br> "Random player from `Player Group`"
---@see ForcePickRandomPlayerEnum
---@param whichForce force
---@return player
function ForcePickRandomPlayer(whichForce)
	bj_forceRandomConsidered = 0
	bj_forceRandomCurrentPick = nil
	ForForce(whichForce, ForcePickRandomPlayerEnum)
	return bj_forceRandomCurrentPick
end

-- ===========================================================================

---@param whichPlayer player
---@param enumFilter? boolexpr is destroyed after use.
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

--- 'Nothing - Units In Region Matching Condition'. <br> "Units in `Region` matching `Condition`"
---@see GroupEnumUnitsInRect
---@see GetFilterUnit refers to the unit on whom the comparison is being performed.
---@see DestroyGroup
---@param r rect default: `GetPlayableMapRect`
---@param filter? boolexpr is destroyed after use
---@return group
function GetUnitsInRectMatching(r, filter)
	local g = CreateGroup()
	GroupEnumUnitsInRect(g, r, filter)
	DestroyBoolExpr(filter)
	return g
end

-- ===========================================================================

--- 'Nothing - Units In Region'. <br> "Units in `Region`"
---@see GroupEnumUnitsInRect
---@see DestroyGroup
---@param r rect default: `GetPlayableMapRect`
---@return group
function GetUnitsInRectAll(r)
	return GetUnitsInRectMatching(r, nil)
end

-- ===========================================================================

---@see GetUnitsInRectOfPlayer
---@return boolean
function GetUnitsInRectOfPlayerFilter()
	return GetOwningPlayer(GetFilterUnit()) == bj_groupEnumOwningPlayer
end

-- ===========================================================================

--- 'Nothing - Units In Region Owned By Player'. <br> "Units in `Region` owned by `Player`"
---@see GroupEnumUnitsInRect
---@see DestroyGroup
---@see GetUnitsInRectOfPlayerFilter
---@param r rect default: `GetPlayableMapRect`
---@param whichPlayer player default: `Player(0)`
---@return group
function GetUnitsInRectOfPlayer(r, whichPlayer)
	local g = CreateGroup()
	bj_groupEnumOwningPlayer = whichPlayer
	GroupEnumUnitsInRect(g, r, filterGetUnitsInRectOfPlayer)
	return g
end

-- ===========================================================================

--- 'Nothing - Units In Range Matching Condition'. <br> "Units within `Radius` of `Point` matching `Condition`."
---@see GetFilterUnit refers to the unit on whom the comparison is being performed.
---@see DestroyGroup
---@see GroupEnumUnitsInRangeOfLoc
---@param radius number default: `512`, limits: `[0,-)`
---@param whichLocation location default: `GetRectCenter`
---@param filter? boolexpr is destroyed after use
---@return group
function GetUnitsInRangeOfLocMatching(radius, whichLocation, filter)
	local g = CreateGroup()
	GroupEnumUnitsInRangeOfLoc(g, whichLocation, radius, filter)
	DestroyBoolExpr(filter)
	return g
end

-- ===========================================================================

--- 'Nothing - Units In Range'. <br> "Units within `Radius` of `Point`."
---@see DestroyGroup
---@see GroupEnumUnitsInRangeOfLoc
---@param radius number default: `512`, limits: `[0,-)`
---@param whichLocation location default: `GetRectCenter`
---@return group
function GetUnitsInRangeOfLocAll(radius, whichLocation)
	return GetUnitsInRangeOfLocMatching(radius, whichLocation, nil)
end

-- ===========================================================================

---@return boolean
function GetUnitsOfTypeIdAllFilter()
	return GetUnitTypeId(GetFilterUnit()) == bj_groupEnumTypeId
end

-- ===========================================================================

--- 'Nothing - Units Of Type'. <br> "Units of type `Unit-Type`"
---@see GetUnitsOfTypeIdAllFilter
---@param unitid integer default: `hfoo`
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

--- 'Nothing - Units Owned By Player Matching Condition'. <br> "Units owned by `Player` matching `Condition`."
---@see GetFilterUnit refers to the unit on whom the comparison is being performed.
---@see DestroyGroup
---@see GroupEnumUnitsOfPlayer
---@param whichPlayer player default: `Player(0)`
---@param filter? boolexpr is destroyed after use.
---@return group
function GetUnitsOfPlayerMatching(whichPlayer, filter)
	local g = CreateGroup()
	GroupEnumUnitsOfPlayer(g, whichPlayer, filter)
	DestroyBoolExpr(filter)
	return g
end

-- ===========================================================================

--- 'Nothing - Units Owned By Player'. <br> "Units owned by `Player`."
---@see DestroyGroup
---@see GroupEnumUnitsOfPlayer
---@param whichPlayer player default: `Player(0)`
---@return group
function GetUnitsOfPlayerAll(whichPlayer)
	return GetUnitsOfPlayerMatching(whichPlayer, nil)
end

-- ===========================================================================

---@return boolean
function GetUnitsOfPlayerAndTypeIdFilter()
	return GetUnitTypeId(GetFilterUnit()) == bj_groupEnumTypeId
end

-- ===========================================================================

--- 'Nothing - Units Owned By Player Of Type'. <br> "Units owned by `Player` of type `Unit-Type`"
---@see DestroyGroup
---@see GetUnitsOfPlayerAndTypeIdFilter
---@see GroupEnumUnitsOfPlayer
---@param whichPlayer player default: `Player(0)`
---@param unitid integer default: `hfoo`
---@return group
function GetUnitsOfPlayerAndTypeId(whichPlayer, unitid)
	local g = CreateGroup()
	bj_groupEnumTypeId = unitid
	GroupEnumUnitsOfPlayer(g, whichPlayer, filterGetUnitsOfPlayerAndTypeId)
	return g
end

-- ===========================================================================

--- 'Nothing - Units Selected'.
--- This should not be used in trigger conditions (is considered a Wait action).
--- <br> "Units currently selected by `Player`"
---@see DestroyGroup
---@see SyncSelections
---@see GroupEnumUnitsSelected
---@param whichPlayer player default: `Player(0)`
---@return group
function GetUnitsSelectedAll(whichPlayer)
	local g = CreateGroup()
	SyncSelections()
	GroupEnumUnitsSelected(g, whichPlayer, nil)
	return g
end

-- ===========================================================================

--- 'Nothing - Convert Player To Player Group'. <br> "Player group(`Player`)"
---@see DestroyForce
---@param whichPlayer player default: `Player(0)`
---@return force
function GetForceOfPlayer(whichPlayer)
	local f = CreateForce()
	ForceAddPlayer(f, whichPlayer)
	return f
end

-- ===========================================================================

--- 'Nothing - All Players'. Includes unused and neutral players.
--- Better loop over [ 0; bj_MAX_PLAYER_SLOTS ) to enumerate this force.
--- <br> "All players"
---@see ForceEnumPlayers with filter `nil`
---@see bj_FORCE_ALL_PLAYERS
---@return force bj_FORCE_ALL_PLAYERS
function GetPlayersAll()
	return bj_FORCE_ALL_PLAYERS
end

-- ===========================================================================

--- 'Nothing - All Players Of Control'.
--- Loops over [ 0; bj_MAX_PLAYER_SLOTS ) to check all the players' controllers.
--- <br> "All players controlled by a `Control Type` player"
---@see DestroyForce
---@see GetPlayerController
---@param whichControl mapControl default: `MapControlComputer`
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

--- 'Nothing - Allies Of Player'. All allies of the specified player, including him/herself.
--- <br> "All allies of `Player`."
---@see DestroyForce
---@see ForceEnumAllies
---@param whichPlayer player default: `Player(0)`
---@return force playerAllies includes whichPlayer
function GetPlayersAllies(whichPlayer)
	local f = CreateForce()
	ForceEnumAllies(f, whichPlayer, nil)
	return f
end

-- ===========================================================================

--- 'Nothing - Enemies Of Player'. All enemies of the specified player.
--- <br> "All enemies of `Player`."
---@see DestroyForce
---@see ForceEnumEnemies
---@param whichPlayer player default: `Player(0)`
---@return force playerEnemies
function GetPlayersEnemies(whichPlayer)
	local f = CreateForce()
	ForceEnumEnemies(f, whichPlayer, nil)
	return f
end

-- ===========================================================================

--- 'Nothing - All Players Matching Condition'. This includes unused and neutral players.
--- Destroys the Filter that is passed here.
--- <br> "All players matching `Condition`."
---@see GetFilterPlayer refers to the player on whom the comparison is being performed.
---@see DestroyForce
---@see ForceEnumPlayers
---@param filter? boolexpr is destroyed after use.
---@return force matchingPlayers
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

--- 'Unit - Count Units In Unit Group'. <br> "Number of units in `Unit Group`"
---@see CountUnitsInGroupEnum
---@param g group default: `GetUnitsInRectAll()`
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

--- 'Player - Count Players In Player Group'. <br> "Number of players in `Player Group`"
---@see CountPlayersInForceEnum
---@param f force default: `GetPlayersByMapControl(...)`
---@return integer
function CountPlayersInForceBJ(f)
	bj_forceCountPlayers = 0
	ForForce(f, CountPlayersInForceEnum)
	return bj_forceCountPlayers
end

-- ===========================================================================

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

--- 'Nothing - Random N Units From Unit Group'. <br> "Random `Count` units from `Unit Group`"
---@see DestroyGroup
---@see GetRandomSubGroupEnum
---@param count integer default: `4`
---@param sourceGroup group default: `GetUnitsInRectAll`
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

---@return boolean
function LivingPlayerUnitsOfTypeIdFilter()
	local filterUnit = GetFilterUnit()
	return IsUnitAliveBJ(filterUnit) and GetUnitTypeId(filterUnit) == bj_livingPlayerUnitsTypeId
end

-- ===========================================================================

--- 'Unit - Count Living Units Owned By Player'.
--- <br> "Number of living `Unit-Type` units owned by `Player`"
---@see LivingPlayerUnitsOfTypeIdFilter
---@param unitId integer default: `FourCC 'hfoo'`
---@param whichPlayer player default: `Player(0)`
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
--
-- *  Animation Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Reset Unit Animation'. Sets the unit's animation back to whatever the unit is doing.
--- (Actually just plays "stand" animation)
--- <br>"Reset `Unit`'s animation."
---@see SetUnitAnimation
---@param whichUnit unit
function ResetUnitAnimation(whichUnit)
	SetUnitAnimation(whichUnit, "stand")
end

-- ===========================================================================

--- 'Change Unit Animation Speed'. To revert a unit's animation speed to default, set its animation speed to 100%.
--- <br>"Change `Unit`'s animation speed to `Percent`% of its original speed."
---@see SetUnitTimeScale
---@param whichUnit unit
---@param percentScale number
function SetUnitTimeScalePercent(whichUnit, percentScale)
	SetUnitTimeScale(whichUnit, percentScale * 0.01)
end

-- ===========================================================================

--- 'Change Unit Size'. The scaling values apply to (Length, Width, Height) when viewing a unit head-on.
--- <br>"Change `Unit`'s size to (`X`%, `Y`%, `Z`%) of its original size."
---@see SetUnitScale
---@param whichUnit unit
---@param percentScaleX number
---@param percentScaleY number
---@param percentScaleZ number
function SetUnitScalePercent(whichUnit, percentScaleX, percentScaleY, percentScaleZ)
	SetUnitScale(whichUnit, percentScaleX * 0.01, percentScaleY * 0.01, percentScaleZ * 0.01)
end

-- ===========================================================================

--- 'Change Unit Vertex Coloring'. The color values are (Red, Green, Blue).
--- Most units default to 100% red, green, and blue, with 0% transparency.
--- A 100% transparent unit is completely invisible.
--- <br>"Change `Unit`'s vertex coloring to (`red`%, `green`%, `blue`%) with `transparency`% transparency."
---@see SetUnitVertexColor
---@param whichUnit unit
---@param red number
---@param green number
---@param blue number
---@param transparency number
function SetUnitVertexColorBJ(whichUnit, red, green, blue, transparency)
	SetUnitVertexColor(whichUnit, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

---@param whichUnit unit
---@param red number
---@param green number
---@param blue number
---@param transparency number
function UnitAddIndicatorBJ(whichUnit, red, green, blue, transparency)
	AddIndicator(whichUnit, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Cinematic - Flash Speech Indicator For Destructible'.
--- The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- <br> "Flash a speech indicator for `Destructible` of color (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see AddIndicator
---@param whichDestructable destructable
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `100`, limits: `[0,100]`
---@param blue number default: `100`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
function DestructableAddIndicatorBJ(whichDestructable, red, green, blue, transparency)
	AddIndicator(whichDestructable, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Cinematic - Flash Speech Indicator For Item'.
--- The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- <br> "Flash a speech indicator for `Item` of color (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see AddIndicator
---@param whichItem item
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `100`, limits: `[0,100]`
---@param blue number default: `100`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
function ItemAddIndicatorBJ(whichItem, red, green, blue, transparency)
	AddIndicator(whichItem, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--  Sets a unit's facing to point directly at a location.
---@param whichUnit unit
---@param target location
---@param duration number
function SetUnitFacingToFaceLocTimed(whichUnit, target, duration)
	local unitLoc = GetUnitLoc(whichUnit)

	SetUnitFacingTimed(whichUnit, AngleBetweenPoints(unitLoc, target), duration)
	RemoveLocation(unitLoc)
end

-- ===========================================================================

--  Sets a unit's facing to point directly at another unit.
---@param whichUnit unit
---@param target unit
---@param duration number
function SetUnitFacingToFaceUnitTimed(whichUnit, target, duration)
	local unitLoc = GetUnitLoc(target)

	SetUnitFacingToFaceLocTimed(whichUnit, unitLoc, duration)
	RemoveLocation(unitLoc)
end

-- ===========================================================================

--- 'Queue Unit Animation'. <br> "Queue `Unit`'s `Animation Name` animation."
---@see QueueUnitAnimation
---@param whichUnit unit
---@param whichAnimation string
function QueueUnitAnimationBJ(whichUnit, whichAnimation)
	QueueUnitAnimation(whichUnit, whichAnimation)
end

-- ===========================================================================

--- 'Play Destructible Animation'. <br> "Play `Destructible`'s `Animation Name` animation."
---@see SetDestructableAnimation
---@param d destructable
---@param whichAnimation string
function SetDestructableAnimationBJ(d, whichAnimation)
	SetDestructableAnimation(d, whichAnimation)
end

-- ===========================================================================

--- 'Queue Destructible Animation'. <br> "Queue `Destructible`'s `Animation Name` animation."
---@see QueueDestructableAnimation
---@param d destructable
---@param whichAnimation string
function QueueDestructableAnimationBJ(d, whichAnimation)
	QueueDestructableAnimation(d, whichAnimation)
end

-- ===========================================================================

--- 'Change Destructible Animation Speed'. To revert a destructible's animation speed to default, set its animation speed to 100%.
--- <br>"Change `Destructible`'s animation speed to `Percent`% of its original speed."
---@see SetDestructableAnimationSpeed
---@param d destructable
---@param percentScale number
function SetDestAnimationSpeedPercent(d, percentScale)
	SetDestructableAnimationSpeed(d, percentScale * 0.01)
end
-- ***************************************************************************
--
-- *  Dialog Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Dialog - Show/Hide'. Dialogs cannot be displayed at map initialization.
--- <br> "`Show/Hide` `Dialog` for `Player`"
---@param flag boolean default: `ShowHideShow`
---@param whichDialog dialog
---@param whichPlayer player default: `Player(0)`
---@see DialogDisplay
function DialogDisplayBJ(flag, whichDialog, whichPlayer)
	DialogDisplay(whichPlayer, whichDialog, flag)
end

-- ===========================================================================

--- 'Dialog - Change Title'. <br> "Change the title of `Dialog` to `Title`"
---@param whichDialog dialog
---@param message string
---@see DialogSetMessage
function DialogSetMessageBJ(whichDialog, message)
	DialogSetMessage(whichDialog, message)
end

-- ===========================================================================

--- 'Dialog - Create Dialog Button'. <br> "Create a dialog button for `Dialog` labelled `Text`"
---@param whichDialog dialog
---@param buttonText string
---@return button
---@see DialogAddButton
function DialogAddButtonBJ(whichDialog, buttonText)
	bj_lastCreatedButton = DialogAddButton(whichDialog, buttonText, 0)
	return bj_lastCreatedButton
end

-- ===========================================================================

---@param whichDialog dialog
---@param buttonText string
---@param hotkey integer
---@return button
function DialogAddButtonWithHotkeyBJ(whichDialog, buttonText, hotkey)
	bj_lastCreatedButton = DialogAddButton(whichDialog, buttonText, hotkey)
	return bj_lastCreatedButton
end

-- ===========================================================================

--- 'Dialog - Clear'. This clears the title and all buttons for the specified dialog.
---@param whichDialog dialog
---@see DialogClear
function DialogClearBJ(whichDialog)
	DialogClear(whichDialog)
end

-- ===========================================================================

--- 'Last - Last Created Dialog Button'. This is the last dialog button created via a 'Dialog - Create Dialog Button' trigger action.
--- <br> "Last created dialog Button"
---@return button
---@see DialogAddButtonBJ
function GetLastCreatedButtonBJ()
	return bj_lastCreatedButton
end

-- ===========================================================================

--- 'Event Response - Clicked Dialog Button'. When responding to a 'Dialog - Button Clicked' event,
--- this refers to the dialog button that is being clicked.
--- <br> "Clicked dialog button"
---@return button
---@see EVENT_DIALOG_BUTTON_CLICK
---@see GetClickedButton
function GetClickedButtonBJ()
	return GetClickedButton()
end

-- ===========================================================================

--- 'Event Response - Clicked Dialog'. When responding to a 'Dialog - Dialog Button Click' event,
--- this refers to the dialog containing the clicked button.
--- <br> "Clicked dialog"
---@return dialog
---@see EVENT_DIALOG_BUTTON_CLICK
---@see GetClickedDialog
function GetClickedDialogBJ()
	return GetClickedDialog()
end
-- ***************************************************************************
--
-- *  Alliance Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param sourcePlayer player
---@param whichAllianceSetting allianceType
---@param value boolean
---@param otherPlayer player
function SetPlayerAllianceBJ(sourcePlayer, whichAllianceSetting, value, otherPlayer)
	--  Prevent players from attempting to ally with themselves.
	if (sourcePlayer == otherPlayer) then
		return
	end

	SetPlayerAlliance(sourcePlayer, otherPlayer, whichAllianceSetting, value)
end

-- ===========================================================================

--  Set all flags used by the in-game "Ally" checkbox.
---@param sourcePlayer player
---@param otherPlayer player
---@param flag boolean
function SetPlayerAllianceStateAllyBJ(sourcePlayer, otherPlayer, flag)
	SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_PASSIVE, flag)
	SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_HELP_REQUEST, flag)
	SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_HELP_RESPONSE, flag)
	SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_XP, flag)
	SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_SPELLS, flag)
end

-- ===========================================================================

--  Set all flags used by the in-game "Shared Vision" checkbox.
---@param sourcePlayer player
---@param otherPlayer player
---@param flag boolean
function SetPlayerAllianceStateVisionBJ(sourcePlayer, otherPlayer, flag)
	SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_VISION, flag)
end

-- ===========================================================================

--  Set all flags used by the in-game "Shared Units" checkbox.
---@param sourcePlayer player
---@param otherPlayer player
---@param flag boolean
function SetPlayerAllianceStateControlBJ(sourcePlayer, otherPlayer, flag)
	SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_CONTROL, flag)
end

-- ===========================================================================

--  Set all flags used by the in-game "Shared Units" checkbox with the Full
--  Shared Unit Control feature enabled.
---@param sourcePlayer player
---@param otherPlayer player
---@param flag boolean
function SetPlayerAllianceStateFullControlBJ(sourcePlayer, otherPlayer, flag)
	SetPlayerAlliance(sourcePlayer, otherPlayer, ALLIANCE_SHARED_ADVANCED_CONTROL, flag)
end

-- ===========================================================================

---@param sourcePlayer player
---@param otherPlayer player
---@param allianceState allianceState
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

--  Set the alliance states for an entire force towards another force.
---@param sourceForce force
---@param targetForce force
---@param allianceState integer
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

--  Test to see if two players are co-allied (allied with each other).
---@param playerA player
---@param playerB player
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

--  Force (whichPlayer) AI player to share vision and advanced unit control
--  with all AI players of its allies.
---@param whichPlayer player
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

--  Force (whichPlayer) to share vision and advanced unit control with all of his/her allies.
---@param whichPlayer player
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

--  Creates a 'Neutral Victim' player slot.  This slot is passive towards all
--  other players, but all other players are aggressive towards him/her.
--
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

---@see MakeUnitsPassiveForPlayer
function MakeUnitsPassiveForPlayerEnum()
	SetUnitOwner(GetEnumUnit(), Player(bj_PLAYER_NEUTRAL_VICTIM), false)
end

-- ===========================================================================

--- 'Game - Give Units To Neutral Victim'.
--- Change ownership for every unit of `whichPlayer`'s team to neutral passive.
--- By default, the Neutral Victim player treats all other players as allies,
--- but is treated as an enemy by all other players.
--- <br> "Give all `Player` units to the Neutral Victim player"
---@see bj_PLAYER_NEUTRAL_VICTIM
---@see CachePlayerHeroData
---@see MakeUnitsPassiveForPlayerEnum
---@param whichPlayer player default: `Player(0)`
function MakeUnitsPassiveForPlayer(whichPlayer)
	local playerUnits = CreateGroup()
	CachePlayerHeroData(whichPlayer)
	GroupEnumUnitsOfPlayer(playerUnits, whichPlayer, nil)
	ForGroup(playerUnits, MakeUnitsPassiveForPlayerEnum)
	DestroyGroup(playerUnits)
end

-- ===========================================================================

--  Change ownership for every unit of (whichPlayer)'s team to neutral passive.
---@param whichPlayer player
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

--  Determine whether or not victory/defeat is disabled via cheat codes.
---@param gameResult playerGameResult
---@return boolean
function AllowVictoryDefeat(gameResult)
	if (gameResult == PLAYER_GAME_RESULT_VICTORY) then
		return  not IsNoVictoryCheat()
	end
	if (gameResult == PLAYER_GAME_RESULT_DEFEAT) then
		return  not IsNoDefeatCheat()
	end
	if (gameResult == PLAYER_GAME_RESULT_NEUTRAL) then
		return ( not IsNoVictoryCheat()) and ( not IsNoDefeatCheat())
	end
	return true
end

-- ===========================================================================

function EndGameBJ()
	EndGame(true)
end

-- ===========================================================================

---@param whichPlayer player
---@param leftGame boolean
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
	TriggerRegisterDialogButtonEvent(t, DialogAddQuitButton(d, true, GetLocalizedString("GAMEOVER_QUIT_GAME"), GetLocalizedHotkey("GAMEOVER_QUIT_GAME")))

	DialogDisplay(whichPlayer, d, true)
	StartSoundForPlayerBJ(whichPlayer, bj_victoryDialogSound)
end

-- ===========================================================================

---@param whichPlayer player
---@param leftGame boolean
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
	if ( not bj_meleeGameOver and IsMapFlagSet(MAP_OBSERVERS_ON_DEATH)) then
		DialogAddButton(d, GetLocalizedString("GAMEOVER_CONTINUE_OBSERVING"), GetLocalizedHotkey("GAMEOVER_CONTINUE_OBSERVING"))
	end

	t = CreateTrigger()
	TriggerRegisterDialogButtonEvent(t, DialogAddQuitButton(d, true, GetLocalizedString("GAMEOVER_QUIT_GAME"), GetLocalizedHotkey("GAMEOVER_QUIT_GAME")))

	DialogDisplay(whichPlayer, d, true)
	StartSoundForPlayerBJ(whichPlayer, bj_defeatDialogSound)
end

-- ===========================================================================

---@param whichPlayer player
---@param leftGame boolean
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
	TriggerRegisterDialogButtonEvent(t, DialogAddQuitButton(d, true, GetLocalizedString("GAMEOVER_OK"), GetLocalizedHotkey("GAMEOVER_OK")))

	DialogDisplay(whichPlayer, d, true)
	StartSoundForPlayerBJ(whichPlayer, bj_defeatDialogSound)
end

-- ===========================================================================

---@param whichPlayer player
---@param gameResult playerGameResult
---@param leftGame boolean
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

---@param whichPlayer player
function CustomVictoryDialogBJ(whichPlayer)
	local t = CreateTrigger()
	local d = DialogCreate()

	DialogSetMessage(d, GetLocalizedString("GAMEOVER_VICTORY_MSG"))

	t = CreateTrigger()
	TriggerRegisterDialogButtonEvent(t, DialogAddButton(d, GetLocalizedString("GAMEOVER_CONTINUE"), GetLocalizedHotkey("GAMEOVER_CONTINUE")))
	TriggerAddAction(t, CustomVictoryOkBJ)

	t = CreateTrigger()
	TriggerRegisterDialogButtonEvent(t, DialogAddButton(d, GetLocalizedString("GAMEOVER_QUIT_MISSION"), GetLocalizedHotkey("GAMEOVER_QUIT_MISSION")))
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

---@param whichPlayer player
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

--- 'Game - Victory'.  <br> "Victory `Player` (`Show/Skip` dialogs, `Show/Skip` scores)"
---@see RemovePlayer
---@see CustomVictoryDialogBJ
---@param whichPlayer player default: `Player(0)`
---@param showDialog boolean default: `true`
---@param showScores boolean default: `true`
function CustomVictoryBJ(whichPlayer, showDialog, showScores)
	if AllowVictoryDefeat(PLAYER_GAME_RESULT_VICTORY) then
		RemovePlayer(whichPlayer, PLAYER_GAME_RESULT_VICTORY)

		if  not bj_isSinglePlayer then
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

---@param whichPlayer player
---@param message string
function CustomDefeatDialogBJ(whichPlayer, message)
	local t = CreateTrigger()
	local d = DialogCreate()

	DialogSetMessage(d, message)

	if bj_isSinglePlayer then
		t = CreateTrigger()
		TriggerRegisterDialogButtonEvent(t, DialogAddButton(d, GetLocalizedString("GAMEOVER_RESTART"), GetLocalizedHotkey("GAMEOVER_RESTART")))
		TriggerAddAction(t, CustomDefeatRestartBJ)

		if (GetGameDifficulty() ~= MAP_DIFFICULTY_EASY) then
			t = CreateTrigger()
			TriggerRegisterDialogButtonEvent(t, DialogAddButton(d, GetLocalizedString("GAMEOVER_REDUCE_DIFFICULTY"), GetLocalizedHotkey("GAMEOVER_REDUCE_DIFFICULTY")))
			TriggerAddAction(t, CustomDefeatReduceDifficultyBJ)
		end

		t = CreateTrigger()
		TriggerRegisterDialogButtonEvent(t, DialogAddButton(d, GetLocalizedString("GAMEOVER_LOAD"), GetLocalizedHotkey("GAMEOVER_LOAD")))
		TriggerAddAction(t, CustomDefeatLoadBJ)
	end

	t = CreateTrigger()
	TriggerRegisterDialogButtonEvent(t, DialogAddButton(d, GetLocalizedString("GAMEOVER_QUIT_MISSION"), GetLocalizedHotkey("GAMEOVER_QUIT_MISSION")))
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

--- 'Game - Defeat'. <br> "Defeat `Player` with the message: `Message`"
---@see RemovePlayer
---@see CustomDefeatDialogBJ
---@param whichPlayer player default: `Player(0)`
---@param message string default: `WESTRING_PEVENT_DEFEAT_MSG`
function CustomDefeatBJ(whichPlayer, message)
	if AllowVictoryDefeat(PLAYER_GAME_RESULT_DEFEAT) then
		RemovePlayer(whichPlayer, PLAYER_GAME_RESULT_DEFEAT)

		if  not bj_isSinglePlayer then
			DisplayTimedTextFromPlayer(whichPlayer, 0, 0, 60, GetLocalizedString("PLAYER_DEFEATED"))
		end

		--  UI only needs to be displayed to users.
		if (GetPlayerController(whichPlayer) == MAP_CONTROL_USER) then
			CustomDefeatDialogBJ(whichPlayer, message)
		end
	end
end

-- ===========================================================================

---@param nextLevel string
function SetNextLevelBJ(nextLevel)
	if (nextLevel == "") then
		bj_changeLevelMapName = nil
	else
		bj_changeLevelMapName = nextLevel
	end
end

-- ===========================================================================

---@param flag boolean
---@param whichPlayer player
function SetPlayerOnScoreScreenBJ(flag, whichPlayer)
	SetPlayerOnScoreScreen(whichPlayer, flag)
end
-- ***************************************************************************
--
-- *  Quest Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Quest - Create Quest'.
--- <br> "Create a `Quest Type` quest titled `Title`
--- with the description `Description`, using icon path `Icon Path`"
---@see CreateQuest
---@see GetLastCreatedQuestBJ
---@see QuestSetTitle
---@see QuestSetDescription
---@see QuestSetIconPath
---@see QuestSetRequired
---@see QuestSetDiscovered
---@see QuestSetCompleted
---@see QuestCreateItem
---@param questType questState default: `0` (required & discovered)
---@param title string
---@param description string
---@param iconPath string default: `"ReplaceableTextures\CommandButtons\BTNAmbush.blp"`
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

--- 'Quest - Destroy Quest'. Destroyed quests are removed from the quest log.
---@param whichQuest quest default: `GetLastCreatedQuestBJ`
---@see DestroyQuest
function DestroyQuestBJ(whichQuest)
	DestroyQuest(whichQuest)
end

-- ===========================================================================

---@param enabled boolean
---@param whichQuest quest
function QuestSetEnabledBJ(enabled, whichQuest)
	QuestSetEnabled(whichQuest, enabled)
end

-- ===========================================================================

---@param whichQuest quest
---@param title string
function QuestSetTitleBJ(whichQuest, title)
	QuestSetTitle(whichQuest, title)
end

-- ===========================================================================

---@param whichQuest quest
---@param description string
function QuestSetDescriptionBJ(whichQuest, description)
	QuestSetDescription(whichQuest, description)
end

-- ===========================================================================

---@param whichQuest quest
---@param completed boolean
function QuestSetCompletedBJ(whichQuest, completed)
	QuestSetCompleted(whichQuest, completed)
end

-- ===========================================================================

---@param whichQuest quest
---@param failed boolean
function QuestSetFailedBJ(whichQuest, failed)
	QuestSetFailed(whichQuest, failed)
end

-- ===========================================================================

---@param whichQuest quest
---@param discovered boolean
function QuestSetDiscoveredBJ(whichQuest, discovered)
	QuestSetDiscovered(whichQuest, discovered)
end

-- ===========================================================================

--- <br> "Last created quest"
---@see CreateQuestBJ
---@return quest
function GetLastCreatedQuestBJ()
	return bj_lastCreatedQuest
end

-- ===========================================================================

--- 'Quest - Create Quest Requirement'.
--- <br> "Create a quest requirement for `Quest` with the description `Description`"
---@see QuestCreateItem
---@see GetLastCreatedQuestItemBJ
---@see QuestItemSetDescription
---@see QuestItemSetCompleted
---@param whichQuest quest default: `GetLastCreatedQuestBJ()`
---@param description string
---@return questitem
function CreateQuestItemBJ(whichQuest, description)
	bj_lastCreatedQuestItem = QuestCreateItem(whichQuest)
	QuestItemSetDescription(bj_lastCreatedQuestItem, description)
	QuestItemSetCompleted(bj_lastCreatedQuestItem, false)
	return bj_lastCreatedQuestItem
end

-- ===========================================================================

---@param whichQuestItem questitem
---@param description string
function QuestItemSetDescriptionBJ(whichQuestItem, description)
	QuestItemSetDescription(whichQuestItem, description)
end

-- ===========================================================================

---@param whichQuestItem questitem
---@param completed boolean
function QuestItemSetCompletedBJ(whichQuestItem, completed)
	QuestItemSetCompleted(whichQuestItem, completed)
end

-- ===========================================================================

--- 'Last - Last Created Quest Requirement'. This is the last quest requirement created via a 'Quest - Create Quest Requirement' trigger action.
--- <br> "Last created quest requirement"
---@see CreateQuestItemBJ
---@return questitem
function GetLastCreatedQuestItemBJ()
	return bj_lastCreatedQuestItem
end

-- ===========================================================================

--- 'Quest - Create Defeat Condition'. Defeat conditions are displayed for every quest.
--- <br> "Create a defeat condition with the description `Description`"
---@see CreateDefeatCondition
---@param description string
---@return defeatcondition
function CreateDefeatConditionBJ(description)
	bj_lastCreatedDefeatCondition = CreateDefeatCondition()
	DefeatConditionSetDescription(bj_lastCreatedDefeatCondition, description)
	return bj_lastCreatedDefeatCondition
end

-- ===========================================================================

--- 'Quest - Destroy Defeat Condition'. Destroyed defeat conditions are removed from the quest log.
--- <br> "Destroy `Defeat Condition`"
---@see DestroyDefeatCondition
---@param whichCondition defeatcondition default: `GetLastCreatedDefeatConditionBJ`
function DestroyDefeatConditionBJ(whichCondition)
	DestroyDefeatCondition(whichCondition)
end

-- ===========================================================================

--- 'Quest - Change Defeat Condition Description'.
--- <br> "Change the description of `Defeat Condition` to `Description`"
---@see DefeatConditionSetDescription
---@param whichCondition defeatcondition default: `GetLastCreatedDefeatConditionBJ`
---@param description string
function DefeatConditionSetDescriptionBJ(whichCondition, description)
	DefeatConditionSetDescription(whichCondition, description)
end

-- ===========================================================================

--- 'Last - Last Created Defeat Condition'. This is the last defeat condition created via a 'Quest - Create Defeat Condition' trigger action.
--- <br> "Last created defeat condition"
---@return defeatcondition
---@see CreateDefeatConditionBJ
function GetLastCreatedDefeatConditionBJ()
	return bj_lastCreatedDefeatCondition
end

-- ===========================================================================

--- 'Quest - Flash Quest Dialog Button'. <br> "Flash the quest dialog button"
---@see FlashQuestDialogButton
function FlashQuestDialogButtonBJ()
	FlashQuestDialogButton()
end

-- ===========================================================================

---@param f force
---@param messageType questMsgType
---@param message string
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
--
-- *  Timer Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@see TimerStart
---@see GetLastCreatedTimerBJ
---@param t timer
---@param periodic boolean
---@param timeout number
---@return timer
function StartTimerBJ(t, periodic, timeout)
	bj_lastStartedTimer = t
	TimerStart(t, timeout, periodic, nil)
	return bj_lastStartedTimer
end

-- ===========================================================================

---@see CreateTimer
---@see GetLastCreatedTimerBJ
---@param periodic boolean
---@param timeout number
---@return timer
function CreateTimerBJ(periodic, timeout)
	bj_lastStartedTimer = CreateTimer()
	TimerStart(bj_lastStartedTimer, timeout, periodic, nil)
	return bj_lastStartedTimer
end

-- ===========================================================================

---@param whichTimer timer
function DestroyTimerBJ(whichTimer)
	DestroyTimer(whichTimer)
end

-- ===========================================================================

--- 'Countdown Timer - Pause Timer'. <br> "`Pause/Resume` `Timer`"
---@see PauseTimer
---@see ResumeTimer
---@param pause boolean default: `PauseResumePause`
---@param whichTimer timer default: `GetLastCreatedTimerBJ`
function PauseTimerBJ(pause, whichTimer)
	if pause then
		PauseTimer(whichTimer)
	else
		ResumeTimer(whichTimer)
	end
end

-- ===========================================================================

--- 'Last - Last Started Timer'. This is the last timer started via a 'Countdown Timer - Start Timer' trigger action.
--- <br> "Last started timer"
---@see CreateTimerBJ
---@see StartTimerBJ
---@return timer
function GetLastCreatedTimerBJ()
	return bj_lastStartedTimer
end

-- ===========================================================================

--- 'Countdown Timer - Create Timer Window'. Timer Windows cannot be displayed at map initialization.
--- <br> "Create a timer window for `Timer` with title `Title`"
---@see CreateTimerDialog
---@see TimerDialogSetTitle
---@see TimerDialogDisplay
---@param t timer default: `GetLastCreatedTimerBJ`
---@param title string
---@return timerdialog
function CreateTimerDialogBJ(t, title)
	bj_lastCreatedTimerDialog = CreateTimerDialog(t)
	TimerDialogSetTitle(bj_lastCreatedTimerDialog, title)
	TimerDialogDisplay(bj_lastCreatedTimerDialog, true)
	return bj_lastCreatedTimerDialog
end

-- ===========================================================================

--- 'Countdown Timer - Destroy Timer Window'. <br> "Destroy `Timer Window`"
---@param td timerdialog default: `GetLastCreatedTimerDialogBJ`
---@see DestroyTimerDialog
function DestroyTimerDialogBJ(td)
	DestroyTimerDialog(td)
end

-- ===========================================================================

---@param td timerdialog
---@param title string
function TimerDialogSetTitleBJ(td, title)
	TimerDialogSetTitle(td, title)
end

-- ===========================================================================

---@param td timerdialog
---@param red number
---@param green number
---@param blue number
---@param transparency number
function TimerDialogSetTitleColorBJ(td, red, green, blue, transparency)
	TimerDialogSetTitleColor(td, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

---@param td timerdialog
---@param red number
---@param green number
---@param blue number
---@param transparency number
function TimerDialogSetTimeColorBJ(td, red, green, blue, transparency)
	TimerDialogSetTimeColor(td, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

---@param td timerdialog
---@param speedMultFactor number
function TimerDialogSetSpeedBJ(td, speedMultFactor)
	TimerDialogSetSpeed(td, speedMultFactor)
end

-- ===========================================================================

---@param show boolean
---@param td timerdialog
---@param whichPlayer player
function TimerDialogDisplayForPlayerBJ(show, td, whichPlayer)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		TimerDialogDisplay(td, show)
	end
end

-- ===========================================================================

---@param show boolean
---@param td timerdialog
function TimerDialogDisplayBJ(show, td)
	TimerDialogDisplay(td, show)
end

-- ===========================================================================

--- 'Last - Last Created Timer Window'. This is the last timer window created via a 'Countdown Timer - Create Timer Window' trigger action.
--- <br> "Last created timer window"
---@see CreateTimerDialogBJ
---@return timerdialog
function GetLastCreatedTimerDialogBJ()
	return bj_lastCreatedTimerDialog
end
-- ***************************************************************************
--
-- *  Leaderboard Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param lb leaderboard
function LeaderboardResizeBJ(lb)
	local size = LeaderboardGetItemCount(lb)

	if (LeaderboardGetLabelText(lb) == "") then
		size = size - 1
	end
	LeaderboardSetSizeByItemCount(lb, size)
end

-- ===========================================================================

--- 'Leaderboard - Change Player Value'.
--- <br> "Change the value for `Player` in `Leaderboard` to `Value`"
---@see LeaderboardSetItemValue
---@param whichPlayer player default: `Player(0)`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param val integer default: `0`
function LeaderboardSetPlayerItemValueBJ(whichPlayer, lb, val)
	LeaderboardSetItemValue(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), val)
end

-- ===========================================================================

--- 'Leaderboard - Change Player Label'.
--- <br> "Change the label for `Player` in `Leaderboard` to `Label`"
---@see LeaderboardSetItemLabel
---@param whichPlayer player default: `Player(0)`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param val string
function LeaderboardSetPlayerItemLabelBJ(whichPlayer, lb, val)
	LeaderboardSetItemLabel(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), val)
end

-- ===========================================================================

--- 'Leaderboard - Change Player Style'.
--- <br> "Change the display style for `Player` in `Leaderboard` to `Show/Hide` the label, `Show/Hide` the value, and `Show/Hide` the icon"
---@see LeaderboardSetItemStyle
---@param whichPlayer player default: `Player(0)`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param showLabel boolean default: `ShowHideShow`
---@param showValue boolean default: `ShowHideShow`
---@param showIcon boolean default: `ShowHideShow`
function LeaderboardSetPlayerItemStyleBJ(whichPlayer, lb, showLabel, showValue, showIcon)
	LeaderboardSetItemStyle(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), showLabel, showValue, showIcon)
end

-- ===========================================================================

--- 'Leaderboard - Change Player Label Color'.
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
--- <br> "Change the color of the label for `Player` in `Leaderboard` to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see LeaderboardSetItemLabelColor
---@param whichPlayer player default: `Player(0)`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `80`, limits: `[0,100]`
---@param blue number default: `20`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
function LeaderboardSetPlayerItemLabelColorBJ(whichPlayer, lb, red, green, blue, transparency)
	LeaderboardSetItemLabelColor(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Leaderboard - Change Player Value Color'.
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
--- <br> "Change the color of the value for `Player` in `Leaderboard` to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see LeaderboardSetItemValueColor
---@param whichPlayer player default: `Player(0)`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `80`, limits: `[0,100]`
---@param blue number default: `20`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
function LeaderboardSetPlayerItemValueColorBJ(whichPlayer, lb, red, green, blue, transparency)
	LeaderboardSetItemValueColor(lb, LeaderboardGetPlayerIndex(lb, whichPlayer), PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Leaderboard - Change Label Colors'.
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
--- <br> "Change the color of all labels for `Leaderboard` to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see LeaderboardSetLabelColor
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `80`, limits: `[0,100]`
---@param blue number default: `20`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
function LeaderboardSetLabelColorBJ(lb, red, green, blue, transparency)
	LeaderboardSetLabelColor(lb, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Leaderboard - Change Value Colors'. The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
--- <br> "Change the color of all values for `Leaderboard` to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see LeaderboardSetValueColor
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `80`, limits: `[0,100]`
---@param blue number default: `20`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
function LeaderboardSetValueColorBJ(lb, red, green, blue, transparency)
	LeaderboardSetValueColor(lb, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Leaderboard - Change Title'. <br> "Change the title of `Leaderboard` to `Title`"
---@see LeaderboardSetLabel
---@see LeaderboardResizeBJ if label was empty previously
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param label string
function LeaderboardSetLabelBJ(lb, label)
	LeaderboardSetLabel(lb, label)
	LeaderboardResizeBJ(lb)
end

-- ===========================================================================

--- 'Leaderboard - Change Style'.
--- <br> "Change the display style for `Leaderboard` to `Show/Hide` the title, `Show/Hide` labels, `Show/Hide` values, and `Show/Hide` icons"
---@see LeaderboardSetStyle
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param showLabel boolean default: `ShowHideShow`
---@param showNames boolean default: `ShowHideShow`
---@param showValues boolean default: `ShowHideShow`
---@param showIcons boolean default: `ShowHideShow`
function LeaderboardSetStyleBJ(lb, showLabel, showNames, showValues, showIcons)
	LeaderboardSetStyle(lb, showLabel, showNames, showValues, showIcons)
end

-- ===========================================================================

---@param lb leaderboard
---@return integer
function LeaderboardGetItemCountBJ(lb)
	return LeaderboardGetItemCount(lb)
end

-- ===========================================================================

--- 'Leaderboard - Leaderboard Contains Player'. <br> "`Leaderboard` contains `Player`"
---@see LeaderboardHasPlayerItem
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function LeaderboardHasPlayerItemBJ(lb, whichPlayer)
	return LeaderboardHasPlayerItem(lb, whichPlayer)
end

-- ===========================================================================

---@param lb leaderboard
---@param toForce force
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

--- 'Leaderboard - Create'. Leaderboards cannot be displayed at map initialization.
--- If no title is specified, the title line will not be displayed.
--- <br> "Create a leaderboard for `Player Group` titled `Title`"
---@see CreateLeaderboard
---@see GetLastCreatedLeaderboard
---@see LeaderboardSetLabel
---@see LeaderboardDisplay
---@see PlayerSetLeaderboard
---@param toForce force default: `GetPlayersAll`
---@param label string
---@return leaderboard
function CreateLeaderboardBJ(toForce, label)
	bj_lastCreatedLeaderboard = CreateLeaderboard()
	LeaderboardSetLabel(bj_lastCreatedLeaderboard, label)
	ForceSetLeaderboardBJ(bj_lastCreatedLeaderboard, toForce)
	LeaderboardDisplay(bj_lastCreatedLeaderboard, true)
	return bj_lastCreatedLeaderboard
end

-- ===========================================================================

--- 'Leaderboard - Destroy'.  <br> "Destroy `Leaderboard`"
---@see DestroyLeaderboard
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
function DestroyLeaderboardBJ(lb)
	DestroyLeaderboard(lb)
end

-- ===========================================================================

--- 'Leaderboard - Show/Hide'. Leaderboards cannot be displayed at map initialization.
--- <br> "`Show/Hide` `Leaderboard`"
---@see LeaderboardDisplay
---@param show boolean default: `ShowHideHide`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
function LeaderboardDisplayBJ(show, lb)
	LeaderboardDisplay(lb, show)
end

-- ===========================================================================

--- 'Leaderboard - Add Player'. If the player had an item already, it is replaced.
--- <br> "Add `Player` to `Leaderboard` with label `Label` and value `Value`"
---@see LeaderboardAddItem
---@see LeaderboardResizeBJ
---@param whichPlayer player default: `GetLastCreatedLeaderboard`
---@param lb leaderboard default: `Player(0)`
---@param label string
---@param value integer default: `0`
function LeaderboardAddItemBJ(whichPlayer, lb, label, value)
	if (LeaderboardHasPlayerItem(lb, whichPlayer)) then
		LeaderboardRemovePlayerItem(lb, whichPlayer)
	end
	LeaderboardAddItem(lb, label, value, whichPlayer)
	LeaderboardResizeBJ(lb)
	-- call LeaderboardSetSizeByItemCount(lb, LeaderboardGetItemCount(lb))
end

-- ===========================================================================

--- 'Leaderboard - Remove Player'. <br> "Remove `Player` from `Leaderboard`."
---@see LeaderboardRemovePlayerItem
---@see LeaderboardResizeBJ
---@param whichPlayer player default: `Player(0)`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
function LeaderboardRemovePlayerItemBJ(whichPlayer, lb)
	LeaderboardRemovePlayerItem(lb, whichPlayer)
	LeaderboardResizeBJ(lb)
end

-- ===========================================================================

--- 'Leaderboard - Sort'. <br> "Sort `Leaderboard` by `Field` in `Ascending/Descending` order"
---@see LeaderboardSortItemsByValue
---@see LeaderboardSortItemsByPlayer
---@see LeaderboardSortItemsByLabel
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param sortType sortType default: `LeaderboardSortByValue`
---@param ascending boolean default: `AscendingOptionDescending`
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

--- 'Leaderboard - Sort By Player Index'. <br> "Sort `Leaderboard` by player index in `Ascending/Descending` order"
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param ascending boolean default: `AscendingOptionDescending`
---@see LeaderboardSortItemsByPlayer
function LeaderboardSortItemsByPlayerBJ(lb, ascending)
	LeaderboardSortItemsByPlayer(lb, ascending)
end

-- ===========================================================================

--- 'Leaderboard - Sort By Labels'. <br> "Sort `Leaderboard` by labels in `Ascending/Descending` order"
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param ascending boolean default: `AscendingOptionDescending`
---@see LeaderboardSortItemsByLabel
function LeaderboardSortItemsByLabelBJ(lb, ascending)
	LeaderboardSortItemsByLabel(lb, ascending)
end

-- ===========================================================================

--- 'Leaderboard - Leaderboard Position'. <br> "Position of `Player` in `Leaderboard`"
---@see LeaderboardGetPlayerIndex
---@param whichPlayer player default: `Player(0)`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@return integer
function LeaderboardGetPlayerIndexBJ(whichPlayer, lb)
	return LeaderboardGetPlayerIndex(lb, whichPlayer) + 1
end

-- ===========================================================================

--- 'Leaderboard - Player In Position'.
--- Returns the player who is occupying a specified position in a leaderboard.
--- The position parameter is expected in the range of 1..16.
--- Note: loops over all players.
--- <br> "Player in position `Position` of `Leaderboard`."
---@param position integer default: `1`, limits: `[1,28]`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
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

--- 'Nothing - Leaderboard Of Player'. Each player can have at most one leaderboard.
--- <br> "Leaderboard of `Player`"
---@see PlayerGetLeaderboard
---@param whichPlayer player default: `Player(0)`
---@return leaderboard
function PlayerGetLeaderboardBJ(whichPlayer)
	return PlayerGetLeaderboard(whichPlayer)
end

-- ===========================================================================

--- 'Last - Last Created Leaderboard'. This is the last leaderboard created via a 'Leaderboard - Create Leaderboard' trigger action.
--- <br> "Last created leaderboard"
---@see CreateLeaderboardBJ
---@return leaderboard
function GetLastCreatedLeaderboard()
	return bj_lastCreatedLeaderboard
end
-- ***************************************************************************
--
-- *  Multiboard Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Multiboard - Create'. Multiboards cannot be displayed at map initialization.
--- <br> "Create a multiboard with `Columns` columns and `Rows` rows, titled `Title`."
---@see CreateMultiboard
---@see GetLastCreatedMultiboard
---@see MultiboardSetRowCount
---@see MultiboardSetColumnCount
---@see MultiboardSetTitleText
---@see MultiboardDisplay
---@param cols integer default: `1`, limits: `[1,28]`
---@param rows integer default: `1`, limits: `[1,32]`
---@param title string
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

--- 'Multiboard - Destroy'. <br> "Destroy `Multiboard`"
---@see DestroyMultiboard
---@param mb multiboard default: `GetLastCreatedMultiboard`
function DestroyMultiboardBJ(mb)
	DestroyMultiboard(mb)
end

-- ===========================================================================

--- 'Last - Last Created Multiboard'. This is the last multiboard created via a 'Multiboard - Create Multiboard' trigger action.
--- <br> "Last created multiboard"
---@see CreateMultiboardBJ
---@return multiboard
function GetLastCreatedMultiboard()
	return bj_lastCreatedMultiboard
end

-- ===========================================================================

--- 'Multiboard - Show/Hide'. Multiboards cannot be displayed at map initialization.
--- <br> "`Show/Hide` `Multiboard`"
---@see MultiboardDisplay
---@param show boolean default: `ShowHideHide`
---@param mb multiboard default: `GetLastCreatedMultiboard`
function MultiboardDisplayBJ(show, mb)
	MultiboardDisplay(mb, show)
end

-- ===========================================================================

--- 'Multiboard - Minimize/Maximize'. A minimized multiboard will only display the title.
--- <br> "`Minimize/Maximize` `Multiboard`"
---@see MultiboardMinimize
---@param minimize boolean default: `Minimize`
---@param mb multiboard default: `GetLastCreatedMultiboard`
function MultiboardMinimizeBJ(minimize, mb)
	MultiboardMinimize(mb, minimize)
end

-- ===========================================================================

--- 'Multiboard - Change Title Color'. The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
--- <br> "Change the color of the title for `Multiboard` to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see MultiboardSetTitleTextColor
---@param mb multiboard default: `GetLastCreatedMultiboard`
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `80`, limits: `[0,100]`
---@param blue number default: `20`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
function MultiboardSetTitleTextColorBJ(mb, red, green, blue, transparency)
	MultiboardSetTitleTextColor(mb, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

--- 'Multiboard - Show/Hide All Multiboards'.
--- Meant to unequivocally suspend display of existing and subsequently displayed multiboards.
--- <br> "`Show/Hide` all multiboards"
---@see MultiboardSuppressDisplay
---@param flag boolean default: `ShowHideHide`
function MultiboardAllowDisplayBJ(flag)
	MultiboardSuppressDisplay( not flag)
end

-- ===========================================================================

--- 'Multiboard - Set Item Display Style'. Use a column value of zero to affect all columns. Use a row value of zero to affect all rows.
--- <br> "Set the display style for `Multiboard` item in column `Column`, row `Row` to `Show/Hide` text and `Show/Hide` icons"
---@see MultiboardSetItemStyle
---@param mb multiboard default: `GetLastCreatedMultiboard`
---@param col integer default: `1`, limits: `[0,-)`
---@param row integer default: `1`, limits: `[0,-)`
---@param showValue boolean default: `ShowHideShow`
---@param showIcon boolean default: `ShowHideShow`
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

--- 'Multiboard - Set Item Text'. Use a column value of zero to affect all columns. Use a row value of zero to affect all rows.
--- <br> "Set the text for `Multiboard` item in column `Column`, row `Row` to `Text`"
---@see MultiboardSetItemValue
---@param mb multiboard default: `GetLastCreatedMultiboard`
---@param col integer default: `1`, limits: `[0,-)`
---@param row integer default: `1`, limits: `[0,-)`
---@param val string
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

--- 'Multiboard - Set Item Color'. The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- <br> "Set the color for `Multiboard` item in column `Column`, row `Row` to (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see MultiboardSetItemValueColor
---@param mb multiboard default: `GetLastCreatedMultiboard`
---@param col integer default: `1`, limits: `[0,-)` Use a column value of zero to affect all columns.
---@param row integer default: `1`, limits: `[0,-)` Use a row value of zero to affect all rows.
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `80`, limits: `[0,100]`
---@param blue number default: `20`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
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
					MultiboardSetItemValueColor(mbitem, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
					MultiboardReleaseItem(mbitem)
				end
			end
		end
	end
end

-- ===========================================================================

--- 'Multiboard - Set Item Width'.
--- <br> "Set the width for `Multiboard` item in column `Column`, row `Row` to `Width`% of the total screen width"
---@see MultiboardSetItemWidth
---@param mb multiboard default: `GetLastCreatedMultiboard`
---@param col integer default: `1`, limits: `[0,-)` Use a column value of zero to affect all columns.
---@param row integer default: `1`, limits: `[0,-)` Use a row value of zero to affect all rows.
---@param width number default: `3`, limits: `[0,100]`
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

--- 'Multiboard - Set Item Icon'.
--- <br> "Set the icon for `Multiboard` item in column `Column`, row `Row` to `Icon File`"
---@see MultiboardSetItemIcon
---@param mb multiboard default: `GetLastCreatedMultiboard`
---@param col integer default: `1`, limits: `[0,-)` Use a column value of zero to affect all columns.
---@param row integer default: `1`, limits: `[0,-)` Use a row value of zero to affect all rows.
---@param iconFileName string default: `"UI\Feedback\Resources\ResourceGold.blp"`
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
--
-- *  Text Tag Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- Scale the font size linearly such that size 10 equates to height 0.023.
--- Screen-relative font heights are harder to grasp and than font sizes.
---@param size number
---@return number
function TextTagSize2Height(size)
	return size * 0.023 / 10
end

-- ===========================================================================

--- Scale the speed linearly such that speed 128 equates to 0.071.
--- Screen-relative speeds are hard to grasp.
---@param speed number
---@return number
function TextTagSpeed2Velocity(speed)
	return speed * 0.071 / 128
end

-- ===========================================================================

---@param tt texttag
---@param red number
---@param green number
---@param blue number
---@param transparency number
function SetTextTagColorBJ(tt, red, green, blue, transparency)
	SetTextTagColor(tt, PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - transparency))
end

-- ===========================================================================

---@param tt texttag
---@param speed number
---@param angle number
function SetTextTagVelocityBJ(tt, speed, angle)
	local vel = TextTagSpeed2Velocity(speed)
	local xvel = vel * Cos(angle * bj_DEGTORAD)
	local yvel = vel * Sin(angle * bj_DEGTORAD)

	SetTextTagVelocity(tt, xvel, yvel)
end

-- ===========================================================================

---@param tt texttag
---@param s string
---@param size number
function SetTextTagTextBJ(tt, s, size)
	local textHeight = TextTagSize2Height(size)

	SetTextTagText(tt, s, textHeight)
end

-- ===========================================================================

---@param tt texttag
---@param loc location
---@param zOffset number
function SetTextTagPosBJ(tt, loc, zOffset)
	SetTextTagPos(tt, GetLocationX(loc), GetLocationY(loc), zOffset)
end

-- ===========================================================================

---@param tt texttag
---@param whichUnit unit
---@param zOffset number
function SetTextTagPosUnitBJ(tt, whichUnit, zOffset)
	SetTextTagPosUnit(tt, whichUnit, zOffset)
end

-- ===========================================================================

---@param tt texttag
---@param flag boolean
function SetTextTagSuspendedBJ(tt, flag)
	SetTextTagSuspended(tt, flag)
end

-- ===========================================================================

---@param tt texttag
---@param flag boolean
function SetTextTagPermanentBJ(tt, flag)
	SetTextTagPermanent(tt, flag)
end

-- ===========================================================================

---@param tt texttag
---@param age number
function SetTextTagAgeBJ(tt, age)
	SetTextTagAge(tt, age)
end

-- ===========================================================================

---@param tt texttag
---@param lifespan number
function SetTextTagLifespanBJ(tt, lifespan)
	SetTextTagLifespan(tt, lifespan)
end

-- ===========================================================================

---@param tt texttag
---@param fadepoint number
function SetTextTagFadepointBJ(tt, fadepoint)
	SetTextTagFadepoint(tt, fadepoint)
end

-- ===========================================================================

--- 'Floating Text - Create Floating Text At Point'. The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- Use 'Floating Text - Permanent/Expires' to make this floating text temporary.
--- <br> "Create floating text that reads `Message` at `Point` with Z offset `Z`,
--- using font size `Size`, color (`Red`%, `Green`%, `Blue`%), and `Transparency`% transparency"
---@see CreateTextTag
---@see SetTextTagText
---@see SetTextTagPos
---@see SetTextTagColor
---@see GetLastCreatedTextTag
---@param s string
---@param loc location default: `GetRectCenter`
---@param zOffset number default: `0`
---@param size number default: `10`, limits: `[1,-)`
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `100`, limits: `[0,100]`
---@param blue number default: `100`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
---@return texttag
function CreateTextTagLocBJ(s, loc, zOffset, size, red, green, blue, transparency)
	bj_lastCreatedTextTag = CreateTextTag()
	SetTextTagTextBJ(bj_lastCreatedTextTag, s, size)
	SetTextTagPosBJ(bj_lastCreatedTextTag, loc, zOffset)
	SetTextTagColorBJ(bj_lastCreatedTextTag, red, green, blue, transparency)

	return bj_lastCreatedTextTag
end

-- ===========================================================================

--- 'Floating Text - Create Floating Text Above Unit'.
--- Floating text created in this manner does not follow the unit's movement.
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
--- Use 'Floating Text - Permanent/Expires' to make this floating text temporary.
--- <br> "Create floating text that reads `Message` above `Unit` with Z offset `Z`,
--- using font size `Size`, color (`Red`%, `Green`%, `Blue`%), and `Transparency`% transparency"
---@see CreateTextTag
---@see GetLastCreatedTextTag
---@param s string
---@param whichUnit unit
---@param zOffset number default: `0`
---@param size number default: `10`, limits: `[1,-)`
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `100`, limits: `[0,100]`
---@param blue number default: `100`, limits: `[0,100]`
---@param transparency number default: `0`, limits: `[0,100]`
---@return texttag
function CreateTextTagUnitBJ(s, whichUnit, zOffset, size, red, green, blue, transparency)
	bj_lastCreatedTextTag = CreateTextTag()
	SetTextTagTextBJ(bj_lastCreatedTextTag, s, size)
	SetTextTagPosUnitBJ(bj_lastCreatedTextTag, whichUnit, zOffset)
	SetTextTagColorBJ(bj_lastCreatedTextTag, red, green, blue, transparency)

	return bj_lastCreatedTextTag
end

-- ===========================================================================

--- 'Floating Text - Destroy'. <br> "Destroy `Floating Text`"
---@param tt texttag default: `GetLastCreatedTextTag`
---@see DestroyTextTag
function DestroyTextTagBJ(tt)
	DestroyTextTag(tt)
end

-- ===========================================================================

---@param show boolean
---@param tt texttag
---@param whichForce force
function ShowTextTagForceBJ(show, tt, whichForce)
	if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		SetTextTagVisibility(tt, show)
	end
end

-- ===========================================================================

--- 'Last - Last Created Floating Text'. This is the last floating text created via a 'Floating Text - Create Floating Text' trigger action.
--- <br> "Last created floating text"
---@see CreateTextTagLocBJ
---@see CreateTextTagUnitBJ
---@return texttag
function GetLastCreatedTextTag()
	return bj_lastCreatedTextTag
end
-- ***************************************************************************
--
-- *  Cinematic Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Game - Pause Game'. <br> "Pause the game"
---@see PauseGame
function PauseGameOn()
	PauseGame(true)
end

-- ===========================================================================

--- 'Game - Unpause Game'. <br> "Unpause the game"
---@see PauseGame
function PauseGameOff()
	PauseGame(false)
end

-- ===========================================================================

---@param whichForce force
function SetUserControlForceOn(whichForce)
	if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		EnableUserControl(true)
	end
end

-- ===========================================================================

---@param whichForce force
function SetUserControlForceOff(whichForce)
	if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		EnableUserControl(false)
	end
end

-- ===========================================================================

---@param whichForce force
---@param fadeDuration number
function ShowInterfaceForceOn(whichForce, fadeDuration)
	if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		ShowInterface(true, fadeDuration)
	end
end

-- ===========================================================================

---@param whichForce force
---@param fadeDuration number
function ShowInterfaceForceOff(whichForce, fadeDuration)
	if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		ShowInterface(false, fadeDuration)
	end
end

-- ===========================================================================

--- 'Cinematic - Ping Minimap'. <br> "Ping minimap for `Player Group` at `Point` for `Duration` seconds"
---@see PingMinimap
---@param whichForce force default: `GetPlayersAll`
---@param x number default: `GetRectCenterX`
---@param y number default: `GetRectCenterY`
---@param duration number default: `1`, limits: `[0,-)`
function PingMinimapForForce(whichForce, x, y, duration)
	if (IsPlayerInForce(GetLocalPlayer(), whichForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		PingMinimap(x, y, duration)
		-- call StartSound(bj_pingMinimapSound)
	end
end

-- ===========================================================================

--- 'Cinematic - Ping Minimap'. <br> "Ping minimap for `Player Group` at `Point` for `Duration` seconds"
---@see PingMinimap
---@param whichForce force default: `GetPlayersAll`
---@param loc location default: `GetRectCenter`
---@param duration number default: `1`, limits: `[0,-)`
function PingMinimapLocForForce(whichForce, loc, duration)
	PingMinimapForForce(whichForce, GetLocationX(loc), GetLocationY(loc), duration)
end

-- ===========================================================================

---@param whichPlayer player
---@param x number
---@param y number
---@param duration number
function PingMinimapForPlayer(whichPlayer, x, y, duration)
	if (GetLocalPlayer() == whichPlayer) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		PingMinimap(x, y, duration)
		-- call StartSound(bj_pingMinimapSound)
	end
end

-- ===========================================================================

---@param whichPlayer player
---@param loc location
---@param duration number
function PingMinimapLocForPlayer(whichPlayer, loc, duration)
	PingMinimapForPlayer(whichPlayer, GetLocationX(loc), GetLocationY(loc), duration)
end

-- ===========================================================================

--- 'Cinematic - Ping Minimap With Color'.
--- - The color values are (Red, Green, Blue). Warning pings are always red.
--- - There can only be 16 pings at a time.
---     - When a new one is created but there are already 16, the oldest will be deleted in favor of the new one.
---     - This includes user pings: user pings can be deleted by this function and user pings can overwrite scripted pings.
--- - "Flashy" pings have the same shape as user-generated pings.
---     - On default, they first feature an exclamation mark and a large circle growing and fading out
---     - Before going into a stable state where smaller circles are periodically emitted
--- growing and fading out like a pulse and there is a static exclamation mark in the center.
--- - Pings with (RGB) == (255,0,0) (mod 256) have a special shape, appearing as "attack" or "warning" pings.
---     - On default, if extraEffects is false, it is similar to "simple" pings but the rotating arrows are flying in from outside before getting attached to the circle.
---     - On default, if extraEffects is true, it additionally briefly shows an exclamation mark when the ping vanishes (bug?).
---
--- <br> "Ping minimap for `Player Group` at `Point` for `Duration` seconds, using a `Style` ping of color ("~Red,"%, `Green`%, `Blue`%)"
---@see PingMinimapEx
---@param whichForce force default: `GetPlayersAll`
---@param x number default: `GetRectCenterX` horizontal world coordinate of the ping.
---@param y number default: `GetRectCenterY` vertical world coordinate of the ping.
---@param duration number default: `1`, limits: `[0,-)` duration of the ping in seconds.
---@param style pingStyle default: `MinimapPingStyleSimple`
---@param red number default: `100`, limits: `[0,255]` red color (mod 256)
---@param green number default: `100`, limits: `[0,255]` green color (mod 256)
---@param blue number default: `100`, limits: `[0,255]` blue color (mod 256)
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

--- 'Cinematic - Ping Minimap With Color'.
--- - The color values are (Red, Green, Blue). Warning pings are always red.
--- - There can only be 16 pings at a time.
---     - When a new one is created but there are already 16, the oldest will be deleted in favor of the new one.
---     - This includes user pings: user pings can be deleted by this function and user pings can overwrite scripted pings.
--- - "Flashy" pings have the same shape as user-generated pings.
---     - On default, they first feature an exclamation mark and a large circle growing and fading out
---     - Before going into a stable state where smaller circles are periodically emitted
--- growing and fading out like a pulse and there is a static exclamation mark in the center.
--- - Pings with (RGB) == (255,0,0) (mod 256) have a special shape, appearing as "attack" or "warning" pings.
---     - On default, if extraEffects is false, it is similar to "simple" pings but the rotating arrows are flying in from outside before getting attached to the circle.
---     - On default, if extraEffects is true, it additionally briefly shows an exclamation mark when the ping vanishes (bug?).
---
--- <br> "Ping minimap for `Player Group` at `Point` for `Duration` seconds, using a `Style` ping of color ("~Red,"%, `Green`%, `Blue`%)"
---@see PingMinimapEx
---@param whichForce force default: `GetPlayersAll`
---@param loc location default: `GetRectCenter`
---@param duration number default: `1`, limits: `[0,-)` duration of the ping in seconds.
---@param style pingStyle default: `MinimapPingStyleSimple`
---@param red number default: `100`, limits: `[0,100]`
---@param green number default: `100`, limits: `[0,100]`
---@param blue number default: `100`, limits: `[0,100]`
function PingMinimapLocForForceEx(whichForce, loc, duration, style, red, green, blue)
	PingMinimapForForceEx(whichForce, GetLocationX(loc), GetLocationY(loc), duration, style, red, green, blue)
end

-- ===========================================================================

--- 'Cinematic - Enable/Disable Boundary Tinting'.
--- <br> "`Enable/Disable` boundary tinting for `Player Group`"
---@see EnableWorldFogBoundary
---@param enable boolean default: `EnableDisableDisable`
---@param f force default: `GetPlayersAll`
function EnableWorldFogBoundaryBJ(enable, f)
	if (IsPlayerInForce(GetLocalPlayer(), f)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		EnableWorldFogBoundary(enable)
	end
end

-- ===========================================================================

--- 'Cinematic - Enable/Disable Occlusion'. When occlusion is enabled, trees that block vision of units become transparent.
--- <br> "`Enable/Disable` occlusion for `Player Group`"
---@see EnableOcclusion
---@param enable boolean default: `EnableDisableDisable`
---@param f force default: `GetPlayersAll`
function EnableOcclusionBJ(enable, f)
	if (IsPlayerInForce(GetLocalPlayer(), f)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.
		EnableOcclusion(enable)
	end
end
-- ***************************************************************************
--
-- *  Cinematic Transmission Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--  If cancelled, stop the sound and end the cinematic scene.
--
function CancelCineSceneBJ()
	StopSoundBJ(bj_cineSceneLastSound, true)
	EndCinematicScene()
end

-- ===========================================================================

--  Init a trigger to listen for END_CINEMATIC events and respond to them if
--  a cinematic scene is in progress.  For performance reasons, this should
--  only be called once a cinematic scene has been started, so that maps
--  lacking such scenes do not bother to register for these events.
--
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

--- 'Transmission From Unit-Type'. Replaces portrait with face of `portraitUnitId`
--- with `color` for `sceneDuration`, and displays `text` message from a `speakerTitle`.
--- Also plays the `soundHandle`.
--- <br>"Send transmission from a `portraitUnitId` unit-type with `color` named
--- `speakerTitle` and display `text` for `sceneDuration`. And play `soundHandle`."
---@see StartSound Play `soundHandle`
---@see SetCinematicScene Display portrait of `portraitUnitId` and `text` message for `sceneDuration`
---@param soundHandle sound
---@param portraitUnitId integer
---@param color playerColor
---@param speakerTitle string
---@param text string
---@param sceneDuration number
---@param voiceoverDuration number how long the portrait plays the speaking animation
function SetCinematicSceneBJ(soundHandle, portraitUnitId, color, speakerTitle, text, sceneDuration, voiceoverDuration)
	bj_cineSceneLastSound = soundHandle
	SetCinematicScene(portraitUnitId, color, speakerTitle, text, sceneDuration, voiceoverDuration)
	PlaySoundBJ(soundHandle)
end

-- ===========================================================================

---@param soundHandle sound
---@param timeType timeType
---@param timeVal number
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

--- The duration of 'No sound' is 5 seconds.
---@see bj_NOTHING_SOUND_DURATION
---@param soundHandle sound
---@param timeType timeType
---@param timeVal number
function WaitTransmissionDuration(soundHandle, timeType, timeVal)
	if (timeType == bj_TIMETYPE_SET) then
		--  If we have a static duration wait, just perform the wait.
		TriggerSleepAction(timeVal)

	elseif (soundHandle == nil) then
		--  If the sound does not exist, perform a default length wait.
		TriggerSleepAction(bj_NOTHING_SOUND_DURATION)

	elseif (timeType == bj_TIMETYPE_SUB) then
		--  If the transmission is cutting off the sound, wait for the sound to be mostly finished.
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

--- 'Transmission From Unit-Type'. Replaces portrait with face of `unitId`
--- with `color` for `duration`, and displays `message` from a `unitName`.
--- Also plays the `soundHandle`.
--- <br>"Send transmission from a `unitId` unit-type with `color` named `unitName`
--- at (x,y): play `soundHandle` and display `message`."
---@see SetCinematicScene Display portrait of `unitId` and `message` for `duration` + a hangtime:
---@see bj_TRANSMISSION_PORT_HANGTIME how long will the portrait hang on without talking animation
---@see StartSound Play `soundHandle`
---@see PingMinimap Ping the minimap at the point `(x,y)`
---@param unitId integer
---@param color playerColor
---@param x number
---@param y number
---@param soundHandle sound
---@param unitName string
---@param message string
---@param duration number
function DoTransmissionBasicsXYBJ(unitId, color, x, y, soundHandle, unitName, message, duration)
	SetCinematicSceneBJ(soundHandle, unitId, color, unitName, message, duration + bj_TRANSMISSION_PORT_HANGTIME, duration)

	if (unitId ~= 0) then
		PingMinimap(x, y, bj_TRANSMISSION_PING_TIME)
		-- call SetCameraQuickPosition(x, y)
	end
end

-- ===========================================================================

--- 'Transmission From Unit'. The duration of 'No sound' is 5 seconds.
--- <br>"Send transmission to `Player Group` from `Unit` named `Name`:
---      Play `Sound` and display `Message`.
---      Modify duration: `Method` `Time` seconds and `Wait/Don't Wait`."
---@see WaitTransmissionDuration Query duration of sound
---@see StartSound Play sound
---@see AttachSoundToUnit From the unit's position if possible
---@see SetCinematicScene Display text message for duration
---@see SetCinematicScene Display animating portrait for duration
---@see UnitAddIndicator Display a speech indicator for the unit
---@see PingMinimap Ping the minimap
---@see GetLastPlayedSound
---@see GetLastTransmissionDurationBJ
---@param toForce force
---@param whichUnit unit
---@param unitName string
---@param soundHandle sound
---@param message string
---@param timeType timeType
---@param timeVal number
---@param wait boolean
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
			DoTransmissionBasicsXYBJ(0, PLAYER_COLOR_RED, 0, 0, soundHandle, unitName, message, bj_lastTransmissionDuration)
		else
			DoTransmissionBasicsXYBJ(GetUnitTypeId(whichUnit), GetPlayerColor(GetOwningPlayer(whichUnit)), GetUnitX(whichUnit), GetUnitY(whichUnit), soundHandle, unitName, message, bj_lastTransmissionDuration)
			if ( not IsUnitHidden(whichUnit)) then
				UnitAddIndicator(whichUnit, bj_TRANSMISSION_IND_RED, bj_TRANSMISSION_IND_BLUE, bj_TRANSMISSION_IND_GREEN, bj_TRANSMISSION_IND_ALPHA)
			end
		end
	end

	if wait and (bj_lastTransmissionDuration > 0) then
		--  call TriggerSleepAction(bj_lastTransmissionDuration)
		WaitTransmissionDuration(soundHandle, timeType, timeVal)
	end

end

-- ===========================================================================

--- 'Cinematic - Play Dialogue from Speaker'.
--- <br> "Play Dialogue to `Player Group` from `Unit` with type `Unit-Type`. Play `Sound`. Modify duration: `Method` `Time` seconds and `Wait/Dont Wait`"
---@see GetLastPlayedSound
---@see GetLastTransmissionDurationBJ
---@param toForce force
---@param speaker unit
---@param speakerType integer
---@param soundHandle sound
---@param timeType timeType default: `AddSetToAdd`
---@param timeVal number default: `0`
---@param wait boolean default: `WaitDontWait`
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
		SetCinematicSceneBJ(soundHandle, speakerType, GetPlayerColor(GetOwningPlayer(speaker)), GetLocalizedString(GetDialogueSpeakerNameKey(soundHandle)), GetLocalizedString(GetDialogueTextKey(soundHandle)), bj_lastTransmissionDuration + bj_TRANSMISSION_PORT_HANGTIME, bj_lastTransmissionDuration)
	end

	if wait and (bj_lastTransmissionDuration > 0) then
		--  call TriggerSleepAction(bj_lastTransmissionDuration)
		WaitTransmissionDuration(soundHandle, timeType, timeVal)
	end

	return true
end

-- ===========================================================================

--- 'Cinematic - Play Dialogue from Unit-Type'.
--- <br> "Play Dialogue to `Player Group` from `Player` `Unit-Type` to the user interface at location `Point`. Play `Sound`. Modify duration: `Method` `Time` seconds and `Wait/Dont Wait`"
---@see GetLastPlayedSound
---@see GetLastTransmissionDurationBJ
---@param toForce force
---@param fromPlayer player
---@param speakerType integer
---@param loc location
---@param soundHandle sound
---@param timeType timeType default: `AddSetToAdd`
---@param timeVal number default: `0`
---@param wait boolean default: `WaitDontWait`
---@return boolean
function PlayDialogueFromSpeakerTypeEx(toForce, fromPlayer, speakerType, loc, soundHandle, timeType, timeVal, wait)
	TryInitCinematicBehaviorBJ()

	--  Ensure that the time value is non-negative.
	timeVal = RMaxBJ(timeVal, 0)

	bj_lastTransmissionDuration = GetTransmissionDuration(soundHandle, timeType, timeVal)
	bj_lastPlayedSound = soundHandle

	if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
		SetCinematicSceneBJ(soundHandle, speakerType, GetPlayerColor(fromPlayer), GetLocalizedString(GetDialogueSpeakerNameKey(soundHandle)), GetLocalizedString(GetDialogueTextKey(soundHandle)), bj_lastTransmissionDuration + bj_TRANSMISSION_PORT_HANGTIME, bj_lastTransmissionDuration)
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

--- 'Transmission From Unit-Type'. The duration of 'No sound' is 5 seconds.
--- <br>"Send transmission to `Player Group` from a `Player` `Unit-Type`
---      named `Name` at `Point`: Play `Sound` and display `Message`.
---      Modify duration: `Method` `Time` seconds and `Wait/Don't Wait`."
---@see WaitTransmissionDuration Query duration of sound
---@see StartSound Play sound
---@see SetCinematicScene Display text message for duration
---@see SetCinematicScene Display animating portrait for duration
---@see PingMinimap Ping the minimap
---@see GetLastPlayedSound
---@see GetLastTransmissionDurationBJ
---@param toForce force
---@param fromPlayer player
---@param unitId integer
---@param unitName string
---@param loc location
---@param soundHandle sound
---@param message string
---@param timeType timeType
---@param timeVal number
---@param wait boolean
function TransmissionFromUnitTypeWithNameBJ(toForce, fromPlayer, unitId, unitName, loc, soundHandle, message, timeType, timeVal, wait)
	TryInitCinematicBehaviorBJ()

	--  Ensure that the time value is non-negative.
	timeVal = RMaxBJ(timeVal, 0)

	bj_lastTransmissionDuration = GetTransmissionDuration(soundHandle, timeType, timeVal)
	bj_lastPlayedSound = soundHandle

	if (IsPlayerInForce(GetLocalPlayer(), toForce)) then
		--  Use only local code (no net traffic) within this block to avoid desyncs.

		DoTransmissionBasicsXYBJ(unitId, GetPlayerColor(fromPlayer), GetLocationX(loc), GetLocationY(loc), soundHandle, unitName, message, bj_lastTransmissionDuration)
	end

	if wait and (bj_lastTransmissionDuration > 0) then
		--  call TriggerSleepAction(bj_lastTransmissionDuration)
		WaitTransmissionDuration(soundHandle, timeType, timeVal)
	end

end

-- ===========================================================================

--- 'Cinematic - Last Transmission Length'. This is the length, in seconds, of the last used 'Cinematic - Transmission' action.
--- <br> "Length of last transmission"
---@see PlayDialogueFromSpeakerEx
---@see PlayDialogueFromSpeakerTypeEx
---@see TransmissionFromUnitWithNameBJ
---@see TransmissionFromUnitTypeWithNameBJ
---@return number
function GetLastTransmissionDurationBJ()
	return bj_lastTransmissionDuration
end

-- ===========================================================================

--- 'Cinematic - Subtitle Display Override'. Turning this on will cause transmission text to be
--- displayed on the screen even if the user normally has subtitles turned off.
--- <br>"Turn subtitle display override `On/Off`."
---@see ForceCinematicSubtitles
---@param flag boolean default: `OnOffOn`
function ForceCinematicSubtitlesBJ(flag)
	ForceCinematicSubtitles(flag)
end
-- ***************************************************************************
--
-- *  Cinematic Mode Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Cinematic - Cinematic Mode (Timed)'.
--- Makes many common UI settings changes at once, for use when beginning and
--- ending cinematic sequences.  Note that some affects apply to all players,
--- such as game speed. This is unavoidable.
--- <br> "Turn cinematic mode `On/Off` for `Player Group` over `Time` seconds"
---@see ClearTextMessages Clear the screen of text messages
---@see ShowInterface Hide interface UI (letterbox mode)
---@see SetCinematicAudio (presumably) Hide game messages (ally under attack, etc.)
---@see EnableUserControl Disable user control
---@see EnableOcclusion Disable occlusion
---@see SetGameSpeed Set game speed to Normal (for all players)
---@see MAP_LOCK_SPEED Lock game speed (for all players)
---@see FogMaskEnable Disable black mask (for all players)
---@see FogEnable Disable fog of war (for all players)
---@see EnableWorldFogBoundary Disable world boundary fog (for all players)
---@see SetCineModeVolumeGroupsBJ Dim non-speech sound channels
---@see VolumeGroupReset Restore speech sound channels (when exiting cineMode)
---@see EndThematicMusic End any outstanding music themes (when exiting cineMode)
---@see SetRandomSeed Fix the random seed to a set value
---@see CameraResetSmoothingFactorBJ Reset the camera smoothing factor (when exiting cineMode)
---@see EnableDawnDusk Disable sounds of Dawn/Dusk transition (wolf/rooster)
---@param cineMode boolean default: `true`
---@param forForce force default: `GetPlayersAll()`
---@param interfaceFadeTime number default: `0.2` for `ShowInterface`
function CinematicModeExBJ(cineMode, forForce, interfaceFadeTime)
	--  If the game hasn't started yet, perform interface fades immediately
	if ( not bj_gameStarted) then
		interfaceFadeTime = 0
	end

	if (cineMode) then
		--  Save the UI state so that we can restore it later.
		if ( not bj_cineModeAlreadyIn) then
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

--- 'Cinematic - Cinematic Mode'. <br> "Turn cinematic mode `On/Off` for `Player Group`"
--- Makes many common UI settings changes at once, for use when beginning and
--- ending cinematic sequences. Note that some affects apply to all players,
--- such as game speed. This is unavoidable.
--- <br>"Turn cinematic mode `On/Off` for `Player Group`."
---@see CinematicModeExBJ
---@see ClearTextMessages Clear the screen of text messages
---@see ShowInterface Hide interface UI (letterbox mode)
---@see bj_CINEMODE_INTERFACEFADE UI fade time
---@see SetCinematicAudio (presumably) Hide game messages (ally under attack, etc.)
---@see EnableUserControl Disable user control
---@see EnableOcclusion Disable occlusion
---@see SetGameSpeed Set game speed to Normal (for all players)
---@see MAP_LOCK_SPEED Lock game speed (for all players)
---@see FogMaskEnable Disable black mask (for all players)
---@see FogEnable Disable fog of war (for all players)
---@see EnableWorldFogBoundary Disable world boundary fog (for all players)
---@see SetCineModeVolumeGroupsBJ Dim non-speech sound channels
---@see VolumeGroupReset Restore speech sound channels (when exiting cineMode)
---@see EndThematicMusic End any outstanding music themes (when exiting cineMode)
---@see SetRandomSeed Fix the random seed to a set value
---@see CameraResetSmoothingFactorBJ Reset the camera smoothing factor (when exiting cineMode)
---@see EnableDawnDusk Disable sounds of Dawn/Dusk transition (wolf/rooster)
---@param cineMode boolean default: `true`
---@param forForce force default: `GetPlayersAll()`
function CinematicModeBJ(cineMode, forForce)
	CinematicModeExBJ(cineMode, forForce, bj_CINEMODE_INTERFACEFADE)
end
-- ***************************************************************************
--
-- *  Cinematic Filter Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--- 'Cinematic - Show/Hide Filter'. <br> "`Show/Hide` filter"
---@see CinematicFadeBJ
---@see DisplayCineFilter
---@param flag boolean default: `false`
function DisplayCineFilterBJ(flag)
	DisplayCineFilter(flag)
end

-- ===========================================================================

--- 'Cinematic - Fade Filter'. The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- <br> "Fade from `Start` to `End` over `Duration` seconds using texture `Texture`
--- and color (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see CinematicFadeBJ
---@see EnableUserUI
---@see SetCineFilterTexture
---@see SetCineFilterBlendMode
---@see SetCineFilterTexMapFlags
---@see SetCineFilterStartUV
---@see SetCineFilterEndUV
---@see SetCineFilterStartColor
---@see SetCineFilterEndColor
---@see SetCineFilterDuration
---@see DisplayCineFilter
---@param red number default: `0`, limits: `[0,100]`
---@param green number default: `0`, limits: `[0,100]`
---@param blue number default: `0`, limits: `[0,100]`
---@param duration number default: `2`, limits: `[0,-)`
---@param tex cineFilterTexture default: `CineFilterTextureWhite`
---@param startTrans number default: `0`, limits: `[0,100]`
---@param endTrans number default: `0`, limits: `[0,100]`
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
	SetCineFilterStartColor(PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - startTrans))
	SetCineFilterEndColor(PercentTo255(red), PercentTo255(green), PercentTo255(blue), PercentTo255(100.0 - endTrans))
	SetCineFilterDuration(duration)
	DisplayCineFilter(true)
end

-- ===========================================================================

---@see FinishCinematicFadeAfterBJ
function FinishCinematicFadeBJ()
	DestroyTimer(bj_cineFadeFinishTimer)
	bj_cineFadeFinishTimer = nil
	DisplayCineFilter(false)
	EnableUserUI(true)
end

-- ===========================================================================

---@see CinematicFadeBJ
---@see FinishCinematicFadeBJ
---@param duration number
function FinishCinematicFadeAfterBJ(duration)
	--  Create a timer to end the cinematic fade.
	bj_cineFadeFinishTimer = CreateTimer()
	TimerStart(bj_cineFadeFinishTimer, duration, false, FinishCinematicFadeBJ)
end

-- ===========================================================================

function ContinueCinematicFadeBJ()
	DestroyTimer(bj_cineFadeContinueTimer)
	bj_cineFadeContinueTimer = nil
	CinematicFadeCommonBJ(bj_cineFadeContinueRed, bj_cineFadeContinueGreen, bj_cineFadeContinueBlue, bj_cineFadeContinueDuration, bj_cineFadeContinueTex, bj_cineFadeContinueTrans, 100)
end

-- ===========================================================================

---@see CinematicFadeBJ
---@see ContinueCinematicFadeBJ
---@param duration number default: `2`, limits: `[0,-)`
---@param red number default: `0`, limits: `[0,100]`
---@param green number default: `0`, limits: `[0,100]`
---@param blue number default: `0`, limits: `[0,100]`
---@param trans number default: `0`, limits: `[0,100]`
---@param tex cineFilterTexture default: `White_Mask.blp`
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

---@see FinishCinematicFadeAfterBJ
---@see ContinueCinematicFadeAfterBJ
function AbortCinematicFadeBJ()
	if (bj_cineFadeContinueTimer ~= nil) then
		DestroyTimer(bj_cineFadeContinueTimer)
	end

	if (bj_cineFadeFinishTimer ~= nil) then
		DestroyTimer(bj_cineFadeFinishTimer)
	end
end

-- ===========================================================================

--- 'Cinematic - Fade Filter'. The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- <br> "`Fade Type` over `Duration` seconds using texture `Texture`
--- and color (`Red`%, `Green`%, `Blue`%) with `Transparency`% transparency"
---@see CinematicFilterGenericBJ an advanced alternative
---@see CinematicFadeCommonBJ
---@see FinishCinematicFadeAfterBJ
---@see ContinueCinematicFadeAfterBJ
---@param fadetype fadeType default: `bj_CINEFADETYPE_FADEOUTIN`
---@param duration number default: `2`, limits: `[0,-)`
---@param tex cineFilterTexture default: `White_Mask.blp`
---@param red number default: `0`, limits: `[0,100]`
---@param green number default: `0`, limits: `[0,100]`
---@param blue number default: `0`, limits: `[0,100]`
---@param trans number default: `0`, limits: `[0,100]`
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

--- 'Cinematic - Advanced Filter'. The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- <br> "Apply a filter over `Duration` seconds using `Blending Method` on texture `Texture`,
--- starting with color (`Red`%, `Green`%, `Blue`%) and `Transparency`% transparency
--- and ending with color (`Red`%, `Green`%, `Blue`%) and `Transparency`% transparency."
---@see CinematicFadeBJ
---@param duration number default: `2`
---@param bmode blendMode default: `BLEND_MODE_BLEND`
---@param tex cineFilterTexture default: `White_Mask.blp`
---@param red0 number default: `100`, limits: `[0,100]`
---@param green0 number default: `100`, limits: `[0,100]`
---@param blue0 number default: `100`, limits: `[0,100]`
---@param trans0 number default: `100`, limits: `[0,100]`
---@param red1 number default: `0`, limits: `[0,100]`
---@param green1 number default: `0`, limits: `[0,100]`
---@param blue1 number default: `0`, limits: `[0,100]`
---@param trans1 number default: `0`, limits: `[0,100]`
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
--
-- *  Rescuable Unit Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

--  Rescues a unit for a player.  This performs the default rescue behavior,
--  including a rescue sound, flashing selection circle, ownership change,
--  and optionally a unit color change.
---@param whichUnit unit
---@param rescuer player
---@param changeColor boolean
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

--  Attempt to init triggers for default rescue behavior.  For performance
--  reasons, this should only be attempted if a player is set to Rescuable,
--  or if a specific unit is thus flagged.
--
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

--  Determines whether or not rescued units automatically change color upon
--  being rescued.
---@param changeColor boolean
function SetRescueUnitColorChangeBJ(changeColor)
	bj_rescueChangeColorUnit = changeColor
end

-- ===========================================================================

--  Determines whether or not rescued buildings automatically change color
--  upon being rescued.
---@param changeColor boolean
function SetRescueBuildingColorChangeBJ(changeColor)
	bj_rescueChangeColorBldg = changeColor
end

-- ===========================================================================

function MakeUnitRescuableToForceBJEnum()
	TryInitRescuableTriggersBJ()
	SetUnitRescuable(bj_makeUnitRescuableUnit, GetEnumPlayer(), bj_makeUnitRescuableFlag)
end

-- ===========================================================================

--- 'Unit - Make Rescuable'. <br> "Make `Unit` `Rescuable/Unrescuable` by `Player Group`"
---@see SetUnitRescuable
---@param whichUnit unit
---@param isRescuable boolean default: `RescuableOptionRescuable`
---@param whichForce force default: `Force(0)`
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
--
-- *  Research and Upgrade Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param techid integer
---@param levels integer
---@param whichPlayer player
function SetPlayerTechResearchedSwap(techid, levels, whichPlayer)
	SetPlayerTechResearched(whichPlayer, techid, levels)
end

-- ===========================================================================

---@param techid integer
---@param maximum integer
---@param whichPlayer player
function SetPlayerTechMaxAllowedSwap(techid, maximum, whichPlayer)
	SetPlayerTechMaxAllowed(whichPlayer, techid, maximum)
end

-- ===========================================================================

---@param maximum integer
---@param whichPlayer player
function SetPlayerMaxHeroesAllowed(maximum, whichPlayer)
	SetPlayerTechMaxAllowed(whichPlayer, FourCC('HERO'), maximum)
end

-- ===========================================================================

--- 'Player - Current Research Level'. Returns 0 or 1 for simple tech, or 0..3 for three-stage upgrades.
--- <br> "Current research level of `Tech` for `Player`"
---@see GetPlayerTechCount
---@param techid integer FourCC of the tech
---@param whichPlayer player default: `Player(0)`
---@return integer techCount
function GetPlayerTechCountSimple(techid, whichPlayer)
	return GetPlayerTechCount(whichPlayer, techid, true)
end

-- ===========================================================================

--- 'Player - Max Research Level'. Returns 0 or 1 for simple tech, or 0..3 for three-stage upgrades.
--- <br> "Max research level of `Tech` for `Player`"
---@see GetPlayerTechMaxAllowed
---@param techid integer FourCC of the tech
---@param whichPlayer player default: `Player(0)`
---@return integer maxTechLevel
function GetPlayerTechMaxAllowedSwap(techid, whichPlayer)
	return GetPlayerTechMaxAllowed(whichPlayer, techid)
end

-- ===========================================================================

---@param avail boolean
---@param abilid integer
---@param whichPlayer player
function SetPlayerAbilityAvailableBJ(avail, abilid, whichPlayer)
	SetPlayerAbilityAvailable(whichPlayer, abilid, avail)
end
-- ***************************************************************************
--
-- *  Campaign Utility Functions
--
-- ***************************************************************************
---@param campaignNumber campIndex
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
	else
		--  Unrecognized campaign - ignore the request
	end
end

-- ===========================================================================

--  Converts a single campaign mission designation into campaign and mission
--  numbers.  The 1000's digit is considered the campaign index, and the 1's
--  digit is considered the mission index within that campaign.  This is done
--  so that the trigger for this can use a single drop-down to list all of
--  the campaign missions.
---@param available boolean
---@param missionIndex integer
function SetMissionAvailableBJ(available, missionIndex)
	local campaignNumber = missionIndex / 1000
	local missionNumber = missionIndex - campaignNumber * 1000

	SetMissionAvailable(campaignNumber, missionNumber, available)
end

-- ===========================================================================

---@param available boolean
---@param campaignNumber integer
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
	else
		campaignOffset = campaignNumber
	end

	SetCampaignAvailable(campaignOffset, available)
	SetCampaignMenuRaceBJ(campaignNumber)
	ForceCampaignSelectScreen()
end

-- ===========================================================================

---@param available boolean
---@param cinematicIndex cineIndex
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
	else
		--  Unrecognized cinematic - ignore the request.
	end
end

-- ===========================================================================

--- 'Game Cache - Create Game Cache'.
--- A game cache allows you to store data between maps, or between games on a given map.
--- If the specified file does not exist, it will be created.
--- <br> "Create a game cache from `Filename`"
---@see InitGameCache
---@see GetLastCreatedGameCacheBJ
---@param campaignFile string default: `"MapName.w3v"`
---@return gamecache
function InitGameCacheBJ(campaignFile)
	bj_lastCreatedGameCache = InitGameCache(campaignFile)
	return bj_lastCreatedGameCache
end

-- ===========================================================================

---@param cache gamecache
---@return boolean
function SaveGameCacheBJ(cache)
	return SaveGameCache(cache)
end

-- ===========================================================================

--- 'Last - Last Created Game Cache'. This is the last game cache created via a 'Game Cache - Create Game Cache' trigger action.
--- <br> "Last created game cache"
---@see InitGameCacheBJ
---@return gamecache
function GetLastCreatedGameCacheBJ()
	return bj_lastCreatedGameCache
end

-- ===========================================================================

--- 'Hashtable - Create Hashtable'. A hashtable allows you to store data.
--- <br> "Create a hashtable"
---@see InitHashtable
---@see GetLastCreatedHashtableBJ
---@return hashtable
function InitHashtableBJ()
	bj_lastCreatedHashtable = InitHashtable()
	return bj_lastCreatedHashtable
end

-- ===========================================================================

--- 'Last - Last Created Hashtable'. This is the last hashtable created via a 'Hashtable - Create Hashtable' trigger action.
--- <br> "Last created hashtable"
---@see InitHashtableBJ
---@return hashtable
function GetLastCreatedHashtableBJ()
	return bj_lastCreatedHashtable
end

-- ===========================================================================

---@param value number
---@param key string
---@param missionKey string
---@param cache gamecache
function StoreRealBJ(value, key, missionKey, cache)
	StoreReal(cache, missionKey, key, value)
end

-- ===========================================================================

---@param value integer
---@param key string
---@param missionKey string
---@param cache gamecache
function StoreIntegerBJ(value, key, missionKey, cache)
	StoreInteger(cache, missionKey, key, value)
end

-- ===========================================================================

---@param value boolean
---@param key string
---@param missionKey string
---@param cache gamecache
function StoreBooleanBJ(value, key, missionKey, cache)
	StoreBoolean(cache, missionKey, key, value)
end

-- ===========================================================================

---@param value string
---@param key string
---@param missionKey string
---@param cache gamecache
---@return boolean
function StoreStringBJ(value, key, missionKey, cache)
	return StoreString(cache, missionKey, key, value)
end

-- ===========================================================================

---@param whichUnit unit
---@param key string
---@param missionKey string
---@param cache gamecache
---@return boolean
function StoreUnitBJ(whichUnit, key, missionKey, cache)
	return StoreUnit(cache, missionKey, key, whichUnit)
end

-- ===========================================================================

---@param value number
---@param key integer
---@param missionKey integer
---@param table hashtable
function SaveRealBJ(value, key, missionKey, table)
	SaveReal(table, missionKey, key, value)
end

-- ===========================================================================

---@param value integer
---@param key integer
---@param missionKey integer
---@param table hashtable
function SaveIntegerBJ(value, key, missionKey, table)
	SaveInteger(table, missionKey, key, value)
end

-- ===========================================================================

---@param value boolean
---@param key integer
---@param missionKey integer
---@param table hashtable
function SaveBooleanBJ(value, key, missionKey, table)
	SaveBoolean(table, missionKey, key, value)
end

-- ===========================================================================

---@param value string
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveStringBJ(value, key, missionKey, table)
	return SaveStr(table, missionKey, key, value)
end

-- ===========================================================================

---@param whichPlayer player
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SavePlayerHandleBJ(whichPlayer, key, missionKey, table)
	return SavePlayerHandle(table, missionKey, key, whichPlayer)
end

-- ===========================================================================

---@param whichWidget widget
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveWidgetHandleBJ(whichWidget, key, missionKey, table)
	return SaveWidgetHandle(table, missionKey, key, whichWidget)
end

-- ===========================================================================

---@param whichDestructable destructable
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveDestructableHandleBJ(whichDestructable, key, missionKey, table)
	return SaveDestructableHandle(table, missionKey, key, whichDestructable)
end

-- ===========================================================================

---@param whichItem item
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveItemHandleBJ(whichItem, key, missionKey, table)
	return SaveItemHandle(table, missionKey, key, whichItem)
end

-- ===========================================================================

---@param whichUnit unit
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveUnitHandleBJ(whichUnit, key, missionKey, table)
	return SaveUnitHandle(table, missionKey, key, whichUnit)
end

-- ===========================================================================

---@param whichAbility ability
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveAbilityHandleBJ(whichAbility, key, missionKey, table)
	return SaveAbilityHandle(table, missionKey, key, whichAbility)
end

-- ===========================================================================

---@param whichTimer timer
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveTimerHandleBJ(whichTimer, key, missionKey, table)
	return SaveTimerHandle(table, missionKey, key, whichTimer)
end

-- ===========================================================================

---@param whichTrigger trigger
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveTriggerHandleBJ(whichTrigger, key, missionKey, table)
	return SaveTriggerHandle(table, missionKey, key, whichTrigger)
end

-- ===========================================================================

---@param whichTriggercondition triggercondition
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveTriggerConditionHandleBJ(whichTriggercondition, key, missionKey, table)
	return SaveTriggerConditionHandle(table, missionKey, key, whichTriggercondition)
end

-- ===========================================================================

---@param whichTriggeraction triggeraction
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveTriggerActionHandleBJ(whichTriggeraction, key, missionKey, table)
	return SaveTriggerActionHandle(table, missionKey, key, whichTriggeraction)
end

-- ===========================================================================

---@param whichEvent event
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveTriggerEventHandleBJ(whichEvent, key, missionKey, table)
	return SaveTriggerEventHandle(table, missionKey, key, whichEvent)
end

-- ===========================================================================

---@param whichForce force
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveForceHandleBJ(whichForce, key, missionKey, table)
	return SaveForceHandle(table, missionKey, key, whichForce)
end

-- ===========================================================================

---@param whichGroup group
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveGroupHandleBJ(whichGroup, key, missionKey, table)
	return SaveGroupHandle(table, missionKey, key, whichGroup)
end

-- ===========================================================================

---@param whichLocation location
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveLocationHandleBJ(whichLocation, key, missionKey, table)
	return SaveLocationHandle(table, missionKey, key, whichLocation)
end

-- ===========================================================================

---@param whichRect rect
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveRectHandleBJ(whichRect, key, missionKey, table)
	return SaveRectHandle(table, missionKey, key, whichRect)
end

-- ===========================================================================

---@param whichBoolexpr boolexpr
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveBooleanExprHandleBJ(whichBoolexpr, key, missionKey, table)
	return SaveBooleanExprHandle(table, missionKey, key, whichBoolexpr)
end

-- ===========================================================================

---@param whichSound sound
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveSoundHandleBJ(whichSound, key, missionKey, table)
	return SaveSoundHandle(table, missionKey, key, whichSound)
end

-- ===========================================================================

---@param whichEffect effect
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveEffectHandleBJ(whichEffect, key, missionKey, table)
	return SaveEffectHandle(table, missionKey, key, whichEffect)
end

-- ===========================================================================

---@param whichUnitpool unitpool
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveUnitPoolHandleBJ(whichUnitpool, key, missionKey, table)
	return SaveUnitPoolHandle(table, missionKey, key, whichUnitpool)
end

-- ===========================================================================

---@param whichItempool itempool
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveItemPoolHandleBJ(whichItempool, key, missionKey, table)
	return SaveItemPoolHandle(table, missionKey, key, whichItempool)
end

-- ===========================================================================

---@param whichQuest quest
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveQuestHandleBJ(whichQuest, key, missionKey, table)
	return SaveQuestHandle(table, missionKey, key, whichQuest)
end

-- ===========================================================================

---@param whichQuestitem questitem
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveQuestItemHandleBJ(whichQuestitem, key, missionKey, table)
	return SaveQuestItemHandle(table, missionKey, key, whichQuestitem)
end

-- ===========================================================================

---@param whichDefeatcondition defeatcondition
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveDefeatConditionHandleBJ(whichDefeatcondition, key, missionKey, table)
	return SaveDefeatConditionHandle(table, missionKey, key, whichDefeatcondition)
end

-- ===========================================================================

---@param whichTimerdialog timerdialog
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveTimerDialogHandleBJ(whichTimerdialog, key, missionKey, table)
	return SaveTimerDialogHandle(table, missionKey, key, whichTimerdialog)
end

-- ===========================================================================

---@param whichLeaderboard leaderboard
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveLeaderboardHandleBJ(whichLeaderboard, key, missionKey, table)
	return SaveLeaderboardHandle(table, missionKey, key, whichLeaderboard)
end

-- ===========================================================================

---@param whichMultiboard multiboard
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveMultiboardHandleBJ(whichMultiboard, key, missionKey, table)
	return SaveMultiboardHandle(table, missionKey, key, whichMultiboard)
end

-- ===========================================================================

---@param whichMultiboarditem multiboarditem
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveMultiboardItemHandleBJ(whichMultiboarditem, key, missionKey, table)
	return SaveMultiboardItemHandle(table, missionKey, key, whichMultiboarditem)
end

-- ===========================================================================

---@param whichTrackable trackable
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveTrackableHandleBJ(whichTrackable, key, missionKey, table)
	return SaveTrackableHandle(table, missionKey, key, whichTrackable)
end

-- ===========================================================================

---@param whichDialog dialog
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveDialogHandleBJ(whichDialog, key, missionKey, table)
	return SaveDialogHandle(table, missionKey, key, whichDialog)
end

-- ===========================================================================

---@param whichButton button
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveButtonHandleBJ(whichButton, key, missionKey, table)
	return SaveButtonHandle(table, missionKey, key, whichButton)
end

-- ===========================================================================

---@param whichTexttag texttag
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveTextTagHandleBJ(whichTexttag, key, missionKey, table)
	return SaveTextTagHandle(table, missionKey, key, whichTexttag)
end

-- ===========================================================================

---@param whichLightning lightning
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveLightningHandleBJ(whichLightning, key, missionKey, table)
	return SaveLightningHandle(table, missionKey, key, whichLightning)
end

-- ===========================================================================

---@param whichImage image
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveImageHandleBJ(whichImage, key, missionKey, table)
	return SaveImageHandle(table, missionKey, key, whichImage)
end

-- ===========================================================================

---@param whichUbersplat ubersplat
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveUbersplatHandleBJ(whichUbersplat, key, missionKey, table)
	return SaveUbersplatHandle(table, missionKey, key, whichUbersplat)
end

-- ===========================================================================

---@param whichRegion region
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveRegionHandleBJ(whichRegion, key, missionKey, table)
	return SaveRegionHandle(table, missionKey, key, whichRegion)
end

-- ===========================================================================

---@param whichFogState fogState
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveFogStateHandleBJ(whichFogState, key, missionKey, table)
	return SaveFogStateHandle(table, missionKey, key, whichFogState)
end

-- ===========================================================================

---@param whichFogModifier fogmodifier
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveFogModifierHandleBJ(whichFogModifier, key, missionKey, table)
	return SaveFogModifierHandle(table, missionKey, key, whichFogModifier)
end

-- ===========================================================================

---@param whichAgent agent
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveAgentHandleBJ(whichAgent, key, missionKey, table)
	return SaveAgentHandle(table, missionKey, key, whichAgent)
end

-- ===========================================================================

---@param whichHashtable hashtable
---@param key integer
---@param missionKey integer
---@param table hashtable
---@return boolean
function SaveHashtableHandleBJ(whichHashtable, key, missionKey, table)
	return SaveHashtableHandle(table, missionKey, key, whichHashtable)
end

-- ===========================================================================

--- 'Game Cache - Load Real Value'. <br> "Load `Label` of `Category` from `Game Cache`"
---@see GetStoredReal
---@param key string
---@param missionKey string default: `"Category"`
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@return number value default: `0` if the label is not found.
function GetStoredRealBJ(key, missionKey, cache)
	-- call SyncStoredReal(cache, missionKey, key)
	return GetStoredReal(cache, missionKey, key)
end

-- ===========================================================================

--- 'Game Cache - Load Integer Value'. <br> "Load `Label` of `Category` from `Game Cache`"
---@see GetStoredInteger
---@param key string
---@param missionKey string default: `"Category"`
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@return integer value default: `0` if the label is not found.
function GetStoredIntegerBJ(key, missionKey, cache)
	-- call SyncStoredInteger(cache, missionKey, key)
	return GetStoredInteger(cache, missionKey, key)
end

-- ===========================================================================

--- 'Game Cache - Load Boolean Value'. <br> "Load `Label` of `Category` from `Game Cache`"
---@see GetStoredBoolean
---@param key string
---@param missionKey string default: `"Category"`
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@return boolean value default: `false` if the label is not found.
function GetStoredBooleanBJ(key, missionKey, cache)
	-- call SyncStoredBoolean(cache, missionKey, key)
	return GetStoredBoolean(cache, missionKey, key)
end

-- ===========================================================================

--- 'Game Cache - Load String Value'. <br> "Load `Label` of `Category` from `Game Cache`"
---@see GetStoredString
---@param key string
---@param missionKey string default: `"Category"`
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@return string value default: `an empty string` if the label is not found.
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

--- 'Hashtable - Load Real Value (hashtable)'. <br> "Load `Value` of `Value` from `Hashtable`."
---@see LoadReal
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return number value default: `0` if the label is not found.
function LoadRealBJ(key, missionKey, table)
	-- call SyncStoredReal(table, missionKey, key)
	return LoadReal(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Integer Value (hashtable)'. <br> "Load `Value` of `Value` from `Hashtable`."
---@see LoadInteger
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return integer value default: `0` if the label is not found.
function LoadIntegerBJ(key, missionKey, table)
	-- call SyncStoredInteger(table, missionKey, key)
	return LoadInteger(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Boolean Value (hashtable)'. <br> "Load `Value` of `Value` from `Hashtable`."
---@see LoadBoolean
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return boolean value default: `False` if the label is not found.
function LoadBooleanBJ(key, missionKey, table)
	-- call SyncStoredBoolean(table, missionKey, key)
	return LoadBoolean(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load String Value (hashtable)'. <br> "Load `Value` of `Value` from `Hashtable`."
---@see LoadStr
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return string value default: `an empty string` if the label is not found.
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

--- 'Hashtable - Load Player Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadPlayerHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return player value default: `NULL` if the label is not found.
function LoadPlayerHandleBJ(key, missionKey, table)
	return LoadPlayerHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Widget Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadWidgetHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return widget value default: `NULL` if the label is not found.
function LoadWidgetHandleBJ(key, missionKey, table)
	return LoadWidgetHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Destructable Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadDestructableHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return destructable value default: `NULL` if the label is not found.
function LoadDestructableHandleBJ(key, missionKey, table)
	return LoadDestructableHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Item Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadItemHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return item value default: `NULL` if the label is not found.
function LoadItemHandleBJ(key, missionKey, table)
	return LoadItemHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Unit Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadUnitHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return unit value default: `NULL` if the label is not found.
function LoadUnitHandleBJ(key, missionKey, table)
	return LoadUnitHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Ability Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadAbilityHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return ability value default: `NULL` if the label is not found.
function LoadAbilityHandleBJ(key, missionKey, table)
	return LoadAbilityHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Timer Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadTimerHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return timer value default: `NULL` if the label is not found.
function LoadTimerHandleBJ(key, missionKey, table)
	return LoadTimerHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Trigger Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadTriggerHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return trigger value default: `NULL` if the label is not found.
function LoadTriggerHandleBJ(key, missionKey, table)
	return LoadTriggerHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Triggercondition Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadTriggerConditionHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return triggercondition value default: `NULL` if the label is not found.
function LoadTriggerConditionHandleBJ(key, missionKey, table)
	return LoadTriggerConditionHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Triggeraction Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadTriggerActionHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return triggeraction value default: `NULL` if the label is not found.
function LoadTriggerActionHandleBJ(key, missionKey, table)
	return LoadTriggerActionHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Eventid Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadTriggerEventHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return event value default: `NULL` if the label is not found.
function LoadTriggerEventHandleBJ(key, missionKey, table)
	return LoadTriggerEventHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Force Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadForceHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return force value default: `NULL` if the label is not found.
function LoadForceHandleBJ(key, missionKey, table)
	return LoadForceHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Group Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadGroupHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return group value default: `NULL` if the label is not found.
function LoadGroupHandleBJ(key, missionKey, table)
	return LoadGroupHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Location Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadLocationHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return location value default: `NULL` if the label is not found.
function LoadLocationHandleBJ(key, missionKey, table)
	return LoadLocationHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Rect Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadRectHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return rect value default: `NULL` if the label is not found.
function LoadRectHandleBJ(key, missionKey, table)
	return LoadRectHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Boolexpr Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadBooleanExprHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return boolexpr value default: `NULL` if the label is not found.
function LoadBooleanExprHandleBJ(key, missionKey, table)
	return LoadBooleanExprHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Sound Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadSoundHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return sound value default: `NULL` if the label is not found.
function LoadSoundHandleBJ(key, missionKey, table)
	return LoadSoundHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Effect Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadEffectHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return effect value default: `NULL` if the label is not found.
function LoadEffectHandleBJ(key, missionKey, table)
	return LoadEffectHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Unitpool Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadUnitPoolHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return unitpool value default: `NULL` if the label is not found.
function LoadUnitPoolHandleBJ(key, missionKey, table)
	return LoadUnitPoolHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Itempool Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadItemPoolHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return itempool value default: `NULL` if the label is not found.
function LoadItemPoolHandleBJ(key, missionKey, table)
	return LoadItemPoolHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Quest Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadQuestHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return quest value default: `NULL` if the label is not found.
function LoadQuestHandleBJ(key, missionKey, table)
	return LoadQuestHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Questitem Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadQuestItemHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return questitem value default: `NULL` if the label is not found.
function LoadQuestItemHandleBJ(key, missionKey, table)
	return LoadQuestItemHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Defeatcondition Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadDefeatConditionHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return defeatcondition value default: `NULL` if the label is not found.
function LoadDefeatConditionHandleBJ(key, missionKey, table)
	return LoadDefeatConditionHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Timerdialog Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadTimerDialogHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return timerdialog value default: `NULL` if the label is not found.
function LoadTimerDialogHandleBJ(key, missionKey, table)
	return LoadTimerDialogHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Leaderboard Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadLeaderboardHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return leaderboard value default: `NULL` if the label is not found.
function LoadLeaderboardHandleBJ(key, missionKey, table)
	return LoadLeaderboardHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Multiboard Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadMultiboardHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return multiboard value default: `NULL` if the label is not found.
function LoadMultiboardHandleBJ(key, missionKey, table)
	return LoadMultiboardHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Multiboarditem Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadMultiboardItemHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return multiboarditem value default: `NULL` if the label is not found.
function LoadMultiboardItemHandleBJ(key, missionKey, table)
	return LoadMultiboardItemHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Trackable Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadTrackableHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return trackable value default: `NULL` if the label is not found.
function LoadTrackableHandleBJ(key, missionKey, table)
	return LoadTrackableHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Dialog Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadDialogHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return dialog value default: `NULL` if the label is not found.
function LoadDialogHandleBJ(key, missionKey, table)
	return LoadDialogHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Button Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadButtonHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return button value default: `NULL` if the label is not found.
function LoadButtonHandleBJ(key, missionKey, table)
	return LoadButtonHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Texttag Handle'. <br> "Load `Value` of `Value` in `Hashtable`"
---@see LoadTextTagHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return texttag value default: `N
function LoadTextTagHandleBJ(key, missionKey, table)
	return LoadTextTagHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Lightning Handle'` if the label is not found. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadLightningHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return lightning value default: `NULL` if the label is not found.
function LoadLightningHandleBJ(key, missionKey, table)
	return LoadLightningHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Image Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadImageHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return image value default: `NULL` if the label is not found.
function LoadImageHandleBJ(key, missionKey, table)
	return LoadImageHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Ubersplat Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadUbersplatHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return ubersplat value default: `NULL` if the label is not found.
function LoadUbersplatHandleBJ(key, missionKey, table)
	return LoadUbersplatHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Region Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadRegionHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return region value default: `NULL` if the label is not found.
function LoadRegionHandleBJ(key, missionKey, table)
	return LoadRegionHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Fogstate Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadFogStateHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return fogState value default: `NULL` if the label is not found.
function LoadFogStateHandleBJ(key, missionKey, table)
	return LoadFogStateHandle(table, missionKey, key)
end

-- ===========================================================================

--- 'Hashtable - Load Fogmodifier Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@see LoadFogModifierHandle
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return fogmodifier value default: `NULL` if the label is not found.
function LoadFogModifierHandleBJ(key, missionKey, table)
	return LoadFogModifierHandle(table, missionKey, key)
end

-- ===========================================================================

---@param key integer
---@param missionKey integer
---@param table hashtable
---@return hashtable
function LoadHashtableHandleBJ(key, missionKey, table)
	return LoadHashtableHandle(table, missionKey, key)
end

-- ===========================================================================

---@param key string
---@param missionKey string
---@param cache gamecache
---@param forWhichPlayer player
---@param loc location
---@param facing number
---@return unit
function RestoreUnitLocFacingAngleBJ(key, missionKey, cache, forWhichPlayer, loc, facing)
	-- call SyncStoredUnit(cache, missionKey, key)
	bj_lastLoadedUnit = RestoreUnit(cache, missionKey, key, forWhichPlayer, GetLocationX(loc), GetLocationY(loc), facing)
	return bj_lastLoadedUnit
end

-- ===========================================================================

---@param key string
---@param missionKey string
---@param cache gamecache
---@param forWhichPlayer player
---@param loc location
---@param lookAt location
---@return unit
function RestoreUnitLocFacingPointBJ(key, missionKey, cache, forWhichPlayer, loc, lookAt)
	-- call SyncStoredUnit(cache, missionKey, key)
	return RestoreUnitLocFacingAngleBJ(key, missionKey, cache, forWhichPlayer, loc, AngleBetweenPoints(loc, lookAt))
end

-- ===========================================================================

--- 'Last - Last Restored Unit'. This is the last unit restored via a 'Game Cache - Restore Unit' trigger action.
--- <br> "Last restored unit"
---@see RestoreUnit
---@return unit
function GetLastRestoredUnitBJ()
	return bj_lastLoadedUnit
end

-- ===========================================================================

--- 'Game Cache - Clear Game Cache'. Clears all labels of all categories in a game cache.
--- <br> "Clear `Game Cache`"
---@see FlushGameCache
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
function FlushGameCacheBJ(cache)
	FlushGameCache(cache)
end

-- ===========================================================================

--- 'Game Cache - Clear Category'. Clears all labels of a specific category in a game cache.
--- <br> "Clear all labels of `Category` in `Game Cache`."
---@see FlushStoredMission
---@param missionKey string default: `"Category"`
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
function FlushStoredMissionBJ(missionKey, cache)
	FlushStoredMission(cache, missionKey)
end

-- ===========================================================================

--- 'Hashtable - Clear Parent Hashtable'. Clears all parent and child hashtables.
--- <br> "Clear `Hashtable`"
---@see FlushParentHashtable
---@param table hashtable default: `GetLastCreatedHashtableBJ`
function FlushParentHashtableBJ(table)
	FlushParentHashtable(table)
end

-- ===========================================================================

--- 'Hashtable - Clear Child Hashtable'. Clears all childen of a specific parent in a hashtable.
--- <br> "Clear all child hashtables of child `Value` in `Hashtable`."
---@see FlushChildHashtable
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
function FlushChildHashtableBJ(missionKey, table)
	FlushChildHashtable(table, missionKey)
end

-- ===========================================================================

--- 'Game Cache - Cache Value Exists'.
--- <br> "`Label` is stored as a `Type` of `Category` in `Game Cache`."
---@see HaveStoredBoolean
---@see HaveStoredInteger
---@see HaveStoredReal
---@see HaveStoredUnit
---@see HaveStoredString
---@param key string
---@param valueType cacheType default: `CacheValueTypeUnit`
---@param missionKey string default: `"Category"`
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@return boolean isSaved default: `false` for incorrect `valueType`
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

--- 'Hashtable - Hashtable Value Exists'.
--- <br> "`Value` is stored as a `Type` of `Value` in `Hashtable`."
---@see HaveSavedBoolean
---@see HaveSavedInteger
---@see HaveSavedReal
---@see HaveSavedString
---@see HaveSavedHandle
---@param key integer
---@param valueType htType default: `HashtableValueTypeHandle`
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return boolean isSaved default: `false` for incorrect `valueType`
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

---@param show boolean
---@param whichButton integer
function ShowCustomCampaignButton(show, whichButton)
	SetCustomCampaignButtonVisible(whichButton - 1, show)
end

-- ===========================================================================

--- 'Game - Custom Campaign Button Is Visible'. <br> "Custom campaign button `Number` is visible"
---@see GetCustomCampaignButtonVisible
---@param whichButton integer default: `1`, limits: `[1,-)`
---@return boolean
function IsCustomCampaignButtonVisibile(whichButton)
	return GetCustomCampaignButtonVisible(whichButton - 1)
end

-- ===========================================================================

--  Placeholder function for auto save feature

-- ===========================================================================

---@param mapSaveName string
---@param doCheckpointHint boolean
function SaveGameCheckPointBJ(mapSaveName, doCheckpointHint)
	SaveGameCheckpoint(mapSaveName, doCheckpointHint)
end

-- ===========================================================================

--- 'Game - Load Game'. <br> "Load `Filename` (`Show/Skip` scores)"
---@see LoadGame
---@param loadFileName string default: `"LoadFile.w3z"`
---@param doScoreScreen boolean default: `UseSkipOptionSkip`
function LoadGameBJ(loadFileName, doScoreScreen)
	LoadGame(loadFileName, doScoreScreen)
end

-- ===========================================================================

---@param saveFileName string
---@param newLevel string
---@param doScoreScreen boolean
function SaveAndChangeLevelBJ(saveFileName, newLevel, doScoreScreen)
	SaveGame(saveFileName)
	ChangeLevel(newLevel, doScoreScreen)
end

-- ===========================================================================

---@param saveFileName string
---@param loadFileName string
---@param doScoreScreen boolean
function SaveAndLoadGameBJ(saveFileName, loadFileName, doScoreScreen)
	SaveGame(saveFileName)
	LoadGame(loadFileName, doScoreScreen)
end

-- ===========================================================================

---@param sourceDirName string
---@param destDirName string
---@return boolean
function RenameSaveDirectoryBJ(sourceDirName, destDirName)
	return RenameSaveDirectory(sourceDirName, destDirName)
end

-- ===========================================================================

---@param sourceDirName string
---@return boolean
function RemoveSaveDirectoryBJ(sourceDirName)
	return RemoveSaveDirectory(sourceDirName)
end

-- ===========================================================================

--- 'Game - Copy Saved-Game'. This action only works in response to Game Load
--- and Game Save events, and can only be used up to 16 times per event.
--- <br> "Create a copy of the `Filename` saved-game and name it `Filename`"
---@see CopySaveGame
---@param sourceSaveName string
---@param destSaveName string
---@return boolean
function CopySaveGameBJ(sourceSaveName, destSaveName)
	return CopySaveGame(sourceSaveName, destSaveName)
end
-- ***************************************************************************
--
-- *  Miscellaneous Utility Functions
--
-- ***************************************************************************

-- ===========================================================================

---@param whichPlayer player
---@return number
function GetPlayerStartLocationX(whichPlayer)
	return GetStartLocationX(GetPlayerStartLocation(whichPlayer))
end

-- ===========================================================================

---@param whichPlayer player
---@return number
function GetPlayerStartLocationY(whichPlayer)
	return GetStartLocationY(GetPlayerStartLocation(whichPlayer))
end

-- ===========================================================================

--- 'Player - Player Start Location'. Can be randomized.
--- <br> "`Player` start location"
---@see GetPlayerStartLocation Gets the player's start index
---@see GetStartLocationLoc Gets the location for the index
---@param whichPlayer player default: `Player(0)`
---@return location startLoc
function GetPlayerStartLocationLoc(whichPlayer)
	return GetStartLocationLoc(GetPlayerStartLocation(whichPlayer))
end

-- ===========================================================================

--- 'Nothing - Center Of Region'. <br> "Center of `Region`"
---@see GetRectCenterX
---@see GetRectCenterY
---@param whichRect rect default: `GetPlayableMapRect`
---@return location rectCenter
function GetRectCenter(whichRect)
	return Location(GetRectCenterX(whichRect), GetRectCenterY(whichRect))
end

-- ===========================================================================

---@param whichPlayer player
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

---@param seconds number
---@return number
function GetFadeFromSecondsAsReal(seconds)
	if (seconds ~= 0) then
		return 128.00 / seconds
	end
	return 10000.00
end

-- ===========================================================================

--- 'Add Property'. Use a negative number to subtract.
--- <br> "Add `Value` to `Player`.`Property`"
---@param whichPlayer player default: `Player(0)`
---@param whichPlayerState playerState default: `PLAYER_STATE_RESOURCE_GOLD`
---@param delta integer default: `1000`
function AdjustPlayerStateSimpleBJ(whichPlayer, whichPlayerState, delta)
	SetPlayerState(whichPlayer, whichPlayerState, GetPlayerState(whichPlayer, whichPlayerState) + delta)
end

-- ===========================================================================


--- 'Player - Add Property'. Use a negative number to subtract.
--- If Gold/Lumber, also adjusts Gathered state.
--- <br> "Add `Value` to `Player`.`Property`"
---@param delta integer default: `1000`
---@param whichPlayer player default: `Player(0)`
---@param whichPlayerState playerState default: `PLAYER_STATE_RESOURCE_GOLD`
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

---@param whichPlayer player
---@param whichPlayerState playerState
---@param value integer
function SetPlayerStateBJ(whichPlayer, whichPlayerState, value)
	local oldValue = GetPlayerState(whichPlayer, whichPlayerState)
	AdjustPlayerStateBJ(value - oldValue, whichPlayer, whichPlayerState)
end

-- ===========================================================================

---@param whichPlayerFlag playerState
---@param flag boolean
---@param whichPlayer player
function SetPlayerFlagBJ(whichPlayerFlag, flag, whichPlayer)
	SetPlayerState(whichPlayer, whichPlayerFlag, IntegerTertiaryOp(flag, 1, 0))
end

-- ===========================================================================

---@param rate integer
---@param whichResource playerState
---@param sourcePlayer player
---@param otherPlayer player
function SetPlayerTaxRateBJ(rate, whichResource, sourcePlayer, otherPlayer)
	SetPlayerTaxRate(sourcePlayer, otherPlayer, whichResource, rate)
end

-- ===========================================================================

--- 'Player - Player Tax Rate'. The tax rate value is a percentage of total income (0-100).
--- <br> "Tax rate of `Resource` from `Player` to `Player`"
---@see GetPlayerTaxRate
---@param whichResource playerState default: `PlayerResourceGold`
---@param sourcePlayer player default: `Player(0)`
---@param otherPlayer player default: `Player(1)`
---@return integer taxRate
function GetPlayerTaxRateBJ(whichResource, sourcePlayer, otherPlayer)
	return GetPlayerTaxRate(sourcePlayer, otherPlayer, whichResource)
end

-- ===========================================================================

--- 'Player - Player Flag Is On'. <br> "`Player Flag` is on for `Player`"
---@see GetPlayerState `== 1`
---@param whichPlayerFlag playerState default: `PlayerFlagGivesBounty`
---@param whichPlayer player default: `PlayerNA`
---@return boolean
function IsPlayerFlagSetBJ(whichPlayerFlag, whichPlayer)
	return GetPlayerState(whichPlayer, whichPlayerFlag) == 1
end

-- ===========================================================================

--- 'Neutral Building - Add Gold To Gold Mine'. Use a negative number to subtract.
--- <br> "Add `Quantity` gold to `Gold Mine`"
---@see AddResourceAmount
---@param delta integer default: `5000`
---@param whichUnit unit
function AddResourceAmountBJ(delta, whichUnit)
	AddResourceAmount(whichUnit, delta)
end

-- ===========================================================================

--- 'Player - Player Number'. Player numbers range from 1 to 28.
--- <br> "Player number of `Player`"
---@see GetPlayerId + 1
---@see ConvertedPlayer
---@param whichPlayer player default: `GetTriggerPlayer`
---@return integer
function GetConvertedPlayerId(whichPlayer)
	return GetPlayerId(whichPlayer) + 1
end

-- ===========================================================================

--- 'Conversion - Convert Player Index To Player'. Player indexes range from 1 to 28.
--- <br> "Player(`Player Index`)"
---@see Player (index - 1)
---@see GetConvertedPlayerId
---@param convertedPlayerId integer default: `1`, limits: `[1,28]`
---@return player
function ConvertedPlayer(convertedPlayerId)
	return Player(convertedPlayerId - 1)
end

-- ===========================================================================

--- 'Region - Width Of Region'. <br> "Width of `Region`"
---@see GetRectMinX
---@see GetRectMaxX
---@param r rect default: `GetPlayableMapRect`
---@return number rectWidth
function GetRectWidthBJ(r)
	return GetRectMaxX(r) - GetRectMinX(r)
end

-- ===========================================================================

--- 'Region - Height Of Region'. <br> "Height of `Region`"
---@see GetRectMinY
---@see GetRectMaxY
---@param r rect default: `GetPlayableMapRect`
---@return number rectHeight
function GetRectHeightBJ(r)
	return GetRectMaxY(r) - GetRectMinY(r)
end

-- ===========================================================================

--- 'Neutral Building - Haunt Gold Mine (Instantly)'.
--- This replaces the Gold Mine with a Haunted Gold Mine of equal resources.
--- <br> "Haunt `Gold Mine` for `Player`."
---@see CreateBlightedGoldmine
---@param goldMine unit
---@param whichPlayer player default: `Player(0)`
---@return unit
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

--- 'Neutral Building - Haunt Gold Mine (Instantly)'.
--- This replaces the Gold Mine with a Haunted Gold Mine of equal resources.
--- <br> "Haunt `Gold Mine` for `Player`."
---@see BlightGoldMineForPlayerBJ
---@see CreateBlightedGoldmine
---@see GetLastHauntedGoldMine
---@param goldMine unit
---@param whichPlayer player default: `Player(0)`
---@return unit
function BlightGoldMineForPlayer(goldMine, whichPlayer)
	bj_lastHauntedGoldMine = BlightGoldMineForPlayerBJ(goldMine, whichPlayer)
	return bj_lastHauntedGoldMine
end

-- ===========================================================================

--- 'Last - Last Haunted Gold Mine'. This is the last Haunted Gold Mine created via a 'Neutral Building - Haunt Gold Mine (Instantly)' trigger action.
--- <br> "Last Haunted Gold Mine"
---@see BlightGoldMineForPlayer
---@return unit
function GetLastHauntedGoldMine()
	return bj_lastHauntedGoldMine
end

-- ===========================================================================

--- 'Environment - Point Is Blighted'. <br> "`Point` is blighted"
---@see IsPointBlighted
---@param where location default: `GetRectCenter`
---@return boolean
function IsPointBlightedBJ(where)
	return IsPointBlighted(GetLocationX(where), GetLocationY(where))
end

-- ===========================================================================

function SetPlayerColorBJEnum()
	SetUnitColor(GetEnumUnit(), bj_setPlayerTargetColor)
end

-- ===========================================================================

---@param whichPlayer player
---@param color playerColor
---@param changeExisting boolean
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

---@param unitId integer
---@param allowed boolean
---@param whichPlayer player
function SetPlayerUnitAvailableBJ(unitId, allowed, whichPlayer)
	if allowed then
		SetPlayerTechMaxAllowed(whichPlayer, unitId, -1)
	else
		SetPlayerTechMaxAllowed(whichPlayer, unitId, 0)
	end
end

-- ===========================================================================

--- 'Game - Lock Game Speed'. This prevents the game speed from being modified.
--- Not even triggers can modify the game speed when it is locked.
--- <br> "Lock the game speed"
---@see MAP_LOCK_SPEED
function LockGameSpeedBJ()
	SetMapFlag(MAP_LOCK_SPEED, true)
end

-- ===========================================================================

function UnlockGameSpeedBJ()
	SetMapFlag(MAP_LOCK_SPEED, false)
end

-- ===========================================================================

---@param whichUnit unit
---@param order string
---@param targetWidget widget
---@return boolean
function IssueTargetOrderBJ(whichUnit, order, targetWidget)
	return IssueTargetOrder(whichUnit, order, targetWidget)
end

-- ===========================================================================

---@param whichUnit unit
---@param order string
---@param whichLocation location
---@return boolean
function IssuePointOrderLocBJ(whichUnit, order, whichLocation)
	return IssuePointOrderLoc(whichUnit, order, whichLocation)
end

-- ===========================================================================
-- Two distinct trigger actions can't share the same function name, so this
-- dummy function simply mimics the behavior of an existing call.

--- 'Unit - Issue Order Targeting A Destructible'. <br> "Order `Unit` to `Order` `Destructible`"
---@see IssueTargetOrder
---@param whichUnit unit
---@param order string default: `UnitOrderHarvestDestructible`
---@param targetWidget widget
---@return boolean
function IssueTargetDestructableOrder(whichUnit, order, targetWidget)
	return IssueTargetOrder(whichUnit, order, targetWidget)
end

--- 'Unit - Issue Order Targeting An Item'. <br> "Order `Unit` to `Order` `Item`"
---@see IssueTargetOrder
---@param whichUnit unit
---@param order string default: `UnitOrderSmartItem`
---@param targetWidget widget
---@return boolean
function IssueTargetItemOrder(whichUnit, order, targetWidget)
	return IssueTargetOrder(whichUnit, order, targetWidget)
end

-- ===========================================================================

---@param whichUnit unit
---@param order string
---@return boolean
function IssueImmediateOrderBJ(whichUnit, order)
	return IssueImmediateOrder(whichUnit, order)
end

-- ===========================================================================

---@param whichGroup group
---@param order string
---@param targetWidget widget
---@return boolean
function GroupTargetOrderBJ(whichGroup, order, targetWidget)
	return GroupTargetOrder(whichGroup, order, targetWidget)
end

-- ===========================================================================

---@param whichGroup group
---@param order string
---@param whichLocation location
---@return boolean
function GroupPointOrderLocBJ(whichGroup, order, whichLocation)
	return GroupPointOrderLoc(whichGroup, order, whichLocation)
end

-- ===========================================================================

---@param whichGroup group
---@param order string
---@return boolean
function GroupImmediateOrderBJ(whichGroup, order)
	return GroupImmediateOrder(whichGroup, order)
end

-- ===========================================================================
-- Two distinct trigger actions can't share the same function name, so this
-- dummy function simply mimics the behavior of an existing call.

--- 'Unit Group - Issue Order Targeting A Destructible'.
--- This will issue an order to at most 12 units from the specified unit group.
--- <br> "Order `Unit Group` to `Order` `Destructible`"
---@see GroupTargetOrder
---@see GroupTargetOrderById
---@param whichGroup group default: `GetUnitsInRectAll`
---@param order string default: `UnitOrderHarvestDestructible`
---@param targetWidget widget
---@return boolean
function GroupTargetDestructableOrder(whichGroup, order, targetWidget)
	return GroupTargetOrder(whichGroup, order, targetWidget)
end

--- 'Unit Group - Issue Order Targeting An Item'.
--- This will issue an order to at most 12 units from the specified unit group.
--- <br> "Order `Unit Group` to `Order` `Item`"
---@see GroupTargetOrder
---@see GroupTargetOrderById
---@param whichGroup group default: `GetUnitsInRectAll`
---@param order string default: `UnitOrderAttackItem`
---@param targetWidget widget
---@return boolean
function GroupTargetItemOrder(whichGroup, order, targetWidget)
	return GroupTargetOrder(whichGroup, order, targetWidget)
end

-- ===========================================================================

--- 'Event Response - Dying Destructible'. When responding to a 'Destructible Dies' event,
--- this refers to the destructible that is dying.
--- <br> "Dying destructible"
---@see TriggerRegisterDeathEvent
---@see GetTriggerDestructable
---@return destructable
function GetDyingDestructable()
	return GetTriggerDestructable()
end

-- ===========================================================================

--  Rally point setting
---@param whichUnit unit
---@param targPos location
function SetUnitRallyPoint(whichUnit, targPos)
	IssuePointOrderLocBJ(whichUnit, "setrally", targPos)
end

-- ===========================================================================

---@param whichUnit unit
---@param targUnit unit
function SetUnitRallyUnit(whichUnit, targUnit)
	IssueTargetOrder(whichUnit, "setrally", targUnit)
end

-- ===========================================================================

---@param whichUnit unit
---@param targDest destructable
function SetUnitRallyDestructable(whichUnit, targDest)
	IssueTargetOrder(whichUnit, "setrally", targDest)
end

-- ===========================================================================

--  Utility function for use by editor-generated item drop table triggers.
--  This function is added as an action to all destructable drop triggers,
--  so that a widget drop may be differentiated from a unit drop.
--
function SaveDyingWidget()
	bj_lastDyingWidget = GetTriggerWidget()
end

-- ===========================================================================

---@param addBlight boolean
---@param whichPlayer player
---@param r rect
function SetBlightRectBJ(addBlight, whichPlayer, r)
	SetBlightRect(whichPlayer, r, addBlight)
end

-- ===========================================================================

---@param addBlight boolean
---@param whichPlayer player
---@param loc location
---@param radius number
function SetBlightRadiusLocBJ(addBlight, whichPlayer, loc, radius)
	SetBlightLoc(whichPlayer, loc, radius, addBlight)
end

-- ===========================================================================

--- 'Game - Ability Name'.
--- Looks up the "name" field for ability.
--- <br> "Name of `Ability`"
---@see GetObjectName
---@param abilcode integer FourCC convert
---@return string
function GetAbilityName(abilcode)
	return GetObjectName(abilcode)
end
-- ***************************************************************************
--
-- *  Melee Template Visibility Settings
--
-- ***************************************************************************

-- ===========================================================================

--- 'Melee Game - Use Melee Time Of Day'. <br> "Use melee time of day (for all players)"
---@see GAME_STATE_TIME_OF_DAY
---@see bj_MELEE_STARTING_TOD
function MeleeStartingVisibility()
	--  Start by setting the ToD.
	SetFloatGameState(GAME_STATE_TIME_OF_DAY, bj_MELEE_STARTING_TOD)

	--  call FogMaskEnable(true)
	--  call FogEnable(true)
end
-- ***************************************************************************
--
-- *  Melee Template Starting Resources
--
-- ***************************************************************************

-- ===========================================================================

--- 'Melee Game - Set Starting Resources'. <br> "Set starting resources (for all players)"
---@see SetPlayerState for all playing players
---@see bj_MELEE_STARTING_GOLD_V1
---@see bj_MELEE_STARTING_LUMBER_V1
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
--
-- *  Melee Template Hero Limit
--
-- ***************************************************************************

-- ===========================================================================

---@param whichPlayer player
---@param techId integer
---@param limit integer
function ReducePlayerTechMaxAllowed(whichPlayer, techId, limit)
	local oldMax = GetPlayerTechMaxAllowed(whichPlayer, techId)

	--  A value of -1 is used to indicate no limit, so check for that as well.
	if (oldMax < 0 or oldMax > limit) then
		SetPlayerTechMaxAllowed(whichPlayer, techId, limit)
	end
end

-- ===========================================================================

--- 'Melee Game - Hero Limits'. <br> "Limit Heroes to 1 per Hero-type (for all players)"
---@see ReducePlayerTechMaxAllowed for all players and melee hero types
---@see bj_MELEE_HERO_TYPE_LIMIT = 1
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

		index = index + 1
		if index == bj_MAX_PLAYERS then break end
	end
end
-- ***************************************************************************
--
-- *  Melee Template Granted Hero Items
--
-- ***************************************************************************

-- ===========================================================================

---@return boolean
function MeleeTrainedUnitIsHeroBJFilter()
	return IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO)
end

-- ===========================================================================

--  The first N heroes trained or hired for each player start off with a
--  standard set of items.  This is currently:
--    - 1x Scroll of Town Portal
---@param whichUnit unit
function MeleeGrantItemsToHero(whichUnit)
	local owner = GetPlayerId(GetOwningPlayer(whichUnit))

	--  If we haven't twinked N heroes for this player yet, twink away.
	if (bj_meleeTwinkedHeroes[owner] < bj_MELEE_MAX_TWINKED_HEROES) then
		UnitAddItemById(whichUnit, FourCC('stwp'))
		bj_meleeTwinkedHeroes[owner] = bj_meleeTwinkedHeroes[owner] + 1
	end
end

-- ===========================================================================

function MeleeGrantItemsToTrainedHero()
	MeleeGrantItemsToHero(GetTrainedUnit())
end

-- ===========================================================================

function MeleeGrantItemsToHiredHero()
	MeleeGrantItemsToHero(GetSoldUnit())
end

-- ===========================================================================

--- 'Melee Game - Hero Starting Items'. Registers an event to give the first hero
--- to give the first trained or hired N heroes for each player a standard set of items.
--- This is currently:
---   - 1x Scroll of Town Portal
--- <br> "Give trained Heroes a Scroll of Town Portal (for all players)"
---@see MeleeGrantItemsToHero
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
		TriggerRegisterPlayerUnitEvent(trig, Player(index), EVENT_PLAYER_UNIT_TRAIN_FINISH, filterMeleeTrainedUnitIsHeroBJ)
		TriggerAddAction(trig, MeleeGrantItemsToTrainedHero)

		index = index + 1
		if index == bj_MAX_PLAYERS then break end
	end

	--  Register for an event whenever a neutral hero is hired, so that we
	--  can give him/her their starting items.
	trig = CreateTrigger()
	TriggerRegisterPlayerUnitEvent(trig, Player(PLAYER_NEUTRAL_PASSIVE), EVENT_PLAYER_UNIT_SELL, filterMeleeTrainedUnitIsHeroBJ)
	TriggerAddAction(trig, MeleeGrantItemsToHiredHero)

	--  Flag that we are giving starting items to heroes, so that the melee
	--  starting units code can create them as necessary.
	bj_meleeGrantHeroItems = true
end
-- ***************************************************************************
--
-- *  Melee Template Clear Start Locations
--
-- ***************************************************************************

-- ===========================================================================

function MeleeClearExcessUnit()
	local theUnit = GetEnumUnit()
	local owner = GetPlayerId(GetOwningPlayer(theUnit))

	if (owner == PLAYER_NEUTRAL_AGGRESSIVE) then
		--  Remove any Neutral Hostile units from the area.
		RemoveUnit(GetEnumUnit())
	elseif (owner == PLAYER_NEUTRAL_PASSIVE) then
		--  Remove non-structure Neutral Passive units from the area.
		if  not IsUnitType(theUnit, UNIT_TYPE_STRUCTURE) then
			RemoveUnit(GetEnumUnit())
		end
	end
end

-- ===========================================================================

--- 'Melee Game - Remove Excess Units in Range'. Removes all Neutral Hostile units
--- and non-building Neutral Passive units within a given range.
--- <br> "Remove creeps and critters in `Range` of `Point`"
---@see MeleeClearNearbyUnit
---@param x number default: `GetStartLocationX`
---@param y number default: `GetStartLocationY`
---@param range number default: `bj_MELEE_CLEAR_UNITS_RADIUS`
function MeleeClearNearbyUnits(x, y, range)
	local nearbyUnits

	nearbyUnits = CreateGroup()
	GroupEnumUnitsInRange(nearbyUnits, x, y, range, nil)
	ForGroup(nearbyUnits, MeleeClearExcessUnit)
	DestroyGroup(nearbyUnits)
end

-- ===========================================================================

--- 'Melee Game - Remove Excess Units'. Removes all Neutral Hostile units
--- and non-building Neutral Passive units within a radius of 1024 around each used start location.
--- <br> "Remove creeps and critters from used start locations (for all players)"
---@see MeleeClearNearbyUnits
---@see MeleeClearExcessUnit
---@see bj_MELEE_CLEAR_UNITS_RADIUS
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
--
-- *  Melee Template Starting Units
--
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

---@param src location
---@param range number
---@return unit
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

---@param p player
---@param id1 integer
---@param id2 integer
---@param id3 integer
---@param id4 integer
---@param loc location
---@return unit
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

--  Returns a location which is (distance) away from (src) in the direction of (targ).
---@param src location
---@param targ location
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

---@param src location
---@param r rect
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
---@param whichPlayer player default: `Player(0)`
---@param startLoc location default: `GetPlayerStartLocationLoc`
---@param doHeroes boolean default: `InclusionInclude`
---@param doCamera boolean default: `InclusionInclude`
---@param doPreload boolean default: `InclusionInclude`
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
---@param whichPlayer player default: `Player(0)`
---@param startLoc location default: `GetPlayerStartLocationLoc`
---@param doHeroes boolean default: `InclusionInclude`
---@param doCamera boolean default: `InclusionInclude`
---@param doPreload boolean default: `InclusionInclude`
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
---@param whichPlayer player default: `Player(0)`
---@param startLoc location default: `GetPlayerStartLocationLoc`
---@param doHeroes boolean default: `InclusionInclude`
---@param doCamera boolean default: `InclusionInclude`
---@param doPreload boolean default: `InclusionInclude`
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
		bj_ghoul[GetPlayerId(whichPlayer)] = CreateUnit(whichPlayer, FourCC('ugho'), ghoulX + 0.00 * unitSpacing, ghoulY + 0.00 * unitSpacing, bj_UNIT_FACING)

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
---@param whichPlayer player default: `Player(0)`
---@param startLoc location default: `GetPlayerStartLocationLoc`
---@param doHeroes boolean default: `InclusionInclude`
---@param doCamera boolean default: `InclusionInclude`
---@param doPreload boolean default: `InclusionInclude`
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
---@param whichPlayer player default: `Player(0)`
---@param startLoc location default: `GetPlayerStartLocationLoc`
---@param doHeroes boolean default: `InclusionInclude`
---@param doCamera boolean default: `InclusionInclude`
---@param doPreload boolean default: `InclusionInclude`
function MeleeStartingUnitsUnknownRace(whichPlayer, startLoc, doHeroes, doCamera, doPreload)
	local index

	if (doPreload) then
	end

	index = 0
	while true do
		CreateUnit(whichPlayer, FourCC('nshe'), GetLocationX(startLoc) + GetRandomReal(-256, 256), GetLocationY(startLoc) + GetRandomReal(-256, 256), GetRandomReal(0, 360))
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

--- 'Melee Game - Create Starting Units'.
--- This action creates the same starting units that are created for melee games.
--- Also sets camera to their location, preloads melee script and adds a hero token or a random hero.
--- <br> "Create starting units (for all players)"
---@see MeleeStartingUnitsForPlayer - contrary, that does not use Unknonwn race.
---@see MeleeStartingUnitsHuman
---@see MeleeStartingUnitsOrc
---@see MeleeStartingUnitsUndead
---@see MeleeStartingUnitsNightElf
---@see MeleeStartingUnitsUnknownRace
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


--- 'Melee Game - Create Starting Units For Player'.
--- This action creates the same starting units that are created for melee games.
--- Does not change camera or preloads scripts.
--- <br> "Create `Race` starting units for `Player` at `Point` (`Include/Exclude` Heroes)"
---@see MeleeStartingUnits
---@see MeleeStartingUnitsHuman
---@see MeleeStartingUnitsOrc
---@see MeleeStartingUnitsUndead
---@see MeleeStartingUnitsNightElf
---@see MeleeStartingUnitsUnknownRace - is not used here
---@param whichRace racePick default: `RaceHuman`
---@param whichPlayer player default: `Player(0)`
---@param loc location default: `GetPlayerStartLocationLoc`
---@param doHeroes boolean default: `InclusionInclude`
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
--
-- *  Melee Template Starting AI Scripts
--
-- ***************************************************************************

-- ===========================================================================

--- 'Start Melee AI Script'. This should only only be used for computer-controlled player slots.
--- When using this action, it is advised that you enable the 'Fixed Player Settings' force property.
--- Selects from a random script from 1 to 3. If AI is set to Newbie, it's always the first script.
--- <br>"Start melee AI script for `Player`: `Script`."
---@param num player
---@param s1 string
---@param s2? string
---@param s3? string
function PickMeleeAI(num, s1, s2, s3)
	local pick

	--  easy difficulty never uses any custom AI scripts
	--  that are designed to be a bit more challenging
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

--- 'Melee Game - Run AI'. Players should have starting units and resources before this action is run.
--- <br> "Run melee AI scripts (for computer players)"
---@see StartMeleeAI
---@see ShareEverythingWithTeamAI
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

--- 'AI - Lock Guard Position'. This action prevents the AI from changing the guard position of a unit.
--- <br> "Lock guard position of `Unit`."
---@see SetUnitCreepGuard
---@param targ unit
function LockGuardPosition(targ)
	SetUnitCreepGuard(targ, true)
end
-- ***************************************************************************
--
-- *  Melee Template Victory / Defeat Conditions
--
-- ***************************************************************************

-- ===========================================================================

---@param playerIndex integer
---@param opponentIndex integer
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

--  Count buildings currently owned by all allies, including the player themself.
---@param whichPlayer player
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

--  Count allies, excluding dead players and the player themself.
---@param whichPlayer player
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
		if PlayersAreCoAllied(whichPlayer, indexPlayer) and  not bj_meleeDefeated[playerIndex] and (whichPlayer ~= indexPlayer) then
			playerCount = playerCount + 1
		end

		playerIndex = playerIndex + 1
		if playerIndex == bj_MAX_PLAYERS then break end
	end

	return playerCount
end

-- ===========================================================================

--  Counts key structures owned by a player and his or her allies, including
--  structures currently upgrading or under construction.
--
--  Key structures: Town Hall, Great Hall, Tree of Life, Necropolis
---@param whichPlayer player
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

--  Enum: Draw out a specific player.
--
function MeleeDoDrawEnum()
	local thePlayer = GetEnumPlayer()

	CachePlayerHeroData(thePlayer)
	RemovePlayerPreserveUnitsBJ(thePlayer, PLAYER_GAME_RESULT_TIE, false)
end

-- ===========================================================================

--  Enum: Victory out a specific player.
--
function MeleeDoVictoryEnum()
	local thePlayer = GetEnumPlayer()
	local playerIndex = GetPlayerId(thePlayer)

	if ( not bj_meleeVictoried[playerIndex]) then
		bj_meleeVictoried[playerIndex] = true
		CachePlayerHeroData(thePlayer)
		RemovePlayerPreserveUnitsBJ(thePlayer, PLAYER_GAME_RESULT_VICTORY, false)
	end
end

-- ===========================================================================

--  Defeat out a specific player.
---@param whichPlayer player
function MeleeDoDefeat(whichPlayer)
	bj_meleeDefeated[GetPlayerId(whichPlayer)] = true
	RemovePlayerPreserveUnitsBJ(whichPlayer, PLAYER_GAME_RESULT_DEFEAT, false)
end

-- ===========================================================================

--  Enum: Defeat out a specific player.
--
function MeleeDoDefeatEnum()
	local thePlayer = GetEnumPlayer()

	--  needs to happen before ownership change
	CachePlayerHeroData(thePlayer)
	MakeUnitsPassiveForTeam(thePlayer)
	MeleeDoDefeat(thePlayer)
end

-- ===========================================================================

--  A specific player left the game.
---@param whichPlayer player
function MeleeDoLeave(whichPlayer)
	if (GetIntegerGameState(GAME_STATE_DISCONNECTED) ~= 0) then
		GameOverDialogBJ(whichPlayer, true)
	else
		bj_meleeDefeated[GetPlayerId(whichPlayer)] = true
		RemovePlayerPreserveUnitsBJ(whichPlayer, PLAYER_GAME_RESULT_DEFEAT, true)
	end
end

-- ===========================================================================

--  Remove all observers
--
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

--  Test all players to determine if a team has won.  For a team to win, all
--  remaining (read: undefeated) players need to be co-allied with all other
--  remaining players.  If even one player is not allied towards another,
--  everyone must be denied victory.
--
---@return force
function MeleeCheckForVictors()
	local playerIndex
	local opponentIndex
	local opponentlessPlayers = CreateForce()
	local gameOver = false

	--  Check to see if any players have opponents remaining.
	playerIndex = 0
	while true do
		if ( not bj_meleeDefeated[playerIndex]) then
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

--  Test each player to determine if anyone has been defeated.
--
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

		if ( not bj_meleeDefeated[playerIndex] and  not bj_meleeVictoried[playerIndex]) then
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

--  Returns a race-specific "build X or be revealed" message.
---@param whichPlayer player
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

--  Returns a race-specific "build X" label for cripple timers.
---@param whichPlayer player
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

--  Returns a race-specific "build X" label for cripple timers.
---@param whichPlayer player
---@return string
function MeleeGetCrippledRevealedMessage(whichPlayer)
	return GetLocalizedString("CRIPPLE_REVEALING_PREFIX") .. GetPlayerName(whichPlayer) .. GetLocalizedString("CRIPPLE_REVEALING_POSTFIX")
end

-- ===========================================================================

---@param whichPlayer player
---@param expose boolean
function MeleeExposePlayer(whichPlayer, expose)
	local playerIndex
	local indexPlayer
	local toExposeTo = CreateForce()

	CripplePlayer(whichPlayer, toExposeTo, false)

	bj_playerIsExposed[GetPlayerId(whichPlayer)] = expose
	playerIndex = 0
	while true do
		indexPlayer = Player(playerIndex)
		if ( not PlayersAreCoAllied(whichPlayer, indexPlayer)) then
			ForceAddPlayer(toExposeTo, indexPlayer)
		end

		playerIndex = playerIndex + 1
		if playerIndex == bj_MAX_PLAYERS then break end
	end

	CripplePlayer(whichPlayer, toExposeTo, expose)
	DestroyForce(toExposeTo)
end

-- ===========================================================================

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
				if ( not PlayersAreCoAllied(indexPlayer, indexPlayer2)) then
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
	DisplayTimedTextToPlayer(GetLocalPlayer(), 0, 0, bj_MELEE_CRIPPLE_MSG_DURATION, MeleeGetCrippledRevealedMessage(exposedPlayer))

	--  Expose the player.
	MeleeExposePlayer(exposedPlayer, true)
end

-- ===========================================================================

---@param whichPlayer player
---@return boolean
function MeleePlayerIsCrippled(whichPlayer)
	local playerStructures = GetPlayerStructureCount(whichPlayer, true)
	local playerKeyStructures = BlzGetPlayerTownHallCount(whichPlayer)

	--  Dead players are not considered to be crippled.
	return (playerStructures > 0) and (playerKeyStructures <= 0)
end

-- ===========================================================================

--  Test each player to determine if anyone has become crippled.
--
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

		if ( not bj_playerIsCrippled[playerIndex] and isNowCrippled) then

			--  Player became crippled; start their cripple timer.
			bj_playerIsCrippled[playerIndex] = true
			TimerStart(bj_crippledTimer[playerIndex], bj_MELEE_CRIPPLE_TIMEOUT, false, MeleeCrippledPlayerTimeout)

			if (GetLocalPlayer() == indexPlayer) then
				--  Use only local code (no net traffic) within this block to avoid desyncs.

				--  Show the timer window.
				TimerDialogDisplay(bj_crippledTimerWindows[playerIndex], true)

				--  Display a warning message.
				DisplayTimedTextToPlayer(indexPlayer, 0, 0, bj_MELEE_CRIPPLE_MSG_DURATION, MeleeGetCrippledWarningMessage(indexPlayer))
			end

		elseif (bj_playerIsCrippled[playerIndex] and  not isNowCrippled) then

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
						DisplayTimedTextToPlayer(indexPlayer, 0, 0, bj_MELEE_CRIPPLE_MSG_DURATION, GetLocalizedString("CRIPPLE_UNREVEALED"))
					else
						DisplayTimedTextToPlayer(indexPlayer, 0, 0, bj_MELEE_CRIPPLE_MSG_DURATION, GetLocalizedString("CRIPPLE_UNCRIPPLED"))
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

--  Determine if the lost unit should result in any defeats or victories.
---@param lostUnit unit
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

--  Determine if the gained unit should result in any defeats, victories,
--  or cripple-status changes.
---@param addedUnit unit
function MeleeCheckAddedUnit(addedUnit)
	local addedUnitOwner = GetOwningPlayer(addedUnit)

	--  If the player was crippled, this unit may have uncrippled him/her.
	if (bj_playerIsCrippled[GetPlayerId(addedUnitOwner)]) then
		MeleeCheckForCrippledPlayers()
	end
end

-- ===========================================================================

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
		if ( not bj_meleeDefeated[GetPlayerId(thePlayer)]) then
			MeleeDoDefeat(thePlayer)
		end
	else
		--  If no living allies remain, swap all units and buildings over to
		--  neutral_passive and proceed with death.
		MakeUnitsPassiveForTeam(thePlayer)
		if ( not bj_meleeDefeated[GetPlayerId(thePlayer)]) then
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

function MeleeTriggerTournamentFinishSoon()
	--  Note: We may get this trigger multiple times
	local playerIndex
	local indexPlayer
	local timeRemaining = GetTournamentFinishSoonTimeRemaining()

	if  not bj_finishSoonAllExposed then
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

---@param whichPlayer player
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

--- 'Melee Game - Victory/Defeat Conditions'. Players should have starting units before this action is run.
--- Registers events for Death, Construction Start/Cancel, Defeat and Defeat
--- to check if the player have structures left standing.
--- <br> "Enforce victory/defeat conditions (for all players)"
---@see MeleeCheckForLosersAndVictors
---@see MeleeCheckForCrippledPlayers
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
--
-- *  Player Slot Availability
--
-- ***************************************************************************

-- ===========================================================================

function CheckInitPlayerSlotAvailability()
	local index

	if ( not bj_slotControlReady) then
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

---@param whichPlayer player
---@param control mapControl
function SetPlayerSlotAvailable(whichPlayer, control)
	local playerIndex = GetPlayerId(whichPlayer)

	CheckInitPlayerSlotAvailability()
	bj_slotControlUsed[playerIndex] = true
	bj_slotControl[playerIndex] = control
end
-- ***************************************************************************
--
-- *  Generic Template Player-slot Initialization
--
-- ***************************************************************************

-- ===========================================================================

---@param teamCount integer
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

function MeleeInitPlayerSlots()
	TeamInitPlayerSlots(bj_MAX_PLAYERS)
end

-- ===========================================================================

function FFAInitPlayerSlots()
	TeamInitPlayerSlots(bj_MAX_PLAYERS)
end

-- ===========================================================================

function OneOnOneInitPlayerSlots()
	--  Limit the game to 2 players.
	SetTeams(2)
	SetPlayers(2)
	TeamInitPlayerSlots(2)
end

-- ===========================================================================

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
--
-- *  Blizzard.j Initialization
--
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

	if (ToD >= bj_TOD_DAWN and ToD < bj_TOD_DUSK) and  not bj_dncIsDaytime then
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
	bj_mapInitialPlayableArea = Rect(GetCameraBoundMinX() - GetCameraMargin(CAMERA_MARGIN_LEFT), GetCameraBoundMinY() - GetCameraMargin(CAMERA_MARGIN_BOTTOM), GetCameraBoundMaxX() + GetCameraMargin(CAMERA_MARGIN_RIGHT), GetCameraBoundMaxY() + GetCameraMargin(CAMERA_MARGIN_TOP))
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
		if ( not GetPlayerTechResearched(Player(index), FourCC('Rhrt'), true)) then
			SetPlayerTechMaxAllowed(Player(index), FourCC('hrtt'), 0)
		end

		--  Berserker Upgrade - Troll Berserkers
		if ( not GetPlayerTechResearched(Player(index), FourCC('Robk'), true)) then
			SetPlayerTechMaxAllowed(Player(index), FourCC('otbk'), 0)
		end

		--  max skeletons per player
		SetPlayerTechMaxAllowed(Player(index), FourCC('uske'), bj_MAX_SKELETONS)

		index = index + 1
		if index == bj_MAX_PLAYERS then break end
	end
end

-- ===========================================================================

--  Update the per-class stock limits.
---@param whichItem item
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

--  Find a sellable item of the given type and level, and then add it.
--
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

--  Update stock inventory.
--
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

--  Perform the first update, and then arrange future updates.
--
function StartStockUpdates()
	PerformStockUpdates()
	TimerStart(bj_stockUpdateTimer, bj_STOCK_RESTOCK_INTERVAL, true, PerformStockUpdates)
end

-- ===========================================================================

function RemovePurchasedItem()
	RemoveItemFromStock(GetSellingUnit(), GetItemTypeId(GetSoldItem()))
end

-- ===========================================================================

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
	TriggerRegisterPlayerUnitEvent(bj_stockItemPurchased, Player(PLAYER_NEUTRAL_PASSIVE), EVENT_PLAYER_UNIT_SELL_ITEM, nil)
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
--
-- *  Random distribution
--
-- *  Used to select a random object from a given distribution of chances
--
-- *  - RandomDistReset clears the distribution list
--
-- *  - RandomDistAddItem adds a new object to the distribution list
-- *    with a given identifier and an integer chance to be chosen
--
-- *  - RandomDistChoose will use the current distribution list to choose
-- *    one of the objects randomly based on the chance distribution
-- *
-- *  Note that the chances are effectively normalized by their sum,
-- *  so only the relative values of each chance are important
--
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
--
-- *  Drop item
--
-- *  Makes the given unit drop the given item
--
-- *  Note: This could potentially cause problems if the unit is standing
-- *        right on the edge of an unpathable area and happens to drop the
-- *        item into the unpathable area where nobody can get it...
--
-- ***************************************************************************
---@param inUnit unit
---@param inItemID integer
---@return item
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

---@param inWidget widget
---@param inItemID integer
---@return item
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
--
-- *  Instanced Object Operation Functions
--
-- *  Get/Set specific fields for single unit/item/ability instance
--
-- ***************************************************************************

-- ===========================================================================

--- 'Last - Is Last Instance Based Function Successful'.
---@return boolean
function BlzIsLastInstanceObjectFunctionSuccessful()
	return bj_lastInstObjFuncSuccessful
end
--  Ability

-- ===========================================================================

--- 'Ability - Set Ability Boolean Field'.
--- <br> "Set Ability: `Ability`'s Boolean Field: `BooleanField` to `Value`"
---@see BlzSetAbilityBooleanField
---@param whichAbility ability
---@param whichField abilitybooleanfield
---@param value boolean default: `true`
function BlzSetAbilityBooleanFieldBJ(whichAbility, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityBooleanField(whichAbility, whichField, value)
end

-- ===========================================================================

--- 'Ability - Set Ability Integer Field'.
--- <br> "Set Ability: `Ability`'s Integer Field: `IntegerField` to `Value`"
---@see BlzSetAbilityIntegerField
---@param whichAbility ability
---@param whichField abilityintegerfield
---@param value integer default: `0`
function BlzSetAbilityIntegerFieldBJ(whichAbility, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityIntegerField(whichAbility, whichField, value)
end

-- ===========================================================================

--- 'Ability - Set Ability Real Field'.
--- <br> "Set Ability: `Ability`'s Real Field: `RealField` to `Value`"
---@see BlzSetAbilityRealField
---@param whichAbility ability
---@param whichField abilityrealfield
---@param value number default: `0`
function BlzSetAbilityRealFieldBJ(whichAbility, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityRealField(whichAbility, whichField, value)
end

-- ===========================================================================

--- 'Ability - Set Ability String Field'.
--- <br> "Set Ability: `Ability`'s String Field: `StringField` to `Value`"
---@see BlzSetAbilityStringField
---@param whichAbility ability
---@param whichField abilitystringfield
---@param value string
function BlzSetAbilityStringFieldBJ(whichAbility, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityStringField(whichAbility, whichField, value)
end

-- ===========================================================================

--- 'Ability - Set Ability Boolean Level Field'.
--- <br> "Set Ability: `Ability`'s Boolean Level Field: `BooleanLevelField` of Level: `Level` to `Value`"
---@see BlzSetAbilityBooleanLevelField
---@param whichAbility ability
---@param whichField abilitybooleanlevelfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value boolean default: `true`
function BlzSetAbilityBooleanLevelFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityBooleanLevelField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Set Ability Integer Level Field'.
--- <br> "Set Ability: `Ability`'s Integer Level Field: `IntegerLevelField` of Level: `Level` to `Value`"
---@see BlzSetAbilityIntegerLevelField
---@param whichAbility ability
---@param whichField abilityintegerlevelfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value integer default: `50`, limits: `[0,-)`
function BlzSetAbilityIntegerLevelFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityIntegerLevelField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Set Ability Real Level Field'.
--- <br> "Set Ability: `Ability`'s Real Level Field: `RealLevelField` of Level: `Level` to `Value`"
---@see BlzSetAbilityRealLevelField
---@param whichAbility ability
---@param whichField abilityreallevelfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value number default: `10`, limits: `[0,-)`
function BlzSetAbilityRealLevelFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityRealLevelField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Set Ability String Level Field'.
--- <br> "Set Ability: `Ability`'s String Level Field: `StringLevelField` of Level: `Level` to `Value`"
---@see BlzSetAbilityStringLevelField
---@param whichAbility ability
---@param whichField abilitystringlevelfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value string
function BlzSetAbilityStringLevelFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityStringLevelField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Set Ability Boolean Level Array Field'.
--- <br> "Set Ability: `Ability`'s Boolean Level Array Field: `BooleanLevelArrayField` of Level: `Level` and Index: `Index` to `Value`"
---@see BlzSetAbilityBooleanLevelArrayField
---@param whichAbility ability
---@param whichField abilitybooleanlevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@param value boolean default: `true`
function BlzSetAbilityBooleanLevelArrayFieldBJ(whichAbility, whichField, level, index, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityBooleanLevelArrayField(whichAbility, whichField, level, index, value)
end

-- ===========================================================================

--- 'Ability - Set Ability Integer Level Array Field'.
--- <br> "Set Ability: `Ability`'s Integer Level Array Field: `IntegerLevelArrayField` of Level: `Level` and Index: `Index` to `Value`"
---@see BlzSetAbilityIntegerLevelArrayField
---@param whichAbility ability
---@param whichField abilityintegerlevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@param value integer default: `'Brej'`
function BlzSetAbilityIntegerLevelArrayFieldBJ(whichAbility, whichField, level, index, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityIntegerLevelArrayField(whichAbility, whichField, level, index, value)
end

-- ===========================================================================

--- 'Ability - Set Ability Real Level Array Field'.
--- <br> "Set Ability: `Ability`'s Real Level Array Field: `RealLevelArrayField` of Level: `Level` and Index: `Index` to `Value`"
---@see BlzSetAbilityRealLevelArrayField
---@param whichAbility ability
---@param whichField abilityreallevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@param value number default: `0`
function BlzSetAbilityRealLevelArrayFieldBJ(whichAbility, whichField, level, index, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityRealLevelArrayField(whichAbility, whichField, level, index, value)
end

-- ===========================================================================

--- 'Ability - Set Ability String Level Array Field'.
--- <br> "Set Ability: `Ability`'s String Level Array Field: `StringLevelArrayField` of Level: `Level` and Index: `Index` to `Value`"
---@see BlzSetAbilityStringLevelArrayField
---@param whichAbility ability
---@param whichField abilitystringlevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@param value string
function BlzSetAbilityStringLevelArrayFieldBJ(whichAbility, whichField, level, index, value)
	bj_lastInstObjFuncSuccessful = BlzSetAbilityStringLevelArrayField(whichAbility, whichField, level, index, value)
end

-- ===========================================================================

--- 'Ability - Ability Boolean Level Array Field - Add Element'.
--- <br> "For Ability: `Ability`'s Boolean Level Array Field: `BooleanLevelArrayField` of Level: `Level`, Add Value: `Value`"
---@see BlzAddAbilityBooleanLevelArrayField
---@param whichAbility ability
---@param whichField abilitybooleanlevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value boolean default: `true`
function BlzAddAbilityBooleanLevelArrayFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzAddAbilityBooleanLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Ability Integer Level Array Field - Add Element'.
--- <br> "For Ability: `Ability`'s Integer Level Array Field: `IntegerLevelArrayField` of Level: `Level`, Add Value: `Value`"
---@see BlzAddAbilityIntegerLevelArrayField
---@param whichAbility ability
---@param whichField abilityintegerlevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value integer default: `0`
function BlzAddAbilityIntegerLevelArrayFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzAddAbilityIntegerLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Ability Real Level Array Field - Add Element'.
--- <br> "For Ability: `Ability`'s Real Level Array Field: `RealLevelArrayField` of Level: `Level`, Add Value: `Value`"
---@see BlzAddAbilityRealLevelArrayField
---@param whichAbility ability
---@param whichField abilityreallevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value number default: `0`
function BlzAddAbilityRealLevelArrayFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzAddAbilityRealLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Ability String Level Array Field - Add Element'.
--- <br> "For Ability: `Ability`'s String Level Array Field: `StringLevelArrayField` of Level: `Level`, Add Value: `Value`"
---@see BlzAddAbilityStringLevelArrayField
---@param whichAbility ability
---@param whichField abilitystringlevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value string
function BlzAddAbilityStringLevelArrayFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzAddAbilityStringLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Ability Boolean Level Array Field - Remove Element'.
--- <br> "For Ability: `Ability`'s Boolean Level Array Field: `BooleanLevelArrayField` of Level: `Level`, Remove Value: `Value`"
---@see BlzRemoveAbilityBooleanLevelArrayField
---@param whichAbility ability
---@param whichField abilitybooleanlevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value boolean default: `true`
function BlzRemoveAbilityBooleanLevelArrayFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzRemoveAbilityBooleanLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Ability Integer Level Array Field - Remove Element'.
--- <br> "For Ability: `Ability`'s Integer Level Array Field: `IntegerLevelArrayField` of Level: `Level`, Remove Value: `Value`"
---@see BlzRemoveAbilityIntegerLevelArrayField
---@param whichAbility ability
---@param whichField abilityintegerlevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value integer
function BlzRemoveAbilityIntegerLevelArrayFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzRemoveAbilityIntegerLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Ability Real Level Array Field - Remove Element'.
--- <br> "For Ability: `Ability`'s Real Level Array Field: `RealLevelArrayField` of Level: `Level`, Remove Value: `Value`"
---@see BlzRemoveAbilityRealLevelArrayField
---@param whichAbility ability
---@param whichField abilityreallevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value number default: `0`
function BlzRemoveAbilityRealLevelArrayFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzRemoveAbilityRealLevelArrayField(whichAbility, whichField, level, value)
end

-- ===========================================================================

--- 'Ability - Ability String Level Array Field - Remove Element'.
--- <br> "For Ability: `Ability`'s String Level Array Field: `StringLevelArrayField` of Level: `Level`, Remove Value: `Value`"
---@see BlzRemoveAbilityStringLevelArrayField
---@param whichAbility ability
---@param whichField abilitystringlevelarrayfield
---@param level integer default: `0`, limits: `[0,-)`
---@param value string
function BlzRemoveAbilityStringLevelArrayFieldBJ(whichAbility, whichField, level, value)
	bj_lastInstObjFuncSuccessful = BlzRemoveAbilityStringLevelArrayField(whichAbility, whichField, level, value)
end
--  Item

-- =============================================================

--- 'Item - Item Add Ability'. <br> "For Item: `Item`, Add Ability: `AbilityCode`"
---@see BlzItemAddAbility
---@param whichItem item default: `GetLastCreatedItem()`
---@param abilCode integer
function BlzItemAddAbilityBJ(whichItem, abilCode)
	bj_lastInstObjFuncSuccessful = BlzItemAddAbility(whichItem, abilCode)
end

-- ===========================================================================

--- 'Item - Item Remove Ability'. <br> "For Item: `Item`, Remove Ability: `AbilityCode`"
---@see BlzItemRemoveAbility
---@param whichItem item default: `GetLastCreatedItem()`
---@param abilCode integer
function BlzItemRemoveAbilityBJ(whichItem, abilCode)
	bj_lastInstObjFuncSuccessful = BlzItemRemoveAbility(whichItem, abilCode)
end

-- ===========================================================================

--- 'Item - Set Item Boolean Field'.
--- <br> "Set Item: `Item`'s Boolean Field: `BooleanField` to Value: `Value`"
---@see BlzSetItemBooleanField
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itembooleanfield
---@param value boolean default: `true`
function BlzSetItemBooleanFieldBJ(whichItem, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetItemBooleanField(whichItem, whichField, value)
end

-- ===========================================================================

--- 'Item - Set Item Integer Field'.
--- <br> "Set Item: `Item`'s Integer Field: `IntegerField` to Value: `Value`"
---@see BlzSetItemIntegerField
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itemintegerfield
---@param value integer default: `1`
function BlzSetItemIntegerFieldBJ(whichItem, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetItemIntegerField(whichItem, whichField, value)
end

-- ===========================================================================

--- 'Item - Set Item Real Field'. <br> "Set Item: `Item`'s Real Field: `RealField` to Value: `Value`"
---@see BlzSetItemRealField
---@param whichItem item default: `GetLastCreatedItem()`
---@param value number
---@param whichField itemrealfield default: `100`
function BlzSetItemRealFieldBJ(whichItem, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetItemRealField(whichItem, whichField, value)
end

-- ===========================================================================

--- 'Item - Set Item String Field'.
--- <br> "Set Item: `Item`'s String Field: `StringField` to Value: `Value`"
---@see BlzSetItemStringField
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itemstringfield
---@param value string
function BlzSetItemStringFieldBJ(whichItem, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetItemStringField(whichItem, whichField, value)
end
--  Unit

-- ===========================================================================

--- 'Unit - Set Unit Boolean Field'.
--- <br> "Set Unit: `Unit`'s Boolean Field: `BooleanField` to Value: `Value`"
---@see BlzSetUnitBooleanField
---@param whichUnit unit default: `GetLastCreatedItem()`
---@param whichField unitbooleanfield
---@param value boolean default: `true`
function BlzSetUnitBooleanFieldBJ(whichUnit, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetUnitBooleanField(whichUnit, whichField, value)
end

-- ===========================================================================

--- 'Unit - Set Unit Integer Field'.
--- <br> "Set Unit: `Unit`'s Integer Field: `IntegerField` to Value: `Value`"
---@see BlzSetUnitIntegerField
---@param whichUnit unit default: `GetLastCreatedItem()`
---@param whichField unitintegerfield
---@param value integer default: `1`
function BlzSetUnitIntegerFieldBJ(whichUnit, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetUnitIntegerField(whichUnit, whichField, value)
end

-- ===========================================================================

--- 'Unit - Set Unit Real Field'. <br> "Set Unit: `Unit`'s Real Field: `RealField` to Value: `Value`"
---@see BlzSetUnitRealField
---@param whichUnit unit default: `GetLastCreatedItem()`
---@param whichField unitrealfield
---@param value number default: `300`
function BlzSetUnitRealFieldBJ(whichUnit, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetUnitRealField(whichUnit, whichField, value)
end

-- ===========================================================================

--- 'Unit - Set Unit String Field'.
--- <br> "Set Unit: `Unit`'s String Field: `StringField` to Value: `Value`"
---@see BlzSetUnitStringField
---@param whichUnit unit default: `GetLastCreatedItem()`
---@param whichField unitstringfield
---@param value string
function BlzSetUnitStringFieldBJ(whichUnit, whichField, value)
	bj_lastInstObjFuncSuccessful = BlzSetUnitStringField(whichUnit, whichField, value)
end
--  Unit Weapon

-- ===========================================================================

--- 'Unit - Set Unit Weapon Boolean Field'.
--- <br> "Set Unit: `Unit`'s Weapon Boolean Field: `BooleanField` at Index:`Index` to Value: `Value`"
---@see BlzSetUnitWeaponBooleanField
---@param whichUnit unit default: `GetLastCreatedItem()`
---@param whichField unitweaponbooleanfield
---@param index integer default: `0`
---@param value boolean default: `true`
function BlzSetUnitWeaponBooleanFieldBJ(whichUnit, whichField, index, value)
	bj_lastInstObjFuncSuccessful = BlzSetUnitWeaponBooleanField(whichUnit, whichField, index, value)
end

-- ===========================================================================

--- 'Unit - Set Unit Weapon Integer Field'.
--- <br> "Set Unit: `Unit`'s Weapon Integer Field: `IntegerField`at Index:`Index` to Value: `Value`"
---@see BlzSetUnitWeaponIntegerField
---@param whichUnit unit default: `GetLastCreatedItem()`
---@param whichField unitweaponintegerfield
---@param index integer default: `0`
---@param value integer default: `1`
function BlzSetUnitWeaponIntegerFieldBJ(whichUnit, whichField, index, value)
	bj_lastInstObjFuncSuccessful = BlzSetUnitWeaponIntegerField(whichUnit, whichField, index, value)
end

-- ===========================================================================

--- 'Unit - Set Unit Weapon Real Field'.
--- <br> "Set Unit: `Unit`'s Weapon Real Field: `RealField` at Index:`Index` to Value: `Value`"
---@see BlzSetUnitWeaponRealField
---@param whichUnit unit default: `GetLastCreatedItem()`
---@param whichField unitweaponrealfield
---@param index integer default: `0`
---@param value number default: `300`
function BlzSetUnitWeaponRealFieldBJ(whichUnit, whichField, index, value)
	bj_lastInstObjFuncSuccessful = BlzSetUnitWeaponRealField(whichUnit, whichField, index, value)
end

-- ===========================================================================

--- 'Unit - Set Unit Weapon String Field'.
--- <br> "Set Unit: `Unit`'s Weapon String Field: `StringField` at Index:`Index` to Value: `Value`"
---@see BlzSetUnitWeaponStringField
---@param whichUnit unit default: `GetLastCreatedItem()`
---@param whichField unitweaponstringfield
---@param index integer default: `0`
---@param value string
function BlzSetUnitWeaponStringFieldBJ(whichUnit, whichField, index, value)
	bj_lastInstObjFuncSuccessful = BlzSetUnitWeaponStringField(whichUnit, whichField, index, value)
end
