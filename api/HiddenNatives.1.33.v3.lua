--[[
	Attached to https://www.hiveworkshop.com/threads/a-comprehensive-guide-to-mapping-in-lua.341880/
	Compiled from jassdoc: hidden natives, useful natives of common.ai and Lua helpers by tools/update_api.py
]]

---@meta
---@diagnostic disable

_GV = nil ---@type userdata
globals = _GV


--- Converts a four-letter string (aka rawcode) to a corresponding 32-bit integer value.
---
--- Only available in Lua. Jass compiler simply uses 'ABCD' syntax.
---
--- **Bug:** it only converts 7-bit letters correctly. Map protection that uses characters 128-255
--- will have incorrectly converted FourCC codes (the game has per-character byte overflow).
---@param id string 4-letter rawcode (use `string.byte` for 1-letter conversion).
---@return integer
function FourCC(id) end	-- (defined by the game in Lua)

--- Create and return a table with an __index metatable that returns the default value as fallback.
---
--- Changing this metatable (or rather its __index metamethod) will break behaviour.
---@param default any fallback value to replace nil.
---@return table
function __jarray(default) end	-- (defined by the game in Lua)

--- Returns true if a unit is alive. Returns false if dead or handle is null.
---
--- Always use this over IsUnitAliveBJ (doesn't suffer from the known bugs of IsUnitAliveBJ).
---
--- **Note:** Internally, this checks unit's isDead flag (256 or 0x100) instead of health.
---@param id unit
---@return boolean
function UnitAlive(id) end	-- (native of common.ai)

--- Gets the gold cost of a unit-type.
---
--- **Bug:** Crashes the game for hero ids (tested in a normal script).
---@param unitid integer Rawcode to specify unit type.
---@return integer
function GetUnitGoldCost(unitid) end	-- (native of common.ai)

--- Gets the lumber cost of a unit-type.
---
--- **Bug:** Crashes the game for hero ids (tested in a normal script).
---@param unitid integer Rawcode to specify unit type.
---@return integer
function GetUnitWoodCost(unitid) end	-- (native of common.ai)

--- Gets the building time of a unit-type.
---
--- **Patch:** 1.07.
---@param unitid integer Rawcode to specify unit type.
---@return integer buildTimeInSeconds
function GetUnitBuildTime(unitid) end	-- (native of common.ai)

--- Returns how many `unit`s of a certain type a `player` has.
---
--- Counts units in training, heroes during revive and buildings in construction. Doesn't count dead
--- units. Buildings in the process of upgrading count as the type they are upgrading to.
---@param p player
---@param unitid integer
---@return integer
function GetPlayerUnitTypeCount(p, unitid) end	-- (native of common.ai)

--- Removes an ability like `UnitRemoveAbility`: level
--- is set to 0 and skill points are not refunded.
---
--- The ability can be skilled again.
---
--- **Bug:** Intended only for heroes. While it works to remove abilities from regular units too,
--- the UI is not instantly updated to remove the icon too.
---
--- **Note:** **Example (Lua, 2.0.2):**
---
--- ```lua
--- -- Test hero ability remove on a hero vs unit
--- heroStr = CreateUnit(Player(0), FourCC("Otch"), -100, 0, 90)
--- heroStrAbilRawcode = FourCC("AOws") -- tauren stomp (max lvl 3)
--- UnitAddAbility(heroStr, heroStrAbilRawcode)
---
--- -- Ability is removed instantly from a hero
--- BlzDeleteHeroAbility(heroStr, heroStrAbilRawcode)
---
--- -- Now with a non-hero footman:
--- footman = CreateUnit(Player(0), FourCC("hfoo"), 200, 0, 90)
--- footmanManaAuraRawcode = FourCC("AHab")
--- UnitAddAbility(footman, footmanManaAuraRawcode)
---
--- -- UnitRemoveAbility works immediately
--- UnitRemoveAbility(footman, footmanManaAuraRawcode)
---
--- -- When used on a regular unit: removes the ability immediately,
--- -- but the ability icon is not removed until you click again
--- -- or until the entire UI is refreshed (Alt+Tab)
--- BlzDeleteHeroAbility(footman, footmanManaAuraRawcode)
--- ```
---@param unitHandle unit hero unit.
---@param abilID integer ability rawcode.
function BlzDeleteHeroAbility(unitHandle, abilID) end	-- (hidden native)

--- Returns the current skin ID (the rawcode of the object by default).
---
--- **Example (Lua, v2.0.2):**
---
--- ```lua
--- tree0 = CreateDestructable(FourCC("ATtr"), -256, 256, 180.0, 1.0, 0)
--- print(BlzGetDestructableSkin(tree0)) --> returns 1096053874 aka FourCC("ATtr")
--- ```
---
--- **Note:** Lua: Exported as an API function.
---
---@see BlzSetDestructableSkin
---@see BlzCreateDestructableWithSkin
---@see BlzCreateDestructableZWithSkin
---@see BlzCreateDeadDestructableWithSkin
---@see BlzCreateDeadDestructableZWithSkin
---@see BlzCreateUnitWithSkin
---@see BlzSetUnitSkin
---@see BlzCreateItemWithSkin
---@see BlzSetItemSkin
---@param destHandle destructable
---@return integer
function BlzGetDestructableSkin(destHandle) end	-- (hidden native)

---@alias heroattributeId
---| 1 # GetHandleId( HERO_ATTRIBUTE_STR )
---| 2 # GetHandleId( HERO_ATTRIBUTE_INT )
---| 3 # GetHandleId( HERO_ATTRIBUTE_AGI )

--- Returns index representing hero's attribute:
---
--- - 0 = not a hero / invalid
--- - 1 = strength
--- - 2 = intelligence
--- - 3 = agility
---
--- Note, in-game UI has a different order: 1. str, 2. agi 3. int.
---
--- Use ConvertHeroAttribute(i) on the return value to get the actual heroattribute (such as
--- HERO_ATTRIBUTE_STR for the human paladin) and GetHandleId() to convert back.
---
--- **Note:** **Test code (Lua, 2.0.2):**
---
--- ```lua
--- heroStr = CreateUnit(Player(0), FourCC("Otch"), -100, 0, 90)
--- heroAgi = CreateUnit(Player(0), FourCC("Obla"), 0, 0, 90)
--- heroInt = CreateUnit(Player(0), FourCC("Ofar"), 100, 0, 90)
---
--- footman = CreateUnit(Player(0), FourCC("hfoo"), 200, 0, 90)
---
--- print(BlzGetHeroPrimaryStat(heroStr))
--- print(BlzGetHeroPrimaryStat(heroAgi))
--- print(BlzGetHeroPrimaryStat(heroInt))
--- print(BlzGetHeroPrimaryStat(footman))
--- ```
---@param whichHero unit hero unit.
---@return heroattributeId
function BlzGetHeroPrimaryStat(whichHero) end	-- (hidden native)

--- Lua, 2.0.2: always returns zero. Apparently, "whichHero" parameter was supposed to be a
--- "unitTypeId" (a rawcode) but is wrongly defined in the game API as `unit`.
---@param whichHero unit
---@return integer
function BlzGetHeroPrimaryStatById(whichHero) end	-- (hidden native)

--- Returns hero's attribute value, otherwise returns 0
--- (unit is null or not a hero, invalid stat index).
---
--- Equivalent to `GetHeroStr`/`GetHeroAgi`/`GetHeroInt`. Item
--- bonuses and 'Aamk' Attribute Bonus ability count correctly.
---
--- **Note:** **Test code (Lua, 2.0.2):**
---
--- ```lua
--- heroStr = CreateUnit(Player(0), FourCC("Otch"), -100, 0, 90)
--- heroAgi = CreateUnit(Player(0), FourCC("Obla"), 0, 0, 90)
--- heroInt = CreateUnit(Player(0), FourCC("Ofar"), 100, 0, 90)
---
--- itemAll = UnitAddItemById(heroStr, FourCC("ckng"))
--- itemAgi = UnitAddItemById(heroAgi, FourCC("rag1"))
--- itemInt = UnitAddItemById(heroInt, FourCC("ciri"))
---
--- UnitAddAbility(heroStr, FourCC("Aamk"))
--- UnitAddAbility(heroAgi, FourCC("Aamk"))
--- UnitAddAbility(heroInt, FourCC("Aamk"))
---
--- for _, hero in pairs({heroStr, heroAgi, heroInt}) do
--- 	local str,agi,int = BlzGetHeroStat(hero, 1, false), BlzGetHeroStat(hero, 3, false), BlzGetHeroStat(hero, 2, false)
--- 	local strB,agiB,intB = BlzGetHeroStat(hero, 1, true), BlzGetHeroStat(hero, 3, true), BlzGetHeroStat(hero, 2, true)
--- 	local strOld, agiOld, intOld = GetHeroStr(hero, false), GetHeroAgi(hero, false), GetHeroInt(hero, false)
--- 	local strOldB, agiOldB, intOldB = GetHeroStr(hero, true), GetHeroAgi(hero, true), GetHeroInt(hero, true)
--- 	local name = GetUnitName(hero)
--- 	print(name .." blz base:  ".. str     .."/".. agi     .."/".. int)
--- 	print(name .." blz total: ".. strB    .."/".. agiB    .."/".. intB)
--- 	print(name .." old base:  ".. strOld  .."/".. agiOld  .."/".. intOld)
--- 	print(name .." old total: ".. strOldB .."/".. agiOldB .."/".. intOldB)
--- end
--- ```
---
---@see GetHeroStatBJ
---@param whichHero unit target unit.
---@param whichStat heroattributeId attribute index: - 1 = strength - 2 = intelligence - 3 = agility Note, in-game UI has a different order: 1. str, 2. agi 3. int.
---@param includeBonuses boolean true - count bonuses; false - base stat.
---@return integer
function BlzGetHeroStat(whichHero, whichStat, includeBonuses) end	-- (hidden native)

---@alias armortypeId
---| 0 # GetHandleId( ARMOR_TYPE_WHOKNOWS )
---| 1 # GetHandleId( ARMOR_TYPE_FLESH )
---| 2 # GetHandleId( ARMOR_TYPE_METAL )
---| 3 # GetHandleId( ARMOR_TYPE_WOOD )
---| 4 # GetHandleId( ARMOR_TYPE_ETHREAL )
---| 5 # GetHandleId( ARMOR_TYPE_STONE )

--- Gets unit's armor type aka "Combat - Armor Type" aka unit integer field 'uarm'.
---
--- Equivalent to `BlzGetUnitIntegerField(targetUnit, UNIT_IF_ARMOR_TYPE)`.
---
--- DO NOT CONFUSE with "Combat - Defense Type" 'udty', which shows up as icon in unit UI.
---
--- Returns an index from 0 to 5:
---
--- - 0 aka `ARMOR_TYPE_WHOKNOWS` - also returned on error
--- - 1 aka `ARMOR_TYPE_FLESH`
--- - 2 aka `ARMOR_TYPE_METAL`
--- - 3 aka `ARMOR_TYPE_WOOD`
--- - 4 aka `ARMOR_TYPE_ETHREAL`
--- - 5 aka `ARMOR_TYPE_STONE`
---
--- Use ConvertArmorType(i) on the return value to receive the actual armortype (such as
--- ARMOR_TYPE_METAL for the human paladin) and GetHandleId() to convert back.
---
--- **Note:** **Test code (Lua, 2.0.2):**
---
--- ```lua
--- heroStr = CreateUnit(Player(0), FourCC("Otch"), 300, 0, 90) -- Tauren hero; we: flesh
--- peasant = CreateUnit(Player(0), FourCC("hpea"), 400, 0, 90) -- human builder; we: flesh
--- footman = CreateUnit(Player(0), FourCC("hfoo"), 500, 0, 90) -- footman; we: metal
--- catapult = CreateUnit(Player(0), FourCC("ocat"), 600, 0, 90) -- orc catapult; we: wood
--- farmhouse = CreateUnit(Player(0), FourCC("hhou"), 600, 256, 90) -- human farmhouse; we: wood
--- magebuilding = CreateUnit(Player(0), FourCC("hars"), 600, 512, 90) -- human mage building; we: stone
--- portal = CreateUnit(Player(0), FourCC("hprt"), 600, 768, 90) -- scenario portal; we: ethereal
---
---
--- print(BlzGetUnitArmorType(nil)) -- 0 aka `ARMOR_TYPE_WHOKNOWS`
--- print(BlzGetUnitArmorType(heroStr)) -- 1 aka `ARMOR_TYPE_FLESH`
--- print(BlzGetUnitArmorType(peasant)) -- 1 aka `ARMOR_TYPE_FLESH`
--- print(BlzGetUnitArmorType(footman)) -- 2 aka `ARMOR_TYPE_METAL`
--- print(BlzGetUnitArmorType(catapult)) -- 3 aka `ARMOR_TYPE_WOOD`
--- print(BlzGetUnitArmorType(farmhouse)) -- 3 aka `ARMOR_TYPE_WOOD`
--- print(BlzGetUnitArmorType(magebuilding)) -- 5 aka `ARMOR_TYPE_STONE`
--- print(BlzGetUnitArmorType(portal)) -- 4 aka `ARMOR_TYPE_ETHREAL`
---
--- print(BlzGetUnitIntegerField(magebuilding, UNIT_IF_ARMOR_TYPE))
--- print(BlzGetUnitIntegerField(portal, UNIT_IF_ARMOR_TYPE))
--- ```
---
---@see armortype
---@see ConvertArmorType
---@see ITEM_IF_ARMOR_TYPE aka 'iarm'.
---@see itemintegerfield for items' armor type.
---@param whichUnit unit target unit.
---@return armortypeId
function BlzGetUnitArmorType(whichUnit) end	-- (hidden native)

---@alias movetypeId
---| 0 # GetHandleId( MOVE_TYPE_UNKNOWN )
---| 1 # GetHandleId( MOVE_TYPE_FOOT )
---| 2 # GetHandleId( MOVE_TYPE_FLY )
---| 4 # GetHandleId( MOVE_TYPE_HORSE )
---| 8 # GetHandleId( MOVE_TYPE_HOVER )
---| 16 # GetHandleId( MOVE_TYPE_FLOAT )
---| 32 # GetHandleId( MOVE_TYPE_AMPHIBIOUS )
---| 64 # GetHandleId( MOVE_TYPE_UNBUILDABLE )

--- Gets unit's movement type aka "Movement - Type" aka unit integer field 'umvt'.
---
--- Equivalent to `BlzGetUnitIntegerField(targetUnit, UNIT_IF_MOVE_TYPE)`.
---
--- Returns number corresponding to the enabled type:
---
--- - 0 aka `MOVE_TYPE_UNKNOWN`
--- - 1 aka `MOVE_TYPE_FOOT`
--- - 2 aka `MOVE_TYPE_FLY`
--- - 4 aka `MOVE_TYPE_HORSE`
--- - 8 aka `MOVE_TYPE_HOVER`
--- - 16 aka `MOVE_TYPE_FLOAT`
--- - 32 aka `MOVE_TYPE_AMPHIBIOUS`
--- - 64 aka `MOVE_TYPE_UNBUILDABLE`
---
--- Use ConvertMoveType(i) on the return value to receive the actual movetype (such as
--- MOVE_TYPE_FOOT for the human paladin) and GetHandleId() to convert back.
---
--- **Note:** **Test code (Lua, 2.0.2):**
---
--- ```lua
--- tower = CreateUnit(Player(0), FourCC("hwtw"), 100, 0, 90) -- watchtower, none
--- peasant = CreateUnit(Player(0), FourCC("hpea"), 300, 0, 90) -- peasant, foot
--- hippogryph = CreateUnit(Player(0), FourCC("hgry"), 400, 0, 90) -- hippo, fly
--- knight = CreateUnit(Player(0), FourCC("hkni"), 500, 0, 90) -- human knight, horse
--- sorceress = CreateUnit(Player(0), FourCC("hsor"), 600, 0, 90) -- human female mage, hover
--- boat = CreateUnit(Player(0), FourCC("hbot"), 700, 0, 90) -- trading vessel, float
--- shipyard = CreateUnit(Player(0), FourCC("hshy"), 900, 0, 90) -- shipyard building, float
--- naga = CreateUnit(Player(0), FourCC("nnsw"), 1000, 0, 90) -- naga sirene, amphibious
--- -- TODO: unbuildable type = CreateUnit(Player(0), FourCC(""), 1100, 0, 90) --
---
--- moveTest = {tower, 0, peasant, 1, hippogryph, 2, knight, 4, sorceress, 8,
--- boat, 16, shipyard, 16, naga, 32}
--- for i = 1, #moveTest, 2 do
--- 	local unit, expectedType = moveTest[i], moveTest[i+1]
--- 	local getMoveType, getIntField = BlzGetUnitMovementType(unit), BlzGetUnitIntegerField(unit, UNIT_IF_MOVE_TYPE)
--- 	print(i ..": move type native/intfield=".. getMoveType .."/".. getIntField ..", expected=".. expectedType)
--- end
--- ```
---@param whichUnit unit target unit.
---@return movetypeId
function BlzGetUnitMovementType(whichUnit) end	-- (hidden native)

--- Unknown (v2.0.2).
---@param minx number
---@param maxx number
---@param miny number
---@param maxy number
---@return boolean
function BlzSetCameraGuardBand(minx, maxx, miny, maxy) end	-- (hidden native)

--- Broken.
---
--- **Note:** Lua: Exported as an API function. (v2.0.2.22796):
--- I couldn't get it to work with the test code below.
---
--- ```lua
--- -- Spawns 4 trees with 4 different skin variations
--- tree0 = CreateDestructable(FourCC("ATtr"), -256, 256, 180, 1, 0)
--- tree1 = CreateDestructable(FourCC("ATtr"), 0, 256, 180, 1, 1)
--- tree2 = CreateDestructable(FourCC("ATtr"), 256, 256, 180, 1, 2)
--- tree3 = CreateDestructable(FourCC("ATtr"), 512, 256, 180, 1, 3)
---
--- -- Does not change the returned skin ID:
--- BlzSetDestructableSkin(tree1, FourCC("WTst")) -- another random tree destructable
--- ```
---
---@see BlzGetDestructableSkin
---@see BlzCreateDestructableWithSkin
---@see BlzCreateDestructableZWithSkin
---@see BlzCreateDeadDestructableWithSkin
---@see BlzCreateDeadDestructableZWithSkin
---@see BlzCreateUnitWithSkin
---@see BlzSetUnitSkin
---@see BlzCreateItemWithSkin
---@see BlzSetItemSkin
---@param destHandle destructable
---@param skinID integer
function BlzSetDestructableSkin(destHandle, skinID) end	-- (hidden native)

--- Sets a hero's main attribute (strength, agility or intelligence).
---
--- Does nothing on a regular unit/null.
---
--- **Bug:** v2.0.2.22796: Technically, can be set to math.maxinteger,
--- math.mininteger. However, this messes up internal data and causes
--- accumulation errors, inability to reset to 0 or default etc.
---
--- ```lua
--- heroAgi = CreateUnit(Player(0), FourCC("Obla"), 0, 0, 90)
---
--- -- Max/Min int32 bug:
--- -- Set to max integer: max armor, atk etc.
--- BlzSetHeroPrimaryStat(heroAgi, math.maxinteger)
--- -- Set to min integer:
--- BlzSetHeroPrimaryStat(heroAgi, math.mininteger)
---
--- -- This no longer resets correctly: attack can be 2-4k, armor at 0
--- -- Call it twice and armor is set to -2:
--- BlzSetHeroPrimaryStat(heroAgi, 0)
---
--- -- Repeated invocations may still increase attack,
--- BlzSetHeroPrimaryStat(heroAgi, 42)
--- ```
---
--- **Note:** Example (Lua, v2.0.2):**
---
--- ```lua
--- heroStr = CreateUnit(Player(0), FourCC("Otch"), -100, 0, 90)
--- heroAgi = CreateUnit(Player(0), FourCC("Obla"), 0, 0, 90)
--- heroInt = CreateUnit(Player(0), FourCC("Ofar"), 100, 0, 90)
---
--- -- Set the main attribute for each hero
--- BlzSetHeroPrimaryStat(heroStr, 42)
--- BlzSetHeroPrimaryStat(heroAgi, 42)
--- BlzSetHeroPrimaryStat(heroInt, 42)
--- ```
---@param whichHero unit target hero unit.
---@param whichStat integer set main attribute to this value.
function BlzSetHeroPrimaryStat(whichHero, whichStat) end	-- (hidden native)

--- Sets hero's attribute value by attribute index.
---
--- **Note:** The hero can only die if the max HP drops below
--- 1.0. Mana values <=0 do not show up under portrait.
---
--- **Note:** **Example (Lua, v2.0.2):**
---
--- ```lua
--- heroStr = CreateUnit(Player(0), FourCC("Otch"), -100, 0, 90)
--- heroAgi = CreateUnit(Player(0), FourCC("Obla"), 0, 0, 90)
--- heroInt = CreateUnit(Player(0), FourCC("Ofar"), 100, 0, 90)
---
--- itemAll = UnitAddItemById(heroStr, FourCC("ckng"))
--- itemAgi = UnitAddItemById(heroAgi, FourCC("rag1"))
--- itemInt = UnitAddItemById(heroInt, FourCC("ciri"))
---
--- for index, hero in pairs({heroStr, heroInt, heroAgi}) do
--- 	for i = 1, 3 do
--- 		BlzSetHeroStatEx(hero, i, i, false)
--- 	end
--- 	for i = 1, 3 do
--- 		BlzSetHeroStatEx(hero, i, i*4, true)
--- 	end
--- end
--- ```
---
--- **Note:** Examples and calculations for permanent parameter true/false:
--- - 36 -> 16 transition, permanent = true: Subtracts the entire bonus
---   value granted by 20 strength points (20*25 = 500) from current HP.
---     - 500/1000 hp -> 1.0/500 HP
---     - 750/1000 hp -> 250/500 HP
--- - 36 -> 16 transition, permanent = false: Current HP
---   is reduced by the relative amount of Max HP lost.
--- oldMaxHp = 1000; newMaxHp = 500; factor = oldMaxHp / newMaxHp = 0.5x; newCurrentHp = oldCurrentHp * factor = 750 * 0.5 = 375.
---     - 500/1000 hp -> 500/500 HP
---     - 750/1000 hp -> 375/500 HP
---
--- - 16 -> 36 transition, permanent = true: Adds the entire
---   bonus value granted by strength point to current HP.
---     - 250/500 hp -> 750/1000 hp
---     - 500/500 hp -> 1000/1000 hp
--- - 16 -> 36 transition, permanent = false: Current HP is
---   increased by the relative amount of Max HP gained.
--- oldMaxHp = 500; newMaxHp = 1000; factor = 500 / 1000 = 2.0x; newCurrentHp = 100 * 2 = 200.
---     - 100/500 hp -> 200/1000 hp
---     - 250/500 hp -> 500/1000 hp
---     - 500/500 hp -> 1000/1000 hp
---
---@see SetHeroStr
---@see SetHeroAgi
---@see SetHeroInt
---@see ModifyHeroStat
---@see SetHeroStat
---@see GetHeroStatBJ
---@see GetUnitState
---@see SetUnitState
---@see UNIT_STATE_LIFE
---@see UNIT_STATE_MANA
---@param whichHero unit target hero unit.
---@param whichStat heroattributeId attribute index: 1 = strength, 2 = intelligence, 3 = agility (note different order in game).
---@param statValue integer new value.
---@param permanent boolean scale current life/mana by absolute bonus value difference? Otherwise relative to % of max amount lost. Only relevant for strength and intelligence. See notes for an example. - true: Add/subtract entire bonus value - false: Add/subtract relative bonus value, depending on how much percent% max life/mana was added or lost.
function BlzSetHeroStatEx(whichHero, whichStat, statValue, permanent) end	-- (hidden native)

--- Sets unit's movement type aka "Movement - Type" aka unit integer field 'umvt'.
---
--- Equivalent to `BlzSetUnitIntegerField(targetUnit, UNIT_IF_MOVE_TYPE, movementTypeNumber)`.
---
--- **Bug:** v2.0.2.22796: Changes the field value, but it has no effect.
---
--- **Note:** **Example (Lua, v2.0.2):**
---
--- ```lua
--- heroStr = CreateUnit(Player(0), FourCC("Otch"), -100, 0, 90)
--- BlzSetUnitMovementType(heroStr, 32)
--- ```
---
---@see BlzGetUnitMovementType
---@param whichUnit unit
---@param movementType movetypeId
function BlzSetUnitMovementType(whichUnit, movementType) end	-- (hidden native)

--- Unknown.
---@param soundLabel string
---@param x number
---@param y number
function ClearStackedSound(soundLabel, x, y) end	-- (hidden native)

--- Unknown.
---@param soundLabel string
---@param hRect rect
function ClearStackedSoundRect(soundLabel, hRect) end	-- (hidden native)

--- Does nothing in release builds.
---@param unused integer
function DebugBreak(unused) end	-- (hidden native)

--- Unknown.
---@param dialogHandle dialog
function DialogSetAsync(dialogHandle) end	-- (hidden native)

--- Unknown, probably be related to Reforged dialogue scenes.
---@param skinId integer
---@param playerColor playerColor
---@param speaker string
---@param dialogue string
---@param sceneDuration number
---@param dialogueDuration number
function SetCinematicSceneWithSkinId(skinId, playerColor, speaker, dialogue, sceneDuration, dialogueDuration) end	-- (hidden native)

--- Unknown, must be related to Reforged FaceFX
--- animations. Maybe some of the campaign maps use this?
---@param soundHandle sound
---@param facialAnimationPlaybackMode integer
---@return boolean
function SetSoundFacialAnimationPlaybackMode(soundHandle, facialAnimationPlaybackMode) end	-- (hidden native)

--- Unknown.
---
---@see SetStackedSoundBJ
---@param soundLabel string
---@param x number
---@param y number
function SetStackedSound(soundLabel, x, y) end	-- (hidden native)

--- Unknown.
---@param soundLabel string
---@param hRect rect
function SetStackedSoundRect(soundLabel, hRect) end	-- (hidden native)
