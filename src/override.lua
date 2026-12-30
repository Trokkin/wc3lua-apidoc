---@meta
---@diagnostic disable

-- Every manual correction of the API, applied last by tools/update_api.py. The rest
-- is generated from the game files and jassdoc. Same syntax as the API: write the
-- declaration (function, constant or class) with only the lines that should change.
--
--   ---@param name type          replaces the type, keeps the rest
--   ---@param name type text     also replaces the description, and/or the default
--                                and limit if given as "= `1`, lim: `[0,)`."
--   ---@return type text         same for the return value
--   --- text                     replaces the whole description
--   ---@add text                 adds a paragraph to the description
--   ---@add text                 the same at the top: first if it starts with an editor
--                                name like 'Math - Cosine', else right after that name
--   ---@omit text                removes this text from the description
--   ---@omit start of text...    removes the whole sentence starting like this
--   ---@see, ---@deprecated      are added
--
-- The value of a constant written here is ignored.
--
-- BJs marked "use native instead" need no entries: correct the native. They take its
-- types, defaults and limits, but show only the texts written for the BJ itself.
--
-- `---@nullable Name Prefix*` below lists functions whose normal result can be nil.
-- `?` spreads by itself to wrappers that only pass the value on, and is found
-- automatically where the game's scripts pass, check or return null, or where the
-- World Editor's default is nil.
--
-- Functions that return nil only when misused (GetTriggerUnit outside of its event,
-- CreateUnit with a bad id) are left out on purpose: with `?`, LuaLS would report
-- every ordinary use of them.
--
-- Keep only what the sources do not say. Links between BJs, natives and events are
-- generated, and natives without docs get the World Editor hint of the BJ
-- paired with them in func_inheritance.json;
-- getter <-> setter links and names of return values are not worth a line.
-- Neither is what a BJ does: its body is right below the docs. Obscure behavior belongs
-- to natives.

-- ------------------------------------------------------- names of enum aliases

-- `---@alias name type` lists all constants of that JASS type. The names come from
-- the natives (ConvertPlayerColor: playercolor -> playerColor). Only these differ,
-- mostly because the alias would be named exactly like its type.
---@alias racePick race
---@alias gameVersion version
---@alias racePreference racepreference
---@alias mapPlacement placement
---@alias equipmentTypePick equipmentType
---@alias itemTagPick itemTag

-- With literal values the list is taken as is.
---@alias heroattributeId
---| 1 # GetHandleId( HERO_ATTRIBUTE_STR )
---| 2 # GetHandleId( HERO_ATTRIBUTE_INT )
---| 3 # GetHandleId( HERO_ATTRIBUTE_AGI )

---@alias armortypeId
---| 0 # GetHandleId( ARMOR_TYPE_WHOKNOWS )
---| 1 # GetHandleId( ARMOR_TYPE_FLESH )
---| 2 # GetHandleId( ARMOR_TYPE_METAL )
---| 3 # GetHandleId( ARMOR_TYPE_WOOD )
---| 4 # GetHandleId( ARMOR_TYPE_ETHREAL )
---| 5 # GetHandleId( ARMOR_TYPE_STONE )

---@alias movetypeId
---| 0 # GetHandleId( MOVE_TYPE_UNKNOWN )
---| 1 # GetHandleId( MOVE_TYPE_FOOT )
---| 2 # GetHandleId( MOVE_TYPE_FLY )
---| 4 # GetHandleId( MOVE_TYPE_HORSE )
---| 8 # GetHandleId( MOVE_TYPE_HOVER )
---| 16 # GetHandleId( MOVE_TYPE_FLOAT )
---| 32 # GetHandleId( MOVE_TYPE_AMPHIBIOUS )
---| 64 # GetHandleId( MOVE_TYPE_UNBUILDABLE )

-- `---@alias name PREFIX_*` lists all constants with this prefix.
-- Parameters get these by themselves where the World Editor has a list of the same
-- constants.
---@alias cameraMargin integer CAMERA_MARGIN_*
---@alias metaKey integer METAKEY_*
---@alias campIndex bj_CAMPAIGN_INDEX_*
---@alias cineIndex bj_CINEMATICINDEX_*
---@alias allianceState bj_ALLIANCE_*
---@alias keyEventType bj_KEYEVENTTYPE_*
---@alias keyEventKey bj_KEYEVENTKEY_*
---@alias mouseEvent bj_MOUSEEVENTTYPE_*
---@alias boundsAdjust bj_CAMERABOUNDS_ADJUST_*
---@alias questState bj_QUESTTYPE_*
---@alias questMsgType bj_QUESTMESSAGE_*
---@alias sortType bj_SORTTYPE_*
---@alias removeBuffs bj_REMOVEBUFFS_*
---@alias buffPolarity bj_BUFF_POLARITY_*
---@alias buffResist bj_BUFF_RESIST_*
---@alias heroStat bj_HEROSTAT_*
---@alias modifyMethod bj_MODIFYMETHOD_*
---@alias unitStateAdjMethod bj_UNIT_STATE_METHOD_*
---@alias gateOp bj_GATEOPERATION_*
---@alias cacheType bj_GAMECACHE_*
---@alias htType bj_HASHTABLE_*
---@alias itemStatus bj_ITEM_STATUS_*
---@alias itemCodeStatus bj_ITEMCODE_STATUS_*
---@alias campIconStyle bj_CAMPPINGSTYLE_*
---@alias corpseCreation bj_CORPSETYPE_*
---@alias elevatorWall bj_ELEVATOR_WALL_TYPE_*
---@alias pingStyle bj_MINIMAPPINGSTYLE_*
---@alias fadeType bj_CINEFADETYPE_*
---@alias timeType bj_TIMETYPE_*

-- `---@alias name type editortype` lists the values of this World Editor type.
---@alias cineFilterTexture string cinefiltertexture
---@alias weathereffectId integer weathereffectcode
---@alias lightningCode string lightningtype

-- ------------------------------------------------------------------ nil result

-- No such unit, item or slot.
---@nullable BlzGroupUnitAt GetHeroProperName UnitAddItemById UnitRemoveItemFromSlot
---@nullable CreateCorpse RestoreUnit BlzGetAbsorbingItem GetKillingUnit
---@nullable GetUnitRallyUnit GetUnitRallyDestructable
---@nullable UnitItemInBagSlot UnitItemInEquipmentSlot
---@nullable UnitUnequipItemFromSlot BlzUnitUnequipItemFromSlot
-- An order or spell without such a target.
---@nullable GetOrderTarget GetOrderTargetDestructable GetOrderTargetItem GetOrderTargetUnit
---@nullable GetSpellTargetDestructable GetSpellTargetItem GetSpellTargetUnit
-- No visibility at both ends.
---@nullable AddLightning AddLightningEx
-- The label is not found.
---@nullable Load*Handle

-- ------------------------------------------------------------------- constants

---@add the buttons to order units around, like ITEM_BUTTON, Reappear/update every selection. In 1.32.x Moving this glitches instead one has to move `BlzGetFrameByName("CommandButton_0", 0)..("CommandButton_11", 0)`.
ORIGIN_FRAME_COMMAND_BUTTON = nil

---@add parent of all HERO_BUTTONS, HeroButtons share the same visibility.
ORIGIN_FRAME_HERO_BAR = nil

---@add `[0..6]` the clickable buttons of own/allied heroes on the left of the screen.
ORIGIN_FRAME_HERO_BUTTON = nil

---@add `[0..6]` connected to HeroButtons.
ORIGIN_FRAME_HERO_HP_BAR = nil

---@add `[0..6]` connected to HeroButtons.
ORIGIN_FRAME_HERO_MANA_BAR = nil

---@add The glowing when a hero has skillpoints; connected to HeroButtons. They reappear when a hero gains a new skillpoint even when all originframes are hidden.
ORIGIN_FRAME_HERO_BUTTON_INDICATOR = nil

---@add `[0..5]` Items in the inventory. Reappear/updates every selection, When its parent is visible. In 1.32.x Moving this glitches instead one has to move `BlzGetFrameByName("InventoryButton_0", 0)..("InventoryButton_5", 0)`.
ORIGIN_FRAME_ITEM_BUTTON = nil

---@add `[0..4]` 0 is the Button at top to 4 Button at the bottom.
ORIGIN_FRAME_MINIMAP_BUTTON = nil

---@add Menu, allies, Log/chat, Quest. To stop the Hotkey one needs to disable the frame. When one of the menues is closed the buttons are renabled automatically.
ORIGIN_FRAME_SYSTEM_BUTTON = nil

---@add print frame for game display message / DisplayTextToPlayer.
ORIGIN_FRAME_UNIT_MSG = nil

---@add Frame: UpKeep Change Warning Message, below the dayTime Clock.
ORIGIN_FRAME_TOP_MSG = nil

---@add Face of the main selected Unit, uses a different coordination system 0,0 being the absolute bottomLeft which makes it difficult to be used together with other frames (not 4:3, like for the others).
ORIGIN_FRAME_PORTRAIT = nil

---@add the visible playground, units, items, effects, fog every object participating in the game is displayed on it.
ORIGIN_FRAME_WORLD_FRAME = nil

---@add V1.32+ Does not exist until any selection was done and a short time passed. Force a Selection and wait a short time. Does only pos itself correctly with FRAMEPOINT_CENTER. Probably a String-Frame. (BlzFrameGetText, BlzFrameSetFont are working onto it and BlzFrameSetAlpha/BlzFrameSetLevel crash the game like String-Frames tend to do).
ORIGIN_FRAME_PORTRAIT_HP_TEXT = nil

---@add V1.32+ Does not exist until any selection was done and a short time passed. Force a Selection and wait a short time. Does only pos itself correctly with FRAMEPOINT_CENTER. Probably a String-Frame. (BlzFrameGetText, BlzFrameSetFont are working onto it and BlzFrameSetAlpha/BlzFrameSetLevel crash the game like String-Frames tend to do).
ORIGIN_FRAME_PORTRAIT_MANA_TEXT = nil

---@add V1.32+ The Frame has a size to fit all 8 possible Buffs.
ORIGIN_FRAME_UNIT_PANEL_BUFF_BAR = nil

---@add V1.32+ Attached to ORIGIN_FRAME_UNIT_PANEL_BUFF_BAR on default. Probably a String-Frame.
ORIGIN_FRAME_UNIT_PANEL_BUFF_BAR_LABEL = nil

-- ------------------------------------------------------------- types of common.j

---@param attackType attackType?
---@param damageType damageType?
---@param weaponType weaponType?
function UnitDamagePoint(whichUnit, delay, radius, x, y, amount, attack, ranged, attackType, damageType, weaponType) end

---@param attackType attackType?
---@param damageType damageType?
---@param weaponType weaponType?
function UnitDamageTarget(whichUnit, target, amount, attack, ranged, attackType, damageType, weaponType) end

---@param h handle?
function GetHandleId(h) end

---@see AddLightningEx works faster: https://www.thehelper.net/threads/addlightningex-faster-than-addlightning-s.130308/.
---@param codeName lightningCode
function AddLightning(codeName, checkVisibility, x1, y1, x2, y2) end

---@param whichMargin cameraMargin
function GetCameraMargin(whichMargin) end

---@param metaKey metaKey
function BlzTriggerRegisterPlayerKeyEvent(whichTrigger, whichPlayer, key, metaKey, keyDown) end

---@return metaKey
function BlzGetTriggerPlayerMetaKey() end

---@param metakey metaKey
function BlzIsMetaKeyPressed(metakey) end

-- ------------------------------------------------------- functions of common.j

---@see OrderId2StringBJ also handles Train Unit orders.
function OrderId2String(orderId) end

---@add Corresponds to the start location set for the player in World Editor. Actual start locations can be randomized.
---@see GetPlayerStartLocation Gets the player's start index.
function GetStartLocationLoc(whichStartLocation) end

---@omit This will be difficult to support with...
---@see GetEnumUnit
function ForGroup(whichGroup, callback) end

---@see EVENT_PLAYER_UNIT_SELL_ITEM
---@see EVENT_PLAYER_UNIT_PAWN_ITEM
function GetSellingUnit() end

---@see EVENT_PLAYER_UNIT_SELL_ITEM
---@see EVENT_PLAYER_UNIT_PAWN_ITEM
function GetBuyingUnit() end

---@see EVENT_PLAYER_UNIT_PAWN_ITEM
function GetSoldItem() end

---@return location `Location(0,0)` if spell is not targeted.
function GetSpellTargetLoc() end

---@return number `0` if spell is not targeted.
function GetSpellTargetX() end

---@return number `0` if spell is not targeted.
function GetSpellTargetY() end

---@add Reacts only on english names. Those are not necessarily the ones you see in object editor though. For example, Hall of the Dead is "necropolis1", Black Citadel "necropolis2".
---@add The name of custom units is `"custom_" .. rawId`, e.g. `"custom_h000"`.
---@add **Bug:** It crashes if you put a wrong string for the unit name.
---@param unitname string = `"footman"`.
function CreateUnitByName(whichPlayer, unitname, x, y, face) end

---@see CreateUnitByName use this instead.
function CreateUnitAtLocByName(id, unitname, whichLocation, face) end

---@add Add morph (crow) ability to enable this for a non-flying unit.
function SetUnitFlyHeight(whichUnit, newHeight, rate) end

---@return number facing `[0,360)`, counter-clockwise.
function GetUnitFacing(whichUnit) end

---@return number movespeed `[0,522]`.
function GetUnitMoveSpeed(whichUnit) end

---@see IssueHauntOrderAtLocBJ in case of `'ugol'`, searches for the gold mine.
function IssueBuildOrderById(whichPeon, unitId, x, y) end

---@add Handicap values are specified as multipliers, with 1.00 being normal. This refers to the Max HP values of player's units.
function GetPlayerHandicap(whichPlayer) end

---@add Experience rates are specified as multipliers, with 1.00 being normal.
function GetPlayerHandicapXP(whichPlayer) end

---@add Damage rates are specified as multipliers, with 1.00 being normal.
function GetPlayerHandicapDamage(whichPlayer) end

---@add Used to avoid desyncs before getting the selection state. This should not be used in trigger conditions (is considered a Wait action).
function SyncSelections() end

---@add Always shows fully opaque text, regardless of alpha value set.
function DisplayTextToPlayer(toPlayer, x, y, message) end

---@add **Note:** Default `(red,green,blue)` of the game's own pings: normal `(0,255,0)`, attack `(255,0,0)`, advisor `(255,255,0)`, waypoint `(255,255,255)`.
function PingMinimapEx(x, y, duration, red, green, blue, extraEffects) end

---@add **Note:** Default `(red,green,blue)` of selection circles: friend `(0,255,0)`, neutral `(255,255,0)`, enemy `(255,0,0)`.
function AddIndicator(whichWidget, red, green, blue, alpha) end

---@see LeaderboardResizeBJ to fit the board to its items afterwards, like `LeaderboardAddItemBJ` does.
function LeaderboardAddItem(lb, label, value, p) end

---@add Replaces portrait with face of `portraitUnitId` with `color` for `sceneDuration`, and displays `text` message from a `speakerTitle`.
---@param voiceoverDuration number how long the portrait plays the speaking animation. The rest would be just silent animation.
function SetCinematicScene(portraitUnitId, color, speakerTitle, text, sceneDuration, voiceoverDuration) end

---@see SetImageColor By default, images are not rendered. Images need an alpha channel in order to be displayed properly.
function CreateImage(file, sizeX, sizeY, sizeZ, posX, posY, posZ, originX, originY, originZ, imageType) end

---@see ShowUbersplat Ubersplats are not rendered when created.
function CreateUbersplat(x, y, name, red, green, blue, alpha, forcePaused, noBirthTime) end

-- ----------------------------------------------------- functions of blizzard.j

---@omit This will be difficult to support with...
function ForGroupBJ(whichGroup, callback) end

-- ------------------------------------------------------------- hidden natives

---@add Changing this metatable (or rather its __index metamethod) will break behaviour.
function __jarray(default) end

---@add Always use this over IsUnitAliveBJ (doesn't suffer from the known bugs of IsUnitAliveBJ).
function UnitAlive(id) end

---@return integer buildTimeInSeconds
function GetUnitBuildTime(unitid) end

---@add Counts units in training, heroes during revive and buildings in construction. Doesn't count dead units. Buildings in the process of upgrading count as the type they are upgrading to.
function GetPlayerUnitTypeCount(p, unitid) end

---@add The ability can be skilled again.
function BlzDeleteHeroAbility(unitHandle, abilID) end

---@add Use ConvertHeroAttribute(i) on the return value to get the actual heroattribute (such as HERO_ATTRIBUTE_STR for the human paladin) and GetHandleId() to convert back.
---@return heroattributeId
function BlzGetHeroPrimaryStat(whichHero) end

---@param whichStat heroattributeId
function BlzGetHeroStat(whichHero, whichStat, includeBonuses) end

---@param whichStat heroattributeId
function BlzSetHeroStatEx(whichHero, whichStat, statValue, permanent) end

---@add Use ConvertArmorType(i) on the return value to receive the actual armortype (such as ARMOR_TYPE_METAL for the human paladin) and GetHandleId() to convert back.
---@return armortypeId
function BlzGetUnitArmorType(whichUnit) end

---@add Use ConvertMoveType(i) on the return value to receive the actual movetype (such as MOVE_TYPE_FOOT for the human paladin) and GetHandleId() to convert back.
---@return movetypeId
function BlzGetUnitMovementType(whichUnit) end

---@param movementType movetypeId
function BlzSetUnitMovementType(whichUnit, movementType) end
