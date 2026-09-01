--[[
	Attached to https://www.hiveworkshop.com/threads/a-comprehensive-guide-to-mapping-in-lua.341880/
	Compiled from common.j of Warcraft version 1.33.0.19308 using cjass2lua v1.12 https://github.com/goshante/cjass2lua
]]

---@meta
---@diagnostic disable

-- ============================================================================
-- possible to help prevent passing bad values to native functions

---@class handle:userdata -- all Wc3 objects
---@class agent:handle -- all reference counted objects

--- Currently useless: although triggers return an event reference when you register
--- a new trigger-event, there are no useful functions.
--- You can only destroy an event object by destroying the trigger it belongs to.
---
--- The only functions that take event are: `SaveTriggerEventHandle` and `SaveTriggerEventHandleBJ`.
---@class event:agent -- a reference to an event registration
---@class player:agent -- a single player reference
--- A widget is an "interactive game object" with HP, possibly an inventory etc.
---
--- Types `unit`, `destructable`, `item` extend from widget.
--- Widget is the parent type and unit etc. are the descendant types (children).
---
--- Therefore all API functions that accept `widget` as a type, will also work with
--- any of the children types.
---
--- However if doesn't work the other way around, then you need to explicitly cast the type by pushing it through a hashtable, this is called "downcasting":
---
--- 1. Put the widget object in a hashtable
--- 2. Retrieve it as unit/destructable/item - needed since 1.24b,
--- [source](https://web.archive.org/web/20100118203210/http://wiki.thehelper.net/wc3/jass/common.j/Widget_API)
---
--- **Example**
---
--- ```{.lua}
--- hasht = InitHashtable() -- for type-casting
--- SaveWidgetHandle(hasht, 1, 1, widgetHandle) -- put as widget
--- itemHandle = LoadItemHandle(hasht, 1, 1) -- retrieve as item
--- ```
---
--- Note: It doesn't work if the widget-typed object is actually a different object type.
--- In other words, you cannot put an item into a widget hashtable and retrieve it as a unit type. The load handle function will return null. (tested v2.0.3 Lua)
---
--- See `TriggerRegisterDeathEvent` for a full practical example
---@class widget:agent -- an interactive game object with life
---@class unit:widget -- a single unit reference
---@class destructable:widget
---@class item:widget
---@class ability:agent
---@class buff:ability
---@class force:agent
---@class group:agent
---@class trigger:agent
---@class triggercondition:agent
--- Bug: wrong type, should be `extends agent` instead.
---@class triggeraction:handle
---@class timer:agent
---@class location:agent
---@class region:agent
---@class rect:agent
---@class boolexpr:agent
---@class sound:agent
---@class conditionfunc:boolexpr
---@class filterfunc:boolexpr
--- Bug: wrong type, should be `extends agent` instead.
---@class unitpool:handle
--- Bug: wrong type, should be `extends agent` instead.
---@class itempool:handle
---@class race:handle
---@class alliancetype:handle
---@class racepreference:handle
---@class gamestate:handle
---@class igamestate:gamestate
---@class fgamestate:gamestate
---@class playerstate:handle
---@class playerscore:handle
---@class playergameresult:handle
---@class unitstate:handle
---@class aidifficulty:handle
---@class eventid:handle
---@class gameevent:eventid
---@class playerevent:eventid
--- Events of this type are similar to `unitevent` but are limited to the specified player.
---
--- This can be useful to reduce the amount of triggered events, because the "condition" check
--- will be handled within the game rather than your code.
---
--- See: `TriggerRegisterPlayerUnitEvent`,
--- or BJ `TriggerRegisterAnyUnitEventBJ`, `TriggerRegisterPlayerUnitEventSimple` to register for this event.
---@class playerunitevent:eventid
--- See: `TriggerRegisterUnitEvent`, `TriggerRegisterFilterUnitEvent` to register for this event.
---@class unitevent:eventid
---@class limitop:eventid
--- Currently useless, there are no functions that take `widgetevent`.
---@class widgetevent:eventid
---@class dialogevent:eventid
---@class unittype:handle
--- Represents a game speed option at which the map can run. There are five
--- predefined settings, but only SLOWEST, SLOW, NORMAL can be set and used.
--- Setting FAST or FASTEST will automatically set it to NORMAL instead.
---
--- Warcraft 3 game speed setting:
---
--- | Menu Name   | Game constant   | Speed | 10 seconds is |
--- |----------------|--------------------|-------|---------------|
--- | High (default) | `MAP_SPEED_NORMAL` | 1.0x | 10s      |
--- | Medium     | `MAP_SPEED_SLOW`  | 0.8x | 12.5s     |
--- | Slow      | `MAP_SPEED_SLOWEST`| 0.6x | 16.667s    |
---
--- Note:
--- This setting is actually just a multiplier for a "base game speed",
--- which is normally set to 1.0x (100%).
---
--- You can achieve a higher "base game speed" via a .wgc file only for testing.
--- The in-game `gamespeed` is actually a multiplier on top of that. The results
--- are shown in the table below:
---
--- | Base game speed | Game speed option | Effective speed |
--- | --------------: | ----------------: | --------------: |
--- |       1x |       0.6x |      0.60x |
--- |       1x |       0.8x |      0.80x |
--- |       1x |       1.0x |      1.00x |
--- |       2x |       0.6x |      1.20x |
--- |       2x |       0.8x |      1.60x |
--- |       2x |       1.0x |      2.00x |
--- |       3x |       0.6x |      1.80x |
--- |       3x |       0.8x |      2.40x |
--- |       3x |       1.0x |      3.00x |
---
--- Further reading:
---
--- - [How to run maps with high gamespeed](https://www.hiveworkshop.com/threads/how-to-run-maps-with-high-gamespeed.37255/)
--- - [WGC file format specification](https://github.com/ChiefOfGxBxL/WC3MapSpecification/pull/4)
---
--- Bug: (v1.27, v1.32.10 tested) Restarting the map from the F10 in-game menu
--- will reset the "base game speed" back to 1x*/
---@class gamespeed:handle
---@class gamedifficulty:handle
---@class gametype:handle
---@class mapflag:handle
---@class mapvisibility:handle
---@class mapsetting:handle
---@class mapdensity:handle
---@class mapcontrol:handle
--- Since patch 1.32.0.13369
---@class minimapicon:handle
---@class playerslotstate:handle
---@class volumegroup:handle
---@class camerafield:handle
--- Bug: wrong type, should be `extends agent` instead.
---@class camerasetup:handle
---@class playercolor:handle
---@class placement:handle
---@class startlocprio:handle
---@class raritycontrol:handle
---@class blendmode:handle
---@class texmapflags:handle
---@class effect:agent
---@class effecttype:handle
---@class weathereffect:handle
---@class terraindeformation:handle
--- Represents different fog of war types.
---
--- - `FOG_OF_WAR_MASKED` (1): Black mask, an unexplored map area.
---   - If "Masked areas are partially visible" is enabled in
--- Map Properties, unexplored areas are shown in dark grey.
--- You can see the terrain, but no units.
---   - If disabled, unexplored areas are black and not visible.
--- - `FOG_OF_WAR_FOGGED` (2): Haze, a previously explored
--- map area that is currently not visible.
---   - You can see the terrain, but no units.
--- - `FOG_OF_WAR_VISIBLE` (4): A fully visible map area.
--- - Other (non-existent) fog types do nothing.
---@class fogstate:handle
---@class fogmodifier:agent
---@class dialog:agent
---@class button:agent
---@class quest:agent
---@class questitem:agent
---@class defeatcondition:agent
---@class timerdialog:agent
---@class leaderboard:agent
---@class multiboard:agent
---@class multiboarditem:agent
--- Trackables can register both click and hover events by players. But they don't
--- provide a way to get the triggering player. In fact the only (as of writing)
--- functions that have the trackable type in their signature are:
---
--- * `CreateTrackable`
--- * `TriggerRegisterTrackableHitEvent`
--- * `TriggerRegisterTrackableTrackEvent`
--- * `GetTriggeringTrackable`
--- * `SaveTrackableHandle`
--- * `LoadTrackableHandle`
---
--- To create a trackable which can distinguish the triggering player we simply
--- create a trackable for each player but with a *locally* different path:
---
--- ```
--- function CreateTrackableForPlayer takes player p, string path, real x, real y, real facing returns trackable
---   if GetLocalPlayer() != p then
---     set path = ""
---   endif
---   return CreateTrackable(path, x, y, facing)
--- endfunction
--- ```
---
--- Now using something like `hashtable`s or [lua tables](https://www.lua.org/pil/2.5.html)
--- we can attach the correct player to the trackable handle and retrieve it by
--- accessing `GetTriggeringTrackable`. You can use the same technique to attach
--- other information like the trackables position, facing, etc
---
--- See `CreateTrackable` for a way to create a trackable with a non-zero z-coordinate
---@class trackable:agent
--- Gamecaches are designed for transferring data between maps in a campaign, by
--- storing data on the hard disk. In multi-player games however, the data is never
--- stored on the hard disk, making online campaigns and saving/loading data between
--- games impossible.
---
--- To be able to read and write from a gamecache across maps you have to use a
--- consistent name between them, that is the first parameter for `InitGameCache`.
--- If you're developing a campaign it would be reasonable to use something like
--- `set my_gc = InitGameCache("my_campaign.w3v")`.
---
--- Once you've setup your `gamecache` it is time to fill it with data. There are
--- only five natives to store data inside a `gamecache`, that is
---
--- * `StoreInteger`
--- * `StoreReal`
--- * `StoreBoolean`
--- * `StoreString`
--- * `StoreUnit`
---
--- These should be enough to track stats like gold, lumber and all your important
--- `unit`s. Just storing values inside the `gamecache` is not enough to transfer
--- them between maps though; in fact those natives still work in multiplayer.
--- Persisting stored values to disk is achieved by calling `SaveGameCache(my_gc)`
---
--- Now if you create your `gamecache` again via `InitGameCache("my_campaign.w3v")`
--- (in another map or another game) it should have all previously stored values
--- available and can be queried via `HaveStoredString`, `RestoreUnit`, `GetStoredInteger`, etc
---@class gamecache:agent
---@class version:handle
---@class itemtype:handle
---@class texttag:handle
---@class attacktype:handle
---@class damagetype:handle
---@class weapontype:handle
---@class soundtype:handle
---@class lightning:handle
---@class pathingtype:handle
---@class mousebuttontype:handle
---@class animtype:handle
---@class subanimtype:handle
---@class image:handle
---@class ubersplat:handle
---@class hashtable:agent
--- Bug: wrong type, should be `extends agent` instead.
---
--- Since patch 1.31.0.11889
---@class framehandle:handle
--- Since patch 1.31.0.11889
---@class originframetype:handle
--- Since patch 1.31.0.11889
---@class framepointtype:handle
--- Since patch 1.31.0.11889
---@class textaligntype:handle
--- Since patch 1.31.0.11889
---@class frameeventtype:handle
--- Since patch 1.31.0.11889
---@class oskeytype:handle
--- Since patch 1.31.0.11889
---@class abilityintegerfield:handle
--- Since patch 1.31.0.11889
---@class abilityrealfield:handle
--- Since patch 1.31.0.11889
---@class abilitybooleanfield:handle
--- Since patch 1.31.0.11889
---@class abilitystringfield:handle
--- Since patch 1.31.0.11889
---@class abilityintegerlevelfield:handle
--- Since patch 1.31.0.11889
---@class abilityreallevelfield:handle
--- Since patch 1.31.0.11889
---@class abilitybooleanlevelfield:handle
--- Since patch 1.31.0.11889
---@class abilitystringlevelfield:handle
--- Since patch 1.31.0.11889
---@class abilityintegerlevelarrayfield:handle
--- Since patch 1.31.0.11889
---@class abilityreallevelarrayfield:handle
--- Since patch 1.31.0.11889
---@class abilitybooleanlevelarrayfield:handle
--- Since patch 1.31.0.11889
---@class abilitystringlevelarrayfield:handle
--- Since patch 1.31.0.11889
---@class unitintegerfield:handle
--- Since patch 1.31.0.11889
---@class unitrealfield:handle
--- Since patch 1.31.0.11889
---@class unitbooleanfield:handle
--- Since patch 1.31.0.11889
---@class unitstringfield:handle
--- Since patch 1.31.0.11889
---@class unitweaponintegerfield:handle
--- Since patch 1.31.0.11889
---@class unitweaponrealfield:handle
--- Since patch 1.31.0.11889
---@class unitweaponbooleanfield:handle
--- Since patch 1.31.0.11889
---@class unitweaponstringfield:handle
--- Since patch 1.31.0.11889
---@class itemintegerfield:handle
--- Since patch 1.31.0.11889
---@class itemrealfield:handle
--- Since patch 1.31.0.11889
---@class itembooleanfield:handle
--- Since patch 1.31.0.11889
---@class itemstringfield:handle
--- Since patch 1.31.0.11889
---@class movetype:handle
--- Since patch 1.31.0.11889
---@class targetflag:handle
--- Since patch 1.31.0.11889
---@class armortype:handle
--- Since patch 1.31.0.11889
---@class heroattribute:handle
--- Since patch 1.31.0.11889
---@class defensetype:handle
--- Since patch 1.31.0.11889
---@class regentype:handle
--- Since patch 1.31.0.11889
---@class unitcategory:handle
--- Since patch 1.31.0.11889
---@class pathingflag:handle
--- Bug: wrong type, should be `extends agent` instead.
---
--- Since patch 1.31.0.11889
---@class commandbuttoneffect:handle

---@param i integer
---@return race
function ConvertRace(i) end

---@param i integer
---@return alliancetype
function ConvertAllianceType(i) end

---@param i integer
---@return racepreference
function ConvertRacePref(i) end

---@param i integer
---@return igamestate
function ConvertIGameState(i) end

---@param i integer
---@return fgamestate
function ConvertFGameState(i) end

---@param i integer
---@return playerstate
function ConvertPlayerState(i) end

---@param i integer
---@return playerscore
function ConvertPlayerScore(i) end

---@param i integer
---@return playergameresult
function ConvertPlayerGameResult(i) end

--- It is used to define the constants representing unit state. Accepts any integer, the unitstate reference is always the same for a given integer.
---
--- **Example:** `constant unitstate UNIT_STATE_MAX_MANA = ConvertUnitState(3)`
---@param i integer
---@return unitstate state first index is 0
function ConvertUnitState(i) end

---@param i integer
---@return aidifficulty
function ConvertAIDifficulty(i) end

---@param i integer
---@return gameevent
function ConvertGameEvent(i) end

---@param i integer
---@return playerevent
function ConvertPlayerEvent(i) end

---@param i integer
---@return playerunitevent
function ConvertPlayerUnitEvent(i) end

---@param i integer
---@return widgetevent
function ConvertWidgetEvent(i) end

---@param i integer
---@return dialogevent
function ConvertDialogEvent(i) end

---@param i integer
---@return unitevent
function ConvertUnitEvent(i) end

---@param i integer
---@return limitop
function ConvertLimitOp(i) end

---@param i integer
---@return unittype
function ConvertUnitType(i) end

--- It is used to define the constants representing gamespeed. First index is 0. Accepts any integer, the reference is always the same for a given integer.
---@param i integer
---@return gamespeed
function ConvertGameSpeed(i) end

---@param i integer
---@return placement corresponds to the given integer
function ConvertPlacement(i) end

---@param i integer
---@return startlocprio corresponds to the given integer
function ConvertStartLocPrio(i) end

---@param i integer
---@return gamedifficulty corresponds to the given integer
function ConvertGameDifficulty(i) end

---@param i integer
---@return gametype corresponds to the given integer
function ConvertGameType(i) end

---@param i integer
---@return mapflag corresponds to the given integer
function ConvertMapFlag(i) end

---@param i integer
---@return mapvisibility corresponds to the given integer
function ConvertMapVisibility(i) end

---@param i integer
---@return mapsetting corresponds to the given integer
function ConvertMapSetting(i) end

---@param i integer
---@return mapdensity corresponds to the given integer
function ConvertMapDensity(i) end

---@param i integer
---@return mapcontrol corresponds to the given integer
function ConvertMapControl(i) end

---@param i integer
---@return playercolor corresponds to the given integer
function ConvertPlayerColor(i) end

---@param i integer
---@return playerslotstate corresponds to the given integer
function ConvertPlayerSlotState(i) end

---@param i integer
---@return volumegroup corresponds to the given integer
function ConvertVolumeGroup(i) end

---@param i integer
---@return camerafield corresponds to the given integer
function ConvertCameraField(i) end

---@param i integer
---@return blendmode corresponds to the given integer
function ConvertBlendMode(i) end

---@param i integer
---@return raritycontrol corresponds to the given integer
function ConvertRarityControl(i) end

---@param i integer
---@return texmapflags corresponds to the given integer
function ConvertTexMapFlags(i) end

--- Converts a bitmask in integer i to a fog of war type.
---
--- Note: Can be used for extended typecasting.
--- <http://www.hiveworkshop.com/forums/j-280/t-232039/>
---@param i integer
---@see fogstate
---@return fogstate
function ConvertFogState(i) end

---@param i integer
---@return effecttype
function ConvertEffectType(i) end

---@param i integer
---@return version
function ConvertVersion(i) end

---@param i integer
---@return itemtype
function ConvertItemType(i) end

--- Note: Blizzard only defined attack-types 0 to 6 but there is a hidden one:
--- `ConvertAttackType(7)`.
--- <http://www.hiveworkshop.com/forums/t-269/h-227993/>
---@param i integer
---@return attacktype
function ConvertAttackType(i) end

---@param i integer
---@return damagetype
function ConvertDamageType(i) end

---@param i integer
---@return weapontype
function ConvertWeaponType(i) end

---@param i integer
---@return soundtype
function ConvertSoundType(i) end

---@param i integer
---@return pathingtype
function ConvertPathingType(i) end

--- Since patch 1.29.0.8803
---@param i integer
---@return mousebuttontype
function ConvertMouseButtonType(i) end

--- Since patch 1.30.0.9655
---@param i integer
---@return animtype
function ConvertAnimType(i) end

--- Since patch 1.30.0.9655
---@param i integer
---@return subanimtype
function ConvertSubAnimType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return originframetype
function ConvertOriginFrameType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return framepointtype
function ConvertFramePointType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return textaligntype
function ConvertTextAlignType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return frameeventtype
function ConvertFrameEventType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return oskeytype
function ConvertOsKeyType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilityintegerfield
function ConvertAbilityIntegerField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilityrealfield
function ConvertAbilityRealField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilitybooleanfield
function ConvertAbilityBooleanField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilitystringfield
function ConvertAbilityStringField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilityintegerlevelfield
function ConvertAbilityIntegerLevelField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilityreallevelfield
function ConvertAbilityRealLevelField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilitybooleanlevelfield
function ConvertAbilityBooleanLevelField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilitystringlevelfield
function ConvertAbilityStringLevelField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilityintegerlevelarrayfield
function ConvertAbilityIntegerLevelArrayField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilityreallevelarrayfield
function ConvertAbilityRealLevelArrayField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilitybooleanlevelarrayfield
function ConvertAbilityBooleanLevelArrayField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return abilitystringlevelarrayfield
function ConvertAbilityStringLevelArrayField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return unitintegerfield
function ConvertUnitIntegerField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return unitrealfield
function ConvertUnitRealField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return unitbooleanfield
function ConvertUnitBooleanField(i) end

--- Note: Many fields don't work at all with `BlzGetUnitStringField` or `BlzSetUnitStringField`.
---
--- - Icon - Game Interface `uico` doesn't
--- - Icon - Score Screen `ussi` doesn't
--- - Art - Model File `umdl` doesn't
--- - Art - Special `uspa` doesn't
--- - Combat - Attack 1 - Projectile Art `ua1m` doesn't
--- - Text - Name `UNIT_SF_NAME` aka 'unam' works
--- - Text - Proper Names `UNIT_SF_PROPER_NAMES` aka 'upro' works
--- - Tooltip Awaken `uawt` doesn't
--- - Tooltip Extended `utub` doesn't
--- - Tooltip Revive `utpr` doesn't
---
--- **Test code (Lua, 2.0.2):**
---
--- ```{.lua}
--- -- Create unit, try different string fields on it.
--- -- Output format: rawcode,stringLength, setResult=boolean,string
--- h5 = CreateUnit(Player(0), FourCC("Hamg"), -30, 0, 90)
--- t = {"uico", "ussi", "umdl", "uspa", "ua1m", "unam", "upro", "uawt", "utip", "utub", "utpr"}
--- for k,rawcode in pairs(t) do
--- 	local sf = ConvertUnitStringField(FourCC(rawcode))
--- 	local getPre = BlzGetUnitStringField(h5, sf)
--- 	local setText = "set-" .. rawcode
--- 	local setResult = BlzSetUnitStringField(h5, sf, setText)
--- 	local getPost = BlzGetUnitStringField(h5, sf)
--- 	local fmt = "\x25s=\x25d; setResult=\x25s,\x25s"
--- 	print(fmt:format(rawcode, #getPre, tostring(setResult), getPost))
--- end
--- ```
---
--- Since patch 1.31.0.11889
---@param i integer
---@return unitstringfield
function ConvertUnitStringField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return unitweaponintegerfield
function ConvertUnitWeaponIntegerField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return unitweaponrealfield
function ConvertUnitWeaponRealField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return unitweaponbooleanfield
function ConvertUnitWeaponBooleanField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return unitweaponstringfield
function ConvertUnitWeaponStringField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return itemintegerfield
function ConvertItemIntegerField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return itemrealfield
function ConvertItemRealField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return itembooleanfield
function ConvertItemBooleanField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return itemstringfield
function ConvertItemStringField(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return movetype
function ConvertMoveType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return targetflag
function ConvertTargetFlag(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return armortype
function ConvertArmorType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return heroattribute
function ConvertHeroAttribute(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return defensetype
function ConvertDefenseType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return regentype
function ConvertRegenType(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return unitcategory
function ConvertUnitCategory(i) end

--- Since patch 1.31.0.11889
---@param i integer
---@return pathingflag
function ConvertPathingFlag(i) end

--- Returns an internal ID for the unit order string.
---
--- **Example (Lua):**
---
--- ```{.lua}
--- OrderId("humanbuild") == 851995 -- this order opens the human build menu
--- ```
---
---
--- Bug: Do not use this in a global initialisation (map init) as it returns 0 there.
---
--- Bug: Orders: `humainbuild` / `orcbuild` / `nightelfbuild` / `undeadbuild`
--- are [totally broken](https://www.hiveworkshop.com/threads/build-order-causing-all-player-builders-to-open-build-menu.339196/post-3529953)
---
---@see OrderId2String
---@see GetIssuedOrderId
---@param orderIdString string
---@return integer
function OrderId(orderIdString) end

--- 'Conversion - Convert Order To String'. "String(`Order`)" <br>
--- Returns the human-readable unit order string.
--- Example order strings: 'harvest', 'move', 'smart', 'attack'.
--- Does not handle Train Unit orders (use `UnitId2String` instead)
---
--- Not all order IDs have a corresponding text string. Returns empty string in this case.
---
--- **Example (Lua):**
---
--- ```
--- OrderId2String(851995) --> returns "humanbuild" (opens human build menu)
--- ```
---
--- - Bug: Always returns null after the game is loaded/if the game is a replay
--- - Bug: Do not use this in a global initialisation (map init) as it returns null there
---
---@see OrderId
---@see GetIssuedOrderId
---@see UnitId2String for Train Unit orders
---@see OrderId2StringBJ also handles Train Unit orders
---@param orderId integer default: `GetIssuedOrderIdBJ`
---@return string
function OrderId2String(orderId) end

---@param unitIdString string
---@return integer
function UnitId(unitIdString) end

--- Also used for Train unit orders.
---
--- **Example (Lua):** `UnitId2String( FourCC("hfoo") ) --> "footman" (internal name, not localized)`
---
--- - Bug: Always returns null after the game is loaded/if the game is a replay
--- - Bug: Do not use this in a global initialisation (on map init) as it returns null there
---
---@see GetObjectName if you need to retrieve a unit's localized pretty name by the type ID.
---@param unitId integer
---@return string
function UnitId2String(unitId) end

--- Bug: Not working correctly, always returns zero.
--- Apparently ability names were never implemented.
---@see AbilityId2String
---@see AddSpellEffect
---@param abilityIdString string
---@return integer
function AbilityId(abilityIdString) end

--- Bug: Not working correctly, always returns an empty string.
--- Apparently ability names were never implemented.
---@see AbilityId
---@see AddSpellEffect
---@param abilityId integer
---@return string
function AbilityId2String(abilityId) end

--- 'Game - Object Name' / 'Text - Name'. #async
--- Looks up the "name" field for any object (unit, item, ability)
---
--- If the object ID is invalid, returns literal `Default string` in any locale.
---
--- **Example (Lua):** `GetObjectName( FourCC("hfoo") ) --> "Footman"`{.lua}
---
--- Bug: Do not use this in a global initialisation (on map init) as it crashes the game there.
---
--- "Name of `Object`"
---@see UnitId2String
---@param objectId integer FourCC convert - object type ID (unit, item, ability)
---@return string name localized value for field "name" for the given ID
function GetObjectName(objectId) end

--- Returns the maximum number of playable player slots regardless of map options.
--- * Classic: 12 (hardcoded as `bj_MAX_PLAYERS`)
--- * Reforged: 24
---
--- Note: This is only affected by WorldEditor version (>=6060) specified in the map's war3map.w3i file.
--- [Further reading](https://www.hiveworkshop.com/threads/success-hybrid-12-24-player-map-backwards-compatible-1-24-1-28-5-1-31.339722/)
---
--- Since patch 1.29.0.8803
---
---@see bj_MAX_PLAYERS
---@see GetBJMaxPlayerSlots
---@return integer
function GetBJMaxPlayers() end

--- Returns the zero-based ID of neutral victim player.
--- * Classic: 13 (hardcoded as `bj_PLAYER_NEUTRAL_VICTIM`)
--- * Reforged: 25
---
--- Note: This is only affected by WorldEditor version (>=6060) specified in the map's war3map.w3i file.
--- [Further reading](https://www.hiveworkshop.com/threads/success-hybrid-12-24-player-map-backwards-compatible-1-24-1-28-5-1-31.339722/)
---
---@see bj_PLAYER_NEUTRAL_VICTIM
---@see GetPlayerNeutralAggressive
---@see GetBJPlayerNeutralExtra
---@see GetPlayerNeutralPassive
---
--- Since patch 1.29.0.8803
---@return integer
function GetBJPlayerNeutralVictim() end

--- Returns the zero-based ID of neutral extra player.
--- * Classic: 14 (hardcoded as `bj_PLAYER_NEUTRAL_EXTRA`)
--- * Reforged: 26
---
--- Note: This is only affected by WorldEditor version (>=6060) specified in the map's war3map.w3i file.
--- [Further reading](https://www.hiveworkshop.com/threads/success-hybrid-12-24-player-map-backwards-compatible-1-24-1-28-5-1-31.339722/)
---
---@see bj_PLAYER_NEUTRAL_EXTRA
---@see GetPlayerNeutralAggressive
---@see GetPlayerNeutralPassive
---@see GetBJPlayerNeutralVictim
---
--- Since patch 1.29.0.8803
---@return integer
function GetBJPlayerNeutralExtra() end

--- Returns the maximum number of internal player slots regardless of map options.
--- * Classic: 16 (hardcoded as `bj_MAX_PLAYER_SLOTS`)
--- * Reforged: 28
---
--- Note: This is only affected by WorldEditor version (>=6060) specified in the map's war3map.w3i file.
--- [Further reading](https://www.hiveworkshop.com/threads/success-hybrid-12-24-player-map-backwards-compatible-1-24-1-28-5-1-31.339722/)
---
---@see bj_MAX_PLAYER_SLOTS
---@see GetBJMaxPlayers
---
--- Since patch 1.29.0.8803
---@return integer
function GetBJMaxPlayerSlots() end

--- Returns the zero-based ID of neutral passive player.
--- * Classic: 15 (hardcoded as `PLAYER_NEUTRAL_PASSIVE`)
--- * Reforged: 27
---
--- Note: This is only affected by WorldEditor version (>=6060) specified in the map's war3map.w3i file.
--- [Further reading](https://www.hiveworkshop.com/threads/success-hybrid-12-24-player-map-backwards-compatible-1-24-1-28-5-1-31.339722/)
---
---@see PLAYER_NEUTRAL_PASSIVE
---@see GetPlayerNeutralAggressive
---@see GetBJPlayerNeutralExtra
---@see GetBJPlayerNeutralVictim
---
--- Since patch 1.29.0.8803
---@return integer
function GetPlayerNeutralPassive() end

--- Returns the zero-based ID of neutral aggressive player.
--- * Classic: 12 (hardcoded as `PLAYER_NEUTRAL_AGGRESSIVE`)
--- * Reforged: 24
---
--- Note: This is only affected by WorldEditor version (>=6060) specified in the map's war3map.w3i file.
--- [Further reading](https://www.hiveworkshop.com/threads/success-hybrid-12-24-player-map-backwards-compatible-1-24-1-28-5-1-31.339722/)
---
---@see PLAYER_NEUTRAL_AGGRESSIVE
---@see GetBJPlayerNeutralExtra
---@see GetPlayerNeutralPassive
---@see GetBJPlayerNeutralVictim
---
--- Since patch 1.29.0.8803
---@return integer
function GetPlayerNeutralAggressive() end

-- ===================================================
-- pfff

FALSE = false ---@type boolean
TRUE = true ---@type boolean
JASS_MAX_ARRAY_SIZE = 32768 ---@type integer
PLAYER_NEUTRAL_PASSIVE = GetPlayerNeutralPassive() ---@type integer
PLAYER_NEUTRAL_AGGRESSIVE = GetPlayerNeutralAggressive() ---@type integer

PLAYER_COLOR_RED = ConvertPlayerColor(0) ---@type playercolor
PLAYER_COLOR_BLUE = ConvertPlayerColor(1) ---@type playercolor
PLAYER_COLOR_CYAN = ConvertPlayerColor(2) ---@type playercolor
PLAYER_COLOR_PURPLE = ConvertPlayerColor(3) ---@type playercolor
PLAYER_COLOR_YELLOW = ConvertPlayerColor(4) ---@type playercolor
PLAYER_COLOR_ORANGE = ConvertPlayerColor(5) ---@type playercolor
PLAYER_COLOR_GREEN = ConvertPlayerColor(6) ---@type playercolor
PLAYER_COLOR_PINK = ConvertPlayerColor(7) ---@type playercolor
PLAYER_COLOR_LIGHT_GRAY = ConvertPlayerColor(8) ---@type playercolor
PLAYER_COLOR_LIGHT_BLUE = ConvertPlayerColor(9) ---@type playercolor
PLAYER_COLOR_AQUA = ConvertPlayerColor(10) ---@type playercolor
PLAYER_COLOR_BROWN = ConvertPlayerColor(11) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_MAROON = ConvertPlayerColor(12) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_NAVY = ConvertPlayerColor(13) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_TURQUOISE = ConvertPlayerColor(14) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_VIOLET = ConvertPlayerColor(15) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_WHEAT = ConvertPlayerColor(16) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_PEACH = ConvertPlayerColor(17) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_MINT = ConvertPlayerColor(18) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_LAVENDER = ConvertPlayerColor(19) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_COAL = ConvertPlayerColor(20) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_SNOW = ConvertPlayerColor(21) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_EMERALD = ConvertPlayerColor(22) ---@type playercolor
--- Since patch 1.29.2.9231
PLAYER_COLOR_PEANUT = ConvertPlayerColor(23) ---@type playercolor
---@alias playerColor playercolor
---| `PLAYER_COLOR_RED` # 0
---| `PLAYER_COLOR_BLUE` # 1
---| `PLAYER_COLOR_CYAN` # 2
---| `PLAYER_COLOR_PURPLE` # 3
---| `PLAYER_COLOR_YELLOW` # 4
---| `PLAYER_COLOR_ORANGE` # 5
---| `PLAYER_COLOR_GREEN` # 6
---| `PLAYER_COLOR_PINK` # 7
---| `PLAYER_COLOR_LIGHT_GRAY` # 8
---| `PLAYER_COLOR_LIGHT_BLUE` # 9
---| `PLAYER_COLOR_AQUA` # 10
---| `PLAYER_COLOR_BROWN` # 11
---| `PLAYER_COLOR_MAROON` # 12
---| `PLAYER_COLOR_NAVY` # 13
---| `PLAYER_COLOR_TURQUOISE` # 14
---| `PLAYER_COLOR_VIOLET` # 15
---| `PLAYER_COLOR_WHEAT` # 16
---| `PLAYER_COLOR_PEACH` # 17
---| `PLAYER_COLOR_MINT` # 18
---| `PLAYER_COLOR_LAVENDER` # 19
---| `PLAYER_COLOR_COAL` # 20
---| `PLAYER_COLOR_SNOW` # 21
---| `PLAYER_COLOR_EMERALD` # 22
---| `PLAYER_COLOR_PEANUT` # 23

RACE_HUMAN = ConvertRace(1) ---@type race
RACE_ORC = ConvertRace(2) ---@type race
RACE_UNDEAD = ConvertRace(3) ---@type race
RACE_NIGHTELF = ConvertRace(4) ---@type race
RACE_DEMON = ConvertRace(5) ---@type race
RACE_OTHER = ConvertRace(7) ---@type race
---@alias racePick race
---| `RACE_HUMAN` # 1
---| `RACE_ORC` # 2
---| `RACE_UNDEAD` # 3
---| `RACE_NIGHTELF` # 4
---| `RACE_DEMON` # 5
---| `RACE_OTHER` # 7

PLAYER_GAME_RESULT_VICTORY = ConvertPlayerGameResult(0) ---@type playergameresult
PLAYER_GAME_RESULT_DEFEAT = ConvertPlayerGameResult(1) ---@type playergameresult
PLAYER_GAME_RESULT_TIE = ConvertPlayerGameResult(2) ---@type playergameresult
PLAYER_GAME_RESULT_NEUTRAL = ConvertPlayerGameResult(3) ---@type playergameresult
---@alias playerGameResult playergameresult
---| `PLAYER_GAME_RESULT_VICTORY` # 0
---| `PLAYER_GAME_RESULT_DEFEAT` # 1
---| `PLAYER_GAME_RESULT_TIE` # 2
---| `PLAYER_GAME_RESULT_NEUTRAL` # 3

ALLIANCE_PASSIVE = ConvertAllianceType(0) ---@type alliancetype
ALLIANCE_HELP_REQUEST = ConvertAllianceType(1) ---@type alliancetype
ALLIANCE_HELP_RESPONSE = ConvertAllianceType(2) ---@type alliancetype
ALLIANCE_SHARED_XP = ConvertAllianceType(3) ---@type alliancetype
ALLIANCE_SHARED_SPELLS = ConvertAllianceType(4) ---@type alliancetype
ALLIANCE_SHARED_VISION = ConvertAllianceType(5) ---@type alliancetype
--- Allows to command units of an other player. Does not allow orders that spend resources.
---@see ALLIANCE_SHARED_ADVANCED_CONTROL would allow to spent the other players resources require
ALLIANCE_SHARED_CONTROL = ConvertAllianceType(6) ---@type alliancetype
--- Shows the allied resources multiboard.
---
--- Allows to spent the other player's resources.
---
--- Shows the allied Hero Icons below your heroes up to (7 - `SetReservedLocalHeroButtons`).
--- When you have `ALLIANCE_SHARED_ADVANCED_CONTROL` without `ALLIANCE_SHARED_CONTROL`
--- then you will see hero icons on the left but can't command them.
---@see ALLIANCE_SHARED_CONTROL
ALLIANCE_SHARED_ADVANCED_CONTROL = ConvertAllianceType(7) ---@type alliancetype
ALLIANCE_RESCUABLE = ConvertAllianceType(8) ---@type alliancetype
ALLIANCE_SHARED_VISION_FORCED = ConvertAllianceType(9) ---@type alliancetype
---@alias allianceType alliancetype
---| `ALLIANCE_PASSIVE` # 0
---| `ALLIANCE_HELP_REQUEST` # 1
---| `ALLIANCE_HELP_RESPONSE` # 2
---| `ALLIANCE_SHARED_XP` # 3
---| `ALLIANCE_SHARED_SPELLS` # 4
---| `ALLIANCE_SHARED_VISION` # 5
---| `ALLIANCE_SHARED_CONTROL` # 6
---| `ALLIANCE_SHARED_ADVANCED_CONTROL` # 7
---| `ALLIANCE_RESCUABLE` # 8
---| `ALLIANCE_SHARED_VISION_FORCED` # 9

VERSION_REIGN_OF_CHAOS = ConvertVersion(0) ---@type version
VERSION_FROZEN_THRONE = ConvertVersion(1) ---@type version
---@alias gameVersion version
---| `VERSION_REIGN_OF_CHAOS` # 0
---| `VERSION_FROZEN_THRONE` # 1

ATTACK_TYPE_NORMAL = ConvertAttackType(0) ---@type attacktype
ATTACK_TYPE_MELEE = ConvertAttackType(1) ---@type attacktype
ATTACK_TYPE_PIERCE = ConvertAttackType(2) ---@type attacktype
ATTACK_TYPE_SIEGE = ConvertAttackType(3) ---@type attacktype
ATTACK_TYPE_MAGIC = ConvertAttackType(4) ---@type attacktype
ATTACK_TYPE_CHAOS = ConvertAttackType(5) ---@type attacktype
ATTACK_TYPE_HERO = ConvertAttackType(6) ---@type attacktype

---@alias attackType attacktype
---| `ATTACK_TYPE_NORMAL` # 0
---| `ATTACK_TYPE_MELEE` # 1
---| `ATTACK_TYPE_PIERCE` # 2
---| `ATTACK_TYPE_SIEGE` # 3
---| `ATTACK_TYPE_MAGIC` # 4
---| `ATTACK_TYPE_CHAOS` # 5
---| `ATTACK_TYPE_HERO` # 6

DAMAGE_TYPE_UNKNOWN = ConvertDamageType(0) ---@type damagetype
DAMAGE_TYPE_NORMAL = ConvertDamageType(4) ---@type damagetype
DAMAGE_TYPE_ENHANCED = ConvertDamageType(5) ---@type damagetype
DAMAGE_TYPE_FIRE = ConvertDamageType(8) ---@type damagetype
DAMAGE_TYPE_COLD = ConvertDamageType(9) ---@type damagetype
DAMAGE_TYPE_LIGHTNING = ConvertDamageType(10) ---@type damagetype
DAMAGE_TYPE_POISON = ConvertDamageType(11) ---@type damagetype
DAMAGE_TYPE_DISEASE = ConvertDamageType(12) ---@type damagetype
DAMAGE_TYPE_DIVINE = ConvertDamageType(13) ---@type damagetype
DAMAGE_TYPE_MAGIC = ConvertDamageType(14) ---@type damagetype
DAMAGE_TYPE_SONIC = ConvertDamageType(15) ---@type damagetype
DAMAGE_TYPE_ACID = ConvertDamageType(16) ---@type damagetype
DAMAGE_TYPE_FORCE = ConvertDamageType(17) ---@type damagetype
DAMAGE_TYPE_DEATH = ConvertDamageType(18) ---@type damagetype
DAMAGE_TYPE_MIND = ConvertDamageType(19) ---@type damagetype
DAMAGE_TYPE_PLANT = ConvertDamageType(20) ---@type damagetype
DAMAGE_TYPE_DEFENSIVE = ConvertDamageType(21) ---@type damagetype
DAMAGE_TYPE_DEMOLITION = ConvertDamageType(22) ---@type damagetype
DAMAGE_TYPE_SLOW_POISON = ConvertDamageType(23) ---@type damagetype
DAMAGE_TYPE_SPIRIT_LINK = ConvertDamageType(24) ---@type damagetype
DAMAGE_TYPE_SHADOW_STRIKE = ConvertDamageType(25) ---@type damagetype
DAMAGE_TYPE_UNIVERSAL = ConvertDamageType(26) ---@type damagetype
---@alias damageType damagetype
---| `DAMAGE_TYPE_UNKNOWN` # 0
---| `DAMAGE_TYPE_NORMAL` # 4
---| `DAMAGE_TYPE_ENHANCED` # 5
---| `DAMAGE_TYPE_FIRE` # 8
---| `DAMAGE_TYPE_COLD` # 9
---| `DAMAGE_TYPE_LIGHTNING` # 10
---| `DAMAGE_TYPE_POISON` # 11
---| `DAMAGE_TYPE_DISEASE` # 12
---| `DAMAGE_TYPE_DIVINE` # 13
---| `DAMAGE_TYPE_MAGIC` # 14
---| `DAMAGE_TYPE_SONIC` # 15
---| `DAMAGE_TYPE_ACID` # 16
---| `DAMAGE_TYPE_FORCE` # 17
---| `DAMAGE_TYPE_DEATH` # 18
---| `DAMAGE_TYPE_MIND` # 19
---| `DAMAGE_TYPE_PLANT` # 20
---| `DAMAGE_TYPE_DEFENSIVE` # 21
---| `DAMAGE_TYPE_DEMOLITION` # 22
---| `DAMAGE_TYPE_SLOW_POISON` # 23
---| `DAMAGE_TYPE_SPIRIT_LINK` # 24
---| `DAMAGE_TYPE_SHADOW_STRIKE` # 25
---| `DAMAGE_TYPE_UNIVERSAL` # 26

WEAPON_TYPE_WHOKNOWS = ConvertWeaponType(0) ---@type weapontype
WEAPON_TYPE_METAL_LIGHT_CHOP = ConvertWeaponType(1) ---@type weapontype
WEAPON_TYPE_METAL_MEDIUM_CHOP = ConvertWeaponType(2) ---@type weapontype
WEAPON_TYPE_METAL_HEAVY_CHOP = ConvertWeaponType(3) ---@type weapontype
WEAPON_TYPE_METAL_LIGHT_SLICE = ConvertWeaponType(4) ---@type weapontype
WEAPON_TYPE_METAL_MEDIUM_SLICE = ConvertWeaponType(5) ---@type weapontype
WEAPON_TYPE_METAL_HEAVY_SLICE = ConvertWeaponType(6) ---@type weapontype
WEAPON_TYPE_METAL_MEDIUM_BASH = ConvertWeaponType(7) ---@type weapontype
WEAPON_TYPE_METAL_HEAVY_BASH = ConvertWeaponType(8) ---@type weapontype
WEAPON_TYPE_METAL_MEDIUM_STAB = ConvertWeaponType(9) ---@type weapontype
WEAPON_TYPE_METAL_HEAVY_STAB = ConvertWeaponType(10) ---@type weapontype
WEAPON_TYPE_WOOD_LIGHT_SLICE = ConvertWeaponType(11) ---@type weapontype
WEAPON_TYPE_WOOD_MEDIUM_SLICE = ConvertWeaponType(12) ---@type weapontype
WEAPON_TYPE_WOOD_HEAVY_SLICE = ConvertWeaponType(13) ---@type weapontype
WEAPON_TYPE_WOOD_LIGHT_BASH = ConvertWeaponType(14) ---@type weapontype
WEAPON_TYPE_WOOD_MEDIUM_BASH = ConvertWeaponType(15) ---@type weapontype
WEAPON_TYPE_WOOD_HEAVY_BASH = ConvertWeaponType(16) ---@type weapontype
WEAPON_TYPE_WOOD_LIGHT_STAB = ConvertWeaponType(17) ---@type weapontype
WEAPON_TYPE_WOOD_MEDIUM_STAB = ConvertWeaponType(18) ---@type weapontype
WEAPON_TYPE_CLAW_LIGHT_SLICE = ConvertWeaponType(19) ---@type weapontype
WEAPON_TYPE_CLAW_MEDIUM_SLICE = ConvertWeaponType(20) ---@type weapontype
WEAPON_TYPE_CLAW_HEAVY_SLICE = ConvertWeaponType(21) ---@type weapontype
WEAPON_TYPE_AXE_MEDIUM_CHOP = ConvertWeaponType(22) ---@type weapontype
WEAPON_TYPE_ROCK_HEAVY_BASH = ConvertWeaponType(23) ---@type weapontype
---@alias weaponType weapontype
---| `WEAPON_TYPE_WHOKNOWS` # 0
---| `WEAPON_TYPE_METAL_LIGHT_CHOP` # 1
---| `WEAPON_TYPE_METAL_MEDIUM_CHOP` # 2
---| `WEAPON_TYPE_METAL_HEAVY_CHOP` # 3
---| `WEAPON_TYPE_METAL_LIGHT_SLICE` # 4
---| `WEAPON_TYPE_METAL_MEDIUM_SLICE` # 5
---| `WEAPON_TYPE_METAL_HEAVY_SLICE` # 6
---| `WEAPON_TYPE_METAL_MEDIUM_BASH` # 7
---| `WEAPON_TYPE_METAL_HEAVY_BASH` # 8
---| `WEAPON_TYPE_METAL_MEDIUM_STAB` # 9
---| `WEAPON_TYPE_METAL_HEAVY_STAB` # 10
---| `WEAPON_TYPE_WOOD_LIGHT_SLICE` # 11
---| `WEAPON_TYPE_WOOD_MEDIUM_SLICE` # 12
---| `WEAPON_TYPE_WOOD_HEAVY_SLICE` # 13
---| `WEAPON_TYPE_WOOD_LIGHT_BASH` # 14
---| `WEAPON_TYPE_WOOD_MEDIUM_BASH` # 15
---| `WEAPON_TYPE_WOOD_HEAVY_BASH` # 16
---| `WEAPON_TYPE_WOOD_LIGHT_STAB` # 17
---| `WEAPON_TYPE_WOOD_MEDIUM_STAB` # 18
---| `WEAPON_TYPE_CLAW_LIGHT_SLICE` # 19
---| `WEAPON_TYPE_CLAW_MEDIUM_SLICE` # 20
---| `WEAPON_TYPE_CLAW_HEAVY_SLICE` # 21
---| `WEAPON_TYPE_AXE_MEDIUM_CHOP` # 22
---| `WEAPON_TYPE_ROCK_HEAVY_BASH` # 23

PATHING_TYPE_ANY = ConvertPathingType(0) ---@type pathingtype
PATHING_TYPE_WALKABILITY = ConvertPathingType(1) ---@type pathingtype
PATHING_TYPE_FLYABILITY = ConvertPathingType(2) ---@type pathingtype
PATHING_TYPE_BUILDABILITY = ConvertPathingType(3) ---@type pathingtype
PATHING_TYPE_PEONHARVESTPATHING = ConvertPathingType(4) ---@type pathingtype
PATHING_TYPE_BLIGHTPATHING = ConvertPathingType(5) ---@type pathingtype
PATHING_TYPE_FLOATABILITY = ConvertPathingType(6) ---@type pathingtype
PATHING_TYPE_AMPHIBIOUSPATHING = ConvertPathingType(7) ---@type pathingtype
---@alias pathingType pathingtype
---| `PATHING_TYPE_ANY` # 0
---| `PATHING_TYPE_WALKABILITY` # 1
---| `PATHING_TYPE_FLYABILITY` # 2
---| `PATHING_TYPE_BUILDABILITY` # 3
---| `PATHING_TYPE_PEONHARVESTPATHING` # 4
---| `PATHING_TYPE_BLIGHTPATHING` # 5
---| `PATHING_TYPE_FLOATABILITY` # 6
---| `PATHING_TYPE_AMPHIBIOUSPATHING` # 7

--- Since patch 1.29.0.8803
MOUSE_BUTTON_TYPE_LEFT = ConvertMouseButtonType(1) ---@type mousebuttontype
--- Since patch 1.29.0.8803
MOUSE_BUTTON_TYPE_MIDDLE = ConvertMouseButtonType(2) ---@type mousebuttontype
--- Since patch 1.29.0.8803
MOUSE_BUTTON_TYPE_RIGHT = ConvertMouseButtonType(3) ---@type mousebuttontype
---@alias mouseButtonType mousebuttontype
---| `MOUSE_BUTTON_TYPE_LEFT` # 1
---| `MOUSE_BUTTON_TYPE_MIDDLE` # 2
---| `MOUSE_BUTTON_TYPE_RIGHT` # 3

--- Since patch 1.30.0.9655
ANIM_TYPE_BIRTH = ConvertAnimType(0) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_DEATH = ConvertAnimType(1) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_DECAY = ConvertAnimType(2) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_DISSIPATE = ConvertAnimType(3) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_STAND = ConvertAnimType(4) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_WALK = ConvertAnimType(5) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_ATTACK = ConvertAnimType(6) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_MORPH = ConvertAnimType(7) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_SLEEP = ConvertAnimType(8) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_SPELL = ConvertAnimType(9) ---@type animtype
--- Since patch 1.30.0.9655
ANIM_TYPE_PORTRAIT = ConvertAnimType(10) ---@type animtype
---@alias animType animtype
---| `ANIM_TYPE_BIRTH` # 0
---| `ANIM_TYPE_DEATH` # 1
---| `ANIM_TYPE_DECAY` # 2
---| `ANIM_TYPE_DISSIPATE` # 3
---| `ANIM_TYPE_STAND` # 4
---| `ANIM_TYPE_WALK` # 5
---| `ANIM_TYPE_ATTACK` # 6
---| `ANIM_TYPE_MORPH` # 7
---| `ANIM_TYPE_SLEEP` # 8
---| `ANIM_TYPE_SPELL` # 9
---| `ANIM_TYPE_PORTRAIT` # 10

--- Since patch 1.30.0.9655
SUBANIM_TYPE_ROOTED = ConvertSubAnimType(11) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_ALTERNATE_EX = ConvertSubAnimType(12) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_LOOPING = ConvertSubAnimType(13) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_SLAM = ConvertSubAnimType(14) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_THROW = ConvertSubAnimType(15) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_SPIKED = ConvertSubAnimType(16) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FAST = ConvertSubAnimType(17) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_SPIN = ConvertSubAnimType(18) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_READY = ConvertSubAnimType(19) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_CHANNEL = ConvertSubAnimType(20) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_DEFEND = ConvertSubAnimType(21) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_VICTORY = ConvertSubAnimType(22) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_TURN = ConvertSubAnimType(23) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_LEFT = ConvertSubAnimType(24) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_RIGHT = ConvertSubAnimType(25) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FIRE = ConvertSubAnimType(26) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FLESH = ConvertSubAnimType(27) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_HIT = ConvertSubAnimType(28) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_WOUNDED = ConvertSubAnimType(29) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_LIGHT = ConvertSubAnimType(30) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_MODERATE = ConvertSubAnimType(31) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_SEVERE = ConvertSubAnimType(32) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_CRITICAL = ConvertSubAnimType(33) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_COMPLETE = ConvertSubAnimType(34) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_GOLD = ConvertSubAnimType(35) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_LUMBER = ConvertSubAnimType(36) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_WORK = ConvertSubAnimType(37) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_TALK = ConvertSubAnimType(38) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FIRST = ConvertSubAnimType(39) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_SECOND = ConvertSubAnimType(40) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_THIRD = ConvertSubAnimType(41) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FOURTH = ConvertSubAnimType(42) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FIFTH = ConvertSubAnimType(43) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_ONE = ConvertSubAnimType(44) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_TWO = ConvertSubAnimType(45) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_THREE = ConvertSubAnimType(46) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FOUR = ConvertSubAnimType(47) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FIVE = ConvertSubAnimType(48) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_SMALL = ConvertSubAnimType(49) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_MEDIUM = ConvertSubAnimType(50) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_LARGE = ConvertSubAnimType(51) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_UPGRADE = ConvertSubAnimType(52) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_DRAIN = ConvertSubAnimType(53) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FILL = ConvertSubAnimType(54) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_CHAINLIGHTNING = ConvertSubAnimType(55) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_EATTREE = ConvertSubAnimType(56) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_PUKE = ConvertSubAnimType(57) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_FLAIL = ConvertSubAnimType(58) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_OFF = ConvertSubAnimType(59) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_SWIM = ConvertSubAnimType(60) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_ENTANGLE = ConvertSubAnimType(61) ---@type subanimtype
--- Since patch 1.30.0.9655
SUBANIM_TYPE_BERSERK = ConvertSubAnimType(62) ---@type subanimtype
---@alias subAnimType subanimtype
---| `SUBANIM_TYPE_ROOTED` # 11
---| `SUBANIM_TYPE_ALTERNATE_EX` # 12
---| `SUBANIM_TYPE_LOOPING` # 13
---| `SUBANIM_TYPE_SLAM` # 14
---| `SUBANIM_TYPE_THROW` # 15
---| `SUBANIM_TYPE_SPIKED` # 16
---| `SUBANIM_TYPE_FAST` # 17
---| `SUBANIM_TYPE_SPIN` # 18
---| `SUBANIM_TYPE_READY` # 19
---| `SUBANIM_TYPE_CHANNEL` # 20
---| `SUBANIM_TYPE_DEFEND` # 21
---| `SUBANIM_TYPE_VICTORY` # 22
---| `SUBANIM_TYPE_TURN` # 23
---| `SUBANIM_TYPE_LEFT` # 24
---| `SUBANIM_TYPE_RIGHT` # 25
---| `SUBANIM_TYPE_FIRE` # 26
---| `SUBANIM_TYPE_FLESH` # 27
---| `SUBANIM_TYPE_HIT` # 28
---| `SUBANIM_TYPE_WOUNDED` # 29
---| `SUBANIM_TYPE_LIGHT` # 30
---| `SUBANIM_TYPE_MODERATE` # 31
---| `SUBANIM_TYPE_SEVERE` # 32
---| `SUBANIM_TYPE_CRITICAL` # 33
---| `SUBANIM_TYPE_COMPLETE` # 34
---| `SUBANIM_TYPE_GOLD` # 35
---| `SUBANIM_TYPE_LUMBER` # 36
---| `SUBANIM_TYPE_WORK` # 37
---| `SUBANIM_TYPE_TALK` # 38
---| `SUBANIM_TYPE_FIRST` # 39
---| `SUBANIM_TYPE_SECOND` # 40
---| `SUBANIM_TYPE_THIRD` # 41
---| `SUBANIM_TYPE_FOURTH` # 42
---| `SUBANIM_TYPE_FIFTH` # 43
---| `SUBANIM_TYPE_ONE` # 44
---| `SUBANIM_TYPE_TWO` # 45
---| `SUBANIM_TYPE_THREE` # 46
---| `SUBANIM_TYPE_FOUR` # 47
---| `SUBANIM_TYPE_FIVE` # 48
---| `SUBANIM_TYPE_SMALL` # 49
---| `SUBANIM_TYPE_MEDIUM` # 50
---| `SUBANIM_TYPE_LARGE` # 51
---| `SUBANIM_TYPE_UPGRADE` # 52
---| `SUBANIM_TYPE_DRAIN` # 53
---| `SUBANIM_TYPE_FILL` # 54
---| `SUBANIM_TYPE_CHAINLIGHTNING` # 55
---| `SUBANIM_TYPE_EATTREE` # 56
---| `SUBANIM_TYPE_PUKE` # 57
---| `SUBANIM_TYPE_FLAIL` # 58
---| `SUBANIM_TYPE_OFF` # 59
---| `SUBANIM_TYPE_SWIM` # 60
---| `SUBANIM_TYPE_ENTANGLE` # 61
---| `SUBANIM_TYPE_BERSERK` # 62

-- ===================================================
-- ===================================================

RACE_PREF_HUMAN = ConvertRacePref(1) ---@type racepreference
RACE_PREF_ORC = ConvertRacePref(2) ---@type racepreference
RACE_PREF_NIGHTELF = ConvertRacePref(4) ---@type racepreference
RACE_PREF_UNDEAD = ConvertRacePref(8) ---@type racepreference
RACE_PREF_DEMON = ConvertRacePref(16) ---@type racepreference
RACE_PREF_RANDOM = ConvertRacePref(32) ---@type racepreference
RACE_PREF_USER_SELECTABLE = ConvertRacePref(64) ---@type racepreference
---@alias racePreference racepreference
---| `RACE_PREF_HUMAN` # 1
---| `RACE_PREF_ORC` # 2
---| `RACE_PREF_NIGHTELF` # 4
---| `RACE_PREF_UNDEAD` # 8
---| `RACE_PREF_DEMON` # 16
---| `RACE_PREF_RANDOM` # 32
---| `RACE_PREF_USER_SELECTABLE` # 64

MAP_CONTROL_USER = ConvertMapControl(0) ---@type mapcontrol
MAP_CONTROL_COMPUTER = ConvertMapControl(1) ---@type mapcontrol
MAP_CONTROL_RESCUABLE = ConvertMapControl(2) ---@type mapcontrol
MAP_CONTROL_NEUTRAL = ConvertMapControl(3) ---@type mapcontrol
MAP_CONTROL_CREEP = ConvertMapControl(4) ---@type mapcontrol
MAP_CONTROL_NONE = ConvertMapControl(5) ---@type mapcontrol
---@alias mapControl mapcontrol
---| `MAP_CONTROL_USER` # 0
---| `MAP_CONTROL_COMPUTER` # 1
---| `MAP_CONTROL_RESCUABLE` # 2
---| `MAP_CONTROL_NEUTRAL` # 3
---| `MAP_CONTROL_CREEP` # 4
---| `MAP_CONTROL_NONE` # 5

GAME_TYPE_MELEE = ConvertGameType(1) ---@type gametype
GAME_TYPE_FFA = ConvertGameType(2) ---@type gametype
GAME_TYPE_USE_MAP_SETTINGS = ConvertGameType(4) ---@type gametype
GAME_TYPE_BLIZ = ConvertGameType(8) ---@type gametype
GAME_TYPE_ONE_ON_ONE = ConvertGameType(16) ---@type gametype
GAME_TYPE_TWO_TEAM_PLAY = ConvertGameType(32) ---@type gametype
GAME_TYPE_THREE_TEAM_PLAY = ConvertGameType(64) ---@type gametype
GAME_TYPE_FOUR_TEAM_PLAY = ConvertGameType(128) ---@type gametype
---@alias gameType gametype
---| `GAME_TYPE_MELEE` # 1
---| `GAME_TYPE_FFA` # 2
---| `GAME_TYPE_USE_MAP_SETTINGS` # 4
---| `GAME_TYPE_BLIZ` # 8
---| `GAME_TYPE_ONE_ON_ONE` # 16
---| `GAME_TYPE_TWO_TEAM_PLAY` # 32
---| `GAME_TYPE_THREE_TEAM_PLAY` # 64
---| `GAME_TYPE_FOUR_TEAM_PLAY` # 128

MAP_FOG_HIDE_TERRAIN = ConvertMapFlag(1) ---@type mapflag
MAP_FOG_MAP_EXPLORED = ConvertMapFlag(2) ---@type mapflag
MAP_FOG_ALWAYS_VISIBLE = ConvertMapFlag(4) ---@type mapflag
MAP_USE_HANDICAPS = ConvertMapFlag(8) ---@type mapflag
MAP_OBSERVERS = ConvertMapFlag(16) ---@type mapflag
MAP_OBSERVERS_ON_DEATH = ConvertMapFlag(32) ---@type mapflag
MAP_FIXED_COLORS = ConvertMapFlag(128) ---@type mapflag
MAP_LOCK_RESOURCE_TRADING = ConvertMapFlag(256) ---@type mapflag
MAP_RESOURCE_TRADING_ALLIES_ONLY = ConvertMapFlag(512) ---@type mapflag
MAP_LOCK_ALLIANCE_CHANGES = ConvertMapFlag(1024) ---@type mapflag
MAP_ALLIANCE_CHANGES_HIDDEN = ConvertMapFlag(2048) ---@type mapflag
MAP_CHEATS = ConvertMapFlag(4096) ---@type mapflag
MAP_CHEATS_HIDDEN = ConvertMapFlag(8192) ---@type mapflag
MAP_LOCK_SPEED = ConvertMapFlag(8192 * 2) ---@type mapflag
MAP_LOCK_RANDOM_SEED = ConvertMapFlag(8192 * 4) ---@type mapflag
MAP_SHARED_ADVANCED_CONTROL = ConvertMapFlag(8192 * 8) ---@type mapflag
MAP_RANDOM_HERO = ConvertMapFlag(8192 * 16) ---@type mapflag
MAP_RANDOM_RACES = ConvertMapFlag(8192 * 32) ---@type mapflag
MAP_RELOADED = ConvertMapFlag(8192 * 64) ---@type mapflag
---@alias mapFlag mapflag
---| `MAP_FOG_HIDE_TERRAIN` # 1
---| `MAP_FOG_MAP_EXPLORED` # 2
---| `MAP_FOG_ALWAYS_VISIBLE` # 4
---| `MAP_USE_HANDICAPS` # 8
---| `MAP_OBSERVERS` # 16
---| `MAP_OBSERVERS_ON_DEATH` # 32
---| `MAP_FIXED_COLORS` # 128
---| `MAP_LOCK_RESOURCE_TRADING` # 256
---| `MAP_RESOURCE_TRADING_ALLIES_ONLY` # 512
---| `MAP_LOCK_ALLIANCE_CHANGES` # 1024
---| `MAP_ALLIANCE_CHANGES_HIDDEN` # 2048
---| `MAP_CHEATS` # 4096
---| `MAP_CHEATS_HIDDEN` # 8192
---| `MAP_LOCK_SPEED` # 8192 * 2
---| `MAP_LOCK_RANDOM_SEED` # 8192 * 4
---| `MAP_SHARED_ADVANCED_CONTROL` # 8192 * 8
---| `MAP_RANDOM_HERO` # 8192 * 16
---| `MAP_RANDOM_RACES` # 8192 * 32
---| `MAP_RELOADED` # 8192 * 64

MAP_PLACEMENT_RANDOM = ConvertPlacement(0) ---@type placement	-- random among all slots
MAP_PLACEMENT_FIXED = ConvertPlacement(1) ---@type placement	-- player 0 in start loc 0...
MAP_PLACEMENT_USE_MAP_SETTINGS = ConvertPlacement(2) ---@type placement	-- whatever was specified by the script
MAP_PLACEMENT_TEAMS_TOGETHER = ConvertPlacement(3) ---@type placement	-- random with allies next to each other
---@alias mapPlacement placement
---| `MAP_PLACEMENT_RANDOM` # 0 - random among all slots
---| `MAP_PLACEMENT_FIXED` # 1 - player 0 in start loc 0...
---| `MAP_PLACEMENT_USE_MAP_SETTINGS` # 2 - whatever was specified by the script
---| `MAP_PLACEMENT_TEAMS_TOGETHER` # 3 - random with allies next to each other
MAP_LOC_PRIO_LOW = ConvertStartLocPrio(0) ---@type startlocprio
MAP_LOC_PRIO_HIGH = ConvertStartLocPrio(1) ---@type startlocprio
MAP_LOC_PRIO_NOT = ConvertStartLocPrio(2) ---@type startlocprio
---@alias startLocPrio startlocprio
---| `MAP_LOC_PRIO_LOW` # 0
---| `MAP_LOC_PRIO_HIGH` # 1
---| `MAP_LOC_PRIO_NOT` # 2
MAP_DENSITY_NONE = ConvertMapDensity(0) ---@type mapdensity
MAP_DENSITY_LIGHT = ConvertMapDensity(1) ---@type mapdensity
MAP_DENSITY_MEDIUM = ConvertMapDensity(2) ---@type mapdensity
MAP_DENSITY_HEAVY = ConvertMapDensity(3) ---@type mapdensity
---@alias mapDensity mapdensity
---| `MAP_DENSITY_NONE` # 0
---| `MAP_DENSITY_LIGHT` # 1
---| `MAP_DENSITY_MEDIUM` # 2
---| `MAP_DENSITY_HEAVY` # 3
MAP_DIFFICULTY_EASY = ConvertGameDifficulty(0) ---@type gamedifficulty
MAP_DIFFICULTY_NORMAL = ConvertGameDifficulty(1) ---@type gamedifficulty
MAP_DIFFICULTY_HARD = ConvertGameDifficulty(2) ---@type gamedifficulty
MAP_DIFFICULTY_INSANE = ConvertGameDifficulty(3) ---@type gamedifficulty
---@alias gameDifficulty gamedifficulty
---| `MAP_DIFFICULTY_EASY` # 0
---| `MAP_DIFFICULTY_NORMAL` # 1
---| `MAP_DIFFICULTY_HARD` # 2
---| `MAP_DIFFICULTY_INSANE` # 3
MAP_SPEED_SLOWEST = ConvertGameSpeed(0) ---@type gamespeed
MAP_SPEED_SLOW = ConvertGameSpeed(1) ---@type gamespeed
MAP_SPEED_NORMAL = ConvertGameSpeed(2) ---@type gamespeed
--- Bug: Currently unused, resets to `MAP_SPEED_NORMAL`.
MAP_SPEED_FAST = ConvertGameSpeed(3) ---@type gamespeed
--- Bug: Currently unused, resets to `MAP_SPEED_NORMAL`.
MAP_SPEED_FASTEST = ConvertGameSpeed(4) ---@type gamespeed
---@alias gameSpeed gamespeed
---| `MAP_SPEED_SLOWEST` # 0
---| `MAP_SPEED_SLOW` # 1
---| `MAP_SPEED_NORMAL` # 2
---| `MAP_SPEED_FAST` # 3
---| `MAP_SPEED_FASTEST` # 4
PLAYER_SLOT_STATE_EMPTY = ConvertPlayerSlotState(0) ---@type playerslotstate
PLAYER_SLOT_STATE_PLAYING = ConvertPlayerSlotState(1) ---@type playerslotstate
PLAYER_SLOT_STATE_LEFT = ConvertPlayerSlotState(2) ---@type playerslotstate
---@alias playerSlotState playerslotstate
---| `PLAYER_SLOT_STATE_EMPTY` # 0
---| `PLAYER_SLOT_STATE_PLAYING` # 1
---| `PLAYER_SLOT_STATE_LEFT` # 2

-- ===================================================
-- ===================================================

SOUND_VOLUMEGROUP_UNITMOVEMENT = ConvertVolumeGroup(0) ---@type volumegroup
SOUND_VOLUMEGROUP_UNITSOUNDS = ConvertVolumeGroup(1) ---@type volumegroup
SOUND_VOLUMEGROUP_COMBAT = ConvertVolumeGroup(2) ---@type volumegroup
SOUND_VOLUMEGROUP_SPELLS = ConvertVolumeGroup(3) ---@type volumegroup
SOUND_VOLUMEGROUP_UI = ConvertVolumeGroup(4) ---@type volumegroup
SOUND_VOLUMEGROUP_MUSIC = ConvertVolumeGroup(5) ---@type volumegroup
SOUND_VOLUMEGROUP_AMBIENTSOUNDS = ConvertVolumeGroup(6) ---@type volumegroup
SOUND_VOLUMEGROUP_FIRE = ConvertVolumeGroup(7) ---@type volumegroup
-- Cinematic Sound Constants
--- Since patch 1.32.10.19202
SOUND_VOLUMEGROUP_CINEMATIC_GENERAL = ConvertVolumeGroup(8) ---@type volumegroup
--- Since patch 1.32.10.19202
SOUND_VOLUMEGROUP_CINEMATIC_AMBIENT = ConvertVolumeGroup(9) ---@type volumegroup
--- Since patch 1.32.10.19202
SOUND_VOLUMEGROUP_CINEMATIC_MUSIC = ConvertVolumeGroup(10) ---@type volumegroup
--- Since patch 1.32.10.19202
SOUND_VOLUMEGROUP_CINEMATIC_DIALOGUE = ConvertVolumeGroup(11) ---@type volumegroup
--- Since patch 1.32.10.19202
SOUND_VOLUMEGROUP_CINEMATIC_SOUND_EFFECTS_1 = ConvertVolumeGroup(12) ---@type volumegroup
--- Since patch 1.32.10.19202
SOUND_VOLUMEGROUP_CINEMATIC_SOUND_EFFECTS_2 = ConvertVolumeGroup(13) ---@type volumegroup
--- Since patch 1.32.10.19202
SOUND_VOLUMEGROUP_CINEMATIC_SOUND_EFFECTS_3 = ConvertVolumeGroup(14) ---@type volumegroup
---@alias volumeGroup volumegroup
---| `SOUND_VOLUMEGROUP_UNITMOVEMENT` # 0
---| `SOUND_VOLUMEGROUP_UNITSOUNDS` # 1
---| `SOUND_VOLUMEGROUP_COMBAT` # 2
---| `SOUND_VOLUMEGROUP_SPELLS` # 3
---| `SOUND_VOLUMEGROUP_UI` # 4
---| `SOUND_VOLUMEGROUP_MUSIC` # 5
---| `SOUND_VOLUMEGROUP_AMBIENTSOUNDS` # 6
---| `SOUND_VOLUMEGROUP_FIRE` # 7
---| `SOUND_VOLUMEGROUP_CINEMATIC_GENERAL` # 8
---| `SOUND_VOLUMEGROUP_CINEMATIC_AMBIENT` # 9
---| `SOUND_VOLUMEGROUP_CINEMATIC_MUSIC` # 10
---| `SOUND_VOLUMEGROUP_CINEMATIC_DIALOGUE` # 11
---| `SOUND_VOLUMEGROUP_CINEMATIC_SOUND_EFFECTS_1` # 12
---| `SOUND_VOLUMEGROUP_CINEMATIC_SOUND_EFFECTS_2` # 13
---| `SOUND_VOLUMEGROUP_CINEMATIC_SOUND_EFFECTS_3` # 14

-- ===================================================
-- ===================================================

GAME_STATE_DIVINE_INTERVENTION = ConvertIGameState(0) ---@type igamestate
GAME_STATE_DISCONNECTED = ConvertIGameState(1) ---@type igamestate
---@alias iGameState igamestate
---| `GAME_STATE_DIVINE_INTERVENTION` # 0
---| `GAME_STATE_DISCONNECTED` # 1

--- 'Game - Time Of Day'. This is in game time, not real time.
--- A game day is 24 hours long. Six a.m. is 6.00, and six p.m. is 18.00.
---@see SetTimeOfDayScale
---@see GetFloatGameState
---@see SetFloatGameState
GAME_STATE_TIME_OF_DAY = ConvertFGameState(2) ---@type fgamestate
---@alias fGameState fgamestate
---| `GAME_STATE_TIME_OF_DAY` # 2 'Game - Time Of Day'. This is in game time, not real time. A game day is 24 hours long. Six a.m. is 6.00, and six p.m. is 18.00.

PLAYER_STATE_GAME_RESULT = ConvertPlayerState(0) ---@type playerstate
-- current resource levels
PLAYER_STATE_RESOURCE_GOLD = ConvertPlayerState(1) ---@type playerstate
--- "Free Hero" tokens. Allows to buy a hero for free.
---@see bj_MELEE_STARTING_HERO_TOKENS
---@see MeleeStartingUnitsForPlayer
PLAYER_STATE_RESOURCE_HERO_TOKENS = ConvertPlayerState(3) ---@type playerstate
PLAYER_STATE_RESOURCE_LUMBER = ConvertPlayerState(2) ---@type playerstate
PLAYER_STATE_RESOURCE_FOOD_CAP = ConvertPlayerState(4) ---@type playerstate
PLAYER_STATE_RESOURCE_FOOD_USED = ConvertPlayerState(5) ---@type playerstate
PLAYER_STATE_FOOD_CAP_CEILING = ConvertPlayerState(6) ---@type playerstate
PLAYER_STATE_GIVES_BOUNTY = ConvertPlayerState(7) ---@type playerstate
PLAYER_STATE_ALLIED_VICTORY = ConvertPlayerState(8) ---@type playerstate
PLAYER_STATE_PLACED = ConvertPlayerState(9) ---@type playerstate
PLAYER_STATE_OBSERVER_ON_DEATH = ConvertPlayerState(10) ---@type playerstate
PLAYER_STATE_OBSERVER = ConvertPlayerState(11) ---@type playerstate
PLAYER_STATE_UNFOLLOWABLE = ConvertPlayerState(12) ---@type playerstate
-- taxation rate for each resource
PLAYER_STATE_GOLD_UPKEEP_RATE = ConvertPlayerState(13) ---@type playerstate
PLAYER_STATE_LUMBER_UPKEEP_RATE = ConvertPlayerState(14) ---@type playerstate
-- cumulative resources collected by the player during the mission
PLAYER_STATE_GOLD_GATHERED = ConvertPlayerState(15) ---@type playerstate
PLAYER_STATE_LUMBER_GATHERED = ConvertPlayerState(16) ---@type playerstate
--- This affects nocturnal sleep, not magical sleep.
--- `0` = Sleep Enabled, `1` = Sleep Disabled.
---@see EnableCreepSleepBJ
---@see WakePlayerUnits
PLAYER_STATE_NO_CREEP_SLEEP = ConvertPlayerState(25) ---@type playerstate
---@alias playerState playerstate
---| `PLAYER_STATE_GAME_RESULT`
---| `PLAYER_STATE_RESOURCE_GOLD` # current level
---| `PLAYER_STATE_RESOURCE_HERO_TOKENS` # current level
---| `PLAYER_STATE_RESOURCE_LUMBER` # current level
---| `PLAYER_STATE_RESOURCE_FOOD_CAP` # current level
---| `PLAYER_STATE_RESOURCE_FOOD_USED` # current level
---| `PLAYER_STATE_FOOD_CAP_CEILING`
---| `PLAYER_STATE_GIVES_BOUNTY`
---| `PLAYER_STATE_ALLIED_VICTORY`
---| `PLAYER_STATE_PLACED`
---| `PLAYER_STATE_OBSERVER_ON_DEATH`
---| `PLAYER_STATE_OBSERVER`
---| `PLAYER_STATE_UNFOLLOWABLE`
---| `PLAYER_STATE_GOLD_UPKEEP_RATE` # taxation rate for gold
---| `PLAYER_STATE_LUMBER_UPKEEP_RATE` # taxation rate for lumber
---| `PLAYER_STATE_GOLD_GATHERED` # cumulative gold collected by the player during the mission
---| `PLAYER_STATE_LUMBER_GATHERED` # cumulative lumber collected by the player during the mission
---| `PLAYER_STATE_NO_CREEP_SLEEP`

UNIT_STATE_LIFE = ConvertUnitState(0) ---@type unitstate
UNIT_STATE_MAX_LIFE = ConvertUnitState(1) ---@type unitstate
UNIT_STATE_MANA = ConvertUnitState(2) ---@type unitstate
UNIT_STATE_MAX_MANA = ConvertUnitState(3) ---@type unitstate
---@alias unitState unitstate
---| `UNIT_STATE_LIFE` # 0
---| `UNIT_STATE_MAX_LIFE` # 1
---| `UNIT_STATE_MANA` # 2
---| `UNIT_STATE_MAX_MANA` # 3

AI_DIFFICULTY_NEWBIE = ConvertAIDifficulty(0) ---@type aidifficulty
AI_DIFFICULTY_NORMAL = ConvertAIDifficulty(1) ---@type aidifficulty
AI_DIFFICULTY_INSANE = ConvertAIDifficulty(2) ---@type aidifficulty
---@alias aiDifficulty aidifficulty
---| `AI_DIFFICULTY_NEWBIE` # 0
---| `AI_DIFFICULTY_NORMAL` # 1
---| `AI_DIFFICULTY_INSANE` # 2

-- player score values
PLAYER_SCORE_UNITS_TRAINED = ConvertPlayerScore(0) ---@type playerscore
PLAYER_SCORE_UNITS_KILLED = ConvertPlayerScore(1) ---@type playerscore
PLAYER_SCORE_STRUCT_BUILT = ConvertPlayerScore(2) ---@type playerscore
PLAYER_SCORE_STRUCT_RAZED = ConvertPlayerScore(3) ---@type playerscore
PLAYER_SCORE_TECH_PERCENT = ConvertPlayerScore(4) ---@type playerscore
PLAYER_SCORE_FOOD_MAXPROD = ConvertPlayerScore(5) ---@type playerscore
PLAYER_SCORE_FOOD_MAXUSED = ConvertPlayerScore(6) ---@type playerscore
PLAYER_SCORE_HEROES_KILLED = ConvertPlayerScore(7) ---@type playerscore
PLAYER_SCORE_ITEMS_GAINED = ConvertPlayerScore(8) ---@type playerscore
PLAYER_SCORE_MERCS_HIRED = ConvertPlayerScore(9) ---@type playerscore
PLAYER_SCORE_GOLD_MINED_TOTAL = ConvertPlayerScore(10) ---@type playerscore
PLAYER_SCORE_GOLD_MINED_UPKEEP = ConvertPlayerScore(11) ---@type playerscore
PLAYER_SCORE_GOLD_LOST_UPKEEP = ConvertPlayerScore(12) ---@type playerscore
PLAYER_SCORE_GOLD_LOST_TAX = ConvertPlayerScore(13) ---@type playerscore
PLAYER_SCORE_GOLD_GIVEN = ConvertPlayerScore(14) ---@type playerscore
PLAYER_SCORE_GOLD_RECEIVED = ConvertPlayerScore(15) ---@type playerscore
PLAYER_SCORE_LUMBER_TOTAL = ConvertPlayerScore(16) ---@type playerscore
PLAYER_SCORE_LUMBER_LOST_UPKEEP = ConvertPlayerScore(17) ---@type playerscore
PLAYER_SCORE_LUMBER_LOST_TAX = ConvertPlayerScore(18) ---@type playerscore
PLAYER_SCORE_LUMBER_GIVEN = ConvertPlayerScore(19) ---@type playerscore
PLAYER_SCORE_LUMBER_RECEIVED = ConvertPlayerScore(20) ---@type playerscore
PLAYER_SCORE_UNIT_TOTAL = ConvertPlayerScore(21) ---@type playerscore
PLAYER_SCORE_HERO_TOTAL = ConvertPlayerScore(22) ---@type playerscore
PLAYER_SCORE_RESOURCE_TOTAL = ConvertPlayerScore(23) ---@type playerscore
PLAYER_SCORE_TOTAL = ConvertPlayerScore(24) ---@type playerscore
---@alias playerScore playerscore
---| `PLAYER_SCORE_UNITS_TRAINED` # 0
---| `PLAYER_SCORE_UNITS_KILLED` # 1
---| `PLAYER_SCORE_STRUCT_BUILT` # 2
---| `PLAYER_SCORE_STRUCT_RAZED` # 3
---| `PLAYER_SCORE_TECH_PERCENT` # 4
---| `PLAYER_SCORE_FOOD_MAXPROD` # 5
---| `PLAYER_SCORE_FOOD_MAXUSED` # 6
---| `PLAYER_SCORE_HEROES_KILLED` # 7
---| `PLAYER_SCORE_ITEMS_GAINED` # 8
---| `PLAYER_SCORE_MERCS_HIRED` # 9
---| `PLAYER_SCORE_GOLD_MINED_TOTAL` # 10
---| `PLAYER_SCORE_GOLD_MINED_UPKEEP` # 11
---| `PLAYER_SCORE_GOLD_LOST_UPKEEP` # 12
---| `PLAYER_SCORE_GOLD_LOST_TAX` # 13
---| `PLAYER_SCORE_GOLD_GIVEN` # 14
---| `PLAYER_SCORE_GOLD_RECEIVED` # 15
---| `PLAYER_SCORE_LUMBER_TOTAL` # 16
---| `PLAYER_SCORE_LUMBER_LOST_UPKEEP` # 17
---| `PLAYER_SCORE_LUMBER_LOST_TAX` # 18
---| `PLAYER_SCORE_LUMBER_GIVEN` # 19
---| `PLAYER_SCORE_LUMBER_RECEIVED` # 20
---| `PLAYER_SCORE_UNIT_TOTAL` # 21
---| `PLAYER_SCORE_HERO_TOTAL` # 22
---| `PLAYER_SCORE_RESOURCE_TOTAL` # 23
---| `PLAYER_SCORE_TOTAL` # 24

-- ===================================================
-- ===================================================

EVENT_GAME_VICTORY = ConvertGameEvent(0) ---@type gameevent
EVENT_GAME_END_LEVEL = ConvertGameEvent(1) ---@type gameevent
EVENT_GAME_VARIABLE_LIMIT = ConvertGameEvent(2) ---@type gameevent
EVENT_GAME_STATE_LIMIT = ConvertGameEvent(3) ---@type gameevent
EVENT_GAME_TIMER_EXPIRED = ConvertGameEvent(4) ---@type gameevent
EVENT_GAME_ENTER_REGION = ConvertGameEvent(5) ---@type gameevent
EVENT_GAME_LEAVE_REGION = ConvertGameEvent(6) ---@type gameevent
EVENT_GAME_TRACKABLE_HIT = ConvertGameEvent(7) ---@type gameevent
EVENT_GAME_TRACKABLE_TRACK = ConvertGameEvent(8) ---@type gameevent
--- 'Hero Abilities Button Clicked'. This event should only be used in single-player maps.
--- <br>"The 'Hero Abilities' button is clicked."
---@see TriggerRegisterShowSkillEventBJ
EVENT_GAME_SHOW_SKILL = ConvertGameEvent(9) ---@type gameevent
--- 'Build Structure Button Clicked'. This event should only be used in single-player maps.
--- This event is fired when a build menu is opened (e.g. by human peasant).
---
--- **Example (Lua)**:
---
--- ```{.lua}
--- trg_gameev = CreateTrigger()
--- -- just print the object representing EventId
--- TriggerAddAction(trg_gameev, function() print(GetTriggerEventId()) end)
--- -- register for this event
--- TriggerRegisterGameEvent(trg_gameev, EVENT_GAME_BUILD_SUBMENU)
--- ```
--- <br>"The 'Build Structure' button is clicked."
---@see TriggerRegisterBuildSubmenuEventBJ
EVENT_GAME_BUILD_SUBMENU = ConvertGameEvent(10) ---@type gameevent
---@alias gameEvent gameevent
---| `EVENT_GAME_VICTORY` # 0
---| `EVENT_GAME_END_LEVEL` # 1
---| `EVENT_GAME_VARIABLE_LIMIT` # 2
---| `EVENT_GAME_STATE_LIMIT` # 3
---| `EVENT_GAME_TIMER_EXPIRED` # 4
---| `EVENT_GAME_ENTER_REGION` # 5
---| `EVENT_GAME_LEAVE_REGION` # 6
---| `EVENT_GAME_TRACKABLE_HIT` # 7
---| `EVENT_GAME_TRACKABLE_TRACK` # 8
---| `EVENT_GAME_SHOW_SKILL` # 9 'Hero Abilities Button Clicked'. This event should only be used in single-player maps.
---| `EVENT_GAME_BUILD_SUBMENU` # 10 'Build Structure Button Clicked'. This event should only be used in single-player maps.
---| `EVENT_GAME_LOADED` # 256 'Game Load'. This fires immediately after the saved game is finished loading.
---| `EVENT_GAME_TOURNAMENT_FINISH_SOON` # 257
---| `EVENT_GAME_TOURNAMENT_FINISH_NOW` # 258
---| `EVENT_GAME_SAVE` # 259 'Game Save'. This fires immediately before the game is saved.
---| `EVENT_GAME_CUSTOM_UI_FRAME` # 310

-- ===================================================
-- ===================================================

EVENT_PLAYER_STATE_LIMIT = ConvertPlayerEvent(11) ---@type playerevent
--- 'Alliance Change (Any)'. <br> "`Player` changes alliance settings"
---@see TriggerRegisterPlayerEventAllianceChanged
---@see TriggerRegisterPlayerAllianceChange "'Alliacnce Change (specific)'"
EVENT_PLAYER_ALLIANCE_CHANGED = ConvertPlayerEvent(12) ---@type playerevent
--- 'Defeat'. <br> "`Player` leaves the game with a defeat"
---@see TriggerRegisterPlayerEventDefeat
EVENT_PLAYER_DEFEAT = ConvertPlayerEvent(13) ---@type playerevent
--- 'Victory'. <br> "`Player` leaves the game with a victory"
---@see TriggerRegisterPlayerEventVictory
EVENT_PLAYER_VICTORY = ConvertPlayerEvent(14) ---@type playerevent
--- 'Leaves Game'. This event occurs regardless of how the player left the game.
--- <br>"`Player` leaves the game"
---@see TriggerRegisterPlayerEventLeave
EVENT_PLAYER_LEAVE = ConvertPlayerEvent(15) ---@type playerevent
--- 'Chat Message'. <br> "`Player` types a chat message containing `Text` as `Match Type`"
--- - Bug: Do not use this with `TriggerRegisterPlayerEvent` as `GetEventPlayerChatString` will return `""`
---
---@see GetTriggerPlayer refers to the player who typed the message.
---@see GetEventPlayerChatString refers to the chat message that was entered/matched.
---@see TriggerRegisterPlayerChatEvent use instead of `TriggerRegisterPlayerEvent`
EVENT_PLAYER_CHAT = ConvertPlayerEvent(16) ---@type playerevent
--- 'Cinematic Skipped'. This event occurs whenever the player presses the 'Escape' key (regardless of whether or not they are viewing a cinematic).
--- <br>"`Player` skips a cinematic sequence"
---@see TriggerRegisterPlayerEventEndCinematic
EVENT_PLAYER_END_CINEMATIC = ConvertPlayerEvent(17) ---@type playerevent
---@alias playerEvent playerevent
---| `EVENT_PLAYER_STATE_LIMIT` # 11
---| `EVENT_PLAYER_ALLIANCE_CHANGED` # 12 'Alliance Change (Any)' -- `Player` changes alliance settings
---| `EVENT_PLAYER_DEFEAT` # 13 'Defeat' -- `Player` leaves the game with a defeat
---| `EVENT_PLAYER_VICTORY` # 14 'Victory' -- `Player` leaves the game with a victory
---| `EVENT_PLAYER_LEAVE` # 15 'Leaves Game' -- occurs regardless of how the player left the game.
---| `EVENT_PLAYER_CHAT` # 16
---| `EVENT_PLAYER_END_CINEMATIC` # 17 'Cinematic Skipped' -- whenever the player presses the 'Escape' key.
---| `EVENT_PLAYER_ARROW_LEFT_DOWN` # 261
---| `EVENT_PLAYER_ARROW_LEFT_UP` # 262
---| `EVENT_PLAYER_ARROW_RIGHT_DOWN` # 263
---| `EVENT_PLAYER_ARROW_RIGHT_UP` # 264
---| `EVENT_PLAYER_ARROW_DOWN_DOWN` # 265
---| `EVENT_PLAYER_ARROW_DOWN_UP` # 266
---| `EVENT_PLAYER_ARROW_UP_DOWN` # 267
---| `EVENT_PLAYER_ARROW_UP_UP` # 268
---| `EVENT_PLAYER_MOUSE_DOWN` # 305
---| `EVENT_PLAYER_MOUSE_UP` # 306
---| `EVENT_PLAYER_MOUSE_MOVE` # 307
---| `EVENT_PLAYER_SYNC_DATA` # 309
---| `EVENT_PLAYER_KEY` # 311
---| `EVENT_PLAYER_KEY_DOWN` # 312
---| `EVENT_PLAYER_KEY_UP` # 313

-- ===================================================
-- ===================================================

EVENT_PLAYER_UNIT_ATTACKED = ConvertPlayerUnitEvent(18) ---@type playerunitevent
EVENT_PLAYER_UNIT_RESCUED = ConvertPlayerUnitEvent(19) ---@type playerunitevent
EVENT_PLAYER_UNIT_DEATH = ConvertPlayerUnitEvent(20) ---@type playerunitevent
EVENT_PLAYER_UNIT_DECAY = ConvertPlayerUnitEvent(21) ---@type playerunitevent
EVENT_PLAYER_UNIT_DETECTED = ConvertPlayerUnitEvent(22) ---@type playerunitevent
EVENT_PLAYER_UNIT_HIDDEN = ConvertPlayerUnitEvent(23) ---@type playerunitevent
--- 'Selection Event'. <br>"`Player` `Selects/Deselects` a unit"
---@see TriggerRegisterPlayerSelectionEventBJ
---@see GetTriggerUnit refers to the unit being selected or deselected.
EVENT_PLAYER_UNIT_SELECTED = ConvertPlayerUnitEvent(24) ---@type playerunitevent
--- 'Selection Event'. <br>"`Player` `Selects/Deselects` a unit"
---@see TriggerRegisterPlayerSelectionEventBJ
---@see GetTriggerUnit refers to the unit being selected or deselected.
EVENT_PLAYER_UNIT_DESELECTED = ConvertPlayerUnitEvent(25) ---@type playerunitevent
EVENT_PLAYER_UNIT_CONSTRUCT_START = ConvertPlayerUnitEvent(26) ---@type playerunitevent
EVENT_PLAYER_UNIT_CONSTRUCT_CANCEL = ConvertPlayerUnitEvent(27) ---@type playerunitevent
EVENT_PLAYER_UNIT_CONSTRUCT_FINISH = ConvertPlayerUnitEvent(28) ---@type playerunitevent
EVENT_PLAYER_UNIT_UPGRADE_START = ConvertPlayerUnitEvent(29) ---@type playerunitevent
EVENT_PLAYER_UNIT_UPGRADE_CANCEL = ConvertPlayerUnitEvent(30) ---@type playerunitevent
EVENT_PLAYER_UNIT_UPGRADE_FINISH = ConvertPlayerUnitEvent(31) ---@type playerunitevent
EVENT_PLAYER_UNIT_TRAIN_START = ConvertPlayerUnitEvent(32) ---@type playerunitevent
EVENT_PLAYER_UNIT_TRAIN_CANCEL = ConvertPlayerUnitEvent(33) ---@type playerunitevent
---@see GetTrainedUnit refers to the unit that was trained.
EVENT_PLAYER_UNIT_TRAIN_FINISH = ConvertPlayerUnitEvent(34) ---@type playerunitevent
---@see GetResearchingUnit refers to the unit doing the research.
---@see GetResearched refers to the tech-type being researched.
EVENT_PLAYER_UNIT_RESEARCH_START = ConvertPlayerUnitEvent(35) ---@type playerunitevent
---@see GetResearchingUnit refers to the unit doing the research.
---@see GetResearched refers to the tech-type being researched.
EVENT_PLAYER_UNIT_RESEARCH_CANCEL = ConvertPlayerUnitEvent(36) ---@type playerunitevent
---@see GetResearchingUnit refers to the unit doing the research.
---@see GetResearched refers to the tech-type being researched.
EVENT_PLAYER_UNIT_RESEARCH_FINISH = ConvertPlayerUnitEvent(37) ---@type playerunitevent
--- See description of `EVENT_UNIT_ISSUED_ORDER`.
---
--- Bug: These events leak 1 internal object every time this event is dispatched
--- (on a per order basis, i.e. when there are both generic and specific unit events registered, will only leak 1).
EVENT_PLAYER_UNIT_ISSUED_ORDER = ConvertPlayerUnitEvent(38) ---@type playerunitevent
--- See description of `EVENT_UNIT_ISSUED_ORDER`.
---
--- Bug: These events leak 1 internal object every time this event is dispatched
--- (on a per order basis, i.e. when there are both generic and specific unit events registered, will only leak 1).
EVENT_PLAYER_UNIT_ISSUED_POINT_ORDER = ConvertPlayerUnitEvent(39) ---@type playerunitevent
--- See description of `EVENT_UNIT_ISSUED_ORDER`.
---
--- Bug: These events leak 1 internal object every time this event is dispatched
--- (on a per order basis, i.e. when there are both generic and specific unit events registered, will only leak 1).
---@see GetOrderTargetUnit
EVENT_PLAYER_UNIT_ISSUED_TARGET_ORDER = ConvertPlayerUnitEvent(40) ---@type playerunitevent
--- See description of `EVENT_UNIT_ISSUED_ORDER`.
---
--- Bug: These events leak 1 internal object every time this event is dispatched
--- (on a per order basis, i.e. when there are both generic and specific unit events registered, will only leak 1).
EVENT_PLAYER_UNIT_ISSUED_UNIT_ORDER = ConvertPlayerUnitEvent(40) ---@type playerunitevent	-- for compat
EVENT_PLAYER_HERO_LEVEL = ConvertPlayerUnitEvent(41) ---@type playerunitevent
EVENT_PLAYER_HERO_SKILL = ConvertPlayerUnitEvent(42) ---@type playerunitevent
---@see GetRevivableUnit refers to the unit that has become available for revival.
EVENT_PLAYER_HERO_REVIVABLE = ConvertPlayerUnitEvent(43) ---@type playerunitevent
---@see GetRevivingUnit refers to the unit being revived.
EVENT_PLAYER_HERO_REVIVE_START = ConvertPlayerUnitEvent(44) ---@type playerunitevent
---@see GetRevivingUnit refers to the unit being revived.
EVENT_PLAYER_HERO_REVIVE_CANCEL = ConvertPlayerUnitEvent(45) ---@type playerunitevent -- fires when altar Cancels the hero. But not when its icon is clicked.
---@see GetRevivingUnit refers to the unit being revived.
EVENT_PLAYER_HERO_REVIVE_FINISH = ConvertPlayerUnitEvent(46) ---@type playerunitevent
--- Runs when something summons a new unit under specified player's control.
---@see EVENT_UNIT_SUMMON
---@see GetSummoningUnit refers to the unit spawning the summoned unit.
---@see GetSummonedUnit refers to the unit being summoned.
---@see GetTriggerUnit is equivalent to `GetSummonedUnit`.
EVENT_PLAYER_UNIT_SUMMON = ConvertPlayerUnitEvent(47) ---@type playerunitevent
EVENT_PLAYER_UNIT_DROP_ITEM = ConvertPlayerUnitEvent(48) ---@type playerunitevent
EVENT_PLAYER_UNIT_PICKUP_ITEM = ConvertPlayerUnitEvent(49) ---@type playerunitevent
EVENT_PLAYER_UNIT_USE_ITEM = ConvertPlayerUnitEvent(50) ---@type playerunitevent
EVENT_PLAYER_UNIT_LOADED = ConvertPlayerUnitEvent(51) ---@type playerunitevent
--- Since patch 1.31.0.11889
EVENT_PLAYER_UNIT_DAMAGED = ConvertPlayerUnitEvent(308) ---@type playerunitevent
--- Since patch 1.31.0.11889
EVENT_PLAYER_UNIT_DAMAGING = ConvertPlayerUnitEvent(315) ---@type playerunitevent
---@alias playerUnitEvent playerunitevent
---| `EVENT_PLAYER_UNIT_ATTACKED` # 18
---| `EVENT_PLAYER_UNIT_RESCUED` # 19
---| `EVENT_PLAYER_UNIT_DEATH` # 20
---| `EVENT_PLAYER_UNIT_DECAY` # 21
---| `EVENT_PLAYER_UNIT_DETECTED` # 22
---| `EVENT_PLAYER_UNIT_HIDDEN` # 23
---| `EVENT_PLAYER_UNIT_SELECTED` # 24 'Selection Event'. `GetTriggerUnit()` refers to the unit being selected or deselected.
---| `EVENT_PLAYER_UNIT_DESELECTED` # 25 'Selection Event'. `GetTriggerUnit()` refers to the unit being selected or deselected.
---| `EVENT_PLAYER_UNIT_CONSTRUCT_START` # 26
---| `EVENT_PLAYER_UNIT_CONSTRUCT_CANCEL` # 27
---| `EVENT_PLAYER_UNIT_CONSTRUCT_FINISH` # 28
---| `EVENT_PLAYER_UNIT_UPGRADE_START` # 29
---| `EVENT_PLAYER_UNIT_UPGRADE_CANCEL` # 30
---| `EVENT_PLAYER_UNIT_UPGRADE_FINISH` # 31
---| `EVENT_PLAYER_UNIT_TRAIN_START` # 32
---| `EVENT_PLAYER_UNIT_TRAIN_CANCEL` # 33
---| `EVENT_PLAYER_UNIT_TRAIN_FINISH` # 34
---| `EVENT_PLAYER_UNIT_RESEARCH_START` # 35
---| `EVENT_PLAYER_UNIT_RESEARCH_CANCEL` # 36
---| `EVENT_PLAYER_UNIT_RESEARCH_FINISH` # 37
---| `EVENT_PLAYER_UNIT_ISSUED_ORDER` # 38
---| `EVENT_PLAYER_UNIT_ISSUED_POINT_ORDER` # 39
---| `EVENT_PLAYER_UNIT_ISSUED_TARGET_ORDER` # 40
---| `EVENT_PLAYER_UNIT_ISSUED_UNIT_ORDER` # 40
---| `EVENT_PLAYER_HERO_LEVEL` # 41
---| `EVENT_PLAYER_HERO_SKILL` # 42
---| `EVENT_PLAYER_HERO_REVIVABLE` # 43
---| `EVENT_PLAYER_HERO_REVIVE_START` # 44
---| `EVENT_PLAYER_HERO_REVIVE_CANCEL` # 45
---| `EVENT_PLAYER_HERO_REVIVE_FINISH` # 46
---| `EVENT_PLAYER_UNIT_SUMMON` # 47
---| `EVENT_PLAYER_UNIT_DROP_ITEM` # 48
---| `EVENT_PLAYER_UNIT_PICKUP_ITEM` # 49
---| `EVENT_PLAYER_UNIT_USE_ITEM` # 50
---| `EVENT_PLAYER_UNIT_LOADED` # 51
---| `EVENT_PLAYER_UNIT_DAMAGED` # 308
---| `EVENT_PLAYER_UNIT_DAMAGING` # 315

-- ===================================================
-- ===================================================

EVENT_UNIT_DAMAGED = ConvertUnitEvent(52) ---@type unitevent
--- Since patch 1.31.0.11889
EVENT_UNIT_DAMAGING = ConvertUnitEvent(314) ---@type unitevent
EVENT_UNIT_DEATH = ConvertUnitEvent(53) ---@type unitevent
EVENT_UNIT_DECAY = ConvertUnitEvent(54) ---@type unitevent
EVENT_UNIT_DETECTED = ConvertUnitEvent(55) ---@type unitevent
EVENT_UNIT_HIDDEN = ConvertUnitEvent(56) ---@type unitevent
EVENT_UNIT_SELECTED = ConvertUnitEvent(57) ---@type unitevent
EVENT_UNIT_DESELECTED = ConvertUnitEvent(58) ---@type unitevent
EVENT_UNIT_STATE_LIMIT = ConvertUnitEvent(59) ---@type unitevent

-- Events which may have a filter for the "other unit"

---@see GetEventTargetUnit
EVENT_UNIT_ACQUIRED_TARGET = ConvertUnitEvent(60) ---@type unitevent
---@see GetEventTargetUnit
EVENT_UNIT_TARGET_IN_RANGE = ConvertUnitEvent(61) ---@type unitevent
---@see GetAttacker
EVENT_UNIT_ATTACKED = ConvertUnitEvent(62) ---@type unitevent
---@see GetRescuer
EVENT_UNIT_RESCUED = ConvertUnitEvent(63) ---@type unitevent
---@see GetRescuer
EVENT_UNIT_CONSTRUCT_CANCEL = ConvertUnitEvent(64) ---@type unitevent
EVENT_UNIT_CONSTRUCT_FINISH = ConvertUnitEvent(65) ---@type unitevent
EVENT_UNIT_UPGRADE_START = ConvertUnitEvent(66) ---@type unitevent
EVENT_UNIT_UPGRADE_CANCEL = ConvertUnitEvent(67) ---@type unitevent
EVENT_UNIT_UPGRADE_FINISH = ConvertUnitEvent(68) ---@type unitevent

-- Events which involve the specified unit performing training of other units

EVENT_UNIT_TRAIN_START = ConvertUnitEvent(69) ---@type unitevent
EVENT_UNIT_TRAIN_CANCEL = ConvertUnitEvent(70) ---@type unitevent
EVENT_UNIT_TRAIN_FINISH = ConvertUnitEvent(71) ---@type unitevent
EVENT_UNIT_RESEARCH_START = ConvertUnitEvent(72) ---@type unitevent
EVENT_UNIT_RESEARCH_CANCEL = ConvertUnitEvent(73) ---@type unitevent
EVENT_UNIT_RESEARCH_FINISH = ConvertUnitEvent(74) ---@type unitevent
--- A generic order for a unit, without an explicit target.
---
--- Examples:
---
--- - Hold aka "holdposition", 851993
--- - Stop current action aka "stop", 851972
---
--- Bug: These events leak 1 internal object every time this event is dispatched (on a per order basis, i.e. when there are both generic and specific unit events registered, will only leak 1).
EVENT_UNIT_ISSUED_ORDER = ConvertUnitEvent(75) ---@type unitevent
--- An order for a unit, with a map position (terrain) as the target.
---
--- Examples:
---
--- - Move somewhere on the map aka "move", 851986
--- - Right click to move somewhre aka "smart", 851971
--- - Patrol aka "patrol", 851990
---
--- Bug: These events leak 1 internal object every time this event is dispatched (on a per order basis, i.e. when there are both generic and specific unit events registered, will only leak 1).
EVENT_UNIT_ISSUED_POINT_ORDER = ConvertUnitEvent(76) ---@type unitevent
--- An order for a unit, with a widget (unit, destructable etc.) as the target.
---
--- Examples:
---
--- - Move to teleport through a waygate aka "move", 851986 or "smart", 851971
--- - Attack aka "attack", 851983
--- - Patrol when clicked on another unit aka "patrol", 851990
---
--- Bug: These events leak 1 internal object every time this event is dispatched (on a per order basis, i.e. when there are both generic and specific unit events registered, will only leak 1).
EVENT_UNIT_ISSUED_TARGET_ORDER = ConvertUnitEvent(77) ---@type unitevent
EVENT_UNIT_HERO_LEVEL = ConvertUnitEvent(78) ---@type unitevent
EVENT_UNIT_HERO_SKILL = ConvertUnitEvent(79) ---@type unitevent
EVENT_UNIT_HERO_REVIVABLE = ConvertUnitEvent(80) ---@type unitevent
---@see GetRevivingUnit refers to the unit being revived.
EVENT_UNIT_HERO_REVIVE_START = ConvertUnitEvent(81) ---@type unitevent
---@see GetRevivingUnit refers to the unit being revived.
EVENT_UNIT_HERO_REVIVE_CANCEL = ConvertUnitEvent(82) ---@type unitevent
---@see GetRevivingUnit refers to the unit being revived.
EVENT_UNIT_HERO_REVIVE_FINISH = ConvertUnitEvent(83) ---@type unitevent
--- Runs when a unit summons another unit.
---@see EVENT_PLAYER_UNIT_SUMMON per-player counterpart that can get the Summoned unit
---@see GetSummonedUnit Bug: returns null, probably because the event happens before the new unit is spawned.
---@see GetSummoningUnit refers to the unit spawning the summoned unit.
---@see GetTriggerUnit is equivalent to `GetSummoningUnit` (not summoned contrary to `EVENT_PLAYER_UNIT_SUMMON`).
EVENT_UNIT_SUMMON = ConvertUnitEvent(84) ---@type unitevent
EVENT_UNIT_DROP_ITEM = ConvertUnitEvent(85) ---@type unitevent
EVENT_UNIT_PICKUP_ITEM = ConvertUnitEvent(86) ---@type unitevent
EVENT_UNIT_USE_ITEM = ConvertUnitEvent(87) ---@type unitevent
EVENT_UNIT_LOADED = ConvertUnitEvent(88) ---@type unitevent
---@alias unitEvent unitevent
---| `EVENT_UNIT_DAMAGED` # 52
---| `EVENT_UNIT_DAMAGING` # 314
---| `EVENT_UNIT_DEATH` # 53
---| `EVENT_UNIT_DECAY` # 54
---| `EVENT_UNIT_DETECTED` # 55
---| `EVENT_UNIT_HIDDEN` # 56
---| `EVENT_UNIT_SELECTED` # 57
---| `EVENT_UNIT_DESELECTED` # 58
---| `EVENT_UNIT_STATE_LIMIT` # 59
---| `EVENT_UNIT_ACQUIRED_TARGET` # 60
---| `EVENT_UNIT_TARGET_IN_RANGE` # 61
---| `EVENT_UNIT_ATTACKED` # 62
---| `EVENT_UNIT_RESCUED` # 63
---| `EVENT_UNIT_CONSTRUCT_CANCEL` # 64
---| `EVENT_UNIT_CONSTRUCT_FINISH` # 65
---| `EVENT_UNIT_UPGRADE_START` # 66
---| `EVENT_UNIT_UPGRADE_CANCEL` # 67
---| `EVENT_UNIT_UPGRADE_FINISH` # 68
---| `EVENT_UNIT_TRAIN_START` # 69
---| `EVENT_UNIT_TRAIN_CANCEL` # 70
---| `EVENT_UNIT_TRAIN_FINISH` # 71
---| `EVENT_UNIT_RESEARCH_START` # 72
---| `EVENT_UNIT_RESEARCH_CANCEL` # 73
---| `EVENT_UNIT_RESEARCH_FINISH` # 74
---| `EVENT_UNIT_ISSUED_ORDER` # 75
---| `EVENT_UNIT_ISSUED_POINT_ORDER` # 76
---| `EVENT_UNIT_ISSUED_TARGET_ORDER` # 77
---| `EVENT_UNIT_HERO_LEVEL` # 78
---| `EVENT_UNIT_HERO_SKILL` # 79
---| `EVENT_UNIT_HERO_REVIVABLE` # 80
---| `EVENT_UNIT_HERO_REVIVE_START` # 81
---| `EVENT_UNIT_HERO_REVIVE_CANCEL` # 82
---| `EVENT_UNIT_HERO_REVIVE_FINISH` # 83
---| `EVENT_UNIT_SUMMON` # 84
---| `EVENT_UNIT_DROP_ITEM` # 85
---| `EVENT_UNIT_PICKUP_ITEM` # 86
---| `EVENT_UNIT_USE_ITEM` # 87
---| `EVENT_UNIT_LOADED` # 88
---| `EVENT_UNIT_SELL` # 286
---| `EVENT_UNIT_CHANGE_OWNER` # 287
---| `EVENT_UNIT_SELL_ITEM` # 288
---| `EVENT_UNIT_SPELL_CHANNEL` # 289
---| `EVENT_UNIT_SPELL_CAST` # 290
---| `EVENT_UNIT_SPELL_EFFECT` # 291
---| `EVENT_UNIT_SPELL_FINISH` # 292
---| `EVENT_UNIT_SPELL_ENDCAST` # 293
---| `EVENT_UNIT_PAWN_ITEM` # 294
---| `EVENT_UNIT_STACK_ITEM` # 318

--- Currently useless, there are no functions that take `widgetevent`.
---
--- Note: It was probably intended to be used in a similar way like
--- `TriggerRegisterUnitEvent` and `TriggerRegisterFilterUnitEvent` that take
--- a `unitevent`. It would have allowed to register an event for
--- a specific widget (unit/item/destructable).
---
---@see TriggerRegisterDeathEvent
EVENT_WIDGET_DEATH = ConvertWidgetEvent(89) ---@type widgetevent
---@alias widgetEvent widgetevent
---| `EVENT_WIDGET_DEATH` # 89

EVENT_DIALOG_BUTTON_CLICK = ConvertDialogEvent(90) ---@type dialogevent
EVENT_DIALOG_CLICK = ConvertDialogEvent(91) ---@type dialogevent
---@alias dialogEvent dialogevent
---| `EVENT_DIALOG_BUTTON_CLICK` # 90
---| `EVENT_DIALOG_CLICK` # 91

-- ===================================================
-- ===================================================

--- 'Game Load'. This fires immediately after the saved game is finished loading.
--- <br>"A saved game is loaded."
EVENT_GAME_LOADED = ConvertGameEvent(256) ---@type gameevent
EVENT_GAME_TOURNAMENT_FINISH_SOON = ConvertGameEvent(257) ---@type gameevent
EVENT_GAME_TOURNAMENT_FINISH_NOW = ConvertGameEvent(258) ---@type gameevent
--- 'Game Save'. This fires immediately before the game is saved.
--- <br>"The game is about to be saved."
---@see TriggerRegisterGameSavedEventBJ
---@see GetSaveBasicFilename refers to the name of the file being saved.
EVENT_GAME_SAVE = ConvertGameEvent(259) ---@type gameevent
EVENT_GAME_CUSTOM_UI_FRAME = ConvertGameEvent(310) ---@type gameevent

-- ===================================================
-- ===================================================

EVENT_PLAYER_ARROW_LEFT_DOWN = ConvertPlayerEvent(261) ---@type playerevent
EVENT_PLAYER_ARROW_LEFT_UP = ConvertPlayerEvent(262) ---@type playerevent
EVENT_PLAYER_ARROW_RIGHT_DOWN = ConvertPlayerEvent(263) ---@type playerevent
EVENT_PLAYER_ARROW_RIGHT_UP = ConvertPlayerEvent(264) ---@type playerevent
EVENT_PLAYER_ARROW_DOWN_DOWN = ConvertPlayerEvent(265) ---@type playerevent
EVENT_PLAYER_ARROW_DOWN_UP = ConvertPlayerEvent(266) ---@type playerevent
EVENT_PLAYER_ARROW_UP_DOWN = ConvertPlayerEvent(267) ---@type playerevent
EVENT_PLAYER_ARROW_UP_UP = ConvertPlayerEvent(268) ---@type playerevent
EVENT_PLAYER_MOUSE_DOWN = ConvertPlayerEvent(305) ---@type playerevent
EVENT_PLAYER_MOUSE_UP = ConvertPlayerEvent(306) ---@type playerevent
--- Event is triggered when player moves mouse cursor within the game window.
---
--- The event and cursor position is synchronized between all players.
---
--- - Bug: (confirmed v2.0.3.23175) Mouse events crash when registered and used during map initialization.
--- The crash is highly irregular, happens after loading screen finishes and takes
--- many attempts to reproduce with 8 people in a lobby.
--- *Recommendation:* Delay all mouse event registration until after the game starts.
--- - Bug: (tested v2.0.4.23546) Mouse move event is also triggered when any of the 5 mouse buttons is
--- released (button up) even when not moved:
---
--- ```{.lua}
--- mouseMove_t = CreateTrigger()
--- mouseMove_p = GetLocalPlayer() -- for testing only otherwise desync!
--- mouseMove_e = TriggerRegisterPlayerEvent(mouseMove_t, mouseMove_p, EVENT_PLAYER_MOUSE_MOVE)
--- mouseMove_func = function()
---   local mx,my = BlzGetTriggerPlayerMouseX(), BlzGetTriggerPlayerMouseY()
---   print("MOUSE_MOVE Pos: ".. mx ..",".. my ..", ".. (os.date and os.date("%H:%M:%S") or "n/a"))
--- end
--- mouseMove_a = TriggerAddAction(mouseMove_t, mouseMove_func)
--- ```
---
--- Note: **Example (Lua, 2.0.3):**
---
--- ```{.lua}
--- -- Creates a unit and makes it follow your cursor position on map
--- followMouse_player = Player(0) -- red
--- followMouse_unit = nil
---
--- if followMouse_t then -- clean up if run multiple times
--- 	DestroyTrigger(followMouse_t)
--- 	followMouse_t = nil
--- end
--- followMouse_func = function()
--- 	if not followMouse_unit then
--- 		followMouse_unit = CreateUnit(followMouse_player, FourCC("Otch"), -100, 0, 90)
--- 	end
---
--- 	local unit = followMouse_unit
--- 	local mx,my = BlzGetTriggerPlayerMouseX(), BlzGetTriggerPlayerMouseY()
--- 	SetUnitX(unit, mx); SetUnitY(unit, my)
--- 	print("Mouse Pos: ".. mx ..",".. my)
--- end
--- followMouse_t = CreateTrigger()
--- followMouse_e = TriggerRegisterPlayerEvent(followMouse_t, followMouse_player, EVENT_PLAYER_MOUSE_MOVE)
--- followMouse_a = TriggerAddAction(followMouse_t, followMouse_func)
--- ```
--- Since patch 1.29.0.8803
---
---@see BlzGetTriggerPlayerMouseX
---@see BlzGetTriggerPlayerMouseY
---@see BlzGetTriggerPlayerMousePosition
EVENT_PLAYER_MOUSE_MOVE = ConvertPlayerEvent(307) ---@type playerevent
--- Since patch 1.31.0.11889
EVENT_PLAYER_SYNC_DATA = ConvertPlayerEvent(309) ---@type playerevent
--- Since patch 1.31.0.11889
EVENT_PLAYER_KEY = ConvertPlayerEvent(311) ---@type playerevent
--- Since patch 1.31.0.11889
EVENT_PLAYER_KEY_DOWN = ConvertPlayerEvent(312) ---@type playerevent
--- Since patch 1.31.0.11889
EVENT_PLAYER_KEY_UP = ConvertPlayerEvent(313) ---@type playerevent

-- ===================================================
-- ===================================================

---@see GetSoldUnit refers to the unit being sold.
---@see GetSellingUnit refers to the unit doing the selling.
---@see GetBuyingUnit refers to the unit doing the buying.
EVENT_PLAYER_UNIT_SELL = ConvertPlayerUnitEvent(269) ---@type playerunitevent
EVENT_PLAYER_UNIT_CHANGE_OWNER = ConvertPlayerUnitEvent(270) ---@type playerunitevent
---@see GetSoldItem refers to the item being sold.
---@see GetSellingUnit refers to the unit doing the selling.
---@see GetBuyingUnit refers to the unit doing the buying.
EVENT_PLAYER_UNIT_SELL_ITEM = ConvertPlayerUnitEvent(271) ---@type playerunitevent
---@see GetSpellAbilityUnit refers to the unit casting the ability. Same as `GetTriggerUnit`
---@see GetSpellAbilityId refers to the ability being cast.
---@see GetSpellAbility refers to the ability instance being cast.
---@see GetSpellTargetLoc refers to the target point of the ability being cast.
---@see GetSpellTargetX refers to the X coordinate target point of the ability being cast.
---@see GetSpellTargetY refers to the Y coordinate target point of the ability being cast.
---@see GetSpellTargetDestructable refers to the target of the ability being cast, if target is destructible.
---@see GetSpellTargetItem refers to the target of the ability being cast, if target is item.
---@see GetSpellTargetUnit refers to the target of the ability being cast, if target is unit.
EVENT_PLAYER_UNIT_SPELL_CHANNEL = ConvertPlayerUnitEvent(272) ---@type playerunitevent
---@see GetSpellAbilityUnit refers to the unit casting the ability. Same as `GetTriggerUnit`
---@see GetSpellAbilityId refers to the ability being cast.
---@see GetSpellAbility refers to the ability instance being cast.
---@see GetSpellTargetLoc refers to the target point of the ability being cast.
---@see GetSpellTargetX refers to the X coordinate target point of the ability being cast.
---@see GetSpellTargetY refers to the Y coordinate target point of the ability being cast.
---@see GetSpellTargetDestructable refers to the target of the ability being cast, if target is destructible.
---@see GetSpellTargetItem refers to the target of the ability being cast, if target is item.
---@see GetSpellTargetUnit refers to the target of the ability being cast, if target is unit.
EVENT_PLAYER_UNIT_SPELL_CAST = ConvertPlayerUnitEvent(273) ---@type playerunitevent
---@see GetSpellAbilityUnit refers to the unit casting the ability. Same as `GetTriggerUnit`
---@see GetSpellAbilityId refers to the ability being cast.
---@see GetSpellAbility refers to the ability instance being cast.
---@see GetSpellTargetLoc refers to the target point of the ability being cast.
---@see GetSpellTargetX refers to the X coordinate target point of the ability being cast.
---@see GetSpellTargetY refers to the Y coordinate target point of the ability being cast.
---@see GetSpellTargetDestructable refers to the target of the ability being cast, if target is destructible.
---@see GetSpellTargetItem refers to the target of the ability being cast, if target is item.
---@see GetSpellTargetUnit refers to the target of the ability being cast, if target is unit.
EVENT_PLAYER_UNIT_SPELL_EFFECT = ConvertPlayerUnitEvent(274) ---@type playerunitevent
---@see GetSpellAbilityUnit refers to the unit casting the ability. Same as `GetTriggerUnit`
---@see GetSpellAbilityId refers to the ability being cast.
---@see GetSpellAbility refers to the ability instance being cast.
---@see GetSpellTargetLoc refers to the target point of the ability being cast.
---@see GetSpellTargetX refers to the X coordinate target point of the ability being cast.
---@see GetSpellTargetY refers to the Y coordinate target point of the ability being cast.
---@see GetSpellTargetDestructable refers to the target of the ability being cast, if target is destructible.
---@see GetSpellTargetItem refers to the target of the ability being cast, if target is item.
---@see GetSpellTargetUnit refers to the target of the ability being cast, if target is unit.
EVENT_PLAYER_UNIT_SPELL_FINISH = ConvertPlayerUnitEvent(275) ---@type playerunitevent
---@see GetSpellAbilityUnit refers to the unit casting the ability. Same as `GetTriggerUnit`
---@see GetSpellAbilityId refers to the ability being cast.
---@see GetSpellAbility refers to the ability instance being cast.
---@see GetSpellTargetLoc refers to the target point of the ability being cast.
---@see GetSpellTargetX refers to the X coordinate target point of the ability being cast.
---@see GetSpellTargetY refers to the Y coordinate target point of the ability being cast.
---@see GetSpellTargetDestructable refers to the target of the ability being cast, if target is destructible.
---@see GetSpellTargetItem refers to the target of the ability being cast, if target is item.
---@see GetSpellTargetUnit refers to the target of the ability being cast, if target is unit.
EVENT_PLAYER_UNIT_SPELL_ENDCAST = ConvertPlayerUnitEvent(276) ---@type playerunitevent
---@see GetSoldItem refers to the item being sold.
---@see GetSellingUnit refers to the unit doing the selling.
---@see GetBuyingUnit refers to the unit doing the buying.
EVENT_PLAYER_UNIT_PAWN_ITEM = ConvertPlayerUnitEvent(277) ---@type playerunitevent
--- Since patch 1.32.10.18820
EVENT_PLAYER_UNIT_STACK_ITEM = ConvertPlayerUnitEvent(319) ---@type playerunitevent

-- ===================================================
-- ===================================================

EVENT_UNIT_SELL = ConvertUnitEvent(286) ---@type unitevent
EVENT_UNIT_CHANGE_OWNER = ConvertUnitEvent(287) ---@type unitevent
EVENT_UNIT_SELL_ITEM = ConvertUnitEvent(288) ---@type unitevent
EVENT_UNIT_SPELL_CHANNEL = ConvertUnitEvent(289) ---@type unitevent
EVENT_UNIT_SPELL_CAST = ConvertUnitEvent(290) ---@type unitevent
EVENT_UNIT_SPELL_EFFECT = ConvertUnitEvent(291) ---@type unitevent
EVENT_UNIT_SPELL_FINISH = ConvertUnitEvent(292) ---@type unitevent
EVENT_UNIT_SPELL_ENDCAST = ConvertUnitEvent(293) ---@type unitevent
EVENT_UNIT_PAWN_ITEM = ConvertUnitEvent(294) ---@type unitevent
EVENT_UNIT_STACK_ITEM = ConvertUnitEvent(318) ---@type unitevent

-- ===================================================
-- ===================================================

LESS_THAN = ConvertLimitOp(0) ---@type limitop
LESS_THAN_OR_EQUAL = ConvertLimitOp(1) ---@type limitop
EQUAL = ConvertLimitOp(2) ---@type limitop
GREATER_THAN_OR_EQUAL = ConvertLimitOp(3) ---@type limitop
GREATER_THAN = ConvertLimitOp(4) ---@type limitop
NOT_EQUAL = ConvertLimitOp(5) ---@type limitop
---@alias limitOp limitop
---| `LESS_THAN`
---| `LESS_THAN_OR_EQUAL`
---| `EQUAL`
---| `GREATER_THAN_OR_EQUAL`
---| `GREATER_THAN`
---| `NOT_EQUAL`

-- ===================================================
-- ===================================================

UNIT_TYPE_HERO = ConvertUnitType(0) ---@type unittype
UNIT_TYPE_DEAD = ConvertUnitType(1) ---@type unittype
UNIT_TYPE_STRUCTURE = ConvertUnitType(2) ---@type unittype
UNIT_TYPE_FLYING = ConvertUnitType(3) ---@type unittype
UNIT_TYPE_GROUND = ConvertUnitType(4) ---@type unittype
UNIT_TYPE_ATTACKS_FLYING = ConvertUnitType(5) ---@type unittype
UNIT_TYPE_ATTACKS_GROUND = ConvertUnitType(6) ---@type unittype
UNIT_TYPE_MELEE_ATTACKER = ConvertUnitType(7) ---@type unittype
UNIT_TYPE_RANGED_ATTACKER = ConvertUnitType(8) ---@type unittype
UNIT_TYPE_GIANT = ConvertUnitType(9) ---@type unittype
UNIT_TYPE_SUMMONED = ConvertUnitType(10) ---@type unittype
UNIT_TYPE_STUNNED = ConvertUnitType(11) ---@type unittype
UNIT_TYPE_PLAGUED = ConvertUnitType(12) ---@type unittype
UNIT_TYPE_SNARED = ConvertUnitType(13) ---@type unittype
UNIT_TYPE_UNDEAD = ConvertUnitType(14) ---@type unittype
UNIT_TYPE_MECHANICAL = ConvertUnitType(15) ---@type unittype
UNIT_TYPE_PEON = ConvertUnitType(16) ---@type unittype
UNIT_TYPE_SAPPER = ConvertUnitType(17) ---@type unittype
UNIT_TYPE_TOWNHALL = ConvertUnitType(18) ---@type unittype
UNIT_TYPE_ANCIENT = ConvertUnitType(19) ---@type unittype
UNIT_TYPE_TAUREN = ConvertUnitType(20) ---@type unittype
UNIT_TYPE_POISONED = ConvertUnitType(21) ---@type unittype
UNIT_TYPE_POLYMORPHED = ConvertUnitType(22) ---@type unittype
UNIT_TYPE_SLEEPING = ConvertUnitType(23) ---@type unittype
UNIT_TYPE_RESISTANT = ConvertUnitType(24) ---@type unittype
UNIT_TYPE_ETHEREAL = ConvertUnitType(25) ---@type unittype
UNIT_TYPE_MAGIC_IMMUNE = ConvertUnitType(26) ---@type unittype
---@alias unitType unittype
---| `UNIT_TYPE_HERO` # 0
---| `UNIT_TYPE_DEAD` # 1
---| `UNIT_TYPE_STRUCTURE` # 2
---| `UNIT_TYPE_FLYING` # 3
---| `UNIT_TYPE_GROUND` # 4
---| `UNIT_TYPE_ATTACKS_FLYING` # 5
---| `UNIT_TYPE_ATTACKS_GROUND` # 6
---| `UNIT_TYPE_MELEE_ATTACKER` # 7
---| `UNIT_TYPE_RANGED_ATTACKER` # 8
---| `UNIT_TYPE_GIANT` # 9
---| `UNIT_TYPE_SUMMONED` # 10
---| `UNIT_TYPE_STUNNED` # 11
---| `UNIT_TYPE_PLAGUED` # 12
---| `UNIT_TYPE_SNARED` # 13
---| `UNIT_TYPE_UNDEAD` # 14
---| `UNIT_TYPE_MECHANICAL` # 15
---| `UNIT_TYPE_PEON` # 16
---| `UNIT_TYPE_SAPPER` # 17
---| `UNIT_TYPE_TOWNHALL` # 18
---| `UNIT_TYPE_ANCIENT` # 19
---| `UNIT_TYPE_TAUREN` # 20
---| `UNIT_TYPE_POISONED` # 21
---| `UNIT_TYPE_POLYMORPHED` # 22
---| `UNIT_TYPE_SLEEPING` # 23
---| `UNIT_TYPE_RESISTANT` # 24
---| `UNIT_TYPE_ETHEREAL` # 25
---| `UNIT_TYPE_MAGIC_IMMUNE` # 26

-- ===================================================
-- ===================================================

ITEM_TYPE_PERMANENT = ConvertItemType(0) ---@type itemtype
ITEM_TYPE_CHARGED = ConvertItemType(1) ---@type itemtype
ITEM_TYPE_POWERUP = ConvertItemType(2) ---@type itemtype
ITEM_TYPE_ARTIFACT = ConvertItemType(3) ---@type itemtype
ITEM_TYPE_PURCHASABLE = ConvertItemType(4) ---@type itemtype
ITEM_TYPE_CAMPAIGN = ConvertItemType(5) ---@type itemtype
ITEM_TYPE_MISCELLANEOUS = ConvertItemType(6) ---@type itemtype
ITEM_TYPE_UNKNOWN = ConvertItemType(7) ---@type itemtype
ITEM_TYPE_ANY = ConvertItemType(8) ---@type itemtype
-- Deprecated, should use ITEM_TYPE_POWERUP
ITEM_TYPE_TOME = ConvertItemType(2) ---@type itemtype
---@alias itemType itemtype
---| `ITEM_TYPE_PERMANENT` # 0
---| `ITEM_TYPE_CHARGED` # 1
---| `ITEM_TYPE_POWERUP` # 2
---| `ITEM_TYPE_ARTIFACT` # 3
---| `ITEM_TYPE_PURCHASABLE` # 4
---| `ITEM_TYPE_CAMPAIGN` # 5
---| `ITEM_TYPE_MISCELLANEOUS` # 6
---| `ITEM_TYPE_UNKNOWN` # 7
---| `ITEM_TYPE_ANY` # 8
---| `ITEM_TYPE_TOME` # 2 - Deprecated, should use ITEM_TYPE_POWERUP

-- ===================================================
-- ===================================================

CAMERA_FIELD_TARGET_DISTANCE = ConvertCameraField(0) ---@type camerafield
CAMERA_FIELD_FARZ = ConvertCameraField(1) ---@type camerafield
CAMERA_FIELD_ANGLE_OF_ATTACK = ConvertCameraField(2) ---@type camerafield
CAMERA_FIELD_FIELD_OF_VIEW = ConvertCameraField(3) ---@type camerafield
CAMERA_FIELD_ROLL = ConvertCameraField(4) ---@type camerafield
CAMERA_FIELD_ROTATION = ConvertCameraField(5) ---@type camerafield
CAMERA_FIELD_ZOFFSET = ConvertCameraField(6) ---@type camerafield
--- Since patch 1.30.0.9655
CAMERA_FIELD_NEARZ = ConvertCameraField(7) ---@type camerafield
--- Since patch 1.31.0.11889
CAMERA_FIELD_LOCAL_PITCH = ConvertCameraField(8) ---@type camerafield
--- Since patch 1.31.0.11889
CAMERA_FIELD_LOCAL_YAW = ConvertCameraField(9) ---@type camerafield
--- Since patch 1.31.0.11889
CAMERA_FIELD_LOCAL_ROLL = ConvertCameraField(10) ---@type camerafield
---@alias cameraField camerafield
---| `CAMERA_FIELD_TARGET_DISTANCE` # 0
---| `CAMERA_FIELD_FARZ` # 1
---| `CAMERA_FIELD_ANGLE_OF_ATTACK` # 2
---| `CAMERA_FIELD_FIELD_OF_VIEW` # 3
---| `CAMERA_FIELD_ROLL` # 4
---| `CAMERA_FIELD_ROTATION` # 5
---| `CAMERA_FIELD_ZOFFSET` # 6
---| `CAMERA_FIELD_NEARZ` # 7
---| `CAMERA_FIELD_LOCAL_PITCH` # 8
---| `CAMERA_FIELD_LOCAL_YAW` # 9
---| `CAMERA_FIELD_LOCAL_ROLL` # 10

BLEND_MODE_NONE = ConvertBlendMode(0) ---@type blendmode
BLEND_MODE_DONT_CARE = ConvertBlendMode(0) ---@type blendmode
BLEND_MODE_KEYALPHA = ConvertBlendMode(1) ---@type blendmode
BLEND_MODE_BLEND = ConvertBlendMode(2) ---@type blendmode
BLEND_MODE_ADDITIVE = ConvertBlendMode(3) ---@type blendmode
BLEND_MODE_MODULATE = ConvertBlendMode(4) ---@type blendmode
BLEND_MODE_MODULATE_2X = ConvertBlendMode(5) ---@type blendmode
---@alias blendMode blendmode
---| `BLEND_MODE_NONE` # 0
---| `BLEND_MODE_DONT_CARE` # 0
---| `BLEND_MODE_KEYALPHA` # 1
---| `BLEND_MODE_BLEND` # 2
---| `BLEND_MODE_ADDITIVE` # 3
---| `BLEND_MODE_MODULATE` # 4
---| `BLEND_MODE_MODULATE_2X` # 5

RARITY_FREQUENT = ConvertRarityControl(0) ---@type raritycontrol
RARITY_RARE = ConvertRarityControl(1) ---@type raritycontrol
---@alias rarityControl raritycontrol
---| `RARITY_FREQUENT` # 0
---| `RARITY_RARE` # 1

TEXMAP_FLAG_NONE = ConvertTexMapFlags(0) ---@type texmapflags
TEXMAP_FLAG_WRAP_U = ConvertTexMapFlags(1) ---@type texmapflags
TEXMAP_FLAG_WRAP_V = ConvertTexMapFlags(2) ---@type texmapflags
TEXMAP_FLAG_WRAP_UV = ConvertTexMapFlags(3) ---@type texmapflags
---@alias texMapFlags texmapflags
---| `TEXMAP_FLAG_NONE` # 0
---| `TEXMAP_FLAG_WRAP_U` # 1
---| `TEXMAP_FLAG_WRAP_V` # 2
---| `TEXMAP_FLAG_WRAP_UV` # 3

FOG_OF_WAR_MASKED = ConvertFogState(1) ---@type fogstate
FOG_OF_WAR_FOGGED = ConvertFogState(2) ---@type fogstate
FOG_OF_WAR_VISIBLE = ConvertFogState(4) ---@type fogstate
---@alias fogState fogstate
---| `FOG_OF_WAR_MASKED` # 1
---| `FOG_OF_WAR_FOGGED` # 2
---| `FOG_OF_WAR_VISIBLE` # 4

-- ===================================================
-- ===================================================

CAMERA_MARGIN_LEFT = 0 ---@type integer
CAMERA_MARGIN_RIGHT = 1 ---@type integer
CAMERA_MARGIN_TOP = 2 ---@type integer
CAMERA_MARGIN_BOTTOM = 3 ---@type integer
---@alias cameraMargin integer
---| `CAMERA_MARGIN_LEFT` # 0
---| `CAMERA_MARGIN_RIGHT` # 1
---| `CAMERA_MARGIN_TOP` # 2
---| `CAMERA_MARGIN_BOTTOM` # 3

-- ===================================================
-- ===================================================

EFFECT_TYPE_EFFECT = ConvertEffectType(0) ---@type effecttype
EFFECT_TYPE_TARGET = ConvertEffectType(1) ---@type effecttype
EFFECT_TYPE_CASTER = ConvertEffectType(2) ---@type effecttype
EFFECT_TYPE_SPECIAL = ConvertEffectType(3) ---@type effecttype
EFFECT_TYPE_AREA_EFFECT = ConvertEffectType(4) ---@type effecttype
EFFECT_TYPE_MISSILE = ConvertEffectType(5) ---@type effecttype
EFFECT_TYPE_LIGHTNING = ConvertEffectType(6) ---@type effecttype
---@alias effectType effecttype
---| `EFFECT_TYPE_EFFECT` # 0
---| `EFFECT_TYPE_TARGET` # 1
---| `EFFECT_TYPE_CASTER` # 2
---| `EFFECT_TYPE_SPECIAL` # 3
---| `EFFECT_TYPE_AREA_EFFECT` # 4
---| `EFFECT_TYPE_MISSILE` # 5
---| `EFFECT_TYPE_LIGHTNING` # 6

SOUND_TYPE_EFFECT = ConvertSoundType(0) ---@type soundtype
SOUND_TYPE_EFFECT_LOOPED = ConvertSoundType(1) ---@type soundtype
---@alias soundType soundtype
---| `SOUND_TYPE_EFFECT` # 0
---| `SOUND_TYPE_EFFECT_LOOPED` # 1

-- ===================================================
-- ===================================================

--- without it nothing will be displayed.
ORIGIN_FRAME_GAME_UI = ConvertOriginFrameType(0) ---@type originframetype
--- the buttons to order units around, like ITEM_BUTTON, Reappear/update every selection.
--- In 1.32.x Moving this glitches instead one has to move
--- `BlzGetFrameByName("CommandButton_0", 0)..("CommandButton_11", 0)`
---
--- ![](..\UI_hints\OriginFrames\COMMAND_BUTTON.jpg)
ORIGIN_FRAME_COMMAND_BUTTON = ConvertOriginFrameType(1) ---@type originframetype
--- parent of all HERO_BUTTONS, HeroButtons share the same visibility.
---
--- ![](..\UI_hints\OriginFrames\HeroBar.jpg)
ORIGIN_FRAME_HERO_BAR = ConvertOriginFrameType(2) ---@type originframetype
--- `[0..6]` the clickable buttons of own/allied heroes on the left of the screen
---
--- ![](..\UI_hints\OriginFrames\HeroButtons.jpg)
ORIGIN_FRAME_HERO_BUTTON = ConvertOriginFrameType(3) ---@type originframetype
--- `[0..6]` connected to HeroButtons
---
--- ![](..\UI_hints\OriginFrames\Hero_HP&Mana_Bar.jpg)
ORIGIN_FRAME_HERO_HP_BAR = ConvertOriginFrameType(4) ---@type originframetype
--- `[0..6]` connected to HeroButtons
---
--- ![](..\UI_hints\OriginFrames\Hero_HP&Mana_Bar.jpg)
ORIGIN_FRAME_HERO_MANA_BAR = ConvertOriginFrameType(5) ---@type originframetype
--- The glowing when a hero has skillpoints; connected to HeroButtons.
--- They reappear when a hero gains a new skillpoint even when all originframes are hidden.
---
--- ![](..\UI_hints\OriginFrames\Hero_Button_Indicator.jpg)
ORIGIN_FRAME_HERO_BUTTON_INDICATOR = ConvertOriginFrameType(6) ---@type originframetype
--- `[0..5]` Items in the inventory.
--- Reappear/updates every selection, When its parent is visible.
--- In 1.32.x Moving this glitches instead one has to move
--- `BlzGetFrameByName("InventoryButton_0", 0)..("InventoryButton_5", 0)`
---
--- ![](..\UI_hints\OriginFrames\ItemButtons.jpg)
ORIGIN_FRAME_ITEM_BUTTON = ConvertOriginFrameType(7) ---@type originframetype
--- no description
ORIGIN_FRAME_MINIMAP = ConvertOriginFrameType(8) ---@type originframetype
--- `[0..4]` 0 is the Button at top to 4 Button at the bottom
---
--- ![](..\UI_hints\OriginFrames\MiniMap Buttons.jpg)
ORIGIN_FRAME_MINIMAP_BUTTON = ConvertOriginFrameType(9) ---@type originframetype
--- Menu, allies, Log/chat, Quest. To stop the Hotkey one needs to disable the frame.
--- When one of the menues is closed the buttons are renabled automatically.
---
--- ![](..\UI_hints\OriginFrames\System Buttons.jpg)
ORIGIN_FRAME_SYSTEM_BUTTON = ConvertOriginFrameType(10) ---@type originframetype
--- no description
ORIGIN_FRAME_TOOLTIP = ConvertOriginFrameType(11) ---@type originframetype
--- Handles the Tooltip window
ORIGIN_FRAME_UBERTOOLTIP = ConvertOriginFrameType(12) ---@type originframetype
--- no description
ORIGIN_FRAME_CHAT_MSG = ConvertOriginFrameType(13) ---@type originframetype
--- print frame for game display message / DisplayTextToPlayer
---
--- ![](..\UI_hints\OriginFrames\Unit_Msg.jpg)
ORIGIN_FRAME_UNIT_MSG = ConvertOriginFrameType(14) ---@type originframetype
--- Frame: UpKeep Change Warning Message, below the dayTime Clock
---
--- ![](..\UI_hints\OriginFrames\Top Msg.jpg)
ORIGIN_FRAME_TOP_MSG = ConvertOriginFrameType(15) ---@type originframetype
---	Face of the main selected Unit, uses a different coordination system
--- 0,0 being the absolute bottomLeft which makes it difficult
--- to be used together with other frames (not 4:3, like for the others)
---
--- ![](..\UI_hints\OriginFrames\Portrait.jpg)
ORIGIN_FRAME_PORTRAIT = ConvertOriginFrameType(16) ---@type originframetype
--- the visible playground, units, items, effects, fog... every object participating in the game is displayed on it.
---
--- ![](..\UI_hints\OriginFrames\World.jpg)
ORIGIN_FRAME_WORLD_FRAME = ConvertOriginFrameType(17) ---@type originframetype
--- V1.32+
ORIGIN_FRAME_SIMPLE_UI_PARENT = ConvertOriginFrameType(18) ---@type originframetype
--- V1.32+ Does not exist until any selection was done and a short time passed.
--- Force a Selection and wait a short time.
--- Does only pos itself correctly with FRAMEPOINT_CENTER.
--- Probably a String-Frame. (BlzFrameGetText, BlzFrameSetFont are working onto it
--- and BlzFrameSetAlpha/BlzFrameSetLevel crash the game like String-Frames tend to do)
---
--- ![](..\UI_hints\OriginFrames\HPText.jpg)
ORIGIN_FRAME_PORTRAIT_HP_TEXT = ConvertOriginFrameType(19) ---@type originframetype
--- V1.32+ Does not exist until any selection was done and a short time passed.
--- Force a Selection and wait a short time.
--- Does only pos itself correctly with FRAMEPOINT_CENTER.
--- Probably a String-Frame. (BlzFrameGetText, BlzFrameSetFont are working onto it
--- and BlzFrameSetAlpha/BlzFrameSetLevel crash the game like String-Frames tend to do)
---
--- ![](..\UI_hints\OriginFrames\MPText.jpg)
ORIGIN_FRAME_PORTRAIT_MANA_TEXT = ConvertOriginFrameType(20) ---@type originframetype
--- V1.32+ The Frame has a size to fit all 8 possible Buffs
ORIGIN_FRAME_UNIT_PANEL_BUFF_BAR = ConvertOriginFrameType(21) ---@type originframetype
--- V1.32+ Attached to ORIGIN_FRAME_UNIT_PANEL_BUFF_BAR on default.
--- Probably a String-Frame.
ORIGIN_FRAME_UNIT_PANEL_BUFF_BAR_LABEL = ConvertOriginFrameType(22) ---@type originframetype
---@alias originFrameType originframetype
---| `ORIGIN_FRAME_GAME_UI` # 0 --- without it nothing will be displayed.
---| `ORIGIN_FRAME_COMMAND_BUTTON` # 1 --- the buttons to order units around, like ITEM_BUTTON, Reappear/update every selection.
---| `ORIGIN_FRAME_HERO_BAR` # 2 --- parent of all HERO_BUTTONS, HeroButtons share the same visibility.
---| `ORIGIN_FRAME_HERO_BUTTON` # 3 --- `[0..6]` the clickable buttons of own/allied heroes on the left of the screen
---| `ORIGIN_FRAME_HERO_HP_BAR` # 4 --- `[0..6]` connected to HeroButtons
---| `ORIGIN_FRAME_HERO_MANA_BAR` # 5 --- `[0..6]` connected to HeroButtons
---| `ORIGIN_FRAME_HERO_BUTTON_INDICATOR` # 6 --- The glowing when a hero has skillpoints; connected to HeroButtons.
---| `ORIGIN_FRAME_ITEM_BUTTON` # 7 --- `[0..5]` Items in the inventory.
---| `ORIGIN_FRAME_MINIMAP` # 8 --- no description
---| `ORIGIN_FRAME_MINIMAP_BUTTON` # 9 --- `[0..4]` 0 is the Button at top to 4 Button at the bottom
---| `ORIGIN_FRAME_SYSTEM_BUTTON` # 10 --- Menu, allies, Log/chat, Quest. To stop the Hotkey one needs to disable the frame.
---| `ORIGIN_FRAME_TOOLTIP` # 11 --- no description
---| `ORIGIN_FRAME_UBERTOOLTIP` # 12 --- Handles the Tooltip window
---| `ORIGIN_FRAME_CHAT_MSG` # 13 --- no description
---| `ORIGIN_FRAME_UNIT_MSG` # 14 --- print frame for game display message / DisplayTextToPlayer
---| `ORIGIN_FRAME_TOP_MSG` # 15 --- Frame: UpKeep Change Warning Message, below the dayTime Clock
---| `ORIGIN_FRAME_PORTRAIT` # 16 ---	Face of the main selected Unit, uses a different coordination system
---| `ORIGIN_FRAME_WORLD_FRAME` # 17 --- the visible playground, units, items, effects, fog... every object participating in the game is displayed on it.
---| `ORIGIN_FRAME_SIMPLE_UI_PARENT` # 18 --- V1.32+
---| `ORIGIN_FRAME_PORTRAIT_HP_TEXT` # 19 --- V1.32+ Does not exist until any selection was done and a short time passed.
---| `ORIGIN_FRAME_PORTRAIT_MANA_TEXT` # 20 --- V1.32+ Does not exist until any selection was done and a short time passed.
---| `ORIGIN_FRAME_UNIT_PANEL_BUFF_BAR` # 21 --- V1.32+ The Frame has a size to fit all 8 possible Buffs
---| `ORIGIN_FRAME_UNIT_PANEL_BUFF_BAR_LABEL` # 22 --- V1.32+ Attached to ORIGIN_FRAME_UNIT_PANEL_BUFF_BAR on default.

FRAMEPOINT_TOPLEFT = ConvertFramePointType(0) ---@type framepointtype
FRAMEPOINT_TOP = ConvertFramePointType(1) ---@type framepointtype
FRAMEPOINT_TOPRIGHT = ConvertFramePointType(2) ---@type framepointtype
FRAMEPOINT_LEFT = ConvertFramePointType(3) ---@type framepointtype
FRAMEPOINT_CENTER = ConvertFramePointType(4) ---@type framepointtype
FRAMEPOINT_RIGHT = ConvertFramePointType(5) ---@type framepointtype
FRAMEPOINT_BOTTOMLEFT = ConvertFramePointType(6) ---@type framepointtype
FRAMEPOINT_BOTTOM = ConvertFramePointType(7) ---@type framepointtype
FRAMEPOINT_BOTTOMRIGHT = ConvertFramePointType(8) ---@type framepointtype
---@alias framePointType framepointtype
---| `FRAMEPOINT_TOPLEFT` # 0
---| `FRAMEPOINT_TOP` # 1
---| `FRAMEPOINT_TOPRIGHT` # 2
---| `FRAMEPOINT_LEFT` # 3
---| `FRAMEPOINT_CENTER` # 4
---| `FRAMEPOINT_RIGHT` # 5
---| `FRAMEPOINT_BOTTOMLEFT` # 6
---| `FRAMEPOINT_BOTTOM` # 7
---| `FRAMEPOINT_BOTTOMRIGHT` # 8

TEXT_JUSTIFY_TOP = ConvertTextAlignType(0) ---@type textaligntype
TEXT_JUSTIFY_MIDDLE = ConvertTextAlignType(1) ---@type textaligntype
TEXT_JUSTIFY_BOTTOM = ConvertTextAlignType(2) ---@type textaligntype
TEXT_JUSTIFY_LEFT = ConvertTextAlignType(3) ---@type textaligntype
TEXT_JUSTIFY_CENTER = ConvertTextAlignType(4) ---@type textaligntype
TEXT_JUSTIFY_RIGHT = ConvertTextAlignType(5) ---@type textaligntype
---@alias textAlignType textaligntype
---| `TEXT_JUSTIFY_TOP` # 0
---| `TEXT_JUSTIFY_MIDDLE` # 1
---| `TEXT_JUSTIFY_BOTTOM` # 2
---| `TEXT_JUSTIFY_LEFT` # 3
---| `TEXT_JUSTIFY_CENTER` # 4
---| `TEXT_JUSTIFY_RIGHT` # 5

FRAMEEVENT_CONTROL_CLICK = ConvertFrameEventType(1) ---@type frameeventtype
FRAMEEVENT_MOUSE_ENTER = ConvertFrameEventType(2) ---@type frameeventtype
FRAMEEVENT_MOUSE_LEAVE = ConvertFrameEventType(3) ---@type frameeventtype
FRAMEEVENT_MOUSE_UP = ConvertFrameEventType(4) ---@type frameeventtype
FRAMEEVENT_MOUSE_DOWN = ConvertFrameEventType(5) ---@type frameeventtype
FRAMEEVENT_MOUSE_WHEEL = ConvertFrameEventType(6) ---@type frameeventtype
FRAMEEVENT_CHECKBOX_CHECKED = ConvertFrameEventType(7) ---@type frameeventtype
FRAMEEVENT_CHECKBOX_UNCHECKED = ConvertFrameEventType(8) ---@type frameeventtype
FRAMEEVENT_EDITBOX_TEXT_CHANGED = ConvertFrameEventType(9) ---@type frameeventtype
FRAMEEVENT_POPUPMENU_ITEM_CHANGED = ConvertFrameEventType(10) ---@type frameeventtype
FRAMEEVENT_MOUSE_DOUBLECLICK = ConvertFrameEventType(11) ---@type frameeventtype
FRAMEEVENT_SPRITE_ANIM_UPDATE = ConvertFrameEventType(12) ---@type frameeventtype
FRAMEEVENT_SLIDER_VALUE_CHANGED = ConvertFrameEventType(13) ---@type frameeventtype
FRAMEEVENT_DIALOG_CANCEL = ConvertFrameEventType(14) ---@type frameeventtype
FRAMEEVENT_DIALOG_ACCEPT = ConvertFrameEventType(15) ---@type frameeventtype
FRAMEEVENT_EDITBOX_ENTER = ConvertFrameEventType(16) ---@type frameeventtype
---@alias frameEventType frameeventtype
---| `FRAMEEVENT_CONTROL_CLICK` # 1
---| `FRAMEEVENT_MOUSE_ENTER` # 2
---| `FRAMEEVENT_MOUSE_LEAVE` # 3
---| `FRAMEEVENT_MOUSE_UP` # 4
---| `FRAMEEVENT_MOUSE_DOWN` # 5
---| `FRAMEEVENT_MOUSE_WHEEL` # 6
---| `FRAMEEVENT_CHECKBOX_CHECKED` # 7
---| `FRAMEEVENT_CHECKBOX_UNCHECKED` # 8
---| `FRAMEEVENT_EDITBOX_TEXT_CHANGED` # 9
---| `FRAMEEVENT_POPUPMENU_ITEM_CHANGED` # 10
---| `FRAMEEVENT_MOUSE_DOUBLECLICK` # 11
---| `FRAMEEVENT_SPRITE_ANIM_UPDATE` # 12
---| `FRAMEEVENT_SLIDER_VALUE_CHANGED` # 13
---| `FRAMEEVENT_DIALOG_CANCEL` # 14
---| `FRAMEEVENT_DIALOG_ACCEPT` # 15
---| `FRAMEEVENT_EDITBOX_ENTER` # 16

-- ===================================================
-- ===================================================

OSKEY_BACKSPACE = ConvertOsKeyType(0x08) ---@type oskeytype
OSKEY_TAB = ConvertOsKeyType(0x09) ---@type oskeytype
OSKEY_CLEAR = ConvertOsKeyType(0x0C) ---@type oskeytype
OSKEY_RETURN = ConvertOsKeyType(0x0D) ---@type oskeytype
OSKEY_SHIFT = ConvertOsKeyType(0x10) ---@type oskeytype
OSKEY_CONTROL = ConvertOsKeyType(0x11) ---@type oskeytype
OSKEY_ALT = ConvertOsKeyType(0x12) ---@type oskeytype
OSKEY_PAUSE = ConvertOsKeyType(0x13) ---@type oskeytype
OSKEY_CAPSLOCK = ConvertOsKeyType(0x14) ---@type oskeytype
OSKEY_KANA = ConvertOsKeyType(0x15) ---@type oskeytype
OSKEY_HANGUL = ConvertOsKeyType(0x15) ---@type oskeytype
OSKEY_JUNJA = ConvertOsKeyType(0x17) ---@type oskeytype
OSKEY_FINAL = ConvertOsKeyType(0x18) ---@type oskeytype
OSKEY_HANJA = ConvertOsKeyType(0x19) ---@type oskeytype
OSKEY_KANJI = ConvertOsKeyType(0x19) ---@type oskeytype
OSKEY_ESCAPE = ConvertOsKeyType(0x1B) ---@type oskeytype
OSKEY_CONVERT = ConvertOsKeyType(0x1C) ---@type oskeytype
OSKEY_NONCONVERT = ConvertOsKeyType(0x1D) ---@type oskeytype
OSKEY_ACCEPT = ConvertOsKeyType(0x1E) ---@type oskeytype
OSKEY_MODECHANGE = ConvertOsKeyType(0x1F) ---@type oskeytype
OSKEY_SPACE = ConvertOsKeyType(0x20) ---@type oskeytype
OSKEY_PAGEUP = ConvertOsKeyType(0x21) ---@type oskeytype
OSKEY_PAGEDOWN = ConvertOsKeyType(0x22) ---@type oskeytype
OSKEY_END = ConvertOsKeyType(0x23) ---@type oskeytype
OSKEY_HOME = ConvertOsKeyType(0x24) ---@type oskeytype
OSKEY_LEFT = ConvertOsKeyType(0x25) ---@type oskeytype
OSKEY_UP = ConvertOsKeyType(0x26) ---@type oskeytype
OSKEY_RIGHT = ConvertOsKeyType(0x27) ---@type oskeytype
OSKEY_DOWN = ConvertOsKeyType(0x28) ---@type oskeytype
OSKEY_SELECT = ConvertOsKeyType(0x29) ---@type oskeytype
OSKEY_PRINT = ConvertOsKeyType(0x2A) ---@type oskeytype
OSKEY_EXECUTE = ConvertOsKeyType(0x2B) ---@type oskeytype
OSKEY_PRINTSCREEN = ConvertOsKeyType(0x2C) ---@type oskeytype
OSKEY_INSERT = ConvertOsKeyType(0x2D) ---@type oskeytype
OSKEY_DELETE = ConvertOsKeyType(0x2E) ---@type oskeytype
OSKEY_HELP = ConvertOsKeyType(0x2F) ---@type oskeytype
OSKEY_0 = ConvertOsKeyType(0x30) ---@type oskeytype
OSKEY_1 = ConvertOsKeyType(0x31) ---@type oskeytype
OSKEY_2 = ConvertOsKeyType(0x32) ---@type oskeytype
OSKEY_3 = ConvertOsKeyType(0x33) ---@type oskeytype
OSKEY_4 = ConvertOsKeyType(0x34) ---@type oskeytype
OSKEY_5 = ConvertOsKeyType(0x35) ---@type oskeytype
OSKEY_6 = ConvertOsKeyType(0x36) ---@type oskeytype
OSKEY_7 = ConvertOsKeyType(0x37) ---@type oskeytype
OSKEY_8 = ConvertOsKeyType(0x38) ---@type oskeytype
OSKEY_9 = ConvertOsKeyType(0x39) ---@type oskeytype
OSKEY_A = ConvertOsKeyType(0x41) ---@type oskeytype
OSKEY_B = ConvertOsKeyType(0x42) ---@type oskeytype
OSKEY_C = ConvertOsKeyType(0x43) ---@type oskeytype
OSKEY_D = ConvertOsKeyType(0x44) ---@type oskeytype
OSKEY_E = ConvertOsKeyType(0x45) ---@type oskeytype
OSKEY_F = ConvertOsKeyType(0x46) ---@type oskeytype
OSKEY_G = ConvertOsKeyType(0x47) ---@type oskeytype
OSKEY_H = ConvertOsKeyType(0x48) ---@type oskeytype
OSKEY_I = ConvertOsKeyType(0x49) ---@type oskeytype
OSKEY_J = ConvertOsKeyType(0x4A) ---@type oskeytype
OSKEY_K = ConvertOsKeyType(0x4B) ---@type oskeytype
OSKEY_L = ConvertOsKeyType(0x4C) ---@type oskeytype
OSKEY_M = ConvertOsKeyType(0x4D) ---@type oskeytype
OSKEY_N = ConvertOsKeyType(0x4E) ---@type oskeytype
OSKEY_O = ConvertOsKeyType(0x4F) ---@type oskeytype
OSKEY_P = ConvertOsKeyType(0x50) ---@type oskeytype
OSKEY_Q = ConvertOsKeyType(0x51) ---@type oskeytype
OSKEY_R = ConvertOsKeyType(0x52) ---@type oskeytype
OSKEY_S = ConvertOsKeyType(0x53) ---@type oskeytype
OSKEY_T = ConvertOsKeyType(0x54) ---@type oskeytype
OSKEY_U = ConvertOsKeyType(0x55) ---@type oskeytype
OSKEY_V = ConvertOsKeyType(0x56) ---@type oskeytype
OSKEY_W = ConvertOsKeyType(0x57) ---@type oskeytype
OSKEY_X = ConvertOsKeyType(0x58) ---@type oskeytype
OSKEY_Y = ConvertOsKeyType(0x59) ---@type oskeytype
OSKEY_Z = ConvertOsKeyType(0x5A) ---@type oskeytype
OSKEY_LMETA = ConvertOsKeyType(0x5B) ---@type oskeytype
OSKEY_RMETA = ConvertOsKeyType(0x5C) ---@type oskeytype
OSKEY_APPS = ConvertOsKeyType(0x5D) ---@type oskeytype
OSKEY_SLEEP = ConvertOsKeyType(0x5F) ---@type oskeytype
OSKEY_NUMPAD0 = ConvertOsKeyType(0x60) ---@type oskeytype
OSKEY_NUMPAD1 = ConvertOsKeyType(0x61) ---@type oskeytype
OSKEY_NUMPAD2 = ConvertOsKeyType(0x62) ---@type oskeytype
OSKEY_NUMPAD3 = ConvertOsKeyType(0x63) ---@type oskeytype
OSKEY_NUMPAD4 = ConvertOsKeyType(0x64) ---@type oskeytype
OSKEY_NUMPAD5 = ConvertOsKeyType(0x65) ---@type oskeytype
OSKEY_NUMPAD6 = ConvertOsKeyType(0x66) ---@type oskeytype
OSKEY_NUMPAD7 = ConvertOsKeyType(0x67) ---@type oskeytype
OSKEY_NUMPAD8 = ConvertOsKeyType(0x68) ---@type oskeytype
OSKEY_NUMPAD9 = ConvertOsKeyType(0x69) ---@type oskeytype
OSKEY_MULTIPLY = ConvertOsKeyType(0x6A) ---@type oskeytype
OSKEY_ADD = ConvertOsKeyType(0x6B) ---@type oskeytype
OSKEY_SEPARATOR = ConvertOsKeyType(0x6C) ---@type oskeytype
OSKEY_SUBTRACT = ConvertOsKeyType(0x6D) ---@type oskeytype
OSKEY_DECIMAL = ConvertOsKeyType(0x6E) ---@type oskeytype
OSKEY_DIVIDE = ConvertOsKeyType(0x6F) ---@type oskeytype
OSKEY_F1 = ConvertOsKeyType(0x70) ---@type oskeytype
OSKEY_F2 = ConvertOsKeyType(0x71) ---@type oskeytype
OSKEY_F3 = ConvertOsKeyType(0x72) ---@type oskeytype
OSKEY_F4 = ConvertOsKeyType(0x73) ---@type oskeytype
OSKEY_F5 = ConvertOsKeyType(0x74) ---@type oskeytype
OSKEY_F6 = ConvertOsKeyType(0x75) ---@type oskeytype
OSKEY_F7 = ConvertOsKeyType(0x76) ---@type oskeytype
OSKEY_F8 = ConvertOsKeyType(0x77) ---@type oskeytype
OSKEY_F9 = ConvertOsKeyType(0x78) ---@type oskeytype
OSKEY_F10 = ConvertOsKeyType(0x79) ---@type oskeytype
OSKEY_F11 = ConvertOsKeyType(0x7A) ---@type oskeytype
OSKEY_F12 = ConvertOsKeyType(0x7B) ---@type oskeytype
OSKEY_F13 = ConvertOsKeyType(0x7C) ---@type oskeytype
OSKEY_F14 = ConvertOsKeyType(0x7D) ---@type oskeytype
OSKEY_F15 = ConvertOsKeyType(0x7E) ---@type oskeytype
OSKEY_F16 = ConvertOsKeyType(0x7F) ---@type oskeytype
OSKEY_F17 = ConvertOsKeyType(0x80) ---@type oskeytype
OSKEY_F18 = ConvertOsKeyType(0x81) ---@type oskeytype
OSKEY_F19 = ConvertOsKeyType(0x82) ---@type oskeytype
OSKEY_F20 = ConvertOsKeyType(0x83) ---@type oskeytype
OSKEY_F21 = ConvertOsKeyType(0x84) ---@type oskeytype
OSKEY_F22 = ConvertOsKeyType(0x85) ---@type oskeytype
OSKEY_F23 = ConvertOsKeyType(0x86) ---@type oskeytype
OSKEY_F24 = ConvertOsKeyType(0x87) ---@type oskeytype
OSKEY_NUMLOCK = ConvertOsKeyType(0x90) ---@type oskeytype
OSKEY_SCROLLLOCK = ConvertOsKeyType(0x91) ---@type oskeytype
OSKEY_OEM_NEC_EQUAL = ConvertOsKeyType(0x92) ---@type oskeytype
OSKEY_OEM_FJ_JISHO = ConvertOsKeyType(0x92) ---@type oskeytype
OSKEY_OEM_FJ_MASSHOU = ConvertOsKeyType(0x93) ---@type oskeytype
OSKEY_OEM_FJ_TOUROKU = ConvertOsKeyType(0x94) ---@type oskeytype
OSKEY_OEM_FJ_LOYA = ConvertOsKeyType(0x95) ---@type oskeytype
OSKEY_OEM_FJ_ROYA = ConvertOsKeyType(0x96) ---@type oskeytype
OSKEY_LSHIFT = ConvertOsKeyType(0xA0) ---@type oskeytype
OSKEY_RSHIFT = ConvertOsKeyType(0xA1) ---@type oskeytype
OSKEY_LCONTROL = ConvertOsKeyType(0xA2) ---@type oskeytype
OSKEY_RCONTROL = ConvertOsKeyType(0xA3) ---@type oskeytype
OSKEY_LALT = ConvertOsKeyType(0xA4) ---@type oskeytype
OSKEY_RALT = ConvertOsKeyType(0xA5) ---@type oskeytype
OSKEY_BROWSER_BACK = ConvertOsKeyType(0xA6) ---@type oskeytype
OSKEY_BROWSER_FORWARD = ConvertOsKeyType(0xA7) ---@type oskeytype
OSKEY_BROWSER_REFRESH = ConvertOsKeyType(0xA8) ---@type oskeytype
OSKEY_BROWSER_STOP = ConvertOsKeyType(0xA9) ---@type oskeytype
OSKEY_BROWSER_SEARCH = ConvertOsKeyType(0xAA) ---@type oskeytype
OSKEY_BROWSER_FAVORITES = ConvertOsKeyType(0xAB) ---@type oskeytype
OSKEY_BROWSER_HOME = ConvertOsKeyType(0xAC) ---@type oskeytype
OSKEY_VOLUME_MUTE = ConvertOsKeyType(0xAD) ---@type oskeytype
OSKEY_VOLUME_DOWN = ConvertOsKeyType(0xAE) ---@type oskeytype
OSKEY_VOLUME_UP = ConvertOsKeyType(0xAF) ---@type oskeytype
OSKEY_MEDIA_NEXT_TRACK = ConvertOsKeyType(0xB0) ---@type oskeytype
OSKEY_MEDIA_PREV_TRACK = ConvertOsKeyType(0xB1) ---@type oskeytype
OSKEY_MEDIA_STOP = ConvertOsKeyType(0xB2) ---@type oskeytype
OSKEY_MEDIA_PLAY_PAUSE = ConvertOsKeyType(0xB3) ---@type oskeytype
OSKEY_LAUNCH_MAIL = ConvertOsKeyType(0xB4) ---@type oskeytype
OSKEY_LAUNCH_MEDIA_SELECT = ConvertOsKeyType(0xB5) ---@type oskeytype
OSKEY_LAUNCH_APP1 = ConvertOsKeyType(0xB6) ---@type oskeytype
OSKEY_LAUNCH_APP2 = ConvertOsKeyType(0xB7) ---@type oskeytype
OSKEY_OEM_1 = ConvertOsKeyType(0xBA) ---@type oskeytype
OSKEY_OEM_PLUS = ConvertOsKeyType(0xBB) ---@type oskeytype
OSKEY_OEM_COMMA = ConvertOsKeyType(0xBC) ---@type oskeytype
OSKEY_OEM_MINUS = ConvertOsKeyType(0xBD) ---@type oskeytype
OSKEY_OEM_PERIOD = ConvertOsKeyType(0xBE) ---@type oskeytype
OSKEY_OEM_2 = ConvertOsKeyType(0xBF) ---@type oskeytype
OSKEY_OEM_3 = ConvertOsKeyType(0xC0) ---@type oskeytype
OSKEY_OEM_4 = ConvertOsKeyType(0xDB) ---@type oskeytype
OSKEY_OEM_5 = ConvertOsKeyType(0xDC) ---@type oskeytype
OSKEY_OEM_6 = ConvertOsKeyType(0xDD) ---@type oskeytype
OSKEY_OEM_7 = ConvertOsKeyType(0xDE) ---@type oskeytype
OSKEY_OEM_8 = ConvertOsKeyType(0xDF) ---@type oskeytype
OSKEY_OEM_AX = ConvertOsKeyType(0xE1) ---@type oskeytype
OSKEY_OEM_102 = ConvertOsKeyType(0xE2) ---@type oskeytype
OSKEY_ICO_HELP = ConvertOsKeyType(0xE3) ---@type oskeytype
OSKEY_ICO_00 = ConvertOsKeyType(0xE4) ---@type oskeytype
OSKEY_PROCESSKEY = ConvertOsKeyType(0xE5) ---@type oskeytype
OSKEY_ICO_CLEAR = ConvertOsKeyType(0xE6) ---@type oskeytype
OSKEY_PACKET = ConvertOsKeyType(0xE7) ---@type oskeytype
OSKEY_OEM_RESET = ConvertOsKeyType(0xE9) ---@type oskeytype
OSKEY_OEM_JUMP = ConvertOsKeyType(0xEA) ---@type oskeytype
OSKEY_OEM_PA1 = ConvertOsKeyType(0xEB) ---@type oskeytype
OSKEY_OEM_PA2 = ConvertOsKeyType(0xEC) ---@type oskeytype
OSKEY_OEM_PA3 = ConvertOsKeyType(0xED) ---@type oskeytype
OSKEY_OEM_WSCTRL = ConvertOsKeyType(0xEE) ---@type oskeytype
OSKEY_OEM_CUSEL = ConvertOsKeyType(0xEF) ---@type oskeytype
OSKEY_OEM_ATTN = ConvertOsKeyType(0xF0) ---@type oskeytype
OSKEY_OEM_FINISH = ConvertOsKeyType(0xF1) ---@type oskeytype
OSKEY_OEM_COPY = ConvertOsKeyType(0xF2) ---@type oskeytype
OSKEY_OEM_AUTO = ConvertOsKeyType(0xF3) ---@type oskeytype
OSKEY_OEM_ENLW = ConvertOsKeyType(0xF4) ---@type oskeytype
OSKEY_OEM_BACKTAB = ConvertOsKeyType(0xF5) ---@type oskeytype
OSKEY_ATTN = ConvertOsKeyType(0xF6) ---@type oskeytype
OSKEY_CRSEL = ConvertOsKeyType(0xF7) ---@type oskeytype
OSKEY_EXSEL = ConvertOsKeyType(0xF8) ---@type oskeytype
OSKEY_EREOF = ConvertOsKeyType(0xF9) ---@type oskeytype
OSKEY_PLAY = ConvertOsKeyType(0xFA) ---@type oskeytype
OSKEY_ZOOM = ConvertOsKeyType(0xFB) ---@type oskeytype
OSKEY_NONAME = ConvertOsKeyType(0xFC) ---@type oskeytype
OSKEY_PA1 = ConvertOsKeyType(0xFD) ---@type oskeytype
OSKEY_OEM_CLEAR = ConvertOsKeyType(0xFE) ---@type oskeytype
---@alias osKeyType oskeytype
---| `OSKEY_BACKSPACE` # 0x08
---| `OSKEY_TAB` # 0x09
---| `OSKEY_CLEAR` # 0x0C
---| `OSKEY_RETURN` # 0x0D
---| `OSKEY_SHIFT` # 0x10
---| `OSKEY_CONTROL` # 0x11
---| `OSKEY_ALT` # 0x12
---| `OSKEY_PAUSE` # 0x13
---| `OSKEY_CAPSLOCK` # 0x14
---| `OSKEY_KANA` # 0x15
---| `OSKEY_HANGUL` # 0x15
---| `OSKEY_JUNJA` # 0x17
---| `OSKEY_FINAL` # 0x18
---| `OSKEY_HANJA` # 0x19
---| `OSKEY_KANJI` # 0x19
---| `OSKEY_ESCAPE` # 0x1B
---| `OSKEY_CONVERT` # 0x1C
---| `OSKEY_NONCONVERT` # 0x1D
---| `OSKEY_ACCEPT` # 0x1E
---| `OSKEY_MODECHANGE` # 0x1F
---| `OSKEY_SPACE` # 0x20
---| `OSKEY_PAGEUP` # 0x21
---| `OSKEY_PAGEDOWN` # 0x22
---| `OSKEY_END` # 0x23
---| `OSKEY_HOME` # 0x24
---| `OSKEY_LEFT` # 0x25
---| `OSKEY_UP` # 0x26
---| `OSKEY_RIGHT` # 0x27
---| `OSKEY_DOWN` # 0x28
---| `OSKEY_SELECT` # 0x29
---| `OSKEY_PRINT` # 0x2A
---| `OSKEY_EXECUTE` # 0x2B
---| `OSKEY_PRINTSCREEN` # 0x2C
---| `OSKEY_INSERT` # 0x2D
---| `OSKEY_DELETE` # 0x2E
---| `OSKEY_HELP` # 0x2F
---| `OSKEY_0` # 0x30
---| `OSKEY_1` # 0x31
---| `OSKEY_2` # 0x32
---| `OSKEY_3` # 0x33
---| `OSKEY_4` # 0x34
---| `OSKEY_5` # 0x35
---| `OSKEY_6` # 0x36
---| `OSKEY_7` # 0x37
---| `OSKEY_8` # 0x38
---| `OSKEY_9` # 0x39
---| `OSKEY_A` # 0x41
---| `OSKEY_B` # 0x42
---| `OSKEY_C` # 0x43
---| `OSKEY_D` # 0x44
---| `OSKEY_E` # 0x45
---| `OSKEY_F` # 0x46
---| `OSKEY_G` # 0x47
---| `OSKEY_H` # 0x48
---| `OSKEY_I` # 0x49
---| `OSKEY_J` # 0x4A
---| `OSKEY_K` # 0x4B
---| `OSKEY_L` # 0x4C
---| `OSKEY_M` # 0x4D
---| `OSKEY_N` # 0x4E
---| `OSKEY_O` # 0x4F
---| `OSKEY_P` # 0x50
---| `OSKEY_Q` # 0x51
---| `OSKEY_R` # 0x52
---| `OSKEY_S` # 0x53
---| `OSKEY_T` # 0x54
---| `OSKEY_U` # 0x55
---| `OSKEY_V` # 0x56
---| `OSKEY_W` # 0x57
---| `OSKEY_X` # 0x58
---| `OSKEY_Y` # 0x59
---| `OSKEY_Z` # 0x5A
---| `OSKEY_LMETA` # 0x5B
---| `OSKEY_RMETA` # 0x5C
---| `OSKEY_APPS` # 0x5D
---| `OSKEY_SLEEP` # 0x5F
---| `OSKEY_NUMPAD0` # 0x60
---| `OSKEY_NUMPAD1` # 0x61
---| `OSKEY_NUMPAD2` # 0x62
---| `OSKEY_NUMPAD3` # 0x63
---| `OSKEY_NUMPAD4` # 0x64
---| `OSKEY_NUMPAD5` # 0x65
---| `OSKEY_NUMPAD6` # 0x66
---| `OSKEY_NUMPAD7` # 0x67
---| `OSKEY_NUMPAD8` # 0x68
---| `OSKEY_NUMPAD9` # 0x69
---| `OSKEY_MULTIPLY` # 0x6A
---| `OSKEY_ADD` # 0x6B
---| `OSKEY_SEPARATOR` # 0x6C
---| `OSKEY_SUBTRACT` # 0x6D
---| `OSKEY_DECIMAL` # 0x6E
---| `OSKEY_DIVIDE` # 0x6F
---| `OSKEY_F1` # 0x70
---| `OSKEY_F2` # 0x71
---| `OSKEY_F3` # 0x72
---| `OSKEY_F4` # 0x73
---| `OSKEY_F5` # 0x74
---| `OSKEY_F6` # 0x75
---| `OSKEY_F7` # 0x76
---| `OSKEY_F8` # 0x77
---| `OSKEY_F9` # 0x78
---| `OSKEY_F10` # 0x79
---| `OSKEY_F11` # 0x7A
---| `OSKEY_F12` # 0x7B
---| `OSKEY_F13` # 0x7C
---| `OSKEY_F14` # 0x7D
---| `OSKEY_F15` # 0x7E
---| `OSKEY_F16` # 0x7F
---| `OSKEY_F17` # 0x80
---| `OSKEY_F18` # 0x81
---| `OSKEY_F19` # 0x82
---| `OSKEY_F20` # 0x83
---| `OSKEY_F21` # 0x84
---| `OSKEY_F22` # 0x85
---| `OSKEY_F23` # 0x86
---| `OSKEY_F24` # 0x87
---| `OSKEY_NUMLOCK` # 0x90
---| `OSKEY_SCROLLLOCK` # 0x91
---| `OSKEY_OEM_NEC_EQUAL` # 0x92
---| `OSKEY_OEM_FJ_JISHO` # 0x92
---| `OSKEY_OEM_FJ_MASSHOU` # 0x93
---| `OSKEY_OEM_FJ_TOUROKU` # 0x94
---| `OSKEY_OEM_FJ_LOYA` # 0x95
---| `OSKEY_OEM_FJ_ROYA` # 0x96
---| `OSKEY_LSHIFT` # 0xA0
---| `OSKEY_RSHIFT` # 0xA1
---| `OSKEY_LCONTROL` # 0xA2
---| `OSKEY_RCONTROL` # 0xA3
---| `OSKEY_LALT` # 0xA4
---| `OSKEY_RALT` # 0xA5
---| `OSKEY_BROWSER_BACK` # 0xA6
---| `OSKEY_BROWSER_FORWARD` # 0xA7
---| `OSKEY_BROWSER_REFRESH` # 0xA8
---| `OSKEY_BROWSER_STOP` # 0xA9
---| `OSKEY_BROWSER_SEARCH` # 0xAA
---| `OSKEY_BROWSER_FAVORITES` # 0xAB
---| `OSKEY_BROWSER_HOME` # 0xAC
---| `OSKEY_VOLUME_MUTE` # 0xAD
---| `OSKEY_VOLUME_DOWN` # 0xAE
---| `OSKEY_VOLUME_UP` # 0xAF
---| `OSKEY_MEDIA_NEXT_TRACK` # 0xB0
---| `OSKEY_MEDIA_PREV_TRACK` # 0xB1
---| `OSKEY_MEDIA_STOP` # 0xB2
---| `OSKEY_MEDIA_PLAY_PAUSE` # 0xB3
---| `OSKEY_LAUNCH_MAIL` # 0xB4
---| `OSKEY_LAUNCH_MEDIA_SELECT` # 0xB5
---| `OSKEY_LAUNCH_APP1` # 0xB6
---| `OSKEY_LAUNCH_APP2` # 0xB7
---| `OSKEY_OEM_1` # 0xBA
---| `OSKEY_OEM_PLUS` # 0xBB
---| `OSKEY_OEM_COMMA` # 0xBC
---| `OSKEY_OEM_MINUS` # 0xBD
---| `OSKEY_OEM_PERIOD` # 0xBE
---| `OSKEY_OEM_2` # 0xBF
---| `OSKEY_OEM_3` # 0xC0
---| `OSKEY_OEM_4` # 0xDB
---| `OSKEY_OEM_5` # 0xDC
---| `OSKEY_OEM_6` # 0xDD
---| `OSKEY_OEM_7` # 0xDE
---| `OSKEY_OEM_8` # 0xDF
---| `OSKEY_OEM_AX` # 0xE1
---| `OSKEY_OEM_102` # 0xE2
---| `OSKEY_ICO_HELP` # 0xE3
---| `OSKEY_ICO_00` # 0xE4
---| `OSKEY_PROCESSKEY` # 0xE5
---| `OSKEY_ICO_CLEAR` # 0xE6
---| `OSKEY_PACKET` # 0xE7
---| `OSKEY_OEM_RESET` # 0xE9
---| `OSKEY_OEM_JUMP` # 0xEA
---| `OSKEY_OEM_PA1` # 0xEB
---| `OSKEY_OEM_PA2` # 0xEC
---| `OSKEY_OEM_PA3` # 0xED
---| `OSKEY_OEM_WSCTRL` # 0xEE
---| `OSKEY_OEM_CUSEL` # 0xEF
---| `OSKEY_OEM_ATTN` # 0xF0
---| `OSKEY_OEM_FINISH` # 0xF1
---| `OSKEY_OEM_COPY` # 0xF2
---| `OSKEY_OEM_AUTO` # 0xF3
---| `OSKEY_OEM_ENLW` # 0xF4
---| `OSKEY_OEM_BACKTAB` # 0xF5
---| `OSKEY_ATTN` # 0xF6
---| `OSKEY_CRSEL` # 0xF7
---| `OSKEY_EXSEL` # 0xF8
---| `OSKEY_EREOF` # 0xF9
---| `OSKEY_PLAY` # 0xFA
---| `OSKEY_ZOOM` # 0xFB
---| `OSKEY_NONAME` # 0xFC
---| `OSKEY_PA1` # 0xFD
---| `OSKEY_OEM_CLEAR` # 0xFE

-- ===================================================
-- Ability

--- Horizontal position aka "Art - Button Position - Normal (X)". Point of origin: top-left, 0;0 in a 4x3 ability grid.
---
--- Note: Use special position 0,-11 to hide the button icon only (v1.28.0).
--- The huge value used previously (-2147483648, -2147483648) is technically unsafe and may lead to crashes in older versions.
---
--- Discussion: <https://www.hiveworkshop.com/threads/hiding-any-button-new-method-please-help-me-test-it.266571/>
---
--- - Bug in v2.0.2.22796: The value is set, but has no effect.
--- - In 2.0.3.22978 the position is updated correctly, but maybe
--- this is only because the value is applied to the base ability, affecting all instances.
---@see BlzSetAbilityIntegerField and <https://us.forums.blizzard.com/en/warcraft3/t/ability-specific-tooltip-natives-broken-in-v20322978/36601>
---@see ABILITY_IF_BUTTON_POSITION_NORMAL_Y
ABILITY_IF_BUTTON_POSITION_NORMAL_X = ConvertAbilityIntegerField(FourCC('abpx')) ---@type abilityintegerfield
--- Vertical position aka "Art - Button Position - Normal (Y)". Point of origin: top-left, 0;0 in a 4x3 ability grid.
---
--- Note: Use special position 0,-11 to hide the button icon only (v1.28.0).
--- The huge value used previously (-2147483648, -2147483648) is technically unsafe and may lead to crashes in older versions.
---
--- Discussion: <https://www.hiveworkshop.com/threads/hiding-any-button-new-method-please-help-me-test-it.266571/>
---
--- - Bug in v2.0.2.22796: The value is set, but has no effect.
--- - In 2.0.3.22978 the position is updated correctly, but maybe
--- this is only because the value is applied to the base ability, affecting all instances.
---@see BlzSetAbilityIntegerField and <https://us.forums.blizzard.com/en/warcraft3/t/ability-specific-tooltip-natives-broken-in-v20322978/36601>
---@see ABILITY_IF_BUTTON_POSITION_NORMAL_X
ABILITY_IF_BUTTON_POSITION_NORMAL_Y = ConvertAbilityIntegerField(FourCC('abpy')) ---@type abilityintegerfield
--- Horizontal position aka "Art - Button Position - Turn Off (X)". Point of origin: top-left, 0;0 in a 4x3 ability grid.
---@see BlzSetAbilityIntegerField
---@see ABILITY_IF_BUTTON_POSITION_ACTIVATED_Y
ABILITY_IF_BUTTON_POSITION_ACTIVATED_X = ConvertAbilityIntegerField(FourCC('aubx')) ---@type abilityintegerfield
--- Vertical position aka "Art - Button Position - Turn Off (Y)". Point of origin: top-left, 0;0 in a 4x3 ability grid.
---@see BlzSetAbilityIntegerField
---@see ABILITY_IF_BUTTON_POSITION_ACTIVATED_X
ABILITY_IF_BUTTON_POSITION_ACTIVATED_Y = ConvertAbilityIntegerField(FourCC('auby')) ---@type abilityintegerfield
--- Horizontal position aka "Art - Button Position - Research (X)". Point of origin: top-left, 0;0 in a 4x3 ability grid.
---@see BlzSetAbilityIntegerField
---@see ABILITY_IF_BUTTON_POSITION_RESEARCH_Y
ABILITY_IF_BUTTON_POSITION_RESEARCH_X = ConvertAbilityIntegerField(FourCC('arpx')) ---@type abilityintegerfield
--- Vertical position aka "Art - Button Position - Research (Y)". Point of origin: top-left, 0;0 in a 4x3 ability grid.
---@see BlzSetAbilityIntegerField
---@see ABILITY_IF_BUTTON_POSITION_RESEARCH_X
ABILITY_IF_BUTTON_POSITION_RESEARCH_Y = ConvertAbilityIntegerField(FourCC('arpy')) ---@type abilityintegerfield
ABILITY_IF_MISSILE_SPEED = ConvertAbilityIntegerField(FourCC('amsp')) ---@type abilityintegerfield
ABILITY_IF_TARGET_ATTACHMENTS = ConvertAbilityIntegerField(FourCC('atac')) ---@type abilityintegerfield
ABILITY_IF_CASTER_ATTACHMENTS = ConvertAbilityIntegerField(FourCC('acac')) ---@type abilityintegerfield
ABILITY_IF_PRIORITY = ConvertAbilityIntegerField(FourCC('apri')) ---@type abilityintegerfield
ABILITY_IF_LEVELS = ConvertAbilityIntegerField(FourCC('alev')) ---@type abilityintegerfield
ABILITY_IF_REQUIRED_LEVEL = ConvertAbilityIntegerField(FourCC('arlv')) ---@type abilityintegerfield
ABILITY_IF_LEVEL_SKIP_REQUIREMENT = ConvertAbilityIntegerField(FourCC('alsk')) ---@type abilityintegerfield
---@alias abilityIntegerField abilityintegerfield
---| `ABILITY_IF_BUTTON_POSITION_NORMAL_X` # 'abpx'
---| `ABILITY_IF_BUTTON_POSITION_NORMAL_Y` # 'abpy'
---| `ABILITY_IF_BUTTON_POSITION_ACTIVATED_X` # 'aubx'
---| `ABILITY_IF_BUTTON_POSITION_ACTIVATED_Y` # 'auby'
---| `ABILITY_IF_BUTTON_POSITION_RESEARCH_X` # 'arpx'
---| `ABILITY_IF_BUTTON_POSITION_RESEARCH_Y` # 'arpy'
---| `ABILITY_IF_MISSILE_SPEED` # 'amsp'
---| `ABILITY_IF_TARGET_ATTACHMENTS` # 'atac'
---| `ABILITY_IF_CASTER_ATTACHMENTS` # 'acac'
---| `ABILITY_IF_PRIORITY` # 'apri'
---| `ABILITY_IF_LEVELS` # 'alev'
---| `ABILITY_IF_REQUIRED_LEVEL` # 'arlv'
---| `ABILITY_IF_LEVEL_SKIP_REQUIREMENT` # 'alsk'

ABILITY_BF_HERO_ABILITY = ConvertAbilityBooleanField(FourCC('aher')) ---@type abilitybooleanfield	-- Get only
ABILITY_BF_ITEM_ABILITY = ConvertAbilityBooleanField(FourCC('aite')) ---@type abilitybooleanfield
ABILITY_BF_CHECK_DEPENDENCIES = ConvertAbilityBooleanField(FourCC('achd')) ---@type abilitybooleanfield
---@alias abilityBooleanField abilitybooleanfield
---| `ABILITY_BF_HERO_ABILITY` # 'aher'
---| `ABILITY_BF_ITEM_ABILITY` # 'aite'
---| `ABILITY_BF_CHECK_DEPENDENCIES` # 'achd'

ABILITY_RF_ARF_MISSILE_ARC = ConvertAbilityRealField(FourCC('amac')) ---@type abilityrealfield
---@alias abilityRealField abilityrealfield
---| `ABILITY_RF_ARF_MISSILE_ARC` # 'amac'

ABILITY_SF_NAME = ConvertAbilityStringField(FourCC('anam')) ---@type abilitystringfield	-- Get Only
ABILITY_SF_ICON_ACTIVATED = ConvertAbilityStringField(FourCC('auar')) ---@type abilitystringfield
ABILITY_SF_ICON_RESEARCH = ConvertAbilityStringField(FourCC('arar')) ---@type abilitystringfield
ABILITY_SF_EFFECT_SOUND = ConvertAbilityStringField(FourCC('aefs')) ---@type abilitystringfield
ABILITY_SF_EFFECT_SOUND_LOOPING = ConvertAbilityStringField(FourCC('aefl')) ---@type abilitystringfield
---@alias abilityStringField abilitystringfield
---| `ABILITY_SF_NAME` # 'anam'
---| `ABILITY_SF_ICON_ACTIVATED` # 'auar'
---| `ABILITY_SF_ICON_RESEARCH` # 'arar'
---| `ABILITY_SF_EFFECT_SOUND` # 'aefs'
---| `ABILITY_SF_EFFECT_SOUND_LOOPING` # 'aefl'

ABILITY_ILF_MANA_COST = ConvertAbilityIntegerLevelField(FourCC('amcs')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_WAVES = ConvertAbilityIntegerLevelField(FourCC('Hbz1')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_SHARDS = ConvertAbilityIntegerLevelField(FourCC('Hbz3')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_UNITS_TELEPORTED = ConvertAbilityIntegerLevelField(FourCC('Hmt1')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_COUNT_HWE2 = ConvertAbilityIntegerLevelField(FourCC('Hwe2')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_IMAGES = ConvertAbilityIntegerLevelField(FourCC('Omi1')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_CORPSES_RAISED_UAN1 = ConvertAbilityIntegerLevelField(FourCC('Uan1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MORPHING_FLAGS = ConvertAbilityIntegerLevelField(FourCC('Eme2')) ---@type abilityintegerlevelfield
ABILITY_ILF_STRENGTH_BONUS_NRG5 = ConvertAbilityIntegerLevelField(FourCC('Nrg5')) ---@type abilityintegerlevelfield
ABILITY_ILF_DEFENSE_BONUS_NRG6 = ConvertAbilityIntegerLevelField(FourCC('Nrg6')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_TARGETS_HIT = ConvertAbilityIntegerLevelField(FourCC('Ocl2')) ---@type abilityintegerlevelfield
ABILITY_ILF_DETECTION_TYPE_OFS1 = ConvertAbilityIntegerLevelField(FourCC('Ofs1')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_OSF2 = ConvertAbilityIntegerLevelField(FourCC('Osf2')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_EFN1 = ConvertAbilityIntegerLevelField(FourCC('Efn1')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_CORPSES_RAISED_HRE1 = ConvertAbilityIntegerLevelField(FourCC('Hre1')) ---@type abilityintegerlevelfield
ABILITY_ILF_STACK_FLAGS = ConvertAbilityIntegerLevelField(FourCC('Hca4')) ---@type abilityintegerlevelfield
ABILITY_ILF_MINIMUM_NUMBER_OF_UNITS = ConvertAbilityIntegerLevelField(FourCC('Ndp2')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_NUMBER_OF_UNITS_NDP3 = ConvertAbilityIntegerLevelField(FourCC('Ndp3')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_UNITS_CREATED_NRC2 = ConvertAbilityIntegerLevelField(FourCC('Nrc2')) ---@type abilityintegerlevelfield
ABILITY_ILF_SHIELD_LIFE = ConvertAbilityIntegerLevelField(FourCC('Ams3')) ---@type abilityintegerlevelfield
ABILITY_ILF_MANA_LOSS_AMS4 = ConvertAbilityIntegerLevelField(FourCC('Ams4')) ---@type abilityintegerlevelfield
ABILITY_ILF_GOLD_PER_INTERVAL_BGM1 = ConvertAbilityIntegerLevelField(FourCC('Bgm1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_NUMBER_OF_MINERS = ConvertAbilityIntegerLevelField(FourCC('Bgm3')) ---@type abilityintegerlevelfield
ABILITY_ILF_CARGO_CAPACITY = ConvertAbilityIntegerLevelField(FourCC('Car1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_CREEP_LEVEL_DEV3 = ConvertAbilityIntegerLevelField(FourCC('Dev3')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_CREEP_LEVEL_DEV1 = ConvertAbilityIntegerLevelField(FourCC('Dev1')) ---@type abilityintegerlevelfield
ABILITY_ILF_GOLD_PER_INTERVAL_EGM1 = ConvertAbilityIntegerLevelField(FourCC('Egm1')) ---@type abilityintegerlevelfield
ABILITY_ILF_DEFENSE_REDUCTION = ConvertAbilityIntegerLevelField(FourCC('Fae1')) ---@type abilityintegerlevelfield
ABILITY_ILF_DETECTION_TYPE_FLA1 = ConvertAbilityIntegerLevelField(FourCC('Fla1')) ---@type abilityintegerlevelfield
ABILITY_ILF_FLARE_COUNT = ConvertAbilityIntegerLevelField(FourCC('Fla3')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_GOLD = ConvertAbilityIntegerLevelField(FourCC('Gld1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MINING_CAPACITY = ConvertAbilityIntegerLevelField(FourCC('Gld3')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_NUMBER_OF_CORPSES_GYD1 = ConvertAbilityIntegerLevelField(FourCC('Gyd1')) ---@type abilityintegerlevelfield
ABILITY_ILF_DAMAGE_TO_TREE = ConvertAbilityIntegerLevelField(FourCC('Har1')) ---@type abilityintegerlevelfield
ABILITY_ILF_LUMBER_CAPACITY = ConvertAbilityIntegerLevelField(FourCC('Har2')) ---@type abilityintegerlevelfield
ABILITY_ILF_GOLD_CAPACITY = ConvertAbilityIntegerLevelField(FourCC('Har3')) ---@type abilityintegerlevelfield
ABILITY_ILF_DEFENSE_INCREASE_INF2 = ConvertAbilityIntegerLevelField(FourCC('Inf2')) ---@type abilityintegerlevelfield
ABILITY_ILF_INTERACTION_TYPE = ConvertAbilityIntegerLevelField(FourCC('Neu2')) ---@type abilityintegerlevelfield
ABILITY_ILF_GOLD_COST_NDT1 = ConvertAbilityIntegerLevelField(FourCC('Ndt1')) ---@type abilityintegerlevelfield
ABILITY_ILF_LUMBER_COST_NDT2 = ConvertAbilityIntegerLevelField(FourCC('Ndt2')) ---@type abilityintegerlevelfield
ABILITY_ILF_DETECTION_TYPE_NDT3 = ConvertAbilityIntegerLevelField(FourCC('Ndt3')) ---@type abilityintegerlevelfield
ABILITY_ILF_STACKING_TYPE_POI4 = ConvertAbilityIntegerLevelField(FourCC('Poi4')) ---@type abilityintegerlevelfield
ABILITY_ILF_STACKING_TYPE_POA5 = ConvertAbilityIntegerLevelField(FourCC('Poa5')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_CREEP_LEVEL_PLY1 = ConvertAbilityIntegerLevelField(FourCC('Ply1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_CREEP_LEVEL_POS1 = ConvertAbilityIntegerLevelField(FourCC('Pos1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MOVEMENT_UPDATE_FREQUENCY_PRG1 = ConvertAbilityIntegerLevelField(FourCC('Prg1')) ---@type abilityintegerlevelfield
ABILITY_ILF_ATTACK_UPDATE_FREQUENCY_PRG2 = ConvertAbilityIntegerLevelField(FourCC('Prg2')) ---@type abilityintegerlevelfield
ABILITY_ILF_MANA_LOSS_PRG6 = ConvertAbilityIntegerLevelField(FourCC('Prg6')) ---@type abilityintegerlevelfield
ABILITY_ILF_UNITS_SUMMONED_TYPE_ONE = ConvertAbilityIntegerLevelField(FourCC('Rai1')) ---@type abilityintegerlevelfield
ABILITY_ILF_UNITS_SUMMONED_TYPE_TWO = ConvertAbilityIntegerLevelField(FourCC('Rai2')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_UNITS_SUMMONED = ConvertAbilityIntegerLevelField(FourCC('Ucb5')) ---@type abilityintegerlevelfield
ABILITY_ILF_ALLOW_WHEN_FULL_REJ3 = ConvertAbilityIntegerLevelField(FourCC('Rej3')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_UNITS_CHARGED_TO_CASTER = ConvertAbilityIntegerLevelField(FourCC('Rpb5')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_UNITS_AFFECTED = ConvertAbilityIntegerLevelField(FourCC('Rpb6')) ---@type abilityintegerlevelfield
ABILITY_ILF_DEFENSE_INCREASE_ROA2 = ConvertAbilityIntegerLevelField(FourCC('Roa2')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_UNITS_ROA7 = ConvertAbilityIntegerLevelField(FourCC('Roa7')) ---@type abilityintegerlevelfield
ABILITY_ILF_ROOTED_WEAPONS = ConvertAbilityIntegerLevelField(FourCC('Roo1')) ---@type abilityintegerlevelfield
ABILITY_ILF_UPROOTED_WEAPONS = ConvertAbilityIntegerLevelField(FourCC('Roo2')) ---@type abilityintegerlevelfield
ABILITY_ILF_UPROOTED_DEFENSE_TYPE = ConvertAbilityIntegerLevelField(FourCC('Roo4')) ---@type abilityintegerlevelfield
ABILITY_ILF_ACCUMULATION_STEP = ConvertAbilityIntegerLevelField(FourCC('Sal2')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_OWLS = ConvertAbilityIntegerLevelField(FourCC('Esn4')) ---@type abilityintegerlevelfield
ABILITY_ILF_STACKING_TYPE_SPO4 = ConvertAbilityIntegerLevelField(FourCC('Spo4')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_UNITS = ConvertAbilityIntegerLevelField(FourCC('Sod1')) ---@type abilityintegerlevelfield
ABILITY_ILF_SPIDER_CAPACITY = ConvertAbilityIntegerLevelField(FourCC('Spa1')) ---@type abilityintegerlevelfield
ABILITY_ILF_INTERVALS_BEFORE_CHANGING_TREES = ConvertAbilityIntegerLevelField(FourCC('Wha2')) ---@type abilityintegerlevelfield
ABILITY_ILF_AGILITY_BONUS = ConvertAbilityIntegerLevelField(FourCC('Iagi')) ---@type abilityintegerlevelfield
ABILITY_ILF_INTELLIGENCE_BONUS = ConvertAbilityIntegerLevelField(FourCC('Iint')) ---@type abilityintegerlevelfield
ABILITY_ILF_STRENGTH_BONUS_ISTR = ConvertAbilityIntegerLevelField(FourCC('Istr')) ---@type abilityintegerlevelfield
ABILITY_ILF_ATTACK_BONUS = ConvertAbilityIntegerLevelField(FourCC('Iatt')) ---@type abilityintegerlevelfield
ABILITY_ILF_DEFENSE_BONUS_IDEF = ConvertAbilityIntegerLevelField(FourCC('Idef')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMON_1_AMOUNT = ConvertAbilityIntegerLevelField(FourCC('Isn1')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMON_2_AMOUNT = ConvertAbilityIntegerLevelField(FourCC('Isn2')) ---@type abilityintegerlevelfield
ABILITY_ILF_EXPERIENCE_GAINED = ConvertAbilityIntegerLevelField(FourCC('Ixpg')) ---@type abilityintegerlevelfield
ABILITY_ILF_HIT_POINTS_GAINED_IHPG = ConvertAbilityIntegerLevelField(FourCC('Ihpg')) ---@type abilityintegerlevelfield
ABILITY_ILF_MANA_POINTS_GAINED_IMPG = ConvertAbilityIntegerLevelField(FourCC('Impg')) ---@type abilityintegerlevelfield
ABILITY_ILF_HIT_POINTS_GAINED_IHP2 = ConvertAbilityIntegerLevelField(FourCC('Ihp2')) ---@type abilityintegerlevelfield
ABILITY_ILF_MANA_POINTS_GAINED_IMP2 = ConvertAbilityIntegerLevelField(FourCC('Imp2')) ---@type abilityintegerlevelfield
ABILITY_ILF_DAMAGE_BONUS_DICE = ConvertAbilityIntegerLevelField(FourCC('Idic')) ---@type abilityintegerlevelfield
ABILITY_ILF_ARMOR_PENALTY_IARP = ConvertAbilityIntegerLevelField(FourCC('Iarp')) ---@type abilityintegerlevelfield
ABILITY_ILF_ENABLED_ATTACK_INDEX_IOB5 = ConvertAbilityIntegerLevelField(FourCC('Iob5')) ---@type abilityintegerlevelfield
ABILITY_ILF_LEVELS_GAINED = ConvertAbilityIntegerLevelField(FourCC('Ilev')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_LIFE_GAINED = ConvertAbilityIntegerLevelField(FourCC('Ilif')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_MANA_GAINED = ConvertAbilityIntegerLevelField(FourCC('Iman')) ---@type abilityintegerlevelfield
ABILITY_ILF_GOLD_GIVEN = ConvertAbilityIntegerLevelField(FourCC('Igol')) ---@type abilityintegerlevelfield
ABILITY_ILF_LUMBER_GIVEN = ConvertAbilityIntegerLevelField(FourCC('Ilum')) ---@type abilityintegerlevelfield
ABILITY_ILF_DETECTION_TYPE_IFA1 = ConvertAbilityIntegerLevelField(FourCC('Ifa1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_CREEP_LEVEL_ICRE = ConvertAbilityIntegerLevelField(FourCC('Icre')) ---@type abilityintegerlevelfield
ABILITY_ILF_MOVEMENT_SPEED_BONUS = ConvertAbilityIntegerLevelField(FourCC('Imvb')) ---@type abilityintegerlevelfield
ABILITY_ILF_HIT_POINTS_REGENERATED_PER_SECOND = ConvertAbilityIntegerLevelField(FourCC('Ihpr')) ---@type abilityintegerlevelfield
ABILITY_ILF_SIGHT_RANGE_BONUS = ConvertAbilityIntegerLevelField(FourCC('Isib')) ---@type abilityintegerlevelfield
ABILITY_ILF_DAMAGE_PER_DURATION = ConvertAbilityIntegerLevelField(FourCC('Icfd')) ---@type abilityintegerlevelfield
ABILITY_ILF_MANA_USED_PER_SECOND = ConvertAbilityIntegerLevelField(FourCC('Icfm')) ---@type abilityintegerlevelfield
ABILITY_ILF_EXTRA_MANA_REQUIRED = ConvertAbilityIntegerLevelField(FourCC('Icfx')) ---@type abilityintegerlevelfield
ABILITY_ILF_DETECTION_RADIUS_IDET = ConvertAbilityIntegerLevelField(FourCC('Idet')) ---@type abilityintegerlevelfield
ABILITY_ILF_MANA_LOSS_PER_UNIT_IDIM = ConvertAbilityIntegerLevelField(FourCC('Idim')) ---@type abilityintegerlevelfield
ABILITY_ILF_DAMAGE_TO_SUMMONED_UNITS_IDID = ConvertAbilityIntegerLevelField(FourCC('Idid')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_NUMBER_OF_UNITS_IREC = ConvertAbilityIntegerLevelField(FourCC('Irec')) ---@type abilityintegerlevelfield
ABILITY_ILF_DELAY_AFTER_DEATH_SECONDS = ConvertAbilityIntegerLevelField(FourCC('Ircd')) ---@type abilityintegerlevelfield
ABILITY_ILF_RESTORED_LIFE = ConvertAbilityIntegerLevelField(FourCC('irc2')) ---@type abilityintegerlevelfield
ABILITY_ILF_RESTORED_MANA__1_FOR_CURRENT = ConvertAbilityIntegerLevelField(FourCC('irc3')) ---@type abilityintegerlevelfield
ABILITY_ILF_HIT_POINTS_RESTORED = ConvertAbilityIntegerLevelField(FourCC('Ihps')) ---@type abilityintegerlevelfield
ABILITY_ILF_MANA_POINTS_RESTORED = ConvertAbilityIntegerLevelField(FourCC('Imps')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_NUMBER_OF_UNITS_ITPM = ConvertAbilityIntegerLevelField(FourCC('Itpm')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_CORPSES_RAISED_CAD1 = ConvertAbilityIntegerLevelField(FourCC('Cad1')) ---@type abilityintegerlevelfield
ABILITY_ILF_TERRAIN_DEFORMATION_DURATION_MS = ConvertAbilityIntegerLevelField(FourCC('Wrs3')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_UNITS = ConvertAbilityIntegerLevelField(FourCC('Uds1')) ---@type abilityintegerlevelfield
ABILITY_ILF_DETECTION_TYPE_DET1 = ConvertAbilityIntegerLevelField(FourCC('Det1')) ---@type abilityintegerlevelfield
ABILITY_ILF_GOLD_COST_PER_STRUCTURE = ConvertAbilityIntegerLevelField(FourCC('Nsp1')) ---@type abilityintegerlevelfield
ABILITY_ILF_LUMBER_COST_PER_USE = ConvertAbilityIntegerLevelField(FourCC('Nsp2')) ---@type abilityintegerlevelfield
ABILITY_ILF_DETECTION_TYPE_NSP3 = ConvertAbilityIntegerLevelField(FourCC('Nsp3')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_SWARM_UNITS = ConvertAbilityIntegerLevelField(FourCC('Uls1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_SWARM_UNITS_PER_TARGET = ConvertAbilityIntegerLevelField(FourCC('Uls3')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_NBA2 = ConvertAbilityIntegerLevelField(FourCC('Nba2')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_CREEP_LEVEL_NCH1 = ConvertAbilityIntegerLevelField(FourCC('Nch1')) ---@type abilityintegerlevelfield
ABILITY_ILF_ATTACKS_PREVENTED = ConvertAbilityIntegerLevelField(FourCC('Nsi1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_NUMBER_OF_TARGETS_EFK3 = ConvertAbilityIntegerLevelField(FourCC('Efk3')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_ESV1 = ConvertAbilityIntegerLevelField(FourCC('Esv1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_NUMBER_OF_CORPSES_EXH1 = ConvertAbilityIntegerLevelField(FourCC('exh1')) ---@type abilityintegerlevelfield
ABILITY_ILF_ITEM_CAPACITY = ConvertAbilityIntegerLevelField(FourCC('inv1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_NUMBER_OF_TARGETS_SPL2 = ConvertAbilityIntegerLevelField(FourCC('spl2')) ---@type abilityintegerlevelfield
ABILITY_ILF_ALLOW_WHEN_FULL_IRL3 = ConvertAbilityIntegerLevelField(FourCC('irl3')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_DISPELLED_UNITS = ConvertAbilityIntegerLevelField(FourCC('idc3')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_LURES = ConvertAbilityIntegerLevelField(FourCC('imo1')) ---@type abilityintegerlevelfield
ABILITY_ILF_NEW_TIME_OF_DAY_HOUR = ConvertAbilityIntegerLevelField(FourCC('ict1')) ---@type abilityintegerlevelfield
ABILITY_ILF_NEW_TIME_OF_DAY_MINUTE = ConvertAbilityIntegerLevelField(FourCC('ict2')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_UNITS_CREATED_MEC1 = ConvertAbilityIntegerLevelField(FourCC('mec1')) ---@type abilityintegerlevelfield
ABILITY_ILF_MINIMUM_SPELLS = ConvertAbilityIntegerLevelField(FourCC('spb3')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_SPELLS = ConvertAbilityIntegerLevelField(FourCC('spb4')) ---@type abilityintegerlevelfield
ABILITY_ILF_DISABLED_ATTACK_INDEX = ConvertAbilityIntegerLevelField(FourCC('gra3')) ---@type abilityintegerlevelfield
ABILITY_ILF_ENABLED_ATTACK_INDEX_GRA4 = ConvertAbilityIntegerLevelField(FourCC('gra4')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAXIMUM_ATTACKS = ConvertAbilityIntegerLevelField(FourCC('gra5')) ---@type abilityintegerlevelfield
ABILITY_ILF_BUILDING_TYPES_ALLOWED_NPR1 = ConvertAbilityIntegerLevelField(FourCC('Npr1')) ---@type abilityintegerlevelfield
ABILITY_ILF_BUILDING_TYPES_ALLOWED_NSA1 = ConvertAbilityIntegerLevelField(FourCC('Nsa1')) ---@type abilityintegerlevelfield
ABILITY_ILF_ATTACK_MODIFICATION = ConvertAbilityIntegerLevelField(FourCC('Iaa1')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_COUNT_NPA5 = ConvertAbilityIntegerLevelField(FourCC('Npa5')) ---@type abilityintegerlevelfield
ABILITY_ILF_UPGRADE_LEVELS = ConvertAbilityIntegerLevelField(FourCC('Igl1')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_NDO2 = ConvertAbilityIntegerLevelField(FourCC('Ndo2')) ---@type abilityintegerlevelfield
ABILITY_ILF_BEASTS_PER_SECOND = ConvertAbilityIntegerLevelField(FourCC('Nst1')) ---@type abilityintegerlevelfield
ABILITY_ILF_TARGET_TYPE = ConvertAbilityIntegerLevelField(FourCC('Ncl2')) ---@type abilityintegerlevelfield
ABILITY_ILF_OPTIONS = ConvertAbilityIntegerLevelField(FourCC('Ncl3')) ---@type abilityintegerlevelfield
ABILITY_ILF_ARMOR_PENALTY_NAB3 = ConvertAbilityIntegerLevelField(FourCC('Nab3')) ---@type abilityintegerlevelfield
ABILITY_ILF_WAVE_COUNT_NHS6 = ConvertAbilityIntegerLevelField(FourCC('Nhs6')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_CREEP_LEVEL_NTM3 = ConvertAbilityIntegerLevelField(FourCC('Ntm3')) ---@type abilityintegerlevelfield
ABILITY_ILF_MISSILE_COUNT = ConvertAbilityIntegerLevelField(FourCC('Ncs3')) ---@type abilityintegerlevelfield
ABILITY_ILF_SPLIT_ATTACK_COUNT = ConvertAbilityIntegerLevelField(FourCC('Nlm3')) ---@type abilityintegerlevelfield
ABILITY_ILF_GENERATION_COUNT = ConvertAbilityIntegerLevelField(FourCC('Nlm6')) ---@type abilityintegerlevelfield
ABILITY_ILF_ROCK_RING_COUNT = ConvertAbilityIntegerLevelField(FourCC('Nvc1')) ---@type abilityintegerlevelfield
ABILITY_ILF_WAVE_COUNT_NVC2 = ConvertAbilityIntegerLevelField(FourCC('Nvc2')) ---@type abilityintegerlevelfield
ABILITY_ILF_PREFER_HOSTILES_TAU1 = ConvertAbilityIntegerLevelField(FourCC('Tau1')) ---@type abilityintegerlevelfield
ABILITY_ILF_PREFER_FRIENDLIES_TAU2 = ConvertAbilityIntegerLevelField(FourCC('Tau2')) ---@type abilityintegerlevelfield
ABILITY_ILF_MAX_UNITS_TAU3 = ConvertAbilityIntegerLevelField(FourCC('Tau3')) ---@type abilityintegerlevelfield
ABILITY_ILF_NUMBER_OF_PULSES = ConvertAbilityIntegerLevelField(FourCC('Tau4')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_TYPE_HWE1 = ConvertAbilityIntegerLevelField(FourCC('Hwe1')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_UIN4 = ConvertAbilityIntegerLevelField(FourCC('Uin4')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_OSF1 = ConvertAbilityIntegerLevelField(FourCC('Osf1')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_TYPE_EFNU = ConvertAbilityIntegerLevelField(FourCC('Efnu')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_TYPE_NBAU = ConvertAbilityIntegerLevelField(FourCC('Nbau')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_TYPE_NTOU = ConvertAbilityIntegerLevelField(FourCC('Ntou')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_TYPE_ESVU = ConvertAbilityIntegerLevelField(FourCC('Esvu')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_TYPES = ConvertAbilityIntegerLevelField(FourCC('Nef1')) ---@type abilityintegerlevelfield
ABILITY_ILF_SUMMONED_UNIT_TYPE_NDOU = ConvertAbilityIntegerLevelField(FourCC('Ndou')) ---@type abilityintegerlevelfield
ABILITY_ILF_ALTERNATE_FORM_UNIT_EMEU = ConvertAbilityIntegerLevelField(FourCC('Emeu')) ---@type abilityintegerlevelfield
ABILITY_ILF_PLAGUE_WARD_UNIT_TYPE = ConvertAbilityIntegerLevelField(FourCC('Aplu')) ---@type abilityintegerlevelfield
ABILITY_ILF_ALLOWED_UNIT_TYPE_BTL1 = ConvertAbilityIntegerLevelField(FourCC('Btl1')) ---@type abilityintegerlevelfield
ABILITY_ILF_NEW_UNIT_TYPE = ConvertAbilityIntegerLevelField(FourCC('Cha1')) ---@type abilityintegerlevelfield
ABILITY_ILF_RESULTING_UNIT_TYPE_ENT1 = ConvertAbilityIntegerLevelField(FourCC('ent1')) ---@type abilityintegerlevelfield
ABILITY_ILF_CORPSE_UNIT_TYPE = ConvertAbilityIntegerLevelField(FourCC('Gydu')) ---@type abilityintegerlevelfield
ABILITY_ILF_ALLOWED_UNIT_TYPE_LOA1 = ConvertAbilityIntegerLevelField(FourCC('Loa1')) ---@type abilityintegerlevelfield
ABILITY_ILF_UNIT_TYPE_FOR_LIMIT_CHECK = ConvertAbilityIntegerLevelField(FourCC('Raiu')) ---@type abilityintegerlevelfield
ABILITY_ILF_WARD_UNIT_TYPE_STAU = ConvertAbilityIntegerLevelField(FourCC('Stau')) ---@type abilityintegerlevelfield
ABILITY_ILF_EFFECT_ABILITY = ConvertAbilityIntegerLevelField(FourCC('Iobu')) ---@type abilityintegerlevelfield
ABILITY_ILF_CONVERSION_UNIT = ConvertAbilityIntegerLevelField(FourCC('Ndc2')) ---@type abilityintegerlevelfield
ABILITY_ILF_UNIT_TO_PRESERVE = ConvertAbilityIntegerLevelField(FourCC('Nsl1')) ---@type abilityintegerlevelfield
ABILITY_ILF_UNIT_TYPE_ALLOWED = ConvertAbilityIntegerLevelField(FourCC('Chl1')) ---@type abilityintegerlevelfield
ABILITY_ILF_SWARM_UNIT_TYPE = ConvertAbilityIntegerLevelField(FourCC('Ulsu')) ---@type abilityintegerlevelfield
ABILITY_ILF_RESULTING_UNIT_TYPE_COAU = ConvertAbilityIntegerLevelField(FourCC('coau')) ---@type abilityintegerlevelfield
ABILITY_ILF_UNIT_TYPE_EXHU = ConvertAbilityIntegerLevelField(FourCC('exhu')) ---@type abilityintegerlevelfield
ABILITY_ILF_WARD_UNIT_TYPE_HWDU = ConvertAbilityIntegerLevelField(FourCC('hwdu')) ---@type abilityintegerlevelfield
ABILITY_ILF_LURE_UNIT_TYPE = ConvertAbilityIntegerLevelField(FourCC('imou')) ---@type abilityintegerlevelfield
ABILITY_ILF_UNIT_TYPE_IPMU = ConvertAbilityIntegerLevelField(FourCC('ipmu')) ---@type abilityintegerlevelfield
ABILITY_ILF_FACTORY_UNIT_ID = ConvertAbilityIntegerLevelField(FourCC('Nsyu')) ---@type abilityintegerlevelfield
ABILITY_ILF_SPAWN_UNIT_ID_NFYU = ConvertAbilityIntegerLevelField(FourCC('Nfyu')) ---@type abilityintegerlevelfield
ABILITY_ILF_DESTRUCTIBLE_ID = ConvertAbilityIntegerLevelField(FourCC('Nvcu')) ---@type abilityintegerlevelfield
ABILITY_ILF_UPGRADE_TYPE = ConvertAbilityIntegerLevelField(FourCC('Iglu')) ---@type abilityintegerlevelfield
---@alias abilityIntegerLevelField abilityintegerlevelfield
---| `ABILITY_ILF_MANA_COST` # 'amcs'
---| `ABILITY_ILF_NUMBER_OF_WAVES` # 'Hbz1'
---| `ABILITY_ILF_NUMBER_OF_SHARDS` # 'Hbz3'
---| `ABILITY_ILF_NUMBER_OF_UNITS_TELEPORTED` # 'Hmt1'
---| `ABILITY_ILF_SUMMONED_UNIT_COUNT_HWE2` # 'Hwe2'
---| `ABILITY_ILF_NUMBER_OF_IMAGES` # 'Omi1'
---| `ABILITY_ILF_NUMBER_OF_CORPSES_RAISED_UAN1` # 'Uan1'
---| `ABILITY_ILF_MORPHING_FLAGS` # 'Eme2'
---| `ABILITY_ILF_STRENGTH_BONUS_NRG5` # 'Nrg5'
---| `ABILITY_ILF_DEFENSE_BONUS_NRG6` # 'Nrg6'
---| `ABILITY_ILF_NUMBER_OF_TARGETS_HIT` # 'Ocl2'
---| `ABILITY_ILF_DETECTION_TYPE_OFS1` # 'Ofs1'
---| `ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_OSF2` # 'Osf2'
---| `ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_EFN1` # 'Efn1'
---| `ABILITY_ILF_NUMBER_OF_CORPSES_RAISED_HRE1` # 'Hre1'
---| `ABILITY_ILF_STACK_FLAGS` # 'Hca4'
---| `ABILITY_ILF_MINIMUM_NUMBER_OF_UNITS` # 'Ndp2'
---| `ABILITY_ILF_MAXIMUM_NUMBER_OF_UNITS_NDP3` # 'Ndp3'
---| `ABILITY_ILF_NUMBER_OF_UNITS_CREATED_NRC2` # 'Nrc2'
---| `ABILITY_ILF_SHIELD_LIFE` # 'Ams3'
---| `ABILITY_ILF_MANA_LOSS_AMS4` # 'Ams4'
---| `ABILITY_ILF_GOLD_PER_INTERVAL_BGM1` # 'Bgm1'
---| `ABILITY_ILF_MAX_NUMBER_OF_MINERS` # 'Bgm3'
---| `ABILITY_ILF_CARGO_CAPACITY` # 'Car1'
---| `ABILITY_ILF_MAXIMUM_CREEP_LEVEL_DEV3` # 'Dev3'
---| `ABILITY_ILF_MAX_CREEP_LEVEL_DEV1` # 'Dev1'
---| `ABILITY_ILF_GOLD_PER_INTERVAL_EGM1` # 'Egm1'
---| `ABILITY_ILF_DEFENSE_REDUCTION` # 'Fae1'
---| `ABILITY_ILF_DETECTION_TYPE_FLA1` # 'Fla1'
---| `ABILITY_ILF_FLARE_COUNT` # 'Fla3'
---| `ABILITY_ILF_MAX_GOLD` # 'Gld1'
---| `ABILITY_ILF_MINING_CAPACITY` # 'Gld3'
---| `ABILITY_ILF_MAXIMUM_NUMBER_OF_CORPSES_GYD1` # 'Gyd1'
---| `ABILITY_ILF_DAMAGE_TO_TREE` # 'Har1'
---| `ABILITY_ILF_LUMBER_CAPACITY` # 'Har2'
---| `ABILITY_ILF_GOLD_CAPACITY` # 'Har3'
---| `ABILITY_ILF_DEFENSE_INCREASE_INF2` # 'Inf2'
---| `ABILITY_ILF_INTERACTION_TYPE` # 'Neu2'
---| `ABILITY_ILF_GOLD_COST_NDT1` # 'Ndt1'
---| `ABILITY_ILF_LUMBER_COST_NDT2` # 'Ndt2'
---| `ABILITY_ILF_DETECTION_TYPE_NDT3` # 'Ndt3'
---| `ABILITY_ILF_STACKING_TYPE_POI4` # 'Poi4'
---| `ABILITY_ILF_STACKING_TYPE_POA5` # 'Poa5'
---| `ABILITY_ILF_MAXIMUM_CREEP_LEVEL_PLY1` # 'Ply1'
---| `ABILITY_ILF_MAXIMUM_CREEP_LEVEL_POS1` # 'Pos1'
---| `ABILITY_ILF_MOVEMENT_UPDATE_FREQUENCY_PRG1` # 'Prg1'
---| `ABILITY_ILF_ATTACK_UPDATE_FREQUENCY_PRG2` # 'Prg2'
---| `ABILITY_ILF_MANA_LOSS_PRG6` # 'Prg6'
---| `ABILITY_ILF_UNITS_SUMMONED_TYPE_ONE` # 'Rai1'
---| `ABILITY_ILF_UNITS_SUMMONED_TYPE_TWO` # 'Rai2'
---| `ABILITY_ILF_MAX_UNITS_SUMMONED` # 'Ucb5'
---| `ABILITY_ILF_ALLOW_WHEN_FULL_REJ3` # 'Rej3'
---| `ABILITY_ILF_MAXIMUM_UNITS_CHARGED_TO_CASTER` # 'Rpb5'
---| `ABILITY_ILF_MAXIMUM_UNITS_AFFECTED` # 'Rpb6'
---| `ABILITY_ILF_DEFENSE_INCREASE_ROA2` # 'Roa2'
---| `ABILITY_ILF_MAX_UNITS_ROA7` # 'Roa7'
---| `ABILITY_ILF_ROOTED_WEAPONS` # 'Roo1'
---| `ABILITY_ILF_UPROOTED_WEAPONS` # 'Roo2'
---| `ABILITY_ILF_UPROOTED_DEFENSE_TYPE` # 'Roo4'
---| `ABILITY_ILF_ACCUMULATION_STEP` # 'Sal2'
---| `ABILITY_ILF_NUMBER_OF_OWLS` # 'Esn4'
---| `ABILITY_ILF_STACKING_TYPE_SPO4` # 'Spo4'
---| `ABILITY_ILF_NUMBER_OF_UNITS` # 'Sod1'
---| `ABILITY_ILF_SPIDER_CAPACITY` # 'Spa1'
---| `ABILITY_ILF_INTERVALS_BEFORE_CHANGING_TREES` # 'Wha2'
---| `ABILITY_ILF_AGILITY_BONUS` # 'Iagi'
---| `ABILITY_ILF_INTELLIGENCE_BONUS` # 'Iint'
---| `ABILITY_ILF_STRENGTH_BONUS_ISTR` # 'Istr'
---| `ABILITY_ILF_ATTACK_BONUS` # 'Iatt'
---| `ABILITY_ILF_DEFENSE_BONUS_IDEF` # 'Idef'
---| `ABILITY_ILF_SUMMON_1_AMOUNT` # 'Isn1'
---| `ABILITY_ILF_SUMMON_2_AMOUNT` # 'Isn2'
---| `ABILITY_ILF_EXPERIENCE_GAINED` # 'Ixpg'
---| `ABILITY_ILF_HIT_POINTS_GAINED_IHPG` # 'Ihpg'
---| `ABILITY_ILF_MANA_POINTS_GAINED_IMPG` # 'Impg'
---| `ABILITY_ILF_HIT_POINTS_GAINED_IHP2` # 'Ihp2'
---| `ABILITY_ILF_MANA_POINTS_GAINED_IMP2` # 'Imp2'
---| `ABILITY_ILF_DAMAGE_BONUS_DICE` # 'Idic'
---| `ABILITY_ILF_ARMOR_PENALTY_IARP` # 'Iarp'
---| `ABILITY_ILF_ENABLED_ATTACK_INDEX_IOB5` # 'Iob5'
---| `ABILITY_ILF_LEVELS_GAINED` # 'Ilev'
---| `ABILITY_ILF_MAX_LIFE_GAINED` # 'Ilif'
---| `ABILITY_ILF_MAX_MANA_GAINED` # 'Iman'
---| `ABILITY_ILF_GOLD_GIVEN` # 'Igol'
---| `ABILITY_ILF_LUMBER_GIVEN` # 'Ilum'
---| `ABILITY_ILF_DETECTION_TYPE_IFA1` # 'Ifa1'
---| `ABILITY_ILF_MAXIMUM_CREEP_LEVEL_ICRE` # 'Icre'
---| `ABILITY_ILF_MOVEMENT_SPEED_BONUS` # 'Imvb'
---| `ABILITY_ILF_HIT_POINTS_REGENERATED_PER_SECOND` # 'Ihpr'
---| `ABILITY_ILF_SIGHT_RANGE_BONUS` # 'Isib'
---| `ABILITY_ILF_DAMAGE_PER_DURATION` # 'Icfd'
---| `ABILITY_ILF_MANA_USED_PER_SECOND` # 'Icfm'
---| `ABILITY_ILF_EXTRA_MANA_REQUIRED` # 'Icfx'
---| `ABILITY_ILF_DETECTION_RADIUS_IDET` # 'Idet'
---| `ABILITY_ILF_MANA_LOSS_PER_UNIT_IDIM` # 'Idim'
---| `ABILITY_ILF_DAMAGE_TO_SUMMONED_UNITS_IDID` # 'Idid'
---| `ABILITY_ILF_MAXIMUM_NUMBER_OF_UNITS_IREC` # 'Irec'
---| `ABILITY_ILF_DELAY_AFTER_DEATH_SECONDS` # 'Ircd'
---| `ABILITY_ILF_RESTORED_LIFE` # 'irc2'
---| `ABILITY_ILF_RESTORED_MANA__1_FOR_CURRENT` # 'irc3'
---| `ABILITY_ILF_HIT_POINTS_RESTORED` # 'Ihps'
---| `ABILITY_ILF_MANA_POINTS_RESTORED` # 'Imps'
---| `ABILITY_ILF_MAXIMUM_NUMBER_OF_UNITS_ITPM` # 'Itpm'
---| `ABILITY_ILF_NUMBER_OF_CORPSES_RAISED_CAD1` # 'Cad1'
---| `ABILITY_ILF_TERRAIN_DEFORMATION_DURATION_MS` # 'Wrs3'
---| `ABILITY_ILF_MAXIMUM_UNITS` # 'Uds1'
---| `ABILITY_ILF_DETECTION_TYPE_DET1` # 'Det1'
---| `ABILITY_ILF_GOLD_COST_PER_STRUCTURE` # 'Nsp1'
---| `ABILITY_ILF_LUMBER_COST_PER_USE` # 'Nsp2'
---| `ABILITY_ILF_DETECTION_TYPE_NSP3` # 'Nsp3'
---| `ABILITY_ILF_NUMBER_OF_SWARM_UNITS` # 'Uls1'
---| `ABILITY_ILF_MAX_SWARM_UNITS_PER_TARGET` # 'Uls3'
---| `ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_NBA2` # 'Nba2'
---| `ABILITY_ILF_MAXIMUM_CREEP_LEVEL_NCH1` # 'Nch1'
---| `ABILITY_ILF_ATTACKS_PREVENTED` # 'Nsi1'
---| `ABILITY_ILF_MAXIMUM_NUMBER_OF_TARGETS_EFK3` # 'Efk3'
---| `ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_ESV1` # 'Esv1'
---| `ABILITY_ILF_MAXIMUM_NUMBER_OF_CORPSES_EXH1` # 'exh1'
---| `ABILITY_ILF_ITEM_CAPACITY` # 'inv1'
---| `ABILITY_ILF_MAXIMUM_NUMBER_OF_TARGETS_SPL2` # 'spl2'
---| `ABILITY_ILF_ALLOW_WHEN_FULL_IRL3` # 'irl3'
---| `ABILITY_ILF_MAXIMUM_DISPELLED_UNITS` # 'idc3'
---| `ABILITY_ILF_NUMBER_OF_LURES` # 'imo1'
---| `ABILITY_ILF_NEW_TIME_OF_DAY_HOUR` # 'ict1'
---| `ABILITY_ILF_NEW_TIME_OF_DAY_MINUTE` # 'ict2'
---| `ABILITY_ILF_NUMBER_OF_UNITS_CREATED_MEC1` # 'mec1'
---| `ABILITY_ILF_MINIMUM_SPELLS` # 'spb3'
---| `ABILITY_ILF_MAXIMUM_SPELLS` # 'spb4'
---| `ABILITY_ILF_DISABLED_ATTACK_INDEX` # 'gra3'
---| `ABILITY_ILF_ENABLED_ATTACK_INDEX_GRA4` # 'gra4'
---| `ABILITY_ILF_MAXIMUM_ATTACKS` # 'gra5'
---| `ABILITY_ILF_BUILDING_TYPES_ALLOWED_NPR1` # 'Npr1'
---| `ABILITY_ILF_BUILDING_TYPES_ALLOWED_NSA1` # 'Nsa1'
---| `ABILITY_ILF_ATTACK_MODIFICATION` # 'Iaa1'
---| `ABILITY_ILF_SUMMONED_UNIT_COUNT_NPA5` # 'Npa5'
---| `ABILITY_ILF_UPGRADE_LEVELS` # 'Igl1'
---| `ABILITY_ILF_NUMBER_OF_SUMMONED_UNITS_NDO2` # 'Ndo2'
---| `ABILITY_ILF_BEASTS_PER_SECOND` # 'Nst1'
---| `ABILITY_ILF_TARGET_TYPE` # 'Ncl2'
---| `ABILITY_ILF_OPTIONS` # 'Ncl3'
---| `ABILITY_ILF_ARMOR_PENALTY_NAB3` # 'Nab3'
---| `ABILITY_ILF_WAVE_COUNT_NHS6` # 'Nhs6'
---| `ABILITY_ILF_MAX_CREEP_LEVEL_NTM3` # 'Ntm3'
---| `ABILITY_ILF_MISSILE_COUNT` # 'Ncs3'
---| `ABILITY_ILF_SPLIT_ATTACK_COUNT` # 'Nlm3'
---| `ABILITY_ILF_GENERATION_COUNT` # 'Nlm6'
---| `ABILITY_ILF_ROCK_RING_COUNT` # 'Nvc1'
---| `ABILITY_ILF_WAVE_COUNT_NVC2` # 'Nvc2'
---| `ABILITY_ILF_PREFER_HOSTILES_TAU1` # 'Tau1'
---| `ABILITY_ILF_PREFER_FRIENDLIES_TAU2` # 'Tau2'
---| `ABILITY_ILF_MAX_UNITS_TAU3` # 'Tau3'
---| `ABILITY_ILF_NUMBER_OF_PULSES` # 'Tau4'
---| `ABILITY_ILF_SUMMONED_UNIT_TYPE_HWE1` # 'Hwe1'
---| `ABILITY_ILF_SUMMONED_UNIT_UIN4` # 'Uin4'
---| `ABILITY_ILF_SUMMONED_UNIT_OSF1` # 'Osf1'
---| `ABILITY_ILF_SUMMONED_UNIT_TYPE_EFNU` # 'Efnu'
---| `ABILITY_ILF_SUMMONED_UNIT_TYPE_NBAU` # 'Nbau'
---| `ABILITY_ILF_SUMMONED_UNIT_TYPE_NTOU` # 'Ntou'
---| `ABILITY_ILF_SUMMONED_UNIT_TYPE_ESVU` # 'Esvu'
---| `ABILITY_ILF_SUMMONED_UNIT_TYPES` # 'Nef1'
---| `ABILITY_ILF_SUMMONED_UNIT_TYPE_NDOU` # 'Ndou'
---| `ABILITY_ILF_ALTERNATE_FORM_UNIT_EMEU` # 'Emeu'
---| `ABILITY_ILF_PLAGUE_WARD_UNIT_TYPE` # 'Aplu'
---| `ABILITY_ILF_ALLOWED_UNIT_TYPE_BTL1` # 'Btl1'
---| `ABILITY_ILF_NEW_UNIT_TYPE` # 'Cha1'
---| `ABILITY_ILF_RESULTING_UNIT_TYPE_ENT1` # 'ent1'
---| `ABILITY_ILF_CORPSE_UNIT_TYPE` # 'Gydu'
---| `ABILITY_ILF_ALLOWED_UNIT_TYPE_LOA1` # 'Loa1'
---| `ABILITY_ILF_UNIT_TYPE_FOR_LIMIT_CHECK` # 'Raiu'
---| `ABILITY_ILF_WARD_UNIT_TYPE_STAU` # 'Stau'
---| `ABILITY_ILF_EFFECT_ABILITY` # 'Iobu'
---| `ABILITY_ILF_CONVERSION_UNIT` # 'Ndc2'
---| `ABILITY_ILF_UNIT_TO_PRESERVE` # 'Nsl1'
---| `ABILITY_ILF_UNIT_TYPE_ALLOWED` # 'Chl1'
---| `ABILITY_ILF_SWARM_UNIT_TYPE` # 'Ulsu'
---| `ABILITY_ILF_RESULTING_UNIT_TYPE_COAU` # 'coau'
---| `ABILITY_ILF_UNIT_TYPE_EXHU` # 'exhu'
---| `ABILITY_ILF_WARD_UNIT_TYPE_HWDU` # 'hwdu'
---| `ABILITY_ILF_LURE_UNIT_TYPE` # 'imou'
---| `ABILITY_ILF_UNIT_TYPE_IPMU` # 'ipmu'
---| `ABILITY_ILF_FACTORY_UNIT_ID` # 'Nsyu'
---| `ABILITY_ILF_SPAWN_UNIT_ID_NFYU` # 'Nfyu'
---| `ABILITY_ILF_DESTRUCTIBLE_ID` # 'Nvcu'
---| `ABILITY_ILF_UPGRADE_TYPE` # 'Iglu'

ABILITY_RLF_CASTING_TIME = ConvertAbilityRealLevelField(FourCC('acas')) ---@type abilityreallevelfield
ABILITY_RLF_DURATION_NORMAL = ConvertAbilityRealLevelField(FourCC('adur')) ---@type abilityreallevelfield
ABILITY_RLF_DURATION_HERO = ConvertAbilityRealLevelField(FourCC('ahdu')) ---@type abilityreallevelfield
ABILITY_RLF_COOLDOWN = ConvertAbilityRealLevelField(FourCC('acdn')) ---@type abilityreallevelfield
ABILITY_RLF_AREA_OF_EFFECT = ConvertAbilityRealLevelField(FourCC('aare')) ---@type abilityreallevelfield
ABILITY_RLF_CAST_RANGE = ConvertAbilityRealLevelField(FourCC('aran')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_HBZ2 = ConvertAbilityRealLevelField(FourCC('Hbz2')) ---@type abilityreallevelfield
ABILITY_RLF_BUILDING_REDUCTION_HBZ4 = ConvertAbilityRealLevelField(FourCC('Hbz4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_HBZ5 = ConvertAbilityRealLevelField(FourCC('Hbz5')) ---@type abilityreallevelfield
ABILITY_RLF_MAXIMUM_DAMAGE_PER_WAVE = ConvertAbilityRealLevelField(FourCC('Hbz6')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_REGENERATION_INCREASE = ConvertAbilityRealLevelField(FourCC('Hab1')) ---@type abilityreallevelfield
ABILITY_RLF_CASTING_DELAY = ConvertAbilityRealLevelField(FourCC('Hmt2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_OWW1 = ConvertAbilityRealLevelField(FourCC('Oww1')) ---@type abilityreallevelfield
ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_OWW2 = ConvertAbilityRealLevelField(FourCC('Oww2')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_CRITICAL_STRIKE = ConvertAbilityRealLevelField(FourCC('Ocr1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_MULTIPLIER_OCR2 = ConvertAbilityRealLevelField(FourCC('Ocr2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_OCR3 = ConvertAbilityRealLevelField(FourCC('Ocr3')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_EVADE_OCR4 = ConvertAbilityRealLevelField(FourCC('Ocr4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_DEALT_PERCENT_OMI2 = ConvertAbilityRealLevelField(FourCC('Omi2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_TAKEN_PERCENT_OMI3 = ConvertAbilityRealLevelField(FourCC('Omi3')) ---@type abilityreallevelfield
ABILITY_RLF_ANIMATION_DELAY = ConvertAbilityRealLevelField(FourCC('Omi4')) ---@type abilityreallevelfield
ABILITY_RLF_TRANSITION_TIME = ConvertAbilityRealLevelField(FourCC('Owk1')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_INCREASE_PERCENT_OWK2 = ConvertAbilityRealLevelField(FourCC('Owk2')) ---@type abilityreallevelfield
ABILITY_RLF_BACKSTAB_DAMAGE = ConvertAbilityRealLevelField(FourCC('Owk3')) ---@type abilityreallevelfield
ABILITY_RLF_AMOUNT_HEALED_DAMAGED_UDC1 = ConvertAbilityRealLevelField(FourCC('Udc1')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_CONVERTED_TO_MANA = ConvertAbilityRealLevelField(FourCC('Udp1')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_CONVERTED_TO_LIFE = ConvertAbilityRealLevelField(FourCC('Udp2')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_INCREASE_PERCENT_UAU1 = ConvertAbilityRealLevelField(FourCC('Uau1')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_REGENERATION_INCREASE_PERCENT = ConvertAbilityRealLevelField(FourCC('Uau2')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_EVADE_EEV1 = ConvertAbilityRealLevelField(FourCC('Eev1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_INTERVAL = ConvertAbilityRealLevelField(FourCC('Eim1')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_DRAINED_PER_SECOND_EIM2 = ConvertAbilityRealLevelField(FourCC('Eim2')) ---@type abilityreallevelfield
ABILITY_RLF_BUFFER_MANA_REQUIRED = ConvertAbilityRealLevelField(FourCC('Eim3')) ---@type abilityreallevelfield
ABILITY_RLF_MAX_MANA_DRAINED = ConvertAbilityRealLevelField(FourCC('Emb1')) ---@type abilityreallevelfield
ABILITY_RLF_BOLT_DELAY = ConvertAbilityRealLevelField(FourCC('Emb2')) ---@type abilityreallevelfield
ABILITY_RLF_BOLT_LIFETIME = ConvertAbilityRealLevelField(FourCC('Emb3')) ---@type abilityreallevelfield
ABILITY_RLF_ALTITUDE_ADJUSTMENT_DURATION = ConvertAbilityRealLevelField(FourCC('Eme3')) ---@type abilityreallevelfield
ABILITY_RLF_LANDING_DELAY_TIME = ConvertAbilityRealLevelField(FourCC('Eme4')) ---@type abilityreallevelfield
ABILITY_RLF_ALTERNATE_FORM_HIT_POINT_BONUS = ConvertAbilityRealLevelField(FourCC('Eme5')) ---@type abilityreallevelfield
ABILITY_RLF_MOVE_SPEED_BONUS_INFO_PANEL_ONLY = ConvertAbilityRealLevelField(FourCC('Ncr5')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_BONUS_INFO_PANEL_ONLY = ConvertAbilityRealLevelField(FourCC('Ncr6')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_REGENERATION_RATE_PER_SECOND = ConvertAbilityRealLevelField(FourCC('ave5')) ---@type abilityreallevelfield
ABILITY_RLF_STUN_DURATION_USL1 = ConvertAbilityRealLevelField(FourCC('Usl1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_DAMAGE_STOLEN_PERCENT = ConvertAbilityRealLevelField(FourCC('Uav1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_UCS1 = ConvertAbilityRealLevelField(FourCC('Ucs1')) ---@type abilityreallevelfield
ABILITY_RLF_MAX_DAMAGE_UCS2 = ConvertAbilityRealLevelField(FourCC('Ucs2')) ---@type abilityreallevelfield
ABILITY_RLF_DISTANCE_UCS3 = ConvertAbilityRealLevelField(FourCC('Ucs3')) ---@type abilityreallevelfield
ABILITY_RLF_FINAL_AREA_UCS4 = ConvertAbilityRealLevelField(FourCC('Ucs4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_UIN1 = ConvertAbilityRealLevelField(FourCC('Uin1')) ---@type abilityreallevelfield
ABILITY_RLF_DURATION = ConvertAbilityRealLevelField(FourCC('Uin2')) ---@type abilityreallevelfield
ABILITY_RLF_IMPACT_DELAY = ConvertAbilityRealLevelField(FourCC('Uin3')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_TARGET_OCL1 = ConvertAbilityRealLevelField(FourCC('Ocl1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_REDUCTION_PER_TARGET = ConvertAbilityRealLevelField(FourCC('Ocl3')) ---@type abilityreallevelfield
ABILITY_RLF_EFFECT_DELAY_OEQ1 = ConvertAbilityRealLevelField(FourCC('Oeq1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_TO_BUILDINGS = ConvertAbilityRealLevelField(FourCC('Oeq2')) ---@type abilityreallevelfield
ABILITY_RLF_UNITS_SLOWED_PERCENT = ConvertAbilityRealLevelField(FourCC('Oeq3')) ---@type abilityreallevelfield
ABILITY_RLF_FINAL_AREA_OEQ4 = ConvertAbilityRealLevelField(FourCC('Oeq4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_EER1 = ConvertAbilityRealLevelField(FourCC('Eer1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_DEALT_TO_ATTACKERS = ConvertAbilityRealLevelField(FourCC('Eah1')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_HEALED = ConvertAbilityRealLevelField(FourCC('Etq1')) ---@type abilityreallevelfield
ABILITY_RLF_HEAL_INTERVAL = ConvertAbilityRealLevelField(FourCC('Etq2')) ---@type abilityreallevelfield
ABILITY_RLF_BUILDING_REDUCTION_ETQ3 = ConvertAbilityRealLevelField(FourCC('Etq3')) ---@type abilityreallevelfield
ABILITY_RLF_INITIAL_IMMUNITY_DURATION = ConvertAbilityRealLevelField(FourCC('Etq4')) ---@type abilityreallevelfield
ABILITY_RLF_MAX_LIFE_DRAINED_PER_SECOND_PERCENT = ConvertAbilityRealLevelField(FourCC('Udd1')) ---@type abilityreallevelfield
ABILITY_RLF_BUILDING_REDUCTION_UDD2 = ConvertAbilityRealLevelField(FourCC('Udd2')) ---@type abilityreallevelfield
ABILITY_RLF_ARMOR_DURATION = ConvertAbilityRealLevelField(FourCC('Ufa1')) ---@type abilityreallevelfield
ABILITY_RLF_ARMOR_BONUS_UFA2 = ConvertAbilityRealLevelField(FourCC('Ufa2')) ---@type abilityreallevelfield
ABILITY_RLF_AREA_OF_EFFECT_DAMAGE = ConvertAbilityRealLevelField(FourCC('Ufn1')) ---@type abilityreallevelfield
ABILITY_RLF_SPECIFIC_TARGET_DAMAGE_UFN2 = ConvertAbilityRealLevelField(FourCC('Ufn2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_HFA1 = ConvertAbilityRealLevelField(FourCC('Hfa1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_DEALT_ESF1 = ConvertAbilityRealLevelField(FourCC('Esf1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_INTERVAL_ESF2 = ConvertAbilityRealLevelField(FourCC('Esf2')) ---@type abilityreallevelfield
ABILITY_RLF_BUILDING_REDUCTION_ESF3 = ConvertAbilityRealLevelField(FourCC('Esf3')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_PERCENT = ConvertAbilityRealLevelField(FourCC('Ear1')) ---@type abilityreallevelfield
ABILITY_RLF_DEFENSE_BONUS_HAV1 = ConvertAbilityRealLevelField(FourCC('Hav1')) ---@type abilityreallevelfield
ABILITY_RLF_HIT_POINT_BONUS = ConvertAbilityRealLevelField(FourCC('Hav2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_HAV3 = ConvertAbilityRealLevelField(FourCC('Hav3')) ---@type abilityreallevelfield
ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_HAV4 = ConvertAbilityRealLevelField(FourCC('Hav4')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_BASH = ConvertAbilityRealLevelField(FourCC('Hbh1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_MULTIPLIER_HBH2 = ConvertAbilityRealLevelField(FourCC('Hbh2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_HBH3 = ConvertAbilityRealLevelField(FourCC('Hbh3')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_MISS_HBH4 = ConvertAbilityRealLevelField(FourCC('Hbh4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_HTB1 = ConvertAbilityRealLevelField(FourCC('Htb1')) ---@type abilityreallevelfield
ABILITY_RLF_AOE_DAMAGE = ConvertAbilityRealLevelField(FourCC('Htc1')) ---@type abilityreallevelfield
ABILITY_RLF_SPECIFIC_TARGET_DAMAGE_HTC2 = ConvertAbilityRealLevelField(FourCC('Htc2')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_HTC3 = ConvertAbilityRealLevelField(FourCC('Htc3')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_HTC4 = ConvertAbilityRealLevelField(FourCC('Htc4')) ---@type abilityreallevelfield
ABILITY_RLF_ARMOR_BONUS_HAD1 = ConvertAbilityRealLevelField(FourCC('Had1')) ---@type abilityreallevelfield
ABILITY_RLF_AMOUNT_HEALED_DAMAGED_HHB1 = ConvertAbilityRealLevelField(FourCC('Hhb1')) ---@type abilityreallevelfield
ABILITY_RLF_EXTRA_DAMAGE_HCA1 = ConvertAbilityRealLevelField(FourCC('Hca1')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_FACTOR_HCA2 = ConvertAbilityRealLevelField(FourCC('Hca2')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_FACTOR_HCA3 = ConvertAbilityRealLevelField(FourCC('Hca3')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_INCREASE_PERCENT_OAE1 = ConvertAbilityRealLevelField(FourCC('Oae1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_INCREASE_PERCENT_OAE2 = ConvertAbilityRealLevelField(FourCC('Oae2')) ---@type abilityreallevelfield
ABILITY_RLF_REINCARNATION_DELAY = ConvertAbilityRealLevelField(FourCC('Ore1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_OSH1 = ConvertAbilityRealLevelField(FourCC('Osh1')) ---@type abilityreallevelfield
ABILITY_RLF_MAXIMUM_DAMAGE_OSH2 = ConvertAbilityRealLevelField(FourCC('Osh2')) ---@type abilityreallevelfield
ABILITY_RLF_DISTANCE_OSH3 = ConvertAbilityRealLevelField(FourCC('Osh3')) ---@type abilityreallevelfield
ABILITY_RLF_FINAL_AREA_OSH4 = ConvertAbilityRealLevelField(FourCC('Osh4')) ---@type abilityreallevelfield
ABILITY_RLF_GRAPHIC_DELAY_NFD1 = ConvertAbilityRealLevelField(FourCC('Nfd1')) ---@type abilityreallevelfield
ABILITY_RLF_GRAPHIC_DURATION_NFD2 = ConvertAbilityRealLevelField(FourCC('Nfd2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_NFD3 = ConvertAbilityRealLevelField(FourCC('Nfd3')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_UNIT_DAMAGE_AMS1 = ConvertAbilityRealLevelField(FourCC('Ams1')) ---@type abilityreallevelfield
ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_AMS2 = ConvertAbilityRealLevelField(FourCC('Ams2')) ---@type abilityreallevelfield
ABILITY_RLF_AURA_DURATION = ConvertAbilityRealLevelField(FourCC('Apl1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_APL2 = ConvertAbilityRealLevelField(FourCC('Apl2')) ---@type abilityreallevelfield
ABILITY_RLF_DURATION_OF_PLAGUE_WARD = ConvertAbilityRealLevelField(FourCC('Apl3')) ---@type abilityreallevelfield
ABILITY_RLF_AMOUNT_OF_HIT_POINTS_REGENERATED = ConvertAbilityRealLevelField(FourCC('Oar1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_DAMAGE_INCREASE_AKB1 = ConvertAbilityRealLevelField(FourCC('Akb1')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_LOSS_ADM1 = ConvertAbilityRealLevelField(FourCC('Adm1')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_UNIT_DAMAGE_ADM2 = ConvertAbilityRealLevelField(FourCC('Adm2')) ---@type abilityreallevelfield
ABILITY_RLF_EXPANSION_AMOUNT = ConvertAbilityRealLevelField(FourCC('Bli1')) ---@type abilityreallevelfield
ABILITY_RLF_INTERVAL_DURATION_BGM2 = ConvertAbilityRealLevelField(FourCC('Bgm2')) ---@type abilityreallevelfield
ABILITY_RLF_RADIUS_OF_MINING_RING = ConvertAbilityRealLevelField(FourCC('Bgm4')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_INCREASE_PERCENT_BLO1 = ConvertAbilityRealLevelField(FourCC('Blo1')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_INCREASE_PERCENT_BLO2 = ConvertAbilityRealLevelField(FourCC('Blo2')) ---@type abilityreallevelfield
ABILITY_RLF_SCALING_FACTOR = ConvertAbilityRealLevelField(FourCC('Blo3')) ---@type abilityreallevelfield
ABILITY_RLF_HIT_POINTS_PER_SECOND_CAN1 = ConvertAbilityRealLevelField(FourCC('Can1')) ---@type abilityreallevelfield
ABILITY_RLF_MAX_HIT_POINTS = ConvertAbilityRealLevelField(FourCC('Can2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_DEV2 = ConvertAbilityRealLevelField(FourCC('Dev2')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_UPDATE_FREQUENCY_CHD1 = ConvertAbilityRealLevelField(FourCC('Chd1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_UPDATE_FREQUENCY_CHD2 = ConvertAbilityRealLevelField(FourCC('Chd2')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_UNIT_DAMAGE_CHD3 = ConvertAbilityRealLevelField(FourCC('Chd3')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_CRI1 = ConvertAbilityRealLevelField(FourCC('Cri1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_CRI2 = ConvertAbilityRealLevelField(FourCC('Cri2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_REDUCTION_CRI3 = ConvertAbilityRealLevelField(FourCC('Cri3')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_MISS_CRS = ConvertAbilityRealLevelField(FourCC('Crs1')) ---@type abilityreallevelfield
ABILITY_RLF_FULL_DAMAGE_RADIUS_DDA1 = ConvertAbilityRealLevelField(FourCC('Dda1')) ---@type abilityreallevelfield
ABILITY_RLF_FULL_DAMAGE_AMOUNT_DDA2 = ConvertAbilityRealLevelField(FourCC('Dda2')) ---@type abilityreallevelfield
ABILITY_RLF_PARTIAL_DAMAGE_RADIUS = ConvertAbilityRealLevelField(FourCC('Dda3')) ---@type abilityreallevelfield
ABILITY_RLF_PARTIAL_DAMAGE_AMOUNT = ConvertAbilityRealLevelField(FourCC('Dda4')) ---@type abilityreallevelfield
ABILITY_RLF_BUILDING_DAMAGE_FACTOR_SDS1 = ConvertAbilityRealLevelField(FourCC('Sds1')) ---@type abilityreallevelfield
ABILITY_RLF_MAX_DAMAGE_UCO5 = ConvertAbilityRealLevelField(FourCC('Uco5')) ---@type abilityreallevelfield
ABILITY_RLF_MOVE_SPEED_BONUS_UCO6 = ConvertAbilityRealLevelField(FourCC('Uco6')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_TAKEN_PERCENT_DEF1 = ConvertAbilityRealLevelField(FourCC('Def1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_DEALT_PERCENT_DEF2 = ConvertAbilityRealLevelField(FourCC('Def2')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_FACTOR_DEF3 = ConvertAbilityRealLevelField(FourCC('Def3')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_FACTOR_DEF4 = ConvertAbilityRealLevelField(FourCC('Def4')) ---@type abilityreallevelfield
ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_DEF5 = ConvertAbilityRealLevelField(FourCC('Def5')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_DEFLECT = ConvertAbilityRealLevelField(FourCC('Def6')) ---@type abilityreallevelfield
ABILITY_RLF_DEFLECT_DAMAGE_TAKEN_PIERCING = ConvertAbilityRealLevelField(FourCC('Def7')) ---@type abilityreallevelfield
ABILITY_RLF_DEFLECT_DAMAGE_TAKEN_SPELLS = ConvertAbilityRealLevelField(FourCC('Def8')) ---@type abilityreallevelfield
ABILITY_RLF_RIP_DELAY = ConvertAbilityRealLevelField(FourCC('Eat1')) ---@type abilityreallevelfield
ABILITY_RLF_EAT_DELAY = ConvertAbilityRealLevelField(FourCC('Eat2')) ---@type abilityreallevelfield
ABILITY_RLF_HIT_POINTS_GAINED_EAT3 = ConvertAbilityRealLevelField(FourCC('Eat3')) ---@type abilityreallevelfield
ABILITY_RLF_AIR_UNIT_LOWER_DURATION = ConvertAbilityRealLevelField(FourCC('Ens1')) ---@type abilityreallevelfield
ABILITY_RLF_AIR_UNIT_HEIGHT = ConvertAbilityRealLevelField(FourCC('Ens2')) ---@type abilityreallevelfield
ABILITY_RLF_MELEE_ATTACK_RANGE = ConvertAbilityRealLevelField(FourCC('Ens3')) ---@type abilityreallevelfield
ABILITY_RLF_INTERVAL_DURATION_EGM2 = ConvertAbilityRealLevelField(FourCC('Egm2')) ---@type abilityreallevelfield
ABILITY_RLF_EFFECT_DELAY_FLA2 = ConvertAbilityRealLevelField(FourCC('Fla2')) ---@type abilityreallevelfield
ABILITY_RLF_MINING_DURATION = ConvertAbilityRealLevelField(FourCC('Gld2')) ---@type abilityreallevelfield
ABILITY_RLF_RADIUS_OF_GRAVESTONES = ConvertAbilityRealLevelField(FourCC('Gyd2')) ---@type abilityreallevelfield
ABILITY_RLF_RADIUS_OF_CORPSES = ConvertAbilityRealLevelField(FourCC('Gyd3')) ---@type abilityreallevelfield
ABILITY_RLF_HIT_POINTS_GAINED_HEA1 = ConvertAbilityRealLevelField(FourCC('Hea1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_INCREASE_PERCENT_INF1 = ConvertAbilityRealLevelField(FourCC('Inf1')) ---@type abilityreallevelfield
ABILITY_RLF_AUTOCAST_RANGE = ConvertAbilityRealLevelField(FourCC('Inf3')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_REGEN_RATE = ConvertAbilityRealLevelField(FourCC('Inf4')) ---@type abilityreallevelfield
ABILITY_RLF_GRAPHIC_DELAY_LIT1 = ConvertAbilityRealLevelField(FourCC('Lit1')) ---@type abilityreallevelfield
ABILITY_RLF_GRAPHIC_DURATION_LIT2 = ConvertAbilityRealLevelField(FourCC('Lit2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_LSH1 = ConvertAbilityRealLevelField(FourCC('Lsh1')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_GAINED = ConvertAbilityRealLevelField(FourCC('Mbt1')) ---@type abilityreallevelfield
ABILITY_RLF_HIT_POINTS_GAINED_MBT2 = ConvertAbilityRealLevelField(FourCC('Mbt2')) ---@type abilityreallevelfield
ABILITY_RLF_AUTOCAST_REQUIREMENT = ConvertAbilityRealLevelField(FourCC('Mbt3')) ---@type abilityreallevelfield
ABILITY_RLF_WATER_HEIGHT = ConvertAbilityRealLevelField(FourCC('Mbt4')) ---@type abilityreallevelfield
ABILITY_RLF_ACTIVATION_DELAY_MIN1 = ConvertAbilityRealLevelField(FourCC('Min1')) ---@type abilityreallevelfield
ABILITY_RLF_INVISIBILITY_TRANSITION_TIME = ConvertAbilityRealLevelField(FourCC('Min2')) ---@type abilityreallevelfield
ABILITY_RLF_ACTIVATION_RADIUS = ConvertAbilityRealLevelField(FourCC('Neu1')) ---@type abilityreallevelfield
ABILITY_RLF_AMOUNT_REGENERATED = ConvertAbilityRealLevelField(FourCC('Arm1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_POI1 = ConvertAbilityRealLevelField(FourCC('Poi1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_FACTOR_POI2 = ConvertAbilityRealLevelField(FourCC('Poi2')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_FACTOR_POI3 = ConvertAbilityRealLevelField(FourCC('Poi3')) ---@type abilityreallevelfield
ABILITY_RLF_EXTRA_DAMAGE_POA1 = ConvertAbilityRealLevelField(FourCC('Poa1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_POA2 = ConvertAbilityRealLevelField(FourCC('Poa2')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_FACTOR_POA3 = ConvertAbilityRealLevelField(FourCC('Poa3')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_FACTOR_POA4 = ConvertAbilityRealLevelField(FourCC('Poa4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_AMPLIFICATION = ConvertAbilityRealLevelField(FourCC('Pos2')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_STOMP_PERCENT = ConvertAbilityRealLevelField(FourCC('War1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_DEALT_WAR2 = ConvertAbilityRealLevelField(FourCC('War2')) ---@type abilityreallevelfield
ABILITY_RLF_FULL_DAMAGE_RADIUS_WAR3 = ConvertAbilityRealLevelField(FourCC('War3')) ---@type abilityreallevelfield
ABILITY_RLF_HALF_DAMAGE_RADIUS_WAR4 = ConvertAbilityRealLevelField(FourCC('War4')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_UNIT_DAMAGE_PRG3 = ConvertAbilityRealLevelField(FourCC('Prg3')) ---@type abilityreallevelfield
ABILITY_RLF_UNIT_PAUSE_DURATION = ConvertAbilityRealLevelField(FourCC('Prg4')) ---@type abilityreallevelfield
ABILITY_RLF_HERO_PAUSE_DURATION = ConvertAbilityRealLevelField(FourCC('Prg5')) ---@type abilityreallevelfield
ABILITY_RLF_HIT_POINTS_GAINED_REJ1 = ConvertAbilityRealLevelField(FourCC('Rej1')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_POINTS_GAINED_REJ2 = ConvertAbilityRealLevelField(FourCC('Rej2')) ---@type abilityreallevelfield
ABILITY_RLF_MINIMUM_LIFE_REQUIRED = ConvertAbilityRealLevelField(FourCC('Rpb3')) ---@type abilityreallevelfield
ABILITY_RLF_MINIMUM_MANA_REQUIRED = ConvertAbilityRealLevelField(FourCC('Rpb4')) ---@type abilityreallevelfield
ABILITY_RLF_REPAIR_COST_RATIO = ConvertAbilityRealLevelField(FourCC('Rep1')) ---@type abilityreallevelfield
ABILITY_RLF_REPAIR_TIME_RATIO = ConvertAbilityRealLevelField(FourCC('Rep2')) ---@type abilityreallevelfield
ABILITY_RLF_POWERBUILD_COST = ConvertAbilityRealLevelField(FourCC('Rep3')) ---@type abilityreallevelfield
ABILITY_RLF_POWERBUILD_RATE = ConvertAbilityRealLevelField(FourCC('Rep4')) ---@type abilityreallevelfield
ABILITY_RLF_NAVAL_RANGE_BONUS = ConvertAbilityRealLevelField(FourCC('Rep5')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_INCREASE_PERCENT_ROA1 = ConvertAbilityRealLevelField(FourCC('Roa1')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_REGENERATION_RATE = ConvertAbilityRealLevelField(FourCC('Roa3')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_REGEN = ConvertAbilityRealLevelField(FourCC('Roa4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_INCREASE = ConvertAbilityRealLevelField(FourCC('Nbr1')) ---@type abilityreallevelfield
ABILITY_RLF_SALVAGE_COST_RATIO = ConvertAbilityRealLevelField(FourCC('Sal1')) ---@type abilityreallevelfield
ABILITY_RLF_IN_FLIGHT_SIGHT_RADIUS = ConvertAbilityRealLevelField(FourCC('Esn1')) ---@type abilityreallevelfield
ABILITY_RLF_HOVERING_SIGHT_RADIUS = ConvertAbilityRealLevelField(FourCC('Esn2')) ---@type abilityreallevelfield
ABILITY_RLF_HOVERING_HEIGHT = ConvertAbilityRealLevelField(FourCC('Esn3')) ---@type abilityreallevelfield
ABILITY_RLF_DURATION_OF_OWLS = ConvertAbilityRealLevelField(FourCC('Esn5')) ---@type abilityreallevelfield
ABILITY_RLF_FADE_DURATION = ConvertAbilityRealLevelField(FourCC('Shm1')) ---@type abilityreallevelfield
ABILITY_RLF_DAY_NIGHT_DURATION = ConvertAbilityRealLevelField(FourCC('Shm2')) ---@type abilityreallevelfield
ABILITY_RLF_ACTION_DURATION = ConvertAbilityRealLevelField(FourCC('Shm3')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_FACTOR_SLO1 = ConvertAbilityRealLevelField(FourCC('Slo1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_FACTOR_SLO2 = ConvertAbilityRealLevelField(FourCC('Slo2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_SPO1 = ConvertAbilityRealLevelField(FourCC('Spo1')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_FACTOR_SPO2 = ConvertAbilityRealLevelField(FourCC('Spo2')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_FACTOR_SPO3 = ConvertAbilityRealLevelField(FourCC('Spo3')) ---@type abilityreallevelfield
ABILITY_RLF_ACTIVATION_DELAY_STA1 = ConvertAbilityRealLevelField(FourCC('Sta1')) ---@type abilityreallevelfield
ABILITY_RLF_DETECTION_RADIUS_STA2 = ConvertAbilityRealLevelField(FourCC('Sta2')) ---@type abilityreallevelfield
ABILITY_RLF_DETONATION_RADIUS = ConvertAbilityRealLevelField(FourCC('Sta3')) ---@type abilityreallevelfield
ABILITY_RLF_STUN_DURATION_STA4 = ConvertAbilityRealLevelField(FourCC('Sta4')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_BONUS_PERCENT = ConvertAbilityRealLevelField(FourCC('Uhf1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_UHF2 = ConvertAbilityRealLevelField(FourCC('Uhf2')) ---@type abilityreallevelfield
ABILITY_RLF_LUMBER_PER_INTERVAL = ConvertAbilityRealLevelField(FourCC('Wha1')) ---@type abilityreallevelfield
ABILITY_RLF_ART_ATTACHMENT_HEIGHT = ConvertAbilityRealLevelField(FourCC('Wha3')) ---@type abilityreallevelfield
ABILITY_RLF_TELEPORT_AREA_WIDTH = ConvertAbilityRealLevelField(FourCC('Wrp1')) ---@type abilityreallevelfield
ABILITY_RLF_TELEPORT_AREA_HEIGHT = ConvertAbilityRealLevelField(FourCC('Wrp2')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_STOLEN_PER_ATTACK = ConvertAbilityRealLevelField(FourCC('Ivam')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_IDAM = ConvertAbilityRealLevelField(FourCC('Idam')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_HIT_UNITS_PERCENT = ConvertAbilityRealLevelField(FourCC('Iob2')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_HIT_HEROS_PERCENT = ConvertAbilityRealLevelField(FourCC('Iob3')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_HIT_SUMMONS_PERCENT = ConvertAbilityRealLevelField(FourCC('Iob4')) ---@type abilityreallevelfield
ABILITY_RLF_DELAY_FOR_TARGET_EFFECT = ConvertAbilityRealLevelField(FourCC('Idel')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_DEALT_PERCENT_OF_NORMAL = ConvertAbilityRealLevelField(FourCC('Iild')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_RECEIVED_MULTIPLIER = ConvertAbilityRealLevelField(FourCC('Iilw')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_REGENERATION_BONUS_AS_FRACTION_OF_NORMAL = ConvertAbilityRealLevelField(FourCC('Imrp')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_INCREASE_ISPI = ConvertAbilityRealLevelField(FourCC('Ispi')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_IDPS = ConvertAbilityRealLevelField(FourCC('Idps')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_DAMAGE_INCREASE_CAC1 = ConvertAbilityRealLevelField(FourCC('Cac1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_COR1 = ConvertAbilityRealLevelField(FourCC('Cor1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_INCREASE_ISX1 = ConvertAbilityRealLevelField(FourCC('Isx1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_WRS1 = ConvertAbilityRealLevelField(FourCC('Wrs1')) ---@type abilityreallevelfield
ABILITY_RLF_TERRAIN_DEFORMATION_AMPLITUDE = ConvertAbilityRealLevelField(FourCC('Wrs2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_CTC1 = ConvertAbilityRealLevelField(FourCC('Ctc1')) ---@type abilityreallevelfield
ABILITY_RLF_EXTRA_DAMAGE_TO_TARGET = ConvertAbilityRealLevelField(FourCC('Ctc2')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_CTC3 = ConvertAbilityRealLevelField(FourCC('Ctc3')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_REDUCTION_CTC4 = ConvertAbilityRealLevelField(FourCC('Ctc4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_CTB1 = ConvertAbilityRealLevelField(FourCC('Ctb1')) ---@type abilityreallevelfield
ABILITY_RLF_CASTING_DELAY_SECONDS = ConvertAbilityRealLevelField(FourCC('Uds2')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_LOSS_PER_UNIT_DTN1 = ConvertAbilityRealLevelField(FourCC('Dtn1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_TO_SUMMONED_UNITS_DTN2 = ConvertAbilityRealLevelField(FourCC('Dtn2')) ---@type abilityreallevelfield
ABILITY_RLF_TRANSITION_TIME_SECONDS = ConvertAbilityRealLevelField(FourCC('Ivs1')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_DRAINED_PER_SECOND_NMR1 = ConvertAbilityRealLevelField(FourCC('Nmr1')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_REDUCE_DAMAGE_PERCENT = ConvertAbilityRealLevelField(FourCC('Ssk1')) ---@type abilityreallevelfield
ABILITY_RLF_MINIMUM_DAMAGE = ConvertAbilityRealLevelField(FourCC('Ssk2')) ---@type abilityreallevelfield
ABILITY_RLF_IGNORED_DAMAGE = ConvertAbilityRealLevelField(FourCC('Ssk3')) ---@type abilityreallevelfield
ABILITY_RLF_FULL_DAMAGE_DEALT = ConvertAbilityRealLevelField(FourCC('Hfs1')) ---@type abilityreallevelfield
ABILITY_RLF_FULL_DAMAGE_INTERVAL = ConvertAbilityRealLevelField(FourCC('Hfs2')) ---@type abilityreallevelfield
ABILITY_RLF_HALF_DAMAGE_DEALT = ConvertAbilityRealLevelField(FourCC('Hfs3')) ---@type abilityreallevelfield
ABILITY_RLF_HALF_DAMAGE_INTERVAL = ConvertAbilityRealLevelField(FourCC('Hfs4')) ---@type abilityreallevelfield
ABILITY_RLF_BUILDING_REDUCTION_HFS5 = ConvertAbilityRealLevelField(FourCC('Hfs5')) ---@type abilityreallevelfield
ABILITY_RLF_MAXIMUM_DAMAGE_HFS6 = ConvertAbilityRealLevelField(FourCC('Hfs6')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_PER_HIT_POINT = ConvertAbilityRealLevelField(FourCC('Nms1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_ABSORBED_PERCENT = ConvertAbilityRealLevelField(FourCC('Nms2')) ---@type abilityreallevelfield
ABILITY_RLF_WAVE_DISTANCE = ConvertAbilityRealLevelField(FourCC('Uim1')) ---@type abilityreallevelfield
ABILITY_RLF_WAVE_TIME_SECONDS = ConvertAbilityRealLevelField(FourCC('Uim2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_DEALT_UIM3 = ConvertAbilityRealLevelField(FourCC('Uim3')) ---@type abilityreallevelfield
ABILITY_RLF_AIR_TIME_SECONDS_UIM4 = ConvertAbilityRealLevelField(FourCC('Uim4')) ---@type abilityreallevelfield
ABILITY_RLF_UNIT_RELEASE_INTERVAL_SECONDS = ConvertAbilityRealLevelField(FourCC('Uls2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_RETURN_FACTOR = ConvertAbilityRealLevelField(FourCC('Uls4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_RETURN_THRESHOLD = ConvertAbilityRealLevelField(FourCC('Uls5')) ---@type abilityreallevelfield
ABILITY_RLF_RETURNED_DAMAGE_FACTOR = ConvertAbilityRealLevelField(FourCC('Uts1')) ---@type abilityreallevelfield
ABILITY_RLF_RECEIVED_DAMAGE_FACTOR = ConvertAbilityRealLevelField(FourCC('Uts2')) ---@type abilityreallevelfield
ABILITY_RLF_DEFENSE_BONUS_UTS3 = ConvertAbilityRealLevelField(FourCC('Uts3')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_NBA1 = ConvertAbilityRealLevelField(FourCC('Nba1')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_UNIT_DURATION_SECONDS_NBA3 = ConvertAbilityRealLevelField(FourCC('Nba3')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_PER_SUMMONED_HITPOINT = ConvertAbilityRealLevelField(FourCC('Cmg2')) ---@type abilityreallevelfield
ABILITY_RLF_CHARGE_FOR_CURRENT_LIFE = ConvertAbilityRealLevelField(FourCC('Cmg3')) ---@type abilityreallevelfield
ABILITY_RLF_HIT_POINTS_DRAINED = ConvertAbilityRealLevelField(FourCC('Ndr1')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_POINTS_DRAINED = ConvertAbilityRealLevelField(FourCC('Ndr2')) ---@type abilityreallevelfield
ABILITY_RLF_DRAIN_INTERVAL_SECONDS = ConvertAbilityRealLevelField(FourCC('Ndr3')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_TRANSFERRED_PER_SECOND = ConvertAbilityRealLevelField(FourCC('Ndr4')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_TRANSFERRED_PER_SECOND = ConvertAbilityRealLevelField(FourCC('Ndr5')) ---@type abilityreallevelfield
ABILITY_RLF_BONUS_LIFE_FACTOR = ConvertAbilityRealLevelField(FourCC('Ndr6')) ---@type abilityreallevelfield
ABILITY_RLF_BONUS_LIFE_DECAY = ConvertAbilityRealLevelField(FourCC('Ndr7')) ---@type abilityreallevelfield
ABILITY_RLF_BONUS_MANA_FACTOR = ConvertAbilityRealLevelField(FourCC('Ndr8')) ---@type abilityreallevelfield
ABILITY_RLF_BONUS_MANA_DECAY = ConvertAbilityRealLevelField(FourCC('Ndr9')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_MISS_PERCENT = ConvertAbilityRealLevelField(FourCC('Nsi2')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_MODIFIER = ConvertAbilityRealLevelField(FourCC('Nsi3')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_MODIFIER = ConvertAbilityRealLevelField(FourCC('Nsi4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_TDG1 = ConvertAbilityRealLevelField(FourCC('Tdg1')) ---@type abilityreallevelfield
ABILITY_RLF_MEDIUM_DAMAGE_RADIUS_TDG2 = ConvertAbilityRealLevelField(FourCC('Tdg2')) ---@type abilityreallevelfield
ABILITY_RLF_MEDIUM_DAMAGE_PER_SECOND = ConvertAbilityRealLevelField(FourCC('Tdg3')) ---@type abilityreallevelfield
ABILITY_RLF_SMALL_DAMAGE_RADIUS_TDG4 = ConvertAbilityRealLevelField(FourCC('Tdg4')) ---@type abilityreallevelfield
ABILITY_RLF_SMALL_DAMAGE_PER_SECOND = ConvertAbilityRealLevelField(FourCC('Tdg5')) ---@type abilityreallevelfield
ABILITY_RLF_AIR_TIME_SECONDS_TSP1 = ConvertAbilityRealLevelField(FourCC('Tsp1')) ---@type abilityreallevelfield
ABILITY_RLF_MINIMUM_HIT_INTERVAL_SECONDS = ConvertAbilityRealLevelField(FourCC('Tsp2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_NBF5 = ConvertAbilityRealLevelField(FourCC('Nbf5')) ---@type abilityreallevelfield
ABILITY_RLF_MAXIMUM_RANGE = ConvertAbilityRealLevelField(FourCC('Ebl1')) ---@type abilityreallevelfield
ABILITY_RLF_MINIMUM_RANGE = ConvertAbilityRealLevelField(FourCC('Ebl2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_TARGET_EFK1 = ConvertAbilityRealLevelField(FourCC('Efk1')) ---@type abilityreallevelfield
ABILITY_RLF_MAXIMUM_TOTAL_DAMAGE = ConvertAbilityRealLevelField(FourCC('Efk2')) ---@type abilityreallevelfield
ABILITY_RLF_MAXIMUM_SPEED_ADJUSTMENT = ConvertAbilityRealLevelField(FourCC('Efk4')) ---@type abilityreallevelfield
ABILITY_RLF_DECAYING_DAMAGE = ConvertAbilityRealLevelField(FourCC('Esh1')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_FACTOR_ESH2 = ConvertAbilityRealLevelField(FourCC('Esh2')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_FACTOR_ESH3 = ConvertAbilityRealLevelField(FourCC('Esh3')) ---@type abilityreallevelfield
ABILITY_RLF_DECAY_POWER = ConvertAbilityRealLevelField(FourCC('Esh4')) ---@type abilityreallevelfield
ABILITY_RLF_INITIAL_DAMAGE_ESH5 = ConvertAbilityRealLevelField(FourCC('Esh5')) ---@type abilityreallevelfield
ABILITY_RLF_MAXIMUM_LIFE_ABSORBED = ConvertAbilityRealLevelField(FourCC('abs1')) ---@type abilityreallevelfield
ABILITY_RLF_MAXIMUM_MANA_ABSORBED = ConvertAbilityRealLevelField(FourCC('abs2')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_INCREASE_BSK1 = ConvertAbilityRealLevelField(FourCC('bsk1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_INCREASE_BSK2 = ConvertAbilityRealLevelField(FourCC('bsk2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_TAKEN_INCREASE = ConvertAbilityRealLevelField(FourCC('bsk3')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_PER_UNIT = ConvertAbilityRealLevelField(FourCC('dvm1')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_PER_UNIT = ConvertAbilityRealLevelField(FourCC('dvm2')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_PER_BUFF = ConvertAbilityRealLevelField(FourCC('dvm3')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_PER_BUFF = ConvertAbilityRealLevelField(FourCC('dvm4')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_UNIT_DAMAGE_DVM5 = ConvertAbilityRealLevelField(FourCC('dvm5')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_FAK1 = ConvertAbilityRealLevelField(FourCC('fak1')) ---@type abilityreallevelfield
ABILITY_RLF_MEDIUM_DAMAGE_FACTOR_FAK2 = ConvertAbilityRealLevelField(FourCC('fak2')) ---@type abilityreallevelfield
ABILITY_RLF_SMALL_DAMAGE_FACTOR_FAK3 = ConvertAbilityRealLevelField(FourCC('fak3')) ---@type abilityreallevelfield
ABILITY_RLF_FULL_DAMAGE_RADIUS_FAK4 = ConvertAbilityRealLevelField(FourCC('fak4')) ---@type abilityreallevelfield
ABILITY_RLF_HALF_DAMAGE_RADIUS_FAK5 = ConvertAbilityRealLevelField(FourCC('fak5')) ---@type abilityreallevelfield
ABILITY_RLF_EXTRA_DAMAGE_PER_SECOND = ConvertAbilityRealLevelField(FourCC('liq1')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_LIQ2 = ConvertAbilityRealLevelField(FourCC('liq2')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_REDUCTION_LIQ3 = ConvertAbilityRealLevelField(FourCC('liq3')) ---@type abilityreallevelfield
ABILITY_RLF_MAGIC_DAMAGE_FACTOR = ConvertAbilityRealLevelField(FourCC('mim1')) ---@type abilityreallevelfield
ABILITY_RLF_UNIT_DAMAGE_PER_MANA_POINT = ConvertAbilityRealLevelField(FourCC('mfl1')) ---@type abilityreallevelfield
ABILITY_RLF_HERO_DAMAGE_PER_MANA_POINT = ConvertAbilityRealLevelField(FourCC('mfl2')) ---@type abilityreallevelfield
ABILITY_RLF_UNIT_MAXIMUM_DAMAGE = ConvertAbilityRealLevelField(FourCC('mfl3')) ---@type abilityreallevelfield
ABILITY_RLF_HERO_MAXIMUM_DAMAGE = ConvertAbilityRealLevelField(FourCC('mfl4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_COOLDOWN = ConvertAbilityRealLevelField(FourCC('mfl5')) ---@type abilityreallevelfield
ABILITY_RLF_DISTRIBUTED_DAMAGE_FACTOR_SPL1 = ConvertAbilityRealLevelField(FourCC('spl1')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_REGENERATED = ConvertAbilityRealLevelField(FourCC('irl1')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_REGENERATED = ConvertAbilityRealLevelField(FourCC('irl2')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_LOSS_PER_UNIT_IDC1 = ConvertAbilityRealLevelField(FourCC('idc1')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_UNIT_DAMAGE_IDC2 = ConvertAbilityRealLevelField(FourCC('idc2')) ---@type abilityreallevelfield
ABILITY_RLF_ACTIVATION_DELAY_IMO2 = ConvertAbilityRealLevelField(FourCC('imo2')) ---@type abilityreallevelfield
ABILITY_RLF_LURE_INTERVAL_SECONDS = ConvertAbilityRealLevelField(FourCC('imo3')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_ISR1 = ConvertAbilityRealLevelField(FourCC('isr1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_REDUCTION_ISR2 = ConvertAbilityRealLevelField(FourCC('isr2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_IPV1 = ConvertAbilityRealLevelField(FourCC('ipv1')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_STEAL_AMOUNT = ConvertAbilityRealLevelField(FourCC('ipv2')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_RESTORED_FACTOR = ConvertAbilityRealLevelField(FourCC('ast1')) ---@type abilityreallevelfield
ABILITY_RLF_MANA_RESTORED_FACTOR = ConvertAbilityRealLevelField(FourCC('ast2')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACH_DELAY = ConvertAbilityRealLevelField(FourCC('gra1')) ---@type abilityreallevelfield
ABILITY_RLF_REMOVE_DELAY = ConvertAbilityRealLevelField(FourCC('gra2')) ---@type abilityreallevelfield
ABILITY_RLF_HERO_REGENERATION_DELAY = ConvertAbilityRealLevelField(FourCC('Nsa2')) ---@type abilityreallevelfield
ABILITY_RLF_UNIT_REGENERATION_DELAY = ConvertAbilityRealLevelField(FourCC('Nsa3')) ---@type abilityreallevelfield
ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_NSA4 = ConvertAbilityRealLevelField(FourCC('Nsa4')) ---@type abilityreallevelfield
ABILITY_RLF_HIT_POINTS_PER_SECOND_NSA5 = ConvertAbilityRealLevelField(FourCC('Nsa5')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_TO_SUMMONED_UNITS_IXS1 = ConvertAbilityRealLevelField(FourCC('Ixs1')) ---@type abilityreallevelfield
ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_IXS2 = ConvertAbilityRealLevelField(FourCC('Ixs2')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_UNIT_DURATION = ConvertAbilityRealLevelField(FourCC('Npa6')) ---@type abilityreallevelfield
ABILITY_RLF_SHIELD_COOLDOWN_TIME = ConvertAbilityRealLevelField(FourCC('Nse1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_NDO1 = ConvertAbilityRealLevelField(FourCC('Ndo1')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_UNIT_DURATION_SECONDS_NDO3 = ConvertAbilityRealLevelField(FourCC('Ndo3')) ---@type abilityreallevelfield
ABILITY_RLF_MEDIUM_DAMAGE_RADIUS_FLK1 = ConvertAbilityRealLevelField(FourCC('flk1')) ---@type abilityreallevelfield
ABILITY_RLF_SMALL_DAMAGE_RADIUS_FLK2 = ConvertAbilityRealLevelField(FourCC('flk2')) ---@type abilityreallevelfield
ABILITY_RLF_FULL_DAMAGE_AMOUNT_FLK3 = ConvertAbilityRealLevelField(FourCC('flk3')) ---@type abilityreallevelfield
ABILITY_RLF_MEDIUM_DAMAGE_AMOUNT = ConvertAbilityRealLevelField(FourCC('flk4')) ---@type abilityreallevelfield
ABILITY_RLF_SMALL_DAMAGE_AMOUNT = ConvertAbilityRealLevelField(FourCC('flk5')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_HBN1 = ConvertAbilityRealLevelField(FourCC('Hbn1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_HBN2 = ConvertAbilityRealLevelField(FourCC('Hbn2')) ---@type abilityreallevelfield
ABILITY_RLF_MAX_MANA_DRAINED_UNITS = ConvertAbilityRealLevelField(FourCC('fbk1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_RATIO_UNITS_PERCENT = ConvertAbilityRealLevelField(FourCC('fbk2')) ---@type abilityreallevelfield
ABILITY_RLF_MAX_MANA_DRAINED_HEROS = ConvertAbilityRealLevelField(FourCC('fbk3')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_RATIO_HEROS_PERCENT = ConvertAbilityRealLevelField(FourCC('fbk4')) ---@type abilityreallevelfield
ABILITY_RLF_SUMMONED_DAMAGE = ConvertAbilityRealLevelField(FourCC('fbk5')) ---@type abilityreallevelfield
ABILITY_RLF_DISTRIBUTED_DAMAGE_FACTOR_NCA1 = ConvertAbilityRealLevelField(FourCC('nca1')) ---@type abilityreallevelfield
ABILITY_RLF_INITIAL_DAMAGE_PXF1 = ConvertAbilityRealLevelField(FourCC('pxf1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_PXF2 = ConvertAbilityRealLevelField(FourCC('pxf2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PER_SECOND_MLS1 = ConvertAbilityRealLevelField(FourCC('mls1')) ---@type abilityreallevelfield
ABILITY_RLF_BEAST_COLLISION_RADIUS = ConvertAbilityRealLevelField(FourCC('Nst2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_AMOUNT_NST3 = ConvertAbilityRealLevelField(FourCC('Nst3')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_RADIUS = ConvertAbilityRealLevelField(FourCC('Nst4')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_DELAY = ConvertAbilityRealLevelField(FourCC('Nst5')) ---@type abilityreallevelfield
ABILITY_RLF_FOLLOW_THROUGH_TIME = ConvertAbilityRealLevelField(FourCC('Ncl1')) ---@type abilityreallevelfield
ABILITY_RLF_ART_DURATION = ConvertAbilityRealLevelField(FourCC('Ncl4')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_NAB1 = ConvertAbilityRealLevelField(FourCC('Nab1')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_NAB2 = ConvertAbilityRealLevelField(FourCC('Nab2')) ---@type abilityreallevelfield
ABILITY_RLF_PRIMARY_DAMAGE = ConvertAbilityRealLevelField(FourCC('Nab4')) ---@type abilityreallevelfield
ABILITY_RLF_SECONDARY_DAMAGE = ConvertAbilityRealLevelField(FourCC('Nab5')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_INTERVAL_NAB6 = ConvertAbilityRealLevelField(FourCC('Nab6')) ---@type abilityreallevelfield
ABILITY_RLF_GOLD_COST_FACTOR = ConvertAbilityRealLevelField(FourCC('Ntm1')) ---@type abilityreallevelfield
ABILITY_RLF_LUMBER_COST_FACTOR = ConvertAbilityRealLevelField(FourCC('Ntm2')) ---@type abilityreallevelfield
ABILITY_RLF_MOVE_SPEED_BONUS_NEG1 = ConvertAbilityRealLevelField(FourCC('Neg1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_BONUS_NEG2 = ConvertAbilityRealLevelField(FourCC('Neg2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_AMOUNT_NCS1 = ConvertAbilityRealLevelField(FourCC('Ncs1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_INTERVAL_NCS2 = ConvertAbilityRealLevelField(FourCC('Ncs2')) ---@type abilityreallevelfield
ABILITY_RLF_MAX_DAMAGE_NCS4 = ConvertAbilityRealLevelField(FourCC('Ncs4')) ---@type abilityreallevelfield
ABILITY_RLF_BUILDING_DAMAGE_FACTOR_NCS5 = ConvertAbilityRealLevelField(FourCC('Ncs5')) ---@type abilityreallevelfield
ABILITY_RLF_EFFECT_DURATION = ConvertAbilityRealLevelField(FourCC('Ncs6')) ---@type abilityreallevelfield
ABILITY_RLF_SPAWN_INTERVAL_NSY1 = ConvertAbilityRealLevelField(FourCC('Nsy1')) ---@type abilityreallevelfield
ABILITY_RLF_SPAWN_UNIT_DURATION = ConvertAbilityRealLevelField(FourCC('Nsy3')) ---@type abilityreallevelfield
ABILITY_RLF_SPAWN_UNIT_OFFSET = ConvertAbilityRealLevelField(FourCC('Nsy4')) ---@type abilityreallevelfield
ABILITY_RLF_LEASH_RANGE_NSY5 = ConvertAbilityRealLevelField(FourCC('Nsy5')) ---@type abilityreallevelfield
ABILITY_RLF_SPAWN_INTERVAL_NFY1 = ConvertAbilityRealLevelField(FourCC('Nfy1')) ---@type abilityreallevelfield
ABILITY_RLF_LEASH_RANGE_NFY2 = ConvertAbilityRealLevelField(FourCC('Nfy2')) ---@type abilityreallevelfield
ABILITY_RLF_CHANCE_TO_DEMOLISH = ConvertAbilityRealLevelField(FourCC('Nde1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_MULTIPLIER_BUILDINGS = ConvertAbilityRealLevelField(FourCC('Nde2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_MULTIPLIER_UNITS = ConvertAbilityRealLevelField(FourCC('Nde3')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_MULTIPLIER_HEROES = ConvertAbilityRealLevelField(FourCC('Nde4')) ---@type abilityreallevelfield
ABILITY_RLF_BONUS_DAMAGE_MULTIPLIER = ConvertAbilityRealLevelField(FourCC('Nic1')) ---@type abilityreallevelfield
ABILITY_RLF_DEATH_DAMAGE_FULL_AMOUNT = ConvertAbilityRealLevelField(FourCC('Nic2')) ---@type abilityreallevelfield
ABILITY_RLF_DEATH_DAMAGE_FULL_AREA = ConvertAbilityRealLevelField(FourCC('Nic3')) ---@type abilityreallevelfield
ABILITY_RLF_DEATH_DAMAGE_HALF_AMOUNT = ConvertAbilityRealLevelField(FourCC('Nic4')) ---@type abilityreallevelfield
ABILITY_RLF_DEATH_DAMAGE_HALF_AREA = ConvertAbilityRealLevelField(FourCC('Nic5')) ---@type abilityreallevelfield
ABILITY_RLF_DEATH_DAMAGE_DELAY = ConvertAbilityRealLevelField(FourCC('Nic6')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_AMOUNT_NSO1 = ConvertAbilityRealLevelField(FourCC('Nso1')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PERIOD = ConvertAbilityRealLevelField(FourCC('Nso2')) ---@type abilityreallevelfield
ABILITY_RLF_DAMAGE_PENALTY = ConvertAbilityRealLevelField(FourCC('Nso3')) ---@type abilityreallevelfield
ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_NSO4 = ConvertAbilityRealLevelField(FourCC('Nso4')) ---@type abilityreallevelfield
ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_NSO5 = ConvertAbilityRealLevelField(FourCC('Nso5')) ---@type abilityreallevelfield
ABILITY_RLF_SPLIT_DELAY = ConvertAbilityRealLevelField(FourCC('Nlm2')) ---@type abilityreallevelfield
ABILITY_RLF_MAX_HITPOINT_FACTOR = ConvertAbilityRealLevelField(FourCC('Nlm4')) ---@type abilityreallevelfield
ABILITY_RLF_LIFE_DURATION_SPLIT_BONUS = ConvertAbilityRealLevelField(FourCC('Nlm5')) ---@type abilityreallevelfield
ABILITY_RLF_WAVE_INTERVAL = ConvertAbilityRealLevelField(FourCC('Nvc3')) ---@type abilityreallevelfield
ABILITY_RLF_BUILDING_DAMAGE_FACTOR_NVC4 = ConvertAbilityRealLevelField(FourCC('Nvc4')) ---@type abilityreallevelfield
ABILITY_RLF_FULL_DAMAGE_AMOUNT_NVC5 = ConvertAbilityRealLevelField(FourCC('Nvc5')) ---@type abilityreallevelfield
ABILITY_RLF_HALF_DAMAGE_FACTOR = ConvertAbilityRealLevelField(FourCC('Nvc6')) ---@type abilityreallevelfield
ABILITY_RLF_INTERVAL_BETWEEN_PULSES = ConvertAbilityRealLevelField(FourCC('Tau5')) ---@type abilityreallevelfield
---@alias abilityRealLevelField abilityreallevelfield
---| `ABILITY_RLF_CASTING_TIME` # 'acas'
---| `ABILITY_RLF_DURATION_NORMAL` # 'adur'
---| `ABILITY_RLF_DURATION_HERO` # 'ahdu'
---| `ABILITY_RLF_COOLDOWN` # 'acdn'
---| `ABILITY_RLF_AREA_OF_EFFECT` # 'aare'
---| `ABILITY_RLF_CAST_RANGE` # 'aran'
---| `ABILITY_RLF_DAMAGE_HBZ2` # 'Hbz2'
---| `ABILITY_RLF_BUILDING_REDUCTION_HBZ4` # 'Hbz4'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_HBZ5` # 'Hbz5'
---| `ABILITY_RLF_MAXIMUM_DAMAGE_PER_WAVE` # 'Hbz6'
---| `ABILITY_RLF_MANA_REGENERATION_INCREASE` # 'Hab1'
---| `ABILITY_RLF_CASTING_DELAY` # 'Hmt2'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_OWW1` # 'Oww1'
---| `ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_OWW2` # 'Oww2'
---| `ABILITY_RLF_CHANCE_TO_CRITICAL_STRIKE` # 'Ocr1'
---| `ABILITY_RLF_DAMAGE_MULTIPLIER_OCR2` # 'Ocr2'
---| `ABILITY_RLF_DAMAGE_BONUS_OCR3` # 'Ocr3'
---| `ABILITY_RLF_CHANCE_TO_EVADE_OCR4` # 'Ocr4'
---| `ABILITY_RLF_DAMAGE_DEALT_PERCENT_OMI2` # 'Omi2'
---| `ABILITY_RLF_DAMAGE_TAKEN_PERCENT_OMI3` # 'Omi3'
---| `ABILITY_RLF_ANIMATION_DELAY` # 'Omi4'
---| `ABILITY_RLF_TRANSITION_TIME` # 'Owk1'
---| `ABILITY_RLF_MOVEMENT_SPEED_INCREASE_PERCENT_OWK2` # 'Owk2'
---| `ABILITY_RLF_BACKSTAB_DAMAGE` # 'Owk3'
---| `ABILITY_RLF_AMOUNT_HEALED_DAMAGED_UDC1` # 'Udc1'
---| `ABILITY_RLF_LIFE_CONVERTED_TO_MANA` # 'Udp1'
---| `ABILITY_RLF_LIFE_CONVERTED_TO_LIFE` # 'Udp2'
---| `ABILITY_RLF_MOVEMENT_SPEED_INCREASE_PERCENT_UAU1` # 'Uau1'
---| `ABILITY_RLF_LIFE_REGENERATION_INCREASE_PERCENT` # 'Uau2'
---| `ABILITY_RLF_CHANCE_TO_EVADE_EEV1` # 'Eev1'
---| `ABILITY_RLF_DAMAGE_PER_INTERVAL` # 'Eim1'
---| `ABILITY_RLF_MANA_DRAINED_PER_SECOND_EIM2` # 'Eim2'
---| `ABILITY_RLF_BUFFER_MANA_REQUIRED` # 'Eim3'
---| `ABILITY_RLF_MAX_MANA_DRAINED` # 'Emb1'
---| `ABILITY_RLF_BOLT_DELAY` # 'Emb2'
---| `ABILITY_RLF_BOLT_LIFETIME` # 'Emb3'
---| `ABILITY_RLF_ALTITUDE_ADJUSTMENT_DURATION` # 'Eme3'
---| `ABILITY_RLF_LANDING_DELAY_TIME` # 'Eme4'
---| `ABILITY_RLF_ALTERNATE_FORM_HIT_POINT_BONUS` # 'Eme5'
---| `ABILITY_RLF_MOVE_SPEED_BONUS_INFO_PANEL_ONLY` # 'Ncr5'
---| `ABILITY_RLF_ATTACK_SPEED_BONUS_INFO_PANEL_ONLY` # 'Ncr6'
---| `ABILITY_RLF_LIFE_REGENERATION_RATE_PER_SECOND` # 'ave5'
---| `ABILITY_RLF_STUN_DURATION_USL1` # 'Usl1'
---| `ABILITY_RLF_ATTACK_DAMAGE_STOLEN_PERCENT` # 'Uav1'
---| `ABILITY_RLF_DAMAGE_UCS1` # 'Ucs1'
---| `ABILITY_RLF_MAX_DAMAGE_UCS2` # 'Ucs2'
---| `ABILITY_RLF_DISTANCE_UCS3` # 'Ucs3'
---| `ABILITY_RLF_FINAL_AREA_UCS4` # 'Ucs4'
---| `ABILITY_RLF_DAMAGE_UIN1` # 'Uin1'
---| `ABILITY_RLF_DURATION` # 'Uin2'
---| `ABILITY_RLF_IMPACT_DELAY` # 'Uin3'
---| `ABILITY_RLF_DAMAGE_PER_TARGET_OCL1` # 'Ocl1'
---| `ABILITY_RLF_DAMAGE_REDUCTION_PER_TARGET` # 'Ocl3'
---| `ABILITY_RLF_EFFECT_DELAY_OEQ1` # 'Oeq1'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_TO_BUILDINGS` # 'Oeq2'
---| `ABILITY_RLF_UNITS_SLOWED_PERCENT` # 'Oeq3'
---| `ABILITY_RLF_FINAL_AREA_OEQ4` # 'Oeq4'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_EER1` # 'Eer1'
---| `ABILITY_RLF_DAMAGE_DEALT_TO_ATTACKERS` # 'Eah1'
---| `ABILITY_RLF_LIFE_HEALED` # 'Etq1'
---| `ABILITY_RLF_HEAL_INTERVAL` # 'Etq2'
---| `ABILITY_RLF_BUILDING_REDUCTION_ETQ3` # 'Etq3'
---| `ABILITY_RLF_INITIAL_IMMUNITY_DURATION` # 'Etq4'
---| `ABILITY_RLF_MAX_LIFE_DRAINED_PER_SECOND_PERCENT` # 'Udd1'
---| `ABILITY_RLF_BUILDING_REDUCTION_UDD2` # 'Udd2'
---| `ABILITY_RLF_ARMOR_DURATION` # 'Ufa1'
---| `ABILITY_RLF_ARMOR_BONUS_UFA2` # 'Ufa2'
---| `ABILITY_RLF_AREA_OF_EFFECT_DAMAGE` # 'Ufn1'
---| `ABILITY_RLF_SPECIFIC_TARGET_DAMAGE_UFN2` # 'Ufn2'
---| `ABILITY_RLF_DAMAGE_BONUS_HFA1` # 'Hfa1'
---| `ABILITY_RLF_DAMAGE_DEALT_ESF1` # 'Esf1'
---| `ABILITY_RLF_DAMAGE_INTERVAL_ESF2` # 'Esf2'
---| `ABILITY_RLF_BUILDING_REDUCTION_ESF3` # 'Esf3'
---| `ABILITY_RLF_DAMAGE_BONUS_PERCENT` # 'Ear1'
---| `ABILITY_RLF_DEFENSE_BONUS_HAV1` # 'Hav1'
---| `ABILITY_RLF_HIT_POINT_BONUS` # 'Hav2'
---| `ABILITY_RLF_DAMAGE_BONUS_HAV3` # 'Hav3'
---| `ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_HAV4` # 'Hav4'
---| `ABILITY_RLF_CHANCE_TO_BASH` # 'Hbh1'
---| `ABILITY_RLF_DAMAGE_MULTIPLIER_HBH2` # 'Hbh2'
---| `ABILITY_RLF_DAMAGE_BONUS_HBH3` # 'Hbh3'
---| `ABILITY_RLF_CHANCE_TO_MISS_HBH4` # 'Hbh4'
---| `ABILITY_RLF_DAMAGE_HTB1` # 'Htb1'
---| `ABILITY_RLF_AOE_DAMAGE` # 'Htc1'
---| `ABILITY_RLF_SPECIFIC_TARGET_DAMAGE_HTC2` # 'Htc2'
---| `ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_HTC3` # 'Htc3'
---| `ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_HTC4` # 'Htc4'
---| `ABILITY_RLF_ARMOR_BONUS_HAD1` # 'Had1'
---| `ABILITY_RLF_AMOUNT_HEALED_DAMAGED_HHB1` # 'Hhb1'
---| `ABILITY_RLF_EXTRA_DAMAGE_HCA1` # 'Hca1'
---| `ABILITY_RLF_MOVEMENT_SPEED_FACTOR_HCA2` # 'Hca2'
---| `ABILITY_RLF_ATTACK_SPEED_FACTOR_HCA3` # 'Hca3'
---| `ABILITY_RLF_MOVEMENT_SPEED_INCREASE_PERCENT_OAE1` # 'Oae1'
---| `ABILITY_RLF_ATTACK_SPEED_INCREASE_PERCENT_OAE2` # 'Oae2'
---| `ABILITY_RLF_REINCARNATION_DELAY` # 'Ore1'
---| `ABILITY_RLF_DAMAGE_OSH1` # 'Osh1'
---| `ABILITY_RLF_MAXIMUM_DAMAGE_OSH2` # 'Osh2'
---| `ABILITY_RLF_DISTANCE_OSH3` # 'Osh3'
---| `ABILITY_RLF_FINAL_AREA_OSH4` # 'Osh4'
---| `ABILITY_RLF_GRAPHIC_DELAY_NFD1` # 'Nfd1'
---| `ABILITY_RLF_GRAPHIC_DURATION_NFD2` # 'Nfd2'
---| `ABILITY_RLF_DAMAGE_NFD3` # 'Nfd3'
---| `ABILITY_RLF_SUMMONED_UNIT_DAMAGE_AMS1` # 'Ams1'
---| `ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_AMS2` # 'Ams2'
---| `ABILITY_RLF_AURA_DURATION` # 'Apl1'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_APL2` # 'Apl2'
---| `ABILITY_RLF_DURATION_OF_PLAGUE_WARD` # 'Apl3'
---| `ABILITY_RLF_AMOUNT_OF_HIT_POINTS_REGENERATED` # 'Oar1'
---| `ABILITY_RLF_ATTACK_DAMAGE_INCREASE_AKB1` # 'Akb1'
---| `ABILITY_RLF_MANA_LOSS_ADM1` # 'Adm1'
---| `ABILITY_RLF_SUMMONED_UNIT_DAMAGE_ADM2` # 'Adm2'
---| `ABILITY_RLF_EXPANSION_AMOUNT` # 'Bli1'
---| `ABILITY_RLF_INTERVAL_DURATION_BGM2` # 'Bgm2'
---| `ABILITY_RLF_RADIUS_OF_MINING_RING` # 'Bgm4'
---| `ABILITY_RLF_ATTACK_SPEED_INCREASE_PERCENT_BLO1` # 'Blo1'
---| `ABILITY_RLF_MOVEMENT_SPEED_INCREASE_PERCENT_BLO2` # 'Blo2'
---| `ABILITY_RLF_SCALING_FACTOR` # 'Blo3'
---| `ABILITY_RLF_HIT_POINTS_PER_SECOND_CAN1` # 'Can1'
---| `ABILITY_RLF_MAX_HIT_POINTS` # 'Can2'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_DEV2` # 'Dev2'
---| `ABILITY_RLF_MOVEMENT_UPDATE_FREQUENCY_CHD1` # 'Chd1'
---| `ABILITY_RLF_ATTACK_UPDATE_FREQUENCY_CHD2` # 'Chd2'
---| `ABILITY_RLF_SUMMONED_UNIT_DAMAGE_CHD3` # 'Chd3'
---| `ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_CRI1` # 'Cri1'
---| `ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_CRI2` # 'Cri2'
---| `ABILITY_RLF_DAMAGE_REDUCTION_CRI3` # 'Cri3'
---| `ABILITY_RLF_CHANCE_TO_MISS_CRS` # 'Crs1'
---| `ABILITY_RLF_FULL_DAMAGE_RADIUS_DDA1` # 'Dda1'
---| `ABILITY_RLF_FULL_DAMAGE_AMOUNT_DDA2` # 'Dda2'
---| `ABILITY_RLF_PARTIAL_DAMAGE_RADIUS` # 'Dda3'
---| `ABILITY_RLF_PARTIAL_DAMAGE_AMOUNT` # 'Dda4'
---| `ABILITY_RLF_BUILDING_DAMAGE_FACTOR_SDS1` # 'Sds1'
---| `ABILITY_RLF_MAX_DAMAGE_UCO5` # 'Uco5'
---| `ABILITY_RLF_MOVE_SPEED_BONUS_UCO6` # 'Uco6'
---| `ABILITY_RLF_DAMAGE_TAKEN_PERCENT_DEF1` # 'Def1'
---| `ABILITY_RLF_DAMAGE_DEALT_PERCENT_DEF2` # 'Def2'
---| `ABILITY_RLF_MOVEMENT_SPEED_FACTOR_DEF3` # 'Def3'
---| `ABILITY_RLF_ATTACK_SPEED_FACTOR_DEF4` # 'Def4'
---| `ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_DEF5` # 'Def5'
---| `ABILITY_RLF_CHANCE_TO_DEFLECT` # 'Def6'
---| `ABILITY_RLF_DEFLECT_DAMAGE_TAKEN_PIERCING` # 'Def7'
---| `ABILITY_RLF_DEFLECT_DAMAGE_TAKEN_SPELLS` # 'Def8'
---| `ABILITY_RLF_RIP_DELAY` # 'Eat1'
---| `ABILITY_RLF_EAT_DELAY` # 'Eat2'
---| `ABILITY_RLF_HIT_POINTS_GAINED_EAT3` # 'Eat3'
---| `ABILITY_RLF_AIR_UNIT_LOWER_DURATION` # 'Ens1'
---| `ABILITY_RLF_AIR_UNIT_HEIGHT` # 'Ens2'
---| `ABILITY_RLF_MELEE_ATTACK_RANGE` # 'Ens3'
---| `ABILITY_RLF_INTERVAL_DURATION_EGM2` # 'Egm2'
---| `ABILITY_RLF_EFFECT_DELAY_FLA2` # 'Fla2'
---| `ABILITY_RLF_MINING_DURATION` # 'Gld2'
---| `ABILITY_RLF_RADIUS_OF_GRAVESTONES` # 'Gyd2'
---| `ABILITY_RLF_RADIUS_OF_CORPSES` # 'Gyd3'
---| `ABILITY_RLF_HIT_POINTS_GAINED_HEA1` # 'Hea1'
---| `ABILITY_RLF_DAMAGE_INCREASE_PERCENT_INF1` # 'Inf1'
---| `ABILITY_RLF_AUTOCAST_RANGE` # 'Inf3'
---| `ABILITY_RLF_LIFE_REGEN_RATE` # 'Inf4'
---| `ABILITY_RLF_GRAPHIC_DELAY_LIT1` # 'Lit1'
---| `ABILITY_RLF_GRAPHIC_DURATION_LIT2` # 'Lit2'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_LSH1` # 'Lsh1'
---| `ABILITY_RLF_MANA_GAINED` # 'Mbt1'
---| `ABILITY_RLF_HIT_POINTS_GAINED_MBT2` # 'Mbt2'
---| `ABILITY_RLF_AUTOCAST_REQUIREMENT` # 'Mbt3'
---| `ABILITY_RLF_WATER_HEIGHT` # 'Mbt4'
---| `ABILITY_RLF_ACTIVATION_DELAY_MIN1` # 'Min1'
---| `ABILITY_RLF_INVISIBILITY_TRANSITION_TIME` # 'Min2'
---| `ABILITY_RLF_ACTIVATION_RADIUS` # 'Neu1'
---| `ABILITY_RLF_AMOUNT_REGENERATED` # 'Arm1'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_POI1` # 'Poi1'
---| `ABILITY_RLF_ATTACK_SPEED_FACTOR_POI2` # 'Poi2'
---| `ABILITY_RLF_MOVEMENT_SPEED_FACTOR_POI3` # 'Poi3'
---| `ABILITY_RLF_EXTRA_DAMAGE_POA1` # 'Poa1'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_POA2` # 'Poa2'
---| `ABILITY_RLF_ATTACK_SPEED_FACTOR_POA3` # 'Poa3'
---| `ABILITY_RLF_MOVEMENT_SPEED_FACTOR_POA4` # 'Poa4'
---| `ABILITY_RLF_DAMAGE_AMPLIFICATION` # 'Pos2'
---| `ABILITY_RLF_CHANCE_TO_STOMP_PERCENT` # 'War1'
---| `ABILITY_RLF_DAMAGE_DEALT_WAR2` # 'War2'
---| `ABILITY_RLF_FULL_DAMAGE_RADIUS_WAR3` # 'War3'
---| `ABILITY_RLF_HALF_DAMAGE_RADIUS_WAR4` # 'War4'
---| `ABILITY_RLF_SUMMONED_UNIT_DAMAGE_PRG3` # 'Prg3'
---| `ABILITY_RLF_UNIT_PAUSE_DURATION` # 'Prg4'
---| `ABILITY_RLF_HERO_PAUSE_DURATION` # 'Prg5'
---| `ABILITY_RLF_HIT_POINTS_GAINED_REJ1` # 'Rej1'
---| `ABILITY_RLF_MANA_POINTS_GAINED_REJ2` # 'Rej2'
---| `ABILITY_RLF_MINIMUM_LIFE_REQUIRED` # 'Rpb3'
---| `ABILITY_RLF_MINIMUM_MANA_REQUIRED` # 'Rpb4'
---| `ABILITY_RLF_REPAIR_COST_RATIO` # 'Rep1'
---| `ABILITY_RLF_REPAIR_TIME_RATIO` # 'Rep2'
---| `ABILITY_RLF_POWERBUILD_COST` # 'Rep3'
---| `ABILITY_RLF_POWERBUILD_RATE` # 'Rep4'
---| `ABILITY_RLF_NAVAL_RANGE_BONUS` # 'Rep5'
---| `ABILITY_RLF_DAMAGE_INCREASE_PERCENT_ROA1` # 'Roa1'
---| `ABILITY_RLF_LIFE_REGENERATION_RATE` # 'Roa3'
---| `ABILITY_RLF_MANA_REGEN` # 'Roa4'
---| `ABILITY_RLF_DAMAGE_INCREASE` # 'Nbr1'
---| `ABILITY_RLF_SALVAGE_COST_RATIO` # 'Sal1'
---| `ABILITY_RLF_IN_FLIGHT_SIGHT_RADIUS` # 'Esn1'
---| `ABILITY_RLF_HOVERING_SIGHT_RADIUS` # 'Esn2'
---| `ABILITY_RLF_HOVERING_HEIGHT` # 'Esn3'
---| `ABILITY_RLF_DURATION_OF_OWLS` # 'Esn5'
---| `ABILITY_RLF_FADE_DURATION` # 'Shm1'
---| `ABILITY_RLF_DAY_NIGHT_DURATION` # 'Shm2'
---| `ABILITY_RLF_ACTION_DURATION` # 'Shm3'
---| `ABILITY_RLF_MOVEMENT_SPEED_FACTOR_SLO1` # 'Slo1'
---| `ABILITY_RLF_ATTACK_SPEED_FACTOR_SLO2` # 'Slo2'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_SPO1` # 'Spo1'
---| `ABILITY_RLF_MOVEMENT_SPEED_FACTOR_SPO2` # 'Spo2'
---| `ABILITY_RLF_ATTACK_SPEED_FACTOR_SPO3` # 'Spo3'
---| `ABILITY_RLF_ACTIVATION_DELAY_STA1` # 'Sta1'
---| `ABILITY_RLF_DETECTION_RADIUS_STA2` # 'Sta2'
---| `ABILITY_RLF_DETONATION_RADIUS` # 'Sta3'
---| `ABILITY_RLF_STUN_DURATION_STA4` # 'Sta4'
---| `ABILITY_RLF_ATTACK_SPEED_BONUS_PERCENT` # 'Uhf1'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_UHF2` # 'Uhf2'
---| `ABILITY_RLF_LUMBER_PER_INTERVAL` # 'Wha1'
---| `ABILITY_RLF_ART_ATTACHMENT_HEIGHT` # 'Wha3'
---| `ABILITY_RLF_TELEPORT_AREA_WIDTH` # 'Wrp1'
---| `ABILITY_RLF_TELEPORT_AREA_HEIGHT` # 'Wrp2'
---| `ABILITY_RLF_LIFE_STOLEN_PER_ATTACK` # 'Ivam'
---| `ABILITY_RLF_DAMAGE_BONUS_IDAM` # 'Idam'
---| `ABILITY_RLF_CHANCE_TO_HIT_UNITS_PERCENT` # 'Iob2'
---| `ABILITY_RLF_CHANCE_TO_HIT_HEROS_PERCENT` # 'Iob3'
---| `ABILITY_RLF_CHANCE_TO_HIT_SUMMONS_PERCENT` # 'Iob4'
---| `ABILITY_RLF_DELAY_FOR_TARGET_EFFECT` # 'Idel'
---| `ABILITY_RLF_DAMAGE_DEALT_PERCENT_OF_NORMAL` # 'Iild'
---| `ABILITY_RLF_DAMAGE_RECEIVED_MULTIPLIER` # 'Iilw'
---| `ABILITY_RLF_MANA_REGENERATION_BONUS_AS_FRACTION_OF_NORMAL` # 'Imrp'
---| `ABILITY_RLF_MOVEMENT_SPEED_INCREASE_ISPI` # 'Ispi'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_IDPS` # 'Idps'
---| `ABILITY_RLF_ATTACK_DAMAGE_INCREASE_CAC1` # 'Cac1'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_COR1` # 'Cor1'
---| `ABILITY_RLF_ATTACK_SPEED_INCREASE_ISX1` # 'Isx1'
---| `ABILITY_RLF_DAMAGE_WRS1` # 'Wrs1'
---| `ABILITY_RLF_TERRAIN_DEFORMATION_AMPLITUDE` # 'Wrs2'
---| `ABILITY_RLF_DAMAGE_CTC1` # 'Ctc1'
---| `ABILITY_RLF_EXTRA_DAMAGE_TO_TARGET` # 'Ctc2'
---| `ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_CTC3` # 'Ctc3'
---| `ABILITY_RLF_ATTACK_SPEED_REDUCTION_CTC4` # 'Ctc4'
---| `ABILITY_RLF_DAMAGE_CTB1` # 'Ctb1'
---| `ABILITY_RLF_CASTING_DELAY_SECONDS` # 'Uds2'
---| `ABILITY_RLF_MANA_LOSS_PER_UNIT_DTN1` # 'Dtn1'
---| `ABILITY_RLF_DAMAGE_TO_SUMMONED_UNITS_DTN2` # 'Dtn2'
---| `ABILITY_RLF_TRANSITION_TIME_SECONDS` # 'Ivs1'
---| `ABILITY_RLF_MANA_DRAINED_PER_SECOND_NMR1` # 'Nmr1'
---| `ABILITY_RLF_CHANCE_TO_REDUCE_DAMAGE_PERCENT` # 'Ssk1'
---| `ABILITY_RLF_MINIMUM_DAMAGE` # 'Ssk2'
---| `ABILITY_RLF_IGNORED_DAMAGE` # 'Ssk3'
---| `ABILITY_RLF_FULL_DAMAGE_DEALT` # 'Hfs1'
---| `ABILITY_RLF_FULL_DAMAGE_INTERVAL` # 'Hfs2'
---| `ABILITY_RLF_HALF_DAMAGE_DEALT` # 'Hfs3'
---| `ABILITY_RLF_HALF_DAMAGE_INTERVAL` # 'Hfs4'
---| `ABILITY_RLF_BUILDING_REDUCTION_HFS5` # 'Hfs5'
---| `ABILITY_RLF_MAXIMUM_DAMAGE_HFS6` # 'Hfs6'
---| `ABILITY_RLF_MANA_PER_HIT_POINT` # 'Nms1'
---| `ABILITY_RLF_DAMAGE_ABSORBED_PERCENT` # 'Nms2'
---| `ABILITY_RLF_WAVE_DISTANCE` # 'Uim1'
---| `ABILITY_RLF_WAVE_TIME_SECONDS` # 'Uim2'
---| `ABILITY_RLF_DAMAGE_DEALT_UIM3` # 'Uim3'
---| `ABILITY_RLF_AIR_TIME_SECONDS_UIM4` # 'Uim4'
---| `ABILITY_RLF_UNIT_RELEASE_INTERVAL_SECONDS` # 'Uls2'
---| `ABILITY_RLF_DAMAGE_RETURN_FACTOR` # 'Uls4'
---| `ABILITY_RLF_DAMAGE_RETURN_THRESHOLD` # 'Uls5'
---| `ABILITY_RLF_RETURNED_DAMAGE_FACTOR` # 'Uts1'
---| `ABILITY_RLF_RECEIVED_DAMAGE_FACTOR` # 'Uts2'
---| `ABILITY_RLF_DEFENSE_BONUS_UTS3` # 'Uts3'
---| `ABILITY_RLF_DAMAGE_BONUS_NBA1` # 'Nba1'
---| `ABILITY_RLF_SUMMONED_UNIT_DURATION_SECONDS_NBA3` # 'Nba3'
---| `ABILITY_RLF_MANA_PER_SUMMONED_HITPOINT` # 'Cmg2'
---| `ABILITY_RLF_CHARGE_FOR_CURRENT_LIFE` # 'Cmg3'
---| `ABILITY_RLF_HIT_POINTS_DRAINED` # 'Ndr1'
---| `ABILITY_RLF_MANA_POINTS_DRAINED` # 'Ndr2'
---| `ABILITY_RLF_DRAIN_INTERVAL_SECONDS` # 'Ndr3'
---| `ABILITY_RLF_LIFE_TRANSFERRED_PER_SECOND` # 'Ndr4'
---| `ABILITY_RLF_MANA_TRANSFERRED_PER_SECOND` # 'Ndr5'
---| `ABILITY_RLF_BONUS_LIFE_FACTOR` # 'Ndr6'
---| `ABILITY_RLF_BONUS_LIFE_DECAY` # 'Ndr7'
---| `ABILITY_RLF_BONUS_MANA_FACTOR` # 'Ndr8'
---| `ABILITY_RLF_BONUS_MANA_DECAY` # 'Ndr9'
---| `ABILITY_RLF_CHANCE_TO_MISS_PERCENT` # 'Nsi2'
---| `ABILITY_RLF_MOVEMENT_SPEED_MODIFIER` # 'Nsi3'
---| `ABILITY_RLF_ATTACK_SPEED_MODIFIER` # 'Nsi4'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_TDG1` # 'Tdg1'
---| `ABILITY_RLF_MEDIUM_DAMAGE_RADIUS_TDG2` # 'Tdg2'
---| `ABILITY_RLF_MEDIUM_DAMAGE_PER_SECOND` # 'Tdg3'
---| `ABILITY_RLF_SMALL_DAMAGE_RADIUS_TDG4` # 'Tdg4'
---| `ABILITY_RLF_SMALL_DAMAGE_PER_SECOND` # 'Tdg5'
---| `ABILITY_RLF_AIR_TIME_SECONDS_TSP1` # 'Tsp1'
---| `ABILITY_RLF_MINIMUM_HIT_INTERVAL_SECONDS` # 'Tsp2'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_NBF5` # 'Nbf5'
---| `ABILITY_RLF_MAXIMUM_RANGE` # 'Ebl1'
---| `ABILITY_RLF_MINIMUM_RANGE` # 'Ebl2'
---| `ABILITY_RLF_DAMAGE_PER_TARGET_EFK1` # 'Efk1'
---| `ABILITY_RLF_MAXIMUM_TOTAL_DAMAGE` # 'Efk2'
---| `ABILITY_RLF_MAXIMUM_SPEED_ADJUSTMENT` # 'Efk4'
---| `ABILITY_RLF_DECAYING_DAMAGE` # 'Esh1'
---| `ABILITY_RLF_MOVEMENT_SPEED_FACTOR_ESH2` # 'Esh2'
---| `ABILITY_RLF_ATTACK_SPEED_FACTOR_ESH3` # 'Esh3'
---| `ABILITY_RLF_DECAY_POWER` # 'Esh4'
---| `ABILITY_RLF_INITIAL_DAMAGE_ESH5` # 'Esh5'
---| `ABILITY_RLF_MAXIMUM_LIFE_ABSORBED` # 'abs1'
---| `ABILITY_RLF_MAXIMUM_MANA_ABSORBED` # 'abs2'
---| `ABILITY_RLF_MOVEMENT_SPEED_INCREASE_BSK1` # 'bsk1'
---| `ABILITY_RLF_ATTACK_SPEED_INCREASE_BSK2` # 'bsk2'
---| `ABILITY_RLF_DAMAGE_TAKEN_INCREASE` # 'bsk3'
---| `ABILITY_RLF_LIFE_PER_UNIT` # 'dvm1'
---| `ABILITY_RLF_MANA_PER_UNIT` # 'dvm2'
---| `ABILITY_RLF_LIFE_PER_BUFF` # 'dvm3'
---| `ABILITY_RLF_MANA_PER_BUFF` # 'dvm4'
---| `ABILITY_RLF_SUMMONED_UNIT_DAMAGE_DVM5` # 'dvm5'
---| `ABILITY_RLF_DAMAGE_BONUS_FAK1` # 'fak1'
---| `ABILITY_RLF_MEDIUM_DAMAGE_FACTOR_FAK2` # 'fak2'
---| `ABILITY_RLF_SMALL_DAMAGE_FACTOR_FAK3` # 'fak3'
---| `ABILITY_RLF_FULL_DAMAGE_RADIUS_FAK4` # 'fak4'
---| `ABILITY_RLF_HALF_DAMAGE_RADIUS_FAK5` # 'fak5'
---| `ABILITY_RLF_EXTRA_DAMAGE_PER_SECOND` # 'liq1'
---| `ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_LIQ2` # 'liq2'
---| `ABILITY_RLF_ATTACK_SPEED_REDUCTION_LIQ3` # 'liq3'
---| `ABILITY_RLF_MAGIC_DAMAGE_FACTOR` # 'mim1'
---| `ABILITY_RLF_UNIT_DAMAGE_PER_MANA_POINT` # 'mfl1'
---| `ABILITY_RLF_HERO_DAMAGE_PER_MANA_POINT` # 'mfl2'
---| `ABILITY_RLF_UNIT_MAXIMUM_DAMAGE` # 'mfl3'
---| `ABILITY_RLF_HERO_MAXIMUM_DAMAGE` # 'mfl4'
---| `ABILITY_RLF_DAMAGE_COOLDOWN` # 'mfl5'
---| `ABILITY_RLF_DISTRIBUTED_DAMAGE_FACTOR_SPL1` # 'spl1'
---| `ABILITY_RLF_LIFE_REGENERATED` # 'irl1'
---| `ABILITY_RLF_MANA_REGENERATED` # 'irl2'
---| `ABILITY_RLF_MANA_LOSS_PER_UNIT_IDC1` # 'idc1'
---| `ABILITY_RLF_SUMMONED_UNIT_DAMAGE_IDC2` # 'idc2'
---| `ABILITY_RLF_ACTIVATION_DELAY_IMO2` # 'imo2'
---| `ABILITY_RLF_LURE_INTERVAL_SECONDS` # 'imo3'
---| `ABILITY_RLF_DAMAGE_BONUS_ISR1` # 'isr1'
---| `ABILITY_RLF_DAMAGE_REDUCTION_ISR2` # 'isr2'
---| `ABILITY_RLF_DAMAGE_BONUS_IPV1` # 'ipv1'
---| `ABILITY_RLF_LIFE_STEAL_AMOUNT` # 'ipv2'
---| `ABILITY_RLF_LIFE_RESTORED_FACTOR` # 'ast1'
---| `ABILITY_RLF_MANA_RESTORED_FACTOR` # 'ast2'
---| `ABILITY_RLF_ATTACH_DELAY` # 'gra1'
---| `ABILITY_RLF_REMOVE_DELAY` # 'gra2'
---| `ABILITY_RLF_HERO_REGENERATION_DELAY` # 'Nsa2'
---| `ABILITY_RLF_UNIT_REGENERATION_DELAY` # 'Nsa3'
---| `ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_NSA4` # 'Nsa4'
---| `ABILITY_RLF_HIT_POINTS_PER_SECOND_NSA5` # 'Nsa5'
---| `ABILITY_RLF_DAMAGE_TO_SUMMONED_UNITS_IXS1` # 'Ixs1'
---| `ABILITY_RLF_MAGIC_DAMAGE_REDUCTION_IXS2` # 'Ixs2'
---| `ABILITY_RLF_SUMMONED_UNIT_DURATION` # 'Npa6'
---| `ABILITY_RLF_SHIELD_COOLDOWN_TIME` # 'Nse1'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_NDO1` # 'Ndo1'
---| `ABILITY_RLF_SUMMONED_UNIT_DURATION_SECONDS_NDO3` # 'Ndo3'
---| `ABILITY_RLF_MEDIUM_DAMAGE_RADIUS_FLK1` # 'flk1'
---| `ABILITY_RLF_SMALL_DAMAGE_RADIUS_FLK2` # 'flk2'
---| `ABILITY_RLF_FULL_DAMAGE_AMOUNT_FLK3` # 'flk3'
---| `ABILITY_RLF_MEDIUM_DAMAGE_AMOUNT` # 'flk4'
---| `ABILITY_RLF_SMALL_DAMAGE_AMOUNT` # 'flk5'
---| `ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_HBN1` # 'Hbn1'
---| `ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_HBN2` # 'Hbn2'
---| `ABILITY_RLF_MAX_MANA_DRAINED_UNITS` # 'fbk1'
---| `ABILITY_RLF_DAMAGE_RATIO_UNITS_PERCENT` # 'fbk2'
---| `ABILITY_RLF_MAX_MANA_DRAINED_HEROS` # 'fbk3'
---| `ABILITY_RLF_DAMAGE_RATIO_HEROS_PERCENT` # 'fbk4'
---| `ABILITY_RLF_SUMMONED_DAMAGE` # 'fbk5'
---| `ABILITY_RLF_DISTRIBUTED_DAMAGE_FACTOR_NCA1` # 'nca1'
---| `ABILITY_RLF_INITIAL_DAMAGE_PXF1` # 'pxf1'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_PXF2` # 'pxf2'
---| `ABILITY_RLF_DAMAGE_PER_SECOND_MLS1` # 'mls1'
---| `ABILITY_RLF_BEAST_COLLISION_RADIUS` # 'Nst2'
---| `ABILITY_RLF_DAMAGE_AMOUNT_NST3` # 'Nst3'
---| `ABILITY_RLF_DAMAGE_RADIUS` # 'Nst4'
---| `ABILITY_RLF_DAMAGE_DELAY` # 'Nst5'
---| `ABILITY_RLF_FOLLOW_THROUGH_TIME` # 'Ncl1'
---| `ABILITY_RLF_ART_DURATION` # 'Ncl4'
---| `ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_NAB1` # 'Nab1'
---| `ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_NAB2` # 'Nab2'
---| `ABILITY_RLF_PRIMARY_DAMAGE` # 'Nab4'
---| `ABILITY_RLF_SECONDARY_DAMAGE` # 'Nab5'
---| `ABILITY_RLF_DAMAGE_INTERVAL_NAB6` # 'Nab6'
---| `ABILITY_RLF_GOLD_COST_FACTOR` # 'Ntm1'
---| `ABILITY_RLF_LUMBER_COST_FACTOR` # 'Ntm2'
---| `ABILITY_RLF_MOVE_SPEED_BONUS_NEG1` # 'Neg1'
---| `ABILITY_RLF_DAMAGE_BONUS_NEG2` # 'Neg2'
---| `ABILITY_RLF_DAMAGE_AMOUNT_NCS1` # 'Ncs1'
---| `ABILITY_RLF_DAMAGE_INTERVAL_NCS2` # 'Ncs2'
---| `ABILITY_RLF_MAX_DAMAGE_NCS4` # 'Ncs4'
---| `ABILITY_RLF_BUILDING_DAMAGE_FACTOR_NCS5` # 'Ncs5'
---| `ABILITY_RLF_EFFECT_DURATION` # 'Ncs6'
---| `ABILITY_RLF_SPAWN_INTERVAL_NSY1` # 'Nsy1'
---| `ABILITY_RLF_SPAWN_UNIT_DURATION` # 'Nsy3'
---| `ABILITY_RLF_SPAWN_UNIT_OFFSET` # 'Nsy4'
---| `ABILITY_RLF_LEASH_RANGE_NSY5` # 'Nsy5'
---| `ABILITY_RLF_SPAWN_INTERVAL_NFY1` # 'Nfy1'
---| `ABILITY_RLF_LEASH_RANGE_NFY2` # 'Nfy2'
---| `ABILITY_RLF_CHANCE_TO_DEMOLISH` # 'Nde1'
---| `ABILITY_RLF_DAMAGE_MULTIPLIER_BUILDINGS` # 'Nde2'
---| `ABILITY_RLF_DAMAGE_MULTIPLIER_UNITS` # 'Nde3'
---| `ABILITY_RLF_DAMAGE_MULTIPLIER_HEROES` # 'Nde4'
---| `ABILITY_RLF_BONUS_DAMAGE_MULTIPLIER` # 'Nic1'
---| `ABILITY_RLF_DEATH_DAMAGE_FULL_AMOUNT` # 'Nic2'
---| `ABILITY_RLF_DEATH_DAMAGE_FULL_AREA` # 'Nic3'
---| `ABILITY_RLF_DEATH_DAMAGE_HALF_AMOUNT` # 'Nic4'
---| `ABILITY_RLF_DEATH_DAMAGE_HALF_AREA` # 'Nic5'
---| `ABILITY_RLF_DEATH_DAMAGE_DELAY` # 'Nic6'
---| `ABILITY_RLF_DAMAGE_AMOUNT_NSO1` # 'Nso1'
---| `ABILITY_RLF_DAMAGE_PERIOD` # 'Nso2'
---| `ABILITY_RLF_DAMAGE_PENALTY` # 'Nso3'
---| `ABILITY_RLF_MOVEMENT_SPEED_REDUCTION_PERCENT_NSO4` # 'Nso4'
---| `ABILITY_RLF_ATTACK_SPEED_REDUCTION_PERCENT_NSO5` # 'Nso5'
---| `ABILITY_RLF_SPLIT_DELAY` # 'Nlm2'
---| `ABILITY_RLF_MAX_HITPOINT_FACTOR` # 'Nlm4'
---| `ABILITY_RLF_LIFE_DURATION_SPLIT_BONUS` # 'Nlm5'
---| `ABILITY_RLF_WAVE_INTERVAL` # 'Nvc3'
---| `ABILITY_RLF_BUILDING_DAMAGE_FACTOR_NVC4` # 'Nvc4'
---| `ABILITY_RLF_FULL_DAMAGE_AMOUNT_NVC5` # 'Nvc5'
---| `ABILITY_RLF_HALF_DAMAGE_FACTOR` # 'Nvc6'
---| `ABILITY_RLF_INTERVAL_BETWEEN_PULSES` # 'Tau5'

ABILITY_BLF_PERCENT_BONUS_HAB2 = ConvertAbilityBooleanLevelField(FourCC('Hab2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_USE_TELEPORT_CLUSTERING_HMT3 = ConvertAbilityBooleanLevelField(FourCC('Hmt3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_NEVER_MISS_OCR5 = ConvertAbilityBooleanLevelField(FourCC('Ocr5')) ---@type abilitybooleanlevelfield
ABILITY_BLF_EXCLUDE_ITEM_DAMAGE = ConvertAbilityBooleanLevelField(FourCC('Ocr6')) ---@type abilitybooleanlevelfield
ABILITY_BLF_BACKSTAB_DAMAGE = ConvertAbilityBooleanLevelField(FourCC('Owk4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_INHERIT_UPGRADES_UAN3 = ConvertAbilityBooleanLevelField(FourCC('Uan3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_MANA_CONVERSION_AS_PERCENT = ConvertAbilityBooleanLevelField(FourCC('Udp3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_LIFE_CONVERSION_AS_PERCENT = ConvertAbilityBooleanLevelField(FourCC('Udp4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_LEAVE_TARGET_ALIVE = ConvertAbilityBooleanLevelField(FourCC('Udp5')) ---@type abilitybooleanlevelfield
ABILITY_BLF_PERCENT_BONUS_UAU3 = ConvertAbilityBooleanLevelField(FourCC('Uau3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_DAMAGE_IS_PERCENT_RECEIVED = ConvertAbilityBooleanLevelField(FourCC('Eah2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_MELEE_BONUS = ConvertAbilityBooleanLevelField(FourCC('Ear2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_RANGED_BONUS = ConvertAbilityBooleanLevelField(FourCC('Ear3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_FLAT_BONUS = ConvertAbilityBooleanLevelField(FourCC('Ear4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_NEVER_MISS_HBH5 = ConvertAbilityBooleanLevelField(FourCC('Hbh5')) ---@type abilitybooleanlevelfield
ABILITY_BLF_PERCENT_BONUS_HAD2 = ConvertAbilityBooleanLevelField(FourCC('Had2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_CAN_DEACTIVATE = ConvertAbilityBooleanLevelField(FourCC('Hds1')) ---@type abilitybooleanlevelfield
ABILITY_BLF_RAISED_UNITS_ARE_INVULNERABLE = ConvertAbilityBooleanLevelField(FourCC('Hre2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_PERCENTAGE_OAR2 = ConvertAbilityBooleanLevelField(FourCC('Oar2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_SUMMON_BUSY_UNITS = ConvertAbilityBooleanLevelField(FourCC('Btl2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_CREATES_BLIGHT = ConvertAbilityBooleanLevelField(FourCC('Bli2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_EXPLODES_ON_DEATH = ConvertAbilityBooleanLevelField(FourCC('Sds6')) ---@type abilitybooleanlevelfield
ABILITY_BLF_ALWAYS_AUTOCAST_FAE2 = ConvertAbilityBooleanLevelField(FourCC('Fae2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_REGENERATE_ONLY_AT_NIGHT = ConvertAbilityBooleanLevelField(FourCC('Mbt5')) ---@type abilitybooleanlevelfield
ABILITY_BLF_SHOW_SELECT_UNIT_BUTTON = ConvertAbilityBooleanLevelField(FourCC('Neu3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_SHOW_UNIT_INDICATOR = ConvertAbilityBooleanLevelField(FourCC('Neu4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_CHARGE_OWNING_PLAYER = ConvertAbilityBooleanLevelField(FourCC('Ans6')) ---@type abilitybooleanlevelfield
ABILITY_BLF_PERCENTAGE_ARM2 = ConvertAbilityBooleanLevelField(FourCC('Arm2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_TARGET_IS_INVULNERABLE = ConvertAbilityBooleanLevelField(FourCC('Pos3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_TARGET_IS_MAGIC_IMMUNE = ConvertAbilityBooleanLevelField(FourCC('Pos4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_KILL_ON_CASTER_DEATH = ConvertAbilityBooleanLevelField(FourCC('Ucb6')) ---@type abilitybooleanlevelfield
ABILITY_BLF_NO_TARGET_REQUIRED_REJ4 = ConvertAbilityBooleanLevelField(FourCC('Rej4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_ACCEPTS_GOLD = ConvertAbilityBooleanLevelField(FourCC('Rtn1')) ---@type abilitybooleanlevelfield
ABILITY_BLF_ACCEPTS_LUMBER = ConvertAbilityBooleanLevelField(FourCC('Rtn2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_PREFER_HOSTILES_ROA5 = ConvertAbilityBooleanLevelField(FourCC('Roa5')) ---@type abilitybooleanlevelfield
ABILITY_BLF_PREFER_FRIENDLIES_ROA6 = ConvertAbilityBooleanLevelField(FourCC('Roa6')) ---@type abilitybooleanlevelfield
ABILITY_BLF_ROOTED_TURNING = ConvertAbilityBooleanLevelField(FourCC('Roo3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_ALWAYS_AUTOCAST_SLO3 = ConvertAbilityBooleanLevelField(FourCC('Slo3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_HIDE_BUTTON = ConvertAbilityBooleanLevelField(FourCC('Ihid')) ---@type abilitybooleanlevelfield
ABILITY_BLF_USE_TELEPORT_CLUSTERING_ITP2 = ConvertAbilityBooleanLevelField(FourCC('Itp2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_IMMUNE_TO_MORPH_EFFECTS = ConvertAbilityBooleanLevelField(FourCC('Eth1')) ---@type abilitybooleanlevelfield
ABILITY_BLF_DOES_NOT_BLOCK_BUILDINGS = ConvertAbilityBooleanLevelField(FourCC('Eth2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_AUTO_ACQUIRE_ATTACK_TARGETS = ConvertAbilityBooleanLevelField(FourCC('Gho1')) ---@type abilitybooleanlevelfield
ABILITY_BLF_IMMUNE_TO_MORPH_EFFECTS_GHO2 = ConvertAbilityBooleanLevelField(FourCC('Gho2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_DO_NOT_BLOCK_BUILDINGS = ConvertAbilityBooleanLevelField(FourCC('Gho3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_INCLUDE_RANGED_DAMAGE = ConvertAbilityBooleanLevelField(FourCC('Ssk4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_INCLUDE_MELEE_DAMAGE = ConvertAbilityBooleanLevelField(FourCC('Ssk5')) ---@type abilitybooleanlevelfield
ABILITY_BLF_MOVE_TO_PARTNER = ConvertAbilityBooleanLevelField(FourCC('coa2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_CAN_BE_DISPELLED = ConvertAbilityBooleanLevelField(FourCC('cyc1')) ---@type abilitybooleanlevelfield
ABILITY_BLF_IGNORE_FRIENDLY_BUFFS = ConvertAbilityBooleanLevelField(FourCC('dvm6')) ---@type abilitybooleanlevelfield
ABILITY_BLF_DROP_ITEMS_ON_DEATH = ConvertAbilityBooleanLevelField(FourCC('inv2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_CAN_USE_ITEMS = ConvertAbilityBooleanLevelField(FourCC('inv3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_CAN_GET_ITEMS = ConvertAbilityBooleanLevelField(FourCC('inv4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_CAN_DROP_ITEMS = ConvertAbilityBooleanLevelField(FourCC('inv5')) ---@type abilitybooleanlevelfield
ABILITY_BLF_REPAIRS_ALLOWED = ConvertAbilityBooleanLevelField(FourCC('liq4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_CASTER_ONLY_SPLASH = ConvertAbilityBooleanLevelField(FourCC('mfl6')) ---@type abilitybooleanlevelfield
ABILITY_BLF_NO_TARGET_REQUIRED_IRL4 = ConvertAbilityBooleanLevelField(FourCC('irl4')) ---@type abilitybooleanlevelfield
ABILITY_BLF_DISPEL_ON_ATTACK = ConvertAbilityBooleanLevelField(FourCC('irl5')) ---@type abilitybooleanlevelfield
ABILITY_BLF_AMOUNT_IS_RAW_VALUE = ConvertAbilityBooleanLevelField(FourCC('ipv3')) ---@type abilitybooleanlevelfield
ABILITY_BLF_SHARED_SPELL_COOLDOWN = ConvertAbilityBooleanLevelField(FourCC('spb2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_SLEEP_ONCE = ConvertAbilityBooleanLevelField(FourCC('sla1')) ---@type abilitybooleanlevelfield
ABILITY_BLF_ALLOW_ON_ANY_PLAYER_SLOT = ConvertAbilityBooleanLevelField(FourCC('sla2')) ---@type abilitybooleanlevelfield
ABILITY_BLF_DISABLE_OTHER_ABILITIES = ConvertAbilityBooleanLevelField(FourCC('Ncl5')) ---@type abilitybooleanlevelfield
ABILITY_BLF_ALLOW_BOUNTY = ConvertAbilityBooleanLevelField(FourCC('Ntm4')) ---@type abilitybooleanlevelfield
---@alias abilityBooleanLevelField abilitybooleanlevelfield
---| `ABILITY_BLF_PERCENT_BONUS_HAB2` # 'Hab2'
---| `ABILITY_BLF_USE_TELEPORT_CLUSTERING_HMT3` # 'Hmt3'
---| `ABILITY_BLF_NEVER_MISS_OCR5` # 'Ocr5'
---| `ABILITY_BLF_EXCLUDE_ITEM_DAMAGE` # 'Ocr6'
---| `ABILITY_BLF_BACKSTAB_DAMAGE` # 'Owk4'
---| `ABILITY_BLF_INHERIT_UPGRADES_UAN3` # 'Uan3'
---| `ABILITY_BLF_MANA_CONVERSION_AS_PERCENT` # 'Udp3'
---| `ABILITY_BLF_LIFE_CONVERSION_AS_PERCENT` # 'Udp4'
---| `ABILITY_BLF_LEAVE_TARGET_ALIVE` # 'Udp5'
---| `ABILITY_BLF_PERCENT_BONUS_UAU3` # 'Uau3'
---| `ABILITY_BLF_DAMAGE_IS_PERCENT_RECEIVED` # 'Eah2'
---| `ABILITY_BLF_MELEE_BONUS` # 'Ear2'
---| `ABILITY_BLF_RANGED_BONUS` # 'Ear3'
---| `ABILITY_BLF_FLAT_BONUS` # 'Ear4'
---| `ABILITY_BLF_NEVER_MISS_HBH5` # 'Hbh5'
---| `ABILITY_BLF_PERCENT_BONUS_HAD2` # 'Had2'
---| `ABILITY_BLF_CAN_DEACTIVATE` # 'Hds1'
---| `ABILITY_BLF_RAISED_UNITS_ARE_INVULNERABLE` # 'Hre2'
---| `ABILITY_BLF_PERCENTAGE_OAR2` # 'Oar2'
---| `ABILITY_BLF_SUMMON_BUSY_UNITS` # 'Btl2'
---| `ABILITY_BLF_CREATES_BLIGHT` # 'Bli2'
---| `ABILITY_BLF_EXPLODES_ON_DEATH` # 'Sds6'
---| `ABILITY_BLF_ALWAYS_AUTOCAST_FAE2` # 'Fae2'
---| `ABILITY_BLF_REGENERATE_ONLY_AT_NIGHT` # 'Mbt5'
---| `ABILITY_BLF_SHOW_SELECT_UNIT_BUTTON` # 'Neu3'
---| `ABILITY_BLF_SHOW_UNIT_INDICATOR` # 'Neu4'
---| `ABILITY_BLF_CHARGE_OWNING_PLAYER` # 'Ans6'
---| `ABILITY_BLF_PERCENTAGE_ARM2` # 'Arm2'
---| `ABILITY_BLF_TARGET_IS_INVULNERABLE` # 'Pos3'
---| `ABILITY_BLF_TARGET_IS_MAGIC_IMMUNE` # 'Pos4'
---| `ABILITY_BLF_KILL_ON_CASTER_DEATH` # 'Ucb6'
---| `ABILITY_BLF_NO_TARGET_REQUIRED_REJ4` # 'Rej4'
---| `ABILITY_BLF_ACCEPTS_GOLD` # 'Rtn1'
---| `ABILITY_BLF_ACCEPTS_LUMBER` # 'Rtn2'
---| `ABILITY_BLF_PREFER_HOSTILES_ROA5` # 'Roa5'
---| `ABILITY_BLF_PREFER_FRIENDLIES_ROA6` # 'Roa6'
---| `ABILITY_BLF_ROOTED_TURNING` # 'Roo3'
---| `ABILITY_BLF_ALWAYS_AUTOCAST_SLO3` # 'Slo3'
---| `ABILITY_BLF_HIDE_BUTTON` # 'Ihid'
---| `ABILITY_BLF_USE_TELEPORT_CLUSTERING_ITP2` # 'Itp2'
---| `ABILITY_BLF_IMMUNE_TO_MORPH_EFFECTS` # 'Eth1'
---| `ABILITY_BLF_DOES_NOT_BLOCK_BUILDINGS` # 'Eth2'
---| `ABILITY_BLF_AUTO_ACQUIRE_ATTACK_TARGETS` # 'Gho1'
---| `ABILITY_BLF_IMMUNE_TO_MORPH_EFFECTS_GHO2` # 'Gho2'
---| `ABILITY_BLF_DO_NOT_BLOCK_BUILDINGS` # 'Gho3'
---| `ABILITY_BLF_INCLUDE_RANGED_DAMAGE` # 'Ssk4'
---| `ABILITY_BLF_INCLUDE_MELEE_DAMAGE` # 'Ssk5'
---| `ABILITY_BLF_MOVE_TO_PARTNER` # 'coa2'
---| `ABILITY_BLF_CAN_BE_DISPELLED` # 'cyc1'
---| `ABILITY_BLF_IGNORE_FRIENDLY_BUFFS` # 'dvm6'
---| `ABILITY_BLF_DROP_ITEMS_ON_DEATH` # 'inv2'
---| `ABILITY_BLF_CAN_USE_ITEMS` # 'inv3'
---| `ABILITY_BLF_CAN_GET_ITEMS` # 'inv4'
---| `ABILITY_BLF_CAN_DROP_ITEMS` # 'inv5'
---| `ABILITY_BLF_REPAIRS_ALLOWED` # 'liq4'
---| `ABILITY_BLF_CASTER_ONLY_SPLASH` # 'mfl6'
---| `ABILITY_BLF_NO_TARGET_REQUIRED_IRL4` # 'irl4'
---| `ABILITY_BLF_DISPEL_ON_ATTACK` # 'irl5'
---| `ABILITY_BLF_AMOUNT_IS_RAW_VALUE` # 'ipv3'
---| `ABILITY_BLF_SHARED_SPELL_COOLDOWN` # 'spb2'
---| `ABILITY_BLF_SLEEP_ONCE` # 'sla1'
---| `ABILITY_BLF_ALLOW_ON_ANY_PLAYER_SLOT` # 'sla2'
---| `ABILITY_BLF_DISABLE_OTHER_ABILITIES` # 'Ncl5'
---| `ABILITY_BLF_ALLOW_BOUNTY` # 'Ntm4'

ABILITY_SLF_ICON_NORMAL = ConvertAbilityStringLevelField(FourCC('aart')) ---@type abilitystringlevelfield
ABILITY_SLF_CASTER = ConvertAbilityStringLevelField(FourCC('acat')) ---@type abilitystringlevelfield
ABILITY_SLF_TARGET = ConvertAbilityStringLevelField(FourCC('atat')) ---@type abilitystringlevelfield
ABILITY_SLF_SPECIAL = ConvertAbilityStringLevelField(FourCC('asat')) ---@type abilitystringlevelfield
ABILITY_SLF_EFFECT = ConvertAbilityStringLevelField(FourCC('aeat')) ---@type abilitystringlevelfield
ABILITY_SLF_AREA_EFFECT = ConvertAbilityStringLevelField(FourCC('aaea')) ---@type abilitystringlevelfield
ABILITY_SLF_LIGHTNING_EFFECTS = ConvertAbilityStringLevelField(FourCC('alig')) ---@type abilitystringlevelfield
ABILITY_SLF_MISSILE_ART = ConvertAbilityStringLevelField(FourCC('amat')) ---@type abilitystringlevelfield
ABILITY_SLF_TOOLTIP_LEARN = ConvertAbilityStringLevelField(FourCC('aret')) ---@type abilitystringlevelfield
ABILITY_SLF_TOOLTIP_LEARN_EXTENDED = ConvertAbilityStringLevelField(FourCC('arut')) ---@type abilitystringlevelfield
ABILITY_SLF_TOOLTIP_NORMAL = ConvertAbilityStringLevelField(FourCC('atp1')) ---@type abilitystringlevelfield
ABILITY_SLF_TOOLTIP_TURN_OFF = ConvertAbilityStringLevelField(FourCC('aut1')) ---@type abilitystringlevelfield
ABILITY_SLF_TOOLTIP_NORMAL_EXTENDED = ConvertAbilityStringLevelField(FourCC('aub1')) ---@type abilitystringlevelfield
ABILITY_SLF_TOOLTIP_TURN_OFF_EXTENDED = ConvertAbilityStringLevelField(FourCC('auu1')) ---@type abilitystringlevelfield
ABILITY_SLF_NORMAL_FORM_UNIT_EME1 = ConvertAbilityStringLevelField(FourCC('Eme1')) ---@type abilitystringlevelfield
ABILITY_SLF_SPAWNED_UNITS = ConvertAbilityStringLevelField(FourCC('Ndp1')) ---@type abilitystringlevelfield
ABILITY_SLF_ABILITY_FOR_UNIT_CREATION = ConvertAbilityStringLevelField(FourCC('Nrc1')) ---@type abilitystringlevelfield
ABILITY_SLF_NORMAL_FORM_UNIT_MIL1 = ConvertAbilityStringLevelField(FourCC('Mil1')) ---@type abilitystringlevelfield
ABILITY_SLF_ALTERNATE_FORM_UNIT_MIL2 = ConvertAbilityStringLevelField(FourCC('Mil2')) ---@type abilitystringlevelfield
ABILITY_SLF_BASE_ORDER_ID_ANS5 = ConvertAbilityStringLevelField(FourCC('Ans5')) ---@type abilitystringlevelfield
ABILITY_SLF_MORPH_UNITS_GROUND = ConvertAbilityStringLevelField(FourCC('Ply2')) ---@type abilitystringlevelfield
ABILITY_SLF_MORPH_UNITS_AIR = ConvertAbilityStringLevelField(FourCC('Ply3')) ---@type abilitystringlevelfield
ABILITY_SLF_MORPH_UNITS_AMPHIBIOUS = ConvertAbilityStringLevelField(FourCC('Ply4')) ---@type abilitystringlevelfield
ABILITY_SLF_MORPH_UNITS_WATER = ConvertAbilityStringLevelField(FourCC('Ply5')) ---@type abilitystringlevelfield
ABILITY_SLF_UNIT_TYPE_ONE = ConvertAbilityStringLevelField(FourCC('Rai3')) ---@type abilitystringlevelfield
ABILITY_SLF_UNIT_TYPE_TWO = ConvertAbilityStringLevelField(FourCC('Rai4')) ---@type abilitystringlevelfield
ABILITY_SLF_UNIT_TYPE_SOD2 = ConvertAbilityStringLevelField(FourCC('Sod2')) ---@type abilitystringlevelfield
ABILITY_SLF_SUMMON_1_UNIT_TYPE = ConvertAbilityStringLevelField(FourCC('Ist1')) ---@type abilitystringlevelfield
ABILITY_SLF_SUMMON_2_UNIT_TYPE = ConvertAbilityStringLevelField(FourCC('Ist2')) ---@type abilitystringlevelfield
ABILITY_SLF_RACE_TO_CONVERT = ConvertAbilityStringLevelField(FourCC('Ndc1')) ---@type abilitystringlevelfield
ABILITY_SLF_PARTNER_UNIT_TYPE = ConvertAbilityStringLevelField(FourCC('coa1')) ---@type abilitystringlevelfield
ABILITY_SLF_PARTNER_UNIT_TYPE_ONE = ConvertAbilityStringLevelField(FourCC('dcp1')) ---@type abilitystringlevelfield
ABILITY_SLF_PARTNER_UNIT_TYPE_TWO = ConvertAbilityStringLevelField(FourCC('dcp2')) ---@type abilitystringlevelfield
ABILITY_SLF_REQUIRED_UNIT_TYPE = ConvertAbilityStringLevelField(FourCC('tpi1')) ---@type abilitystringlevelfield
ABILITY_SLF_CONVERTED_UNIT_TYPE = ConvertAbilityStringLevelField(FourCC('tpi2')) ---@type abilitystringlevelfield
ABILITY_SLF_SPELL_LIST = ConvertAbilityStringLevelField(FourCC('spb1')) ---@type abilitystringlevelfield
ABILITY_SLF_BASE_ORDER_ID_SPB5 = ConvertAbilityStringLevelField(FourCC('spb5')) ---@type abilitystringlevelfield
ABILITY_SLF_BASE_ORDER_ID_NCL6 = ConvertAbilityStringLevelField(FourCC('Ncl6')) ---@type abilitystringlevelfield
ABILITY_SLF_ABILITY_UPGRADE_1 = ConvertAbilityStringLevelField(FourCC('Neg3')) ---@type abilitystringlevelfield
ABILITY_SLF_ABILITY_UPGRADE_2 = ConvertAbilityStringLevelField(FourCC('Neg4')) ---@type abilitystringlevelfield
ABILITY_SLF_ABILITY_UPGRADE_3 = ConvertAbilityStringLevelField(FourCC('Neg5')) ---@type abilitystringlevelfield
ABILITY_SLF_ABILITY_UPGRADE_4 = ConvertAbilityStringLevelField(FourCC('Neg6')) ---@type abilitystringlevelfield
ABILITY_SLF_SPAWN_UNIT_ID_NSY2 = ConvertAbilityStringLevelField(FourCC('Nsy2')) ---@type abilitystringlevelfield
---@alias abilityStringLevelField abilitystringlevelfield
---| `ABILITY_SLF_ICON_NORMAL` # 'aart'
---| `ABILITY_SLF_CASTER` # 'acat'
---| `ABILITY_SLF_TARGET` # 'atat'
---| `ABILITY_SLF_SPECIAL` # 'asat'
---| `ABILITY_SLF_EFFECT` # 'aeat'
---| `ABILITY_SLF_AREA_EFFECT` # 'aaea'
---| `ABILITY_SLF_LIGHTNING_EFFECTS` # 'alig'
---| `ABILITY_SLF_MISSILE_ART` # 'amat'
---| `ABILITY_SLF_TOOLTIP_LEARN` # 'aret'
---| `ABILITY_SLF_TOOLTIP_LEARN_EXTENDED` # 'arut'
---| `ABILITY_SLF_TOOLTIP_NORMAL` # 'atp1'
---| `ABILITY_SLF_TOOLTIP_TURN_OFF` # 'aut1'
---| `ABILITY_SLF_TOOLTIP_NORMAL_EXTENDED` # 'aub1'
---| `ABILITY_SLF_TOOLTIP_TURN_OFF_EXTENDED` # 'auu1'
---| `ABILITY_SLF_NORMAL_FORM_UNIT_EME1` # 'Eme1'
---| `ABILITY_SLF_SPAWNED_UNITS` # 'Ndp1'
---| `ABILITY_SLF_ABILITY_FOR_UNIT_CREATION` # 'Nrc1'
---| `ABILITY_SLF_NORMAL_FORM_UNIT_MIL1` # 'Mil1'
---| `ABILITY_SLF_ALTERNATE_FORM_UNIT_MIL2` # 'Mil2'
---| `ABILITY_SLF_BASE_ORDER_ID_ANS5` # 'Ans5'
---| `ABILITY_SLF_MORPH_UNITS_GROUND` # 'Ply2'
---| `ABILITY_SLF_MORPH_UNITS_AIR` # 'Ply3'
---| `ABILITY_SLF_MORPH_UNITS_AMPHIBIOUS` # 'Ply4'
---| `ABILITY_SLF_MORPH_UNITS_WATER` # 'Ply5'
---| `ABILITY_SLF_UNIT_TYPE_ONE` # 'Rai3'
---| `ABILITY_SLF_UNIT_TYPE_TWO` # 'Rai4'
---| `ABILITY_SLF_UNIT_TYPE_SOD2` # 'Sod2'
---| `ABILITY_SLF_SUMMON_1_UNIT_TYPE` # 'Ist1'
---| `ABILITY_SLF_SUMMON_2_UNIT_TYPE` # 'Ist2'
---| `ABILITY_SLF_RACE_TO_CONVERT` # 'Ndc1'
---| `ABILITY_SLF_PARTNER_UNIT_TYPE` # 'coa1'
---| `ABILITY_SLF_PARTNER_UNIT_TYPE_ONE` # 'dcp1'
---| `ABILITY_SLF_PARTNER_UNIT_TYPE_TWO` # 'dcp2'
---| `ABILITY_SLF_REQUIRED_UNIT_TYPE` # 'tpi1'
---| `ABILITY_SLF_CONVERTED_UNIT_TYPE` # 'tpi2'
---| `ABILITY_SLF_SPELL_LIST` # 'spb1'
---| `ABILITY_SLF_BASE_ORDER_ID_SPB5` # 'spb5'
---| `ABILITY_SLF_BASE_ORDER_ID_NCL6` # 'Ncl6'
---| `ABILITY_SLF_ABILITY_UPGRADE_1` # 'Neg3'
---| `ABILITY_SLF_ABILITY_UPGRADE_2` # 'Neg4'
---| `ABILITY_SLF_ABILITY_UPGRADE_3` # 'Neg5'
---| `ABILITY_SLF_ABILITY_UPGRADE_4` # 'Neg6'
---| `ABILITY_SLF_SPAWN_UNIT_ID_NSY2` # 'Nsy2'

-- Item
ITEM_IF_LEVEL = ConvertItemIntegerField(FourCC('ilev')) ---@type itemintegerfield
ITEM_IF_NUMBER_OF_CHARGES = ConvertItemIntegerField(FourCC('iuse')) ---@type itemintegerfield
ITEM_IF_COOLDOWN_GROUP = ConvertItemIntegerField(FourCC('icid')) ---@type itemintegerfield
ITEM_IF_MAX_HIT_POINTS = ConvertItemIntegerField(FourCC('ihtp')) ---@type itemintegerfield
ITEM_IF_HIT_POINTS = ConvertItemIntegerField(FourCC('ihpc')) ---@type itemintegerfield
ITEM_IF_PRIORITY = ConvertItemIntegerField(FourCC('ipri')) ---@type itemintegerfield
ITEM_IF_ARMOR_TYPE = ConvertItemIntegerField(FourCC('iarm')) ---@type itemintegerfield
ITEM_IF_TINTING_COLOR_RED = ConvertItemIntegerField(FourCC('iclr')) ---@type itemintegerfield
ITEM_IF_TINTING_COLOR_GREEN = ConvertItemIntegerField(FourCC('iclg')) ---@type itemintegerfield
ITEM_IF_TINTING_COLOR_BLUE = ConvertItemIntegerField(FourCC('iclb')) ---@type itemintegerfield
ITEM_IF_TINTING_COLOR_ALPHA = ConvertItemIntegerField(FourCC('ical')) ---@type itemintegerfield
---@alias itemIntegerField itemintegerfield
---| `ITEM_IF_LEVEL` # 'ilev'
---| `ITEM_IF_NUMBER_OF_CHARGES` # 'iuse'
---| `ITEM_IF_COOLDOWN_GROUP` # 'icid'
---| `ITEM_IF_MAX_HIT_POINTS` # 'ihtp'
---| `ITEM_IF_HIT_POINTS` # 'ihpc'
---| `ITEM_IF_PRIORITY` # 'ipri'
---| `ITEM_IF_ARMOR_TYPE` # 'iarm'
---| `ITEM_IF_TINTING_COLOR_RED` # 'iclr'
---| `ITEM_IF_TINTING_COLOR_GREEN` # 'iclg'
---| `ITEM_IF_TINTING_COLOR_BLUE` # 'iclb'
---| `ITEM_IF_TINTING_COLOR_ALPHA` # 'ical'

ITEM_RF_SCALING_VALUE = ConvertItemRealField(FourCC('isca')) ---@type itemrealfield
---@alias itemRealField itemrealfield
---| `ITEM_RF_SCALING_VALUE` # 'isca'

ITEM_BF_DROPPED_WHEN_CARRIER_DIES = ConvertItemBooleanField(FourCC('idrp')) ---@type itembooleanfield
ITEM_BF_CAN_BE_DROPPED = ConvertItemBooleanField(FourCC('idro')) ---@type itembooleanfield
ITEM_BF_PERISHABLE = ConvertItemBooleanField(FourCC('iper')) ---@type itembooleanfield
ITEM_BF_INCLUDE_AS_RANDOM_CHOICE = ConvertItemBooleanField(FourCC('iprn')) ---@type itembooleanfield
ITEM_BF_USE_AUTOMATICALLY_WHEN_ACQUIRED = ConvertItemBooleanField(FourCC('ipow')) ---@type itembooleanfield
ITEM_BF_CAN_BE_SOLD_TO_MERCHANTS = ConvertItemBooleanField(FourCC('ipaw')) ---@type itembooleanfield
ITEM_BF_ACTIVELY_USED = ConvertItemBooleanField(FourCC('iusa')) ---@type itembooleanfield
---@alias itemBooleanField itembooleanfield
---| `ITEM_BF_DROPPED_WHEN_CARRIER_DIES` # 'idrp'
---| `ITEM_BF_CAN_BE_DROPPED` # 'idro'
---| `ITEM_BF_PERISHABLE` # 'iper'
---| `ITEM_BF_INCLUDE_AS_RANDOM_CHOICE` # 'iprn'
---| `ITEM_BF_USE_AUTOMATICALLY_WHEN_ACQUIRED` # 'ipow'
---| `ITEM_BF_CAN_BE_SOLD_TO_MERCHANTS` # 'ipaw'
---| `ITEM_BF_ACTIVELY_USED` # 'iusa'

ITEM_SF_MODEL_USED = ConvertItemStringField(FourCC('ifil')) ---@type itemstringfield
---@alias itemStringField itemstringfield
---| `ITEM_SF_MODEL_USED` # 'ifil'

-- Unit
UNIT_IF_DEFENSE_TYPE = ConvertUnitIntegerField(FourCC('udty')) ---@type unitintegerfield
UNIT_IF_ARMOR_TYPE = ConvertUnitIntegerField(FourCC('uarm')) ---@type unitintegerfield
UNIT_IF_LOOPING_FADE_IN_RATE = ConvertUnitIntegerField(FourCC('ulfi')) ---@type unitintegerfield
UNIT_IF_LOOPING_FADE_OUT_RATE = ConvertUnitIntegerField(FourCC('ulfo')) ---@type unitintegerfield
UNIT_IF_AGILITY = ConvertUnitIntegerField(FourCC('uagc')) ---@type unitintegerfield
UNIT_IF_INTELLIGENCE = ConvertUnitIntegerField(FourCC('uinc')) ---@type unitintegerfield
UNIT_IF_STRENGTH = ConvertUnitIntegerField(FourCC('ustc')) ---@type unitintegerfield
UNIT_IF_AGILITY_PERMANENT = ConvertUnitIntegerField(FourCC('uagm')) ---@type unitintegerfield
UNIT_IF_INTELLIGENCE_PERMANENT = ConvertUnitIntegerField(FourCC('uinm')) ---@type unitintegerfield
UNIT_IF_STRENGTH_PERMANENT = ConvertUnitIntegerField(FourCC('ustm')) ---@type unitintegerfield
UNIT_IF_AGILITY_WITH_BONUS = ConvertUnitIntegerField(FourCC('uagb')) ---@type unitintegerfield
UNIT_IF_INTELLIGENCE_WITH_BONUS = ConvertUnitIntegerField(FourCC('uinb')) ---@type unitintegerfield
UNIT_IF_STRENGTH_WITH_BONUS = ConvertUnitIntegerField(FourCC('ustb')) ---@type unitintegerfield
UNIT_IF_GOLD_BOUNTY_AWARDED_NUMBER_OF_DICE = ConvertUnitIntegerField(FourCC('ubdi')) ---@type unitintegerfield
UNIT_IF_GOLD_BOUNTY_AWARDED_BASE = ConvertUnitIntegerField(FourCC('ubba')) ---@type unitintegerfield
UNIT_IF_GOLD_BOUNTY_AWARDED_SIDES_PER_DIE = ConvertUnitIntegerField(FourCC('ubsi')) ---@type unitintegerfield
UNIT_IF_LUMBER_BOUNTY_AWARDED_NUMBER_OF_DICE = ConvertUnitIntegerField(FourCC('ulbd')) ---@type unitintegerfield
UNIT_IF_LUMBER_BOUNTY_AWARDED_BASE = ConvertUnitIntegerField(FourCC('ulba')) ---@type unitintegerfield
UNIT_IF_LUMBER_BOUNTY_AWARDED_SIDES_PER_DIE = ConvertUnitIntegerField(FourCC('ulbs')) ---@type unitintegerfield
UNIT_IF_LEVEL = ConvertUnitIntegerField(FourCC('ulev')) ---@type unitintegerfield
UNIT_IF_FORMATION_RANK = ConvertUnitIntegerField(FourCC('ufor')) ---@type unitintegerfield
UNIT_IF_ORIENTATION_INTERPOLATION = ConvertUnitIntegerField(FourCC('uori')) ---@type unitintegerfield
UNIT_IF_ELEVATION_SAMPLE_POINTS = ConvertUnitIntegerField(FourCC('uept')) ---@type unitintegerfield
UNIT_IF_TINTING_COLOR_RED = ConvertUnitIntegerField(FourCC('uclr')) ---@type unitintegerfield
UNIT_IF_TINTING_COLOR_GREEN = ConvertUnitIntegerField(FourCC('uclg')) ---@type unitintegerfield
UNIT_IF_TINTING_COLOR_BLUE = ConvertUnitIntegerField(FourCC('uclb')) ---@type unitintegerfield
UNIT_IF_TINTING_COLOR_ALPHA = ConvertUnitIntegerField(FourCC('ucal')) ---@type unitintegerfield
UNIT_IF_MOVE_TYPE = ConvertUnitIntegerField(FourCC('umvt')) ---@type unitintegerfield
UNIT_IF_TARGETED_AS = ConvertUnitIntegerField(FourCC('utar')) ---@type unitintegerfield
UNIT_IF_UNIT_CLASSIFICATION = ConvertUnitIntegerField(FourCC('utyp')) ---@type unitintegerfield
UNIT_IF_HIT_POINTS_REGENERATION_TYPE = ConvertUnitIntegerField(FourCC('uhrt')) ---@type unitintegerfield
UNIT_IF_PLACEMENT_PREVENTED_BY = ConvertUnitIntegerField(FourCC('upar')) ---@type unitintegerfield
UNIT_IF_PRIMARY_ATTRIBUTE = ConvertUnitIntegerField(FourCC('upra')) ---@type unitintegerfield
---@alias unitIntegerField unitintegerfield
---| `UNIT_IF_DEFENSE_TYPE` # 'udty'
---| `UNIT_IF_ARMOR_TYPE` # 'uarm'
---| `UNIT_IF_LOOPING_FADE_IN_RATE` # 'ulfi'
---| `UNIT_IF_LOOPING_FADE_OUT_RATE` # 'ulfo'
---| `UNIT_IF_AGILITY` # 'uagc'
---| `UNIT_IF_INTELLIGENCE` # 'uinc'
---| `UNIT_IF_STRENGTH` # 'ustc'
---| `UNIT_IF_AGILITY_PERMANENT` # 'uagm'
---| `UNIT_IF_INTELLIGENCE_PERMANENT` # 'uinm'
---| `UNIT_IF_STRENGTH_PERMANENT` # 'ustm'
---| `UNIT_IF_AGILITY_WITH_BONUS` # 'uagb'
---| `UNIT_IF_INTELLIGENCE_WITH_BONUS` # 'uinb'
---| `UNIT_IF_STRENGTH_WITH_BONUS` # 'ustb'
---| `UNIT_IF_GOLD_BOUNTY_AWARDED_NUMBER_OF_DICE` # 'ubdi'
---| `UNIT_IF_GOLD_BOUNTY_AWARDED_BASE` # 'ubba'
---| `UNIT_IF_GOLD_BOUNTY_AWARDED_SIDES_PER_DIE` # 'ubsi'
---| `UNIT_IF_LUMBER_BOUNTY_AWARDED_NUMBER_OF_DICE` # 'ulbd'
---| `UNIT_IF_LUMBER_BOUNTY_AWARDED_BASE` # 'ulba'
---| `UNIT_IF_LUMBER_BOUNTY_AWARDED_SIDES_PER_DIE` # 'ulbs'
---| `UNIT_IF_LEVEL` # 'ulev'
---| `UNIT_IF_FORMATION_RANK` # 'ufor'
---| `UNIT_IF_ORIENTATION_INTERPOLATION` # 'uori'
---| `UNIT_IF_ELEVATION_SAMPLE_POINTS` # 'uept'
---| `UNIT_IF_TINTING_COLOR_RED` # 'uclr'
---| `UNIT_IF_TINTING_COLOR_GREEN` # 'uclg'
---| `UNIT_IF_TINTING_COLOR_BLUE` # 'uclb'
---| `UNIT_IF_TINTING_COLOR_ALPHA` # 'ucal'
---| `UNIT_IF_MOVE_TYPE` # 'umvt'
---| `UNIT_IF_TARGETED_AS` # 'utar'
---| `UNIT_IF_UNIT_CLASSIFICATION` # 'utyp'
---| `UNIT_IF_HIT_POINTS_REGENERATION_TYPE` # 'uhrt'
---| `UNIT_IF_PLACEMENT_PREVENTED_BY` # 'upar'
---| `UNIT_IF_PRIMARY_ATTRIBUTE` # 'upra'

UNIT_RF_STRENGTH_PER_LEVEL = ConvertUnitRealField(FourCC('ustp')) ---@type unitrealfield
UNIT_RF_AGILITY_PER_LEVEL = ConvertUnitRealField(FourCC('uagp')) ---@type unitrealfield
UNIT_RF_INTELLIGENCE_PER_LEVEL = ConvertUnitRealField(FourCC('uinp')) ---@type unitrealfield
UNIT_RF_HIT_POINTS_REGENERATION_RATE = ConvertUnitRealField(FourCC('uhpr')) ---@type unitrealfield
UNIT_RF_MANA_REGENERATION = ConvertUnitRealField(FourCC('umpr')) ---@type unitrealfield
UNIT_RF_DEATH_TIME = ConvertUnitRealField(FourCC('udtm')) ---@type unitrealfield
UNIT_RF_FLY_HEIGHT = ConvertUnitRealField(FourCC('ufyh')) ---@type unitrealfield
UNIT_RF_TURN_RATE = ConvertUnitRealField(FourCC('umvr')) ---@type unitrealfield
UNIT_RF_ELEVATION_SAMPLE_RADIUS = ConvertUnitRealField(FourCC('uerd')) ---@type unitrealfield
UNIT_RF_FOG_OF_WAR_SAMPLE_RADIUS = ConvertUnitRealField(FourCC('ufrd')) ---@type unitrealfield
UNIT_RF_MAXIMUM_PITCH_ANGLE_DEGREES = ConvertUnitRealField(FourCC('umxp')) ---@type unitrealfield
UNIT_RF_MAXIMUM_ROLL_ANGLE_DEGREES = ConvertUnitRealField(FourCC('umxr')) ---@type unitrealfield
UNIT_RF_SCALING_VALUE = ConvertUnitRealField(FourCC('usca')) ---@type unitrealfield
UNIT_RF_ANIMATION_RUN_SPEED = ConvertUnitRealField(FourCC('urun')) ---@type unitrealfield
UNIT_RF_SELECTION_SCALE = ConvertUnitRealField(FourCC('ussc')) ---@type unitrealfield
UNIT_RF_SELECTION_CIRCLE_HEIGHT = ConvertUnitRealField(FourCC('uslz')) ---@type unitrealfield
UNIT_RF_SHADOW_IMAGE_HEIGHT = ConvertUnitRealField(FourCC('ushh')) ---@type unitrealfield
UNIT_RF_SHADOW_IMAGE_WIDTH = ConvertUnitRealField(FourCC('ushw')) ---@type unitrealfield
UNIT_RF_SHADOW_IMAGE_CENTER_X = ConvertUnitRealField(FourCC('ushx')) ---@type unitrealfield
UNIT_RF_SHADOW_IMAGE_CENTER_Y = ConvertUnitRealField(FourCC('ushy')) ---@type unitrealfield
UNIT_RF_ANIMATION_WALK_SPEED = ConvertUnitRealField(FourCC('uwal')) ---@type unitrealfield
UNIT_RF_DEFENSE = ConvertUnitRealField(FourCC('udfc')) ---@type unitrealfield
--- This field represents a unit's current sight radius. The setter might have special logic, read notes below.
---
--- Note: This is a different field 'usir' than in the object editor: 'usid' for day sight and 'usin' for night.
---
--- Note: If you read a unit's sight radius via `BlzGetUnitRealField(u, UNIT_RF_SIGHT_RADIUS)`,
--- it'll return the unit's *current* sight radius in-game (affected by any bonuses/upgrades they have).
--- So for example, if you have a footman with `day sight = 500, night sight = 1000` and it is morning, it'll return `500`.
--- If it is night time, it'll return `1000`.
--- If it is night time and they have a bonus like goblin night scope, it'll return `1500`.
--- Just be wary that this will also return intermediary values when it is transitioning from day-to-night and night-to-day.
--- For example, if it is transitioning to night and you read that footman's sight, it would gradually return values from `500` to `1000` while the sight is slowly adjusted (e.g. `500, 625.45, 776.32, ... 1000`).
---
--- Similarly, when you modify a unit's sight radius with `BlzSetUnitRealField(u, UNIT_RF_SIGHT_RADIUS, value)`, it sets the unit's current sight radius.
--- It *does* affect both their day and night sight radius, though.
--- It kinda acts as an additive bonus to the sight radius depending on the difference between their current sight radius and `value`.
--- For example, if the unit's sight radius is currently `500` (day time) and you run `BlzSetUnitRealField(u, UNIT_RF_SIGHT_RADIUS, 750)`,
--- it'll effectively be like adding a `+250 sight radius` buff to the unit.
--- So when it becomes night time, they'll have `1250` sight radius instead of `1000`.
---
--- Note: The sight radius increases in discrete steps up to a maximum value ~1800.
--- - The unit is blind at 0 - 63.
--- - The next level is 64 - 191.
--- - The next levels are followed by steps of 128 (192, 320 etc.)
--- - The level 192 - 319 seems to be buggy (see image at source).
--- - 1728 is the last maximum value for sight radius.
---
--- Source: <https://d1stats.ru/blogs-vision/?lang=en>
UNIT_RF_SIGHT_RADIUS = ConvertUnitRealField(FourCC('usir')) ---@type unitrealfield
UNIT_RF_PRIORITY = ConvertUnitRealField(FourCC('upri')) ---@type unitrealfield
UNIT_RF_SPEED = ConvertUnitRealField(FourCC('umvc')) ---@type unitrealfield
UNIT_RF_OCCLUDER_HEIGHT = ConvertUnitRealField(FourCC('uocc')) ---@type unitrealfield
UNIT_RF_HP = ConvertUnitRealField(FourCC('uhpc')) ---@type unitrealfield
UNIT_RF_MANA = ConvertUnitRealField(FourCC('umpc')) ---@type unitrealfield
UNIT_RF_ACQUISITION_RANGE = ConvertUnitRealField(FourCC('uacq')) ---@type unitrealfield
UNIT_RF_CAST_BACK_SWING = ConvertUnitRealField(FourCC('ucbs')) ---@type unitrealfield
UNIT_RF_CAST_POINT = ConvertUnitRealField(FourCC('ucpt')) ---@type unitrealfield
UNIT_RF_MINIMUM_ATTACK_RANGE = ConvertUnitRealField(FourCC('uamn')) ---@type unitrealfield
---@alias unitRealField unitrealfield
---| `UNIT_RF_STRENGTH_PER_LEVEL` # 'ustp'
---| `UNIT_RF_AGILITY_PER_LEVEL` # 'uagp'
---| `UNIT_RF_INTELLIGENCE_PER_LEVEL` # 'uinp'
---| `UNIT_RF_HIT_POINTS_REGENERATION_RATE` # 'uhpr'
---| `UNIT_RF_MANA_REGENERATION` # 'umpr'
---| `UNIT_RF_DEATH_TIME` # 'udtm'
---| `UNIT_RF_FLY_HEIGHT` # 'ufyh'
---| `UNIT_RF_TURN_RATE` # 'umvr'
---| `UNIT_RF_ELEVATION_SAMPLE_RADIUS` # 'uerd'
---| `UNIT_RF_FOG_OF_WAR_SAMPLE_RADIUS` # 'ufrd'
---| `UNIT_RF_MAXIMUM_PITCH_ANGLE_DEGREES` # 'umxp'
---| `UNIT_RF_MAXIMUM_ROLL_ANGLE_DEGREES` # 'umxr'
---| `UNIT_RF_SCALING_VALUE` # 'usca'
---| `UNIT_RF_ANIMATION_RUN_SPEED` # 'urun'
---| `UNIT_RF_SELECTION_SCALE` # 'ussc'
---| `UNIT_RF_SELECTION_CIRCLE_HEIGHT` # 'uslz'
---| `UNIT_RF_SHADOW_IMAGE_HEIGHT` # 'ushh'
---| `UNIT_RF_SHADOW_IMAGE_WIDTH` # 'ushw'
---| `UNIT_RF_SHADOW_IMAGE_CENTER_X` # 'ushx'
---| `UNIT_RF_SHADOW_IMAGE_CENTER_Y` # 'ushy'
---| `UNIT_RF_ANIMATION_WALK_SPEED` # 'uwal'
---| `UNIT_RF_DEFENSE` # 'udfc'
---| `UNIT_RF_SIGHT_RADIUS` # 'usir'
---| `UNIT_RF_PRIORITY` # 'upri'
---| `UNIT_RF_SPEED` # 'umvc'
---| `UNIT_RF_OCCLUDER_HEIGHT` # 'uocc'
---| `UNIT_RF_HP` # 'uhpc'
---| `UNIT_RF_MANA` # 'umpc'
---| `UNIT_RF_ACQUISITION_RANGE` # 'uacq'
---| `UNIT_RF_CAST_BACK_SWING` # 'ucbs'
---| `UNIT_RF_CAST_POINT` # 'ucpt'
---| `UNIT_RF_MINIMUM_ATTACK_RANGE` # 'uamn'

UNIT_BF_RAISABLE = ConvertUnitBooleanField(FourCC('urai')) ---@type unitbooleanfield
UNIT_BF_DECAYABLE = ConvertUnitBooleanField(FourCC('udec')) ---@type unitbooleanfield
UNIT_BF_IS_A_BUILDING = ConvertUnitBooleanField(FourCC('ubdg')) ---@type unitbooleanfield
UNIT_BF_USE_EXTENDED_LINE_OF_SIGHT = ConvertUnitBooleanField(FourCC('ulos')) ---@type unitbooleanfield
UNIT_BF_NEUTRAL_BUILDING_SHOWS_MINIMAP_ICON = ConvertUnitBooleanField(FourCC('unbm')) ---@type unitbooleanfield
UNIT_BF_HERO_HIDE_HERO_INTERFACE_ICON = ConvertUnitBooleanField(FourCC('uhhb')) ---@type unitbooleanfield
UNIT_BF_HERO_HIDE_HERO_MINIMAP_DISPLAY = ConvertUnitBooleanField(FourCC('uhhm')) ---@type unitbooleanfield
UNIT_BF_HERO_HIDE_HERO_DEATH_MESSAGE = ConvertUnitBooleanField(FourCC('uhhd')) ---@type unitbooleanfield
UNIT_BF_HIDE_MINIMAP_DISPLAY = ConvertUnitBooleanField(FourCC('uhom')) ---@type unitbooleanfield
UNIT_BF_SCALE_PROJECTILES = ConvertUnitBooleanField(FourCC('uscb')) ---@type unitbooleanfield
UNIT_BF_SELECTION_CIRCLE_ON_WATER = ConvertUnitBooleanField(FourCC('usew')) ---@type unitbooleanfield
UNIT_BF_HAS_WATER_SHADOW = ConvertUnitBooleanField(FourCC('ushr')) ---@type unitbooleanfield
---@alias unitBooleanField unitbooleanfield
---| `UNIT_BF_RAISABLE` # 'urai'
---| `UNIT_BF_DECAYABLE` # 'udec'
---| `UNIT_BF_IS_A_BUILDING` # 'ubdg'
---| `UNIT_BF_USE_EXTENDED_LINE_OF_SIGHT` # 'ulos'
---| `UNIT_BF_NEUTRAL_BUILDING_SHOWS_MINIMAP_ICON` # 'unbm'
---| `UNIT_BF_HERO_HIDE_HERO_INTERFACE_ICON` # 'uhhb'
---| `UNIT_BF_HERO_HIDE_HERO_MINIMAP_DISPLAY` # 'uhhm'
---| `UNIT_BF_HERO_HIDE_HERO_DEATH_MESSAGE` # 'uhhd'
---| `UNIT_BF_HIDE_MINIMAP_DISPLAY` # 'uhom'
---| `UNIT_BF_SCALE_PROJECTILES` # 'uscb'
---| `UNIT_BF_SELECTION_CIRCLE_ON_WATER` # 'usew'
---| `UNIT_BF_HAS_WATER_SHADOW` # 'ushr'

UNIT_SF_NAME = ConvertUnitStringField(FourCC('unam')) ---@type unitstringfield
--- Although this field holds multiple entries in World Editor ('upro'/"Propernames"),
--- in game only the currently set proper name is returned/modified. Therefore it's impossible
--- to retrieve the entire list via API.
---
--- **Example (Lua, 2.0.2):**
---
--- ```{.lua}
--- h3 = CreateUnit(Player(0), FourCC("Hamg"), -30, 0, 90)
--- print(BlzGetUnitStringField(h3, UNIT_SF_PROPER_NAMES))
---
--- print(BlzSetUnitStringField(h3, UNIT_SF_PROPER_NAMES, "proper name abc"))
--- print(GetHeroProperName(h3))
--- ```
---@see GetHeroProperName equivalent of addressing this field
---@see BlzSetHeroProperName equivalent of addressing this field
---@see BlzSetUnitStringField
UNIT_SF_PROPER_NAMES = ConvertUnitStringField(FourCC('upro')) ---@type unitstringfield
UNIT_SF_GROUND_TEXTURE = ConvertUnitStringField(FourCC('uubs')) ---@type unitstringfield
UNIT_SF_SHADOW_IMAGE_UNIT = ConvertUnitStringField(FourCC('ushu')) ---@type unitstringfield
---@alias unitStringField unitstringfield
---| `UNIT_SF_NAME` # 'unam'
---| `UNIT_SF_PROPER_NAMES` # 'upro'
---| `UNIT_SF_GROUND_TEXTURE` # 'uubs'
---| `UNIT_SF_SHADOW_IMAGE_UNIT` # 'ushu'

-- Unit Weapon

---@see BlzGetUnitDiceNumber equivalent of addressing this field
---@see BlzSetUnitDiceNumber equivalent of addressing this field
UNIT_WEAPON_IF_ATTACK_DAMAGE_NUMBER_OF_DICE = ConvertUnitWeaponIntegerField(FourCC('ua1d')) ---@type unitweaponintegerfield
---@see BlzGetUnitBaseDamage equivalent of addressing this field
---@see BlzSetUnitBaseDamage equivalent of addressing this field
UNIT_WEAPON_IF_ATTACK_DAMAGE_BASE = ConvertUnitWeaponIntegerField(FourCC('ua1b')) ---@type unitweaponintegerfield
---@see BlzGetUnitDiceSides equivalent of addressing this field
---@see BlzSetUnitDiceSides equivalent of addressing this field
UNIT_WEAPON_IF_ATTACK_DAMAGE_SIDES_PER_DIE = ConvertUnitWeaponIntegerField(FourCC('ua1s')) ---@type unitweaponintegerfield
--- Note: GET works, SET is ignored
UNIT_WEAPON_IF_ATTACK_MAXIMUM_NUMBER_OF_TARGETS = ConvertUnitWeaponIntegerField(FourCC('utc1')) ---@type unitweaponintegerfield
--- Note: Works as intended
UNIT_WEAPON_IF_ATTACK_ATTACK_TYPE = ConvertUnitWeaponIntegerField(FourCC('ua1t')) ---@type unitweaponintegerfield
--- Note: Works as intended
UNIT_WEAPON_IF_ATTACK_WEAPON_SOUND = ConvertUnitWeaponIntegerField(FourCC('ucs1')) ---@type unitweaponintegerfield
--- Note: Doesn't work/crashes (version?)
UNIT_WEAPON_IF_ATTACK_AREA_OF_EFFECT_TARGETS = ConvertUnitWeaponIntegerField(FourCC('ua1p')) ---@type unitweaponintegerfield
--- Used to access WorldEditor's unit data field "Combat - Attack 1/2 - Targets Allowed" (ua1g/ua2g aka targs1/targs2) which is a bitfield for allowed types.
---
--- Indexing starts from zero, hence access "Attack 1" with index 0 and "Attack 2" with index 1. Units can only have 2 attacks max.
---
--- Notes:
--- - Works as intended
--- - Each type has a corresponding bit if targetting is enabled
--- - Terrain = 0, -- bug or not implemented? Appears to use default
--- - None = 1, -- disables weapon, weird behavior, beware <https://github.com/lep/jassdoc/issues/129>
---
--- **Example (Lua):**
---
--- ```{.lua}
--- function printUnitAttacks(unitType)
--- 	local u = CreateUnit(Player(0), FourCC(unitType), -30, 0, 90)
--- 	local wpn0 = BlzGetUnitWeaponIntegerField(u, UNIT_WEAPON_IF_ATTACK_TARGETS_ALLOWED, 0)
--- 	local wpn1 = BlzGetUnitWeaponIntegerField(u, UNIT_WEAPON_IF_ATTACK_TARGETS_ALLOWED, 1)
--- 	local wpn2 = BlzGetUnitWeaponIntegerField(u, UNIT_WEAPON_IF_ATTACK_TARGETS_ALLOWED, 2)
--- 	print(string.format("%4s: %14d %14d %6d", unitType, wpn0, wpn1, wpn2))
--- 	RemoveUnit(u)
--- end
--- print("unitType | idx0, idx1, idx2 (if buggy)")
--- printUnitAttacks("hgry")
--- ```
---
--- ```{.lua}
--- TARGETS_ALLOWED = {
--- 	Terrain = 0, -- bug or not implemented? Appears to use default
--- 	None = 1, -- disables weapon, weird behavior, beware
--- 	Ground = 1 << 1,
--- 	Air = 1 << 2,
--- 	Structure = 1 << 3,
--- 	Ward = 1 << 4,
--- 	Item = 1 << 5,
--- 	Tree = 1 << 6,
--- 	Wall = 1 << 7,
--- 	Debris = 1 << 8,
--- 	Decoration = 1 << 9,
--- 	Bridge = 1 << 10,
---
--- 	Self = 1 << 12,
--- 	PlayerUnits = 1 << 13,
--- 	Allies = 1 << 14,
--- 	Neutral = 1 << 15,
--- 	Enemy = 1 << 16,
---
--- 	Vulnerable = 1 << 20,
--- 	Invulnerable = 1 << 21,
--- 	Hero = 1 << 22,
--- 	NonHero = 1 << 23,
--- 	Alive = 1 << 24,
--- 	Dead = 1 << 25,
--- 	Organic = 1 << 26,
--- 	Mechanical = 1 << 27,
--- 	NonSapper = 1 << 28,
--- 	Sapper = 1 << 29,
--- 	NonAncient = 1 << 30,
--- 	Ancient = 1 << 31,
---
--- 	NotSelf = PlayerUnits | Allies | Neutral | Enemy,
--- 	Friend = PlayerUnits | Allies,
--- 	DefaultWE = Ground | Air | Structure | Self | PlayerUnits | Allied | Neutral | Enemy | Vulnerable | Hero | NonHero | Alive | Organic | Mech | NonSapper | Sapper | NonAncient | Ancient -- -36573170; when nothing was selected
--- }
--- ```
UNIT_WEAPON_IF_ATTACK_TARGETS_ALLOWED = ConvertUnitWeaponIntegerField(FourCC('ua1g')) ---@type unitweaponintegerfield
---@alias unitWeaponIntegerField unitweaponintegerfield
---| `UNIT_WEAPON_IF_ATTACK_DAMAGE_NUMBER_OF_DICE` # 'ua1d'
---| `UNIT_WEAPON_IF_ATTACK_DAMAGE_BASE` # 'ua1b'
---| `UNIT_WEAPON_IF_ATTACK_DAMAGE_SIDES_PER_DIE` # 'ua1s'
---| `UNIT_WEAPON_IF_ATTACK_MAXIMUM_NUMBER_OF_TARGETS` # 'utc1'
---| `UNIT_WEAPON_IF_ATTACK_ATTACK_TYPE` # 'ua1t'
---| `UNIT_WEAPON_IF_ATTACK_WEAPON_SOUND` # 'ucs1'
---| `UNIT_WEAPON_IF_ATTACK_AREA_OF_EFFECT_TARGETS` # 'ua1p'
---| `UNIT_WEAPON_IF_ATTACK_TARGETS_ALLOWED` # 'ua1g'

--- Note: Seems to work though I can't tell the difference
UNIT_WEAPON_RF_ATTACK_BACKSWING_POINT = ConvertUnitWeaponRealField(FourCC('ubs1')) ---@type unitweaponrealfield
--- Note: Works as intended
UNIT_WEAPON_RF_ATTACK_DAMAGE_POINT = ConvertUnitWeaponRealField(FourCC('udp1')) ---@type unitweaponrealfield
UNIT_WEAPON_RF_ATTACK_BASE_COOLDOWN = ConvertUnitWeaponRealField(FourCC('ua1c')) ---@type unitweaponrealfield
--- Note: GET works, SET is ignored.
UNIT_WEAPON_RF_ATTACK_DAMAGE_LOSS_FACTOR = ConvertUnitWeaponRealField(FourCC('udl1')) ---@type unitweaponrealfield
--- Note: Sets small and attack cooldown to same value.
UNIT_WEAPON_RF_ATTACK_DAMAGE_FACTOR_MEDIUM = ConvertUnitWeaponRealField(FourCC('uhd1')) ---@type unitweaponrealfield
--- Note: Sets attack cooldown to same value.
UNIT_WEAPON_RF_ATTACK_DAMAGE_FACTOR_SMALL = ConvertUnitWeaponRealField(FourCC('uqd1')) ---@type unitweaponrealfield
--- Note: GET works, SET is ignored.
UNIT_WEAPON_RF_ATTACK_DAMAGE_SPILL_DISTANCE = ConvertUnitWeaponRealField(FourCC('usd1')) ---@type unitweaponrealfield
--- Note: GET works, SET is ignored.
UNIT_WEAPON_RF_ATTACK_DAMAGE_SPILL_RADIUS = ConvertUnitWeaponRealField(FourCC('usr1')) ---@type unitweaponrealfield
--- Note: Works as intended
UNIT_WEAPON_RF_ATTACK_PROJECTILE_SPEED = ConvertUnitWeaponRealField(FourCC('ua1z')) ---@type unitweaponrealfield
--- Note: Works as intended
UNIT_WEAPON_RF_ATTACK_PROJECTILE_ARC = ConvertUnitWeaponRealField(FourCC('uma1')) ---@type unitweaponrealfield
--- Note: Sets medium, small and attack cooldown to same value.
UNIT_WEAPON_RF_ATTACK_AREA_OF_EFFECT_FULL_DAMAGE = ConvertUnitWeaponRealField(FourCC('ua1f')) ---@type unitweaponrealfield
--- Note: Sets small and attack cooldown to same value.
UNIT_WEAPON_RF_ATTACK_AREA_OF_EFFECT_MEDIUM_DAMAGE = ConvertUnitWeaponRealField(FourCC('ua1h')) ---@type unitweaponrealfield
--- Note: Sets attack cooldown to same value.
UNIT_WEAPON_RF_ATTACK_AREA_OF_EFFECT_SMALL_DAMAGE = ConvertUnitWeaponRealField(FourCC('ua1q')) ---@type unitweaponrealfield
--- Note: Index is +1 (offset by +1?), adds amount to value instead of setting the value
UNIT_WEAPON_RF_ATTACK_RANGE = ConvertUnitWeaponRealField(FourCC('ua1r')) ---@type unitweaponrealfield
---@alias unitWeaponRealField unitweaponrealfield
---| `UNIT_WEAPON_RF_ATTACK_BACKSWING_POINT` # 'ubs1'
---| `UNIT_WEAPON_RF_ATTACK_DAMAGE_POINT` # 'udp1'
---| `UNIT_WEAPON_RF_ATTACK_BASE_COOLDOWN` # 'ua1c'
---| `UNIT_WEAPON_RF_ATTACK_DAMAGE_LOSS_FACTOR` # 'udl1'
---| `UNIT_WEAPON_RF_ATTACK_DAMAGE_FACTOR_MEDIUM` # 'uhd1'
---| `UNIT_WEAPON_RF_ATTACK_DAMAGE_FACTOR_SMALL` # 'uqd1'
---| `UNIT_WEAPON_RF_ATTACK_DAMAGE_SPILL_DISTANCE` # 'usd1'
---| `UNIT_WEAPON_RF_ATTACK_DAMAGE_SPILL_RADIUS` # 'usr1'
---| `UNIT_WEAPON_RF_ATTACK_PROJECTILE_SPEED` # 'ua1z'
---| `UNIT_WEAPON_RF_ATTACK_PROJECTILE_ARC` # 'uma1'
---| `UNIT_WEAPON_RF_ATTACK_AREA_OF_EFFECT_FULL_DAMAGE` # 'ua1f'
---| `UNIT_WEAPON_RF_ATTACK_AREA_OF_EFFECT_MEDIUM_DAMAGE` # 'ua1h'
---| `UNIT_WEAPON_RF_ATTACK_AREA_OF_EFFECT_SMALL_DAMAGE` # 'ua1q'
---| `UNIT_WEAPON_RF_ATTACK_RANGE` # 'ua1r'

--- Note: Can set to false, not to true. Will remove attack/stop(/hold?) buttons, not the actual attack tooltip.
UNIT_WEAPON_BF_ATTACK_SHOW_UI = ConvertUnitWeaponBooleanField(FourCC('uwu1')) ---@type unitweaponbooleanfield
--- Note: Works as intended
UNIT_WEAPON_BF_ATTACKS_ENABLED = ConvertUnitWeaponBooleanField(FourCC('uaen')) ---@type unitweaponbooleanfield
--- Note: Ignored (always returns true?)
UNIT_WEAPON_BF_ATTACK_PROJECTILE_HOMING_ENABLED = ConvertUnitWeaponBooleanField(FourCC('umh1')) ---@type unitweaponbooleanfield
---@alias unitWeaponBooleanField unitweaponbooleanfield
---| `UNIT_WEAPON_BF_ATTACK_SHOW_UI` # 'uwu1'
---| `UNIT_WEAPON_BF_ATTACKS_ENABLED` # 'uaen'
---| `UNIT_WEAPON_BF_ATTACK_PROJECTILE_HOMING_ENABLED` # 'umh1'

--- Note: Works as intended
UNIT_WEAPON_SF_ATTACK_PROJECTILE_ART = ConvertUnitWeaponStringField(FourCC('ua1m')) ---@type unitweaponstringfield
---@alias unitWeaponStringField unitweaponstringfield
---| `UNIT_WEAPON_SF_ATTACK_PROJECTILE_ART` # 'ua1m'

-- Move Type

MOVE_TYPE_UNKNOWN = ConvertMoveType(0) ---@type movetype
MOVE_TYPE_FOOT = ConvertMoveType(1) ---@type movetype
MOVE_TYPE_FLY = ConvertMoveType(2) ---@type movetype
MOVE_TYPE_HORSE = ConvertMoveType(4) ---@type movetype
MOVE_TYPE_HOVER = ConvertMoveType(8) ---@type movetype
MOVE_TYPE_FLOAT = ConvertMoveType(16) ---@type movetype
MOVE_TYPE_AMPHIBIOUS = ConvertMoveType(32) ---@type movetype
MOVE_TYPE_UNBUILDABLE = ConvertMoveType(64) ---@type movetype
---@alias moveType movetype
---| `MOVE_TYPE_UNKNOWN` # 0
---| `MOVE_TYPE_FOOT` # 1
---| `MOVE_TYPE_FLY` # 2
---| `MOVE_TYPE_HORSE` # 4
---| `MOVE_TYPE_HOVER` # 8
---| `MOVE_TYPE_FLOAT` # 16
---| `MOVE_TYPE_AMPHIBIOUS` # 32
---| `MOVE_TYPE_UNBUILDABLE` # 64

-- Target Flag

--- Unused.
TARGET_FLAG_NONE = ConvertTargetFlag(1) ---@type targetflag
--- Unused.
TARGET_FLAG_GROUND = ConvertTargetFlag(2) ---@type targetflag
--- Unused.
TARGET_FLAG_AIR = ConvertTargetFlag(4) ---@type targetflag
--- Unused.
TARGET_FLAG_STRUCTURE = ConvertTargetFlag(8) ---@type targetflag
--- Unused.
TARGET_FLAG_WARD = ConvertTargetFlag(16) ---@type targetflag
--- Unused.
TARGET_FLAG_ITEM = ConvertTargetFlag(32) ---@type targetflag
--- Unused.
TARGET_FLAG_TREE = ConvertTargetFlag(64) ---@type targetflag
--- Unused.
TARGET_FLAG_WALL = ConvertTargetFlag(128) ---@type targetflag
--- Unused.
TARGET_FLAG_DEBRIS = ConvertTargetFlag(256) ---@type targetflag
--- Unused.
TARGET_FLAG_DECORATION = ConvertTargetFlag(512) ---@type targetflag
--- Unused.
TARGET_FLAG_BRIDGE = ConvertTargetFlag(1024) ---@type targetflag
---@alias targetFlag targetflag
---| `TARGET_FLAG_NONE` # 1
---| `TARGET_FLAG_GROUND` # 2
---| `TARGET_FLAG_AIR` # 4
---| `TARGET_FLAG_STRUCTURE` # 8
---| `TARGET_FLAG_WARD` # 16
---| `TARGET_FLAG_ITEM` # 32
---| `TARGET_FLAG_TREE` # 64
---| `TARGET_FLAG_WALL` # 128
---| `TARGET_FLAG_DEBRIS` # 256
---| `TARGET_FLAG_DECORATION` # 512
---| `TARGET_FLAG_BRIDGE` # 1024

-- defense type
DEFENSE_TYPE_LIGHT = ConvertDefenseType(0) ---@type defensetype
DEFENSE_TYPE_MEDIUM = ConvertDefenseType(1) ---@type defensetype
DEFENSE_TYPE_LARGE = ConvertDefenseType(2) ---@type defensetype
DEFENSE_TYPE_FORT = ConvertDefenseType(3) ---@type defensetype
DEFENSE_TYPE_NORMAL = ConvertDefenseType(4) ---@type defensetype
DEFENSE_TYPE_HERO = ConvertDefenseType(5) ---@type defensetype
DEFENSE_TYPE_DIVINE = ConvertDefenseType(6) ---@type defensetype
DEFENSE_TYPE_NONE = ConvertDefenseType(7) ---@type defensetype
---@alias defenseType defensetype
---| `DEFENSE_TYPE_LIGHT` # 0
---| `DEFENSE_TYPE_MEDIUM` # 1
---| `DEFENSE_TYPE_LARGE` # 2
---| `DEFENSE_TYPE_FORT` # 3
---| `DEFENSE_TYPE_NORMAL` # 4
---| `DEFENSE_TYPE_HERO` # 5
---| `DEFENSE_TYPE_DIVINE` # 6
---| `DEFENSE_TYPE_NONE` # 7

-- Hero Attribute
HERO_ATTRIBUTE_STR = ConvertHeroAttribute(1) ---@type heroattribute
HERO_ATTRIBUTE_INT = ConvertHeroAttribute(2) ---@type heroattribute
HERO_ATTRIBUTE_AGI = ConvertHeroAttribute(3) ---@type heroattribute
---@alias heroAttribute heroattribute
---| `HERO_ATTRIBUTE_STR` # 1
---| `HERO_ATTRIBUTE_INT` # 2
---| `HERO_ATTRIBUTE_AGI` # 3

-- Armor Type
ARMOR_TYPE_WHOKNOWS = ConvertArmorType(0) ---@type armortype
ARMOR_TYPE_FLESH = ConvertArmorType(1) ---@type armortype
ARMOR_TYPE_METAL = ConvertArmorType(2) ---@type armortype
ARMOR_TYPE_WOOD = ConvertArmorType(3) ---@type armortype
ARMOR_TYPE_ETHREAL = ConvertArmorType(4) ---@type armortype
ARMOR_TYPE_STONE = ConvertArmorType(5) ---@type armortype
---@alias armorType armortype
---| `ARMOR_TYPE_WHOKNOWS` # 0
---| `ARMOR_TYPE_FLESH` # 1
---| `ARMOR_TYPE_METAL` # 2
---| `ARMOR_TYPE_WOOD` # 3
---| `ARMOR_TYPE_ETHREAL` # 4
---| `ARMOR_TYPE_STONE` # 5

-- Regeneration Type
REGENERATION_TYPE_NONE = ConvertRegenType(0) ---@type regentype
REGENERATION_TYPE_ALWAYS = ConvertRegenType(1) ---@type regentype
REGENERATION_TYPE_BLIGHT = ConvertRegenType(2) ---@type regentype
REGENERATION_TYPE_DAY = ConvertRegenType(3) ---@type regentype
REGENERATION_TYPE_NIGHT = ConvertRegenType(4) ---@type regentype
---@alias regenType regentype
---| `REGENERATION_TYPE_NONE` # 0
---| `REGENERATION_TYPE_ALWAYS` # 1
---| `REGENERATION_TYPE_BLIGHT` # 2
---| `REGENERATION_TYPE_DAY` # 3
---| `REGENERATION_TYPE_NIGHT` # 4

-- Unit Category
UNIT_CATEGORY_GIANT = ConvertUnitCategory(1) ---@type unitcategory
UNIT_CATEGORY_UNDEAD = ConvertUnitCategory(2) ---@type unitcategory
UNIT_CATEGORY_SUMMONED = ConvertUnitCategory(4) ---@type unitcategory
UNIT_CATEGORY_MECHANICAL = ConvertUnitCategory(8) ---@type unitcategory
UNIT_CATEGORY_PEON = ConvertUnitCategory(16) ---@type unitcategory
UNIT_CATEGORY_SAPPER = ConvertUnitCategory(32) ---@type unitcategory
UNIT_CATEGORY_TOWNHALL = ConvertUnitCategory(64) ---@type unitcategory
UNIT_CATEGORY_ANCIENT = ConvertUnitCategory(128) ---@type unitcategory
UNIT_CATEGORY_NEUTRAL = ConvertUnitCategory(256) ---@type unitcategory
UNIT_CATEGORY_WARD = ConvertUnitCategory(512) ---@type unitcategory
UNIT_CATEGORY_STANDON = ConvertUnitCategory(1024) ---@type unitcategory
UNIT_CATEGORY_TAUREN = ConvertUnitCategory(2048) ---@type unitcategory
---@alias unitCategory unitcategory
---| `UNIT_CATEGORY_GIANT` # 1
---| `UNIT_CATEGORY_UNDEAD` # 2
---| `UNIT_CATEGORY_SUMMONED` # 4
---| `UNIT_CATEGORY_MECHANICAL` # 8
---| `UNIT_CATEGORY_PEON` # 16
---| `UNIT_CATEGORY_SAPPER` # 32
---| `UNIT_CATEGORY_TOWNHALL` # 64
---| `UNIT_CATEGORY_ANCIENT` # 128
---| `UNIT_CATEGORY_NEUTRAL` # 256
---| `UNIT_CATEGORY_WARD` # 512
---| `UNIT_CATEGORY_STANDON` # 1024
---| `UNIT_CATEGORY_TAUREN` # 2048

-- Pathing Flag
PATHING_FLAG_UNWALKABLE = ConvertPathingFlag(2) ---@type pathingflag
PATHING_FLAG_UNFLYABLE = ConvertPathingFlag(4) ---@type pathingflag
PATHING_FLAG_UNBUILDABLE = ConvertPathingFlag(8) ---@type pathingflag
PATHING_FLAG_UNPEONHARVEST = ConvertPathingFlag(16) ---@type pathingflag
PATHING_FLAG_BLIGHTED = ConvertPathingFlag(32) ---@type pathingflag
PATHING_FLAG_UNFLOATABLE = ConvertPathingFlag(64) ---@type pathingflag
PATHING_FLAG_UNAMPHIBIOUS = ConvertPathingFlag(128) ---@type pathingflag
PATHING_FLAG_UNITEMPLACABLE = ConvertPathingFlag(256) ---@type pathingflag
---@alias pathingFlag pathingflag
---| `PATHING_FLAG_UNWALKABLE` # 2
---| `PATHING_FLAG_UNFLYABLE` # 4
---| `PATHING_FLAG_UNBUILDABLE` # 8
---| `PATHING_FLAG_UNPEONHARVEST` # 16
---| `PATHING_FLAG_BLIGHTED` # 32
---| `PATHING_FLAG_UNFLOATABLE` # 64
---| `PATHING_FLAG_UNAMPHIBIOUS` # 128
---| `PATHING_FLAG_UNITEMPLACABLE` # 256

-- ============================================================================
-- MathAPI

--- 'Conversion - Convert Degrees To Radians'.
--- Converts degrees into radians. This is similar to multiplying the degree value by pi / 2.
---
--- Note: This is slightly more accurate than multiplying the degree value
--- by `bj_PI / 2`. `bj_PI` has a value of 3.14159. This native uses a pi value closer to 3.141592496.
---@param degrees number default: `0`
---@return number
function Deg2Rad(degrees) end

--- Converts a radian value into its degree equivalent.
---@param radians number default: ``
---@return number
function Rad2Deg(radians) end

--- 'Math - Sine'.
--- The domain of the input is all real numbers and the range of the output is -1 to 1 inclusive.
---@param radians number expected to be in radians. default: ``
---@return number
function Sin(radians) end

--- 'Math - Cosine'.
--- The domain of the input is all real numbers and the range of the output is -1 to 1 inclusive.
---@param radians number expected to be in radians. default: ``
---@return number
function Cos(radians) end

---@param radians number default: ``
---@return number
function Tan(radians) end

--- 'Math - Arcsine'. The angle returned is in radians.
---@param y number limits: `[-1,1]`
---@return number radians in range [-Pi/2;Pi/2], `0` for invalid input
function Asin(y) end

--- 'Math - Arccosine'. The angle returned is in radians.
---@param x number limits: [-1,1]
---@return number radians in range [-Pi/2;Pi/2], `0` for invalid input
function Acos(x) end

--- 'Math - Arctangent (From Angle)'. The angle returned is in radians.
---@param x number
---@return number radians in range [-Pi/2;Pi/2], `0` for invalid input
function Atan(x) end

--- 'Math - Arctangent (From Deltas)'. Returns the angle of a vector (x,y).
---@see AngleBetweenPoints
---@param y number
---@param x number
---@return number radians in range (-Pi;Pi], `0`, if `x=0` and `y=0`
function Atan2(y, x) end

-- Returns 0 if x <= 0
---@see DistanceBetweenPoints
---@param x number default: ``
---@return number
function SquareRoot(x) end

-- computes x to the y power
-- y == 0.0       => 1
-- x ==0.0 and y < 0  => 0
---@param x number default: ``
---@param power number default: ``
---@return number
function Pow(x, power) end

--- 'Math - Round'. <br> "Round(`Value`)"
---
--- Since patch 1.32.0.14411
---@param r number default: ``
---@return integer
function MathRound(r) end

-- ============================================================================
-- String Utility API

--- 'Conversion - Convert Integer To Real'. <br> "Real(`Integer`)"
--- Returns a real representation for integer i.
---@param i integer default: `GetUnitPointValueByType` If not an integer or is null, raises an error.
---@return number
function I2R(i) end

--- Returns an integer representation for real r. The output will be rounded towards 0 if it is a real number.
---
--- Lua: Only raises an error if r is null.
---
--- For extermely large values the minimum/maximum representable signed integer will be returned
--- (e.g. for Lua: `math.mininteger`{.lua} and `math.maxinteger`{.lua})
---
--- Note: NaN is not a possible value in Warcraft 3 (always reset to 1.0).
---@param r number default: ``
---@return integer
function R2I(r) end

--- 'Conversion - Convert Integer To String'. <br> "String(`Integer`)"
---@param i integer default: `GetConvertedPlayerId` Raises an error if is null or has no integer representation.
---@return string
function I2S(i) end

---@param r number default: ``
---@return string
function R2S(r) end

---@param r number default: ``
---@param width integer default: ``
---@param precision integer default: ``
---@return string
function R2SW(r, width, precision) end

---@param s string default: ``
---@return integer
function S2I(s) end

---@param s string default: ``
---@return number
function S2R(s) end

--- 'Hashtable - Get Handle ID'. Creates a key from a handle for use in the hashtable.
--- <br> "Key `Handle`."
---@param h handle
---@return integer
function GetHandleId(h) end

---@param source string default: ``
---@param start integer default: ``
---@param end_ integer default: ``
---@return string
function SubString(source, start, end_) end

---@param s string default: ``
---@return integer
function StringLength(s) end

---@param source string default: ``
---@param upper boolean default: ``
---@return string
function StringCase(source, upper) end

---@param s string default: ``
---@return integer
function StringHash(s) end

--- 'Game - Get Localized String'. <br> "Localize(`String`)"
---@param source string default: ``
---@return string
function GetLocalizedString(source) end

---@param source string default: ``
---@return integer
function GetLocalizedHotkey(source) end

-- ============================================================================
--  ( i.e. call SetPlayers before SetPlayerColor...


---@param name string default: ``
function SetMapName(name) end

---@param description string default: ``
function SetMapDescription(description) end

---@param teamcount integer default: ``
function SetTeams(teamcount) end

---@param playercount integer default: ``
function SetPlayers(playercount) end

---@param whichStartLoc integer default: ``
---@param x number default: ``
---@param y number default: ``
function DefineStartLocation(whichStartLoc, x, y) end

---@param whichStartLoc integer default: ``
---@param whichLocation location default: ``
function DefineStartLocationLoc(whichStartLoc, whichLocation) end

---@param whichStartLoc integer default: ``
---@param prioSlotCount integer default: ``
function SetStartLocPrioCount(whichStartLoc, prioSlotCount) end

---@param whichStartLoc integer default: ``
---@param prioSlotIndex integer default: ``
---@param otherStartLocIndex integer default: ``
---@param priority startLocPrio default: ``
function SetStartLocPrio(whichStartLoc, prioSlotIndex, otherStartLocIndex, priority) end

---@param whichStartLoc integer default: ``
---@param prioSlotIndex integer default: ``
---@return integer
function GetStartLocPrioSlot(whichStartLoc, prioSlotIndex) end

---@param whichStartLoc integer default: ``
---@param prioSlotIndex integer default: ``
---@return startLocPrio
function GetStartLocPrio(whichStartLoc, prioSlotIndex) end

---@param whichStartLoc integer default: ``
---@param prioSlotCount integer default: ``
function SetEnemyStartLocPrioCount(whichStartLoc, prioSlotCount) end

---@param whichStartLoc integer default: ``
---@param prioSlotIndex integer default: ``
---@param otherStartLocIndex integer default: ``
---@param priority startLocPrio default: ``
function SetEnemyStartLocPrio(whichStartLoc, prioSlotIndex, otherStartLocIndex, priority) end

---@param whichGameType gameType default: ``
---@param value boolean default: ``
function SetGameTypeSupported(whichGameType, value) end

---@param whichMapFlag mapFlag default: ``
---@param value boolean default: ``
function SetMapFlag(whichMapFlag, value) end

---@param whichPlacementType mapPlacement default: ``
function SetGamePlacement(whichPlacementType) end

---@see GetGameSpeed
---@see CinematicModeExBJ usage example
---@param whichspeed gameSpeed default: ``
function SetGameSpeed(whichspeed) end

---@see GetGameDifficulty
---@param whichdifficulty gameDifficulty default: ``
function SetGameDifficulty(whichdifficulty) end

---@param whichdensity mapDensity default: ``
function SetResourceDensity(whichdensity) end

---@param whichdensity mapDensity default: ``
function SetCreatureDensity(whichdensity) end

--- 'Game - Number Of Teams'. <br> "Number of teams"
---@see GetPlayerTeam
---@return integer teamCount
function GetTeams() end

--- 'Game - Number Of Players'. <br> "Number of players"
---@return integer playerCount
function GetPlayers() end

---@param whichGameType gameType default: ``
---@return boolean
function IsGameTypeSupported(whichGameType) end

---@return gameType
function GetGameTypeSelected() end

--- 'Game - Map Flag Set'. <br> "`Map Flag` is set"
---@param whichMapFlag mapFlag default: `MapFlagUseHandicaps`
---@return boolean
function IsMapFlagSet(whichMapFlag) end

---@return mapPlacement
function GetGamePlacement() end

--- 'Nothing - Current Game Speed'. <br> "Current game speed"
---@see SetGameSpeed
---@return gameSpeed
function GetGameSpeed() end

--- 'Nothing - Difficulty Level'. <br> "Difficulty level"
---@see SetGameDifficulty
---@return gameDifficulty
function GetGameDifficulty() end

---@return mapDensity
function GetResourceDensity() end

---@return mapDensity
function GetCreatureDensity() end

---@param whichStartLocation integer default: ``
---@return number
function GetStartLocationX(whichStartLocation) end

---@param whichStartLocation integer default: ``
---@return number
function GetStartLocationY(whichStartLocation) end

--- 'Player - Start Location By Index'. <br> "Start location for `Index`"
--- Corresponds to the start location set for the player in World Editor.
--- Actual start locations can be randomized.
---@see GetPlayerStartLocation Gets the player's start index
---@param whichStartLocation integer default: ``
---@return location startLoc
function GetStartLocationLoc(whichStartLocation) end

---@param whichPlayer player default: ``
---@param whichTeam integer default: ``
function SetPlayerTeam(whichPlayer, whichTeam) end

---@param whichPlayer player default: ``
---@param startLocIndex integer default: ``
function SetPlayerStartLocation(whichPlayer, startLocIndex) end

-- forces player to have the specified start loc and marks the start loc as occupied
-- which removes it from consideration for subsequently placed players
-- ( i.e. you can use this to put people in a fixed loc and then
--  use random placement for any unplaced players etc )
---@param whichPlayer player default: ``
---@param startLocIndex integer default: ``
function ForcePlayerStartLocation(whichPlayer, startLocIndex) end

---@param whichPlayer player default: ``
---@param color playerColor default: ``
function SetPlayerColor(whichPlayer, color) end

---@param sourcePlayer player default: ``
---@param otherPlayer player default: ``
---@param whichAllianceSetting allianceType default: ``
---@param value boolean default: ``
function SetPlayerAlliance(sourcePlayer, otherPlayer, whichAllianceSetting, value) end

---@param sourcePlayer player default: ``
---@param otherPlayer player default: ``
---@param whichResource playerState default: ``
---@param rate integer default: ``
function SetPlayerTaxRate(sourcePlayer, otherPlayer, whichResource, rate) end

---@param whichPlayer player default: ``
---@param whichRacePreference racePreference default: ``
function SetPlayerRacePreference(whichPlayer, whichRacePreference) end

---@param whichPlayer player default: ``
---@param value boolean default: ``
function SetPlayerRaceSelectable(whichPlayer, value) end

---@param whichPlayer player default: ``
---@param controlType mapControl default: ``
function SetPlayerController(whichPlayer, controlType) end

---@param whichPlayer player default: ``
---@param name string default: ``
function SetPlayerName(whichPlayer, name) end

---@param whichPlayer player default: ``
---@param flag boolean default: ``
function SetPlayerOnScoreScreen(whichPlayer, flag) end

--- 'Player - Player Team'. <br> "Team number of `Player`"
---@param whichPlayer player default: `Player(0)`
---@return integer teamId
function GetPlayerTeam(whichPlayer) end

--- 'Player - Player Start Location Index'. <br> "`Player` start location index"
---@see GetStartLocationLoc Gets the location for the index
---@param whichPlayer player default: `Player(0)`
---@return integer startIndex
function GetPlayerStartLocation(whichPlayer) end

--- 'Nothing - Color Of Player'. <br> "Color of `Player`"
---@see SetPlayerColor
---@param whichPlayer player default: `Player(0)`
---@return playerColor color
function GetPlayerColor(whichPlayer) end

---@param whichPlayer player default: ``
---@return boolean
function GetPlayerSelectable(whichPlayer) end

--- 'Nothing - Player Controller'. <br> "`Player` controller"
---@param whichPlayer player default: `Player(0)`
---@return mapControl
function GetPlayerController(whichPlayer) end

--- 'Nothing - Player Slot Status'. <br> "`Player` slot status"
---@param whichPlayer player default: `Player(0)`
---@return playerSlotState
function GetPlayerSlotState(whichPlayer) end

--- 'Player - Player Tax Rate'. The tax rate value is a percentage of total income (0-100).
--- <br> "Tax rate of `Resource` from `Player` to `Player`"
---@see GetPlayerTaxRate
---@param sourcePlayer player default: `Player(0)`
---@param otherPlayer player default: `Player01`
---@param whichResource playerState default: `PlayerResourceGold`
---@return integer taxRate
function GetPlayerTaxRate(sourcePlayer, otherPlayer, whichResource) end

---@param whichPlayer player default: ``
---@param pref racePreference default: ``
---@return boolean
function IsPlayerRacePrefSet(whichPlayer, pref) end

--- 'Player - Player Name'. <br> "Name of `Player`"
---@see SetPlayerName
---@param whichPlayer player default: `GetTriggerPlayer`
---@return string playerName
function GetPlayerName(whichPlayer) end

-- ============================================================================
-- Timer API

---@return timer
function CreateTimer() end

---@param whichTimer timer default: ``
function DestroyTimer(whichTimer) end

---@param whichTimer timer default: ``
---@param timeout number default: ``
---@param periodic boolean default: ``
---@param handlerFunc? function
function TimerStart(whichTimer, timeout, periodic, handlerFunc) end

---@param whichTimer timer default: ``
---@return number
function TimerGetElapsed(whichTimer) end

---@param whichTimer timer default: ``
---@return number
function TimerGetRemaining(whichTimer) end

---@param whichTimer timer default: ``
---@return number
function TimerGetTimeout(whichTimer) end

--- 'Countdown Timer - Pause Timer'. <br> "Pause `Timer`"
---@see ResumeTimer
---@param whichTimer timer default: `GetLastCreatedTimerBJ`
function PauseTimer(whichTimer) end

--- 'Countdown Timer - Resume Timer'. <br> "Resume `Timer`"
---@see PauseTimer
---@param whichTimer timer default: `GetLastCreatedTimerBJ`
function ResumeTimer(whichTimer) end

--- 'Event Response - Expiring Timer'. When responding to a 'Time - Timer Expires' event,
--- this refers to the timer that is expiring.
--- <br> "Expiring timer"
---@see EVENT_GAME_TIMER_EXPIRED
---@see TimerStart
---@return timer
function GetExpiredTimer() end

-- ============================================================================
-- Group API

---@return group
function CreateGroup() end

---@see bj_wantDestroyGroup
---@param whichGroup group default: ``
function DestroyGroup(whichGroup) end

--- 'Unit Group - Add Unit'. This adds a unit to a Unit Group variable.
--- This does not affect the unit itself.
--- <br> "Add `Unit` to `Unit Group`"
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichGroup group
---@return boolean
function GroupAddUnit(whichGroup, whichUnit) end

--- 'Unit Group - Remove Unit'. This removes a unit from a Unit Group variable.
--- This does not affect the unit itself.
--- <br> "Remove `Unit` from `Unit Group`."
---@param whichGroup group
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function GroupRemoveUnit(whichGroup, whichUnit) end

---@param whichGroup group default: ``
---@param addGroup group default: ``
---@return integer
function BlzGroupAddGroupFast(whichGroup, addGroup) end

---@param whichGroup group default: ``
---@param removeGroup group default: ``
---@return integer
function BlzGroupRemoveGroupFast(whichGroup, removeGroup) end

--- 'Unit Group - Clear'. This removes all units from a Unit Group variable.
--- This does not affect the units themselves.
--- <br> "Remove all units from `Unit Group`."
---@param whichGroup group default: ``
function GroupClear(whichGroup) end

---@param whichGroup group default: ``
---@return integer
function BlzGroupGetSize(whichGroup) end

---@param whichGroup group default: ``
---@param index integer default: ``
---@return unit
function BlzGroupUnitAt(whichGroup, index) end

---@param whichGroup group default: ``
---@param unitname string default: ``
---@param filter? boolexpr
function GroupEnumUnitsOfType(whichGroup, unitname, filter) end

---@param whichGroup group default: ``
---@param whichPlayer player default: ``
---@param filter? boolexpr
function GroupEnumUnitsOfPlayer(whichGroup, whichPlayer, filter) end

---@param whichGroup group default: ``
---@param unitname string default: ``
---@param filter? boolexpr
---@param countLimit integer default: ``
function GroupEnumUnitsOfTypeCounted(whichGroup, unitname, filter, countLimit) end

---@param whichGroup group default: ``
---@param r rect default: ``
---@param filter? boolexpr
function GroupEnumUnitsInRect(whichGroup, r, filter) end

---@param whichGroup group default: ``
---@param r rect default: ``
---@param filter? boolexpr
---@param countLimit integer default: ``
function GroupEnumUnitsInRectCounted(whichGroup, r, filter, countLimit) end

---@param whichGroup group default: ``
---@param x number default: ``
---@param y number default: ``
---@param radius number default: ``
---@param filter? boolexpr
function GroupEnumUnitsInRange(whichGroup, x, y, radius, filter) end

---@param whichGroup group default: ``
---@param whichLocation location default: ``
---@param radius number default: ``
---@param filter? boolexpr
function GroupEnumUnitsInRangeOfLoc(whichGroup, whichLocation, radius, filter) end

---@param whichGroup group default: ``
---@param x number default: ``
---@param y number default: ``
---@param radius number default: ``
---@param filter? boolexpr
---@param countLimit integer default: ``
function GroupEnumUnitsInRangeCounted(whichGroup, x, y, radius, filter, countLimit) end

---@param whichGroup group default: ``
---@param whichLocation location default: ``
---@param radius number default: ``
---@param filter? boolexpr
---@param countLimit integer default: ``
function GroupEnumUnitsInRangeOfLocCounted(whichGroup, whichLocation, radius, filter, countLimit) end

---@param whichGroup group default: ``
---@param whichPlayer player default: ``
---@param filter? boolexpr
function GroupEnumUnitsSelected(whichGroup, whichPlayer, filter) end

--- 'Unit Group - Issue Order With No Target'.
--- This will issue an order to at most 12 units from the specified unit group.
--- <br> "Order `Unit Group` to `Order`"
---@see GroupImmediateOrderById
---@param whichGroup group default: `GetUnitsInRectAll`
---@param order string default: `UnitOrderStop`
---@return boolean
function GroupImmediateOrder(whichGroup, order) end

---@param whichGroup group default: ``
---@param order integer default: ``
---@return boolean
function GroupImmediateOrderById(whichGroup, order) end

---@param whichGroup group default: ``
---@param order string default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function GroupPointOrder(whichGroup, order, x, y) end

--- 'Unit Group - Issue Order Targeting A Point'.
--- This will issue an order to at most 12 units from the specified unit group.
--- <br> "Order `Unit Group` to `Order` `Point`"
---@see GroupPointOrderById
---@param whichGroup group default: `GetUnitsInRectAll`
---@param order string default: `UnitOrderMove`
---@param whichLocation location default: `GetRectCenter`
---@return boolean
function GroupPointOrderLoc(whichGroup, order, whichLocation) end

---@param whichGroup group default: ``
---@param order integer default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function GroupPointOrderById(whichGroup, order, x, y) end

---@param whichGroup group default: ``
---@param order integer default: ``
---@param whichLocation location default: ``
---@return boolean
function GroupPointOrderByIdLoc(whichGroup, order, whichLocation) end

--- 'Unit Group - Issue Order Targeting A Unit'. This will issue an order to
--- at most 12 units from the specified unit group. Note that 'Right-Click' orders
--- issued this way do not always behave as they do when issued to units in-game.
--- <br> "Order `Unit Group` to `Order` `Unit`"
---@see GroupTargetOrderById
---@param whichGroup group default: `GetUnitsInRectAll`
---@param order string default: `UnitOrderAttackUnit`
---@param targetWidget widget
---@return boolean
function GroupTargetOrder(whichGroup, order, targetWidget) end

---@param whichGroup group default: ``
---@param order integer default: ``
---@param targetWidget widget default: ``
---@return boolean
function GroupTargetOrderById(whichGroup, order, targetWidget) end

--- 'Unit Group - Pick Every Unit In Unit Group And Do Action'.
---This works for every unit in the group, including dead units.
--- <br> "Pick every unit in `Unit Group` and do `Action`"
--- > This will be difficult to support with potentially disjoint, cell-based regions
--- > as it would involve enumerating all the cells that are covered by a particular region.
--- > A better implementation would be a trigger that adds relevant units as they enter and removes them if they leave...
---@see GetEnumUnit Use 'Picked Unit' to refer each unit as it is picked.
---@param whichGroup group default: `GetUnitsInRectAll`
---@param callback function default: `DoNothing` Wait actions should not be used within this function.
function ForGroup(whichGroup, callback) end

---@param whichGroup group default: ``
---@return unit
function FirstOfGroup(whichGroup) end

-- ============================================================================
-- Force API

---@return force
function CreateForce() end

---@param whichForce force default: ``
function DestroyForce(whichForce) end

--- 'Player Group - Add Player'. This adds a player to a Player Group variable. This does not affect the player.
--- <br> "Add `Player` to `Player Group`"
---@param whichForce force
---@param whichPlayer player default: `Player(0)`
function ForceAddPlayer(whichForce, whichPlayer) end

--- 'Player Group - Remove Player'. This removes a player from a Player Group variable. This does not affect the player.
--- <br> "Remove `Player` from `Player Group`."
---@param whichForce force
---@param whichPlayer player default: `Player(0)`
function ForceRemovePlayer(whichForce, whichPlayer) end

---@param whichForce force default: ``
---@param whichPlayer player default: ``
---@return boolean
function BlzForceHasPlayer(whichForce, whichPlayer) end

--- 'Player Group - Clear'. This removes all players from a Player Group variable. This does not affect the players themselves.
--- <br> "Remove all players from `Player Group`."
---@param whichForce force
function ForceClear(whichForce) end

--- 'Nothing - Add Players Matching Condition To Force'. This includes unused and neutral players.
--- <br> "Add players matching `Condition` To Force."
---@see GetFilterPlayer Use 'Matching Player' to refer to the player on whom the comparison is being performed.
---@param whichForce force default: ``
---@param filter? boolexpr
function ForceEnumPlayers(whichForce, filter) end

---@param whichForce force default: ``
---@param filter? boolexpr
---@param countLimit integer default: ``
function ForceEnumPlayersCounted(whichForce, filter, countLimit) end

---@param whichForce force default: ``
---@param whichPlayer player default: ``
---@param filter? boolexpr
function ForceEnumAllies(whichForce, whichPlayer, filter) end

---@param whichForce force default: ``
---@param whichPlayer player default: ``
---@param filter? boolexpr
function ForceEnumEnemies(whichForce, whichPlayer, filter) end

--- 'Player Group - Pick Every Player In Player Group And Do Action'.
--- <br> "Pick every player in `Player Group` and do `Action`"
---@see GetEnumPlayer Use 'Picked Player' to refer each player as he/she is picked.
---@param whichForce force default: `GetPlayersAll`
---@param callback function default: `DoNothing` Wait actions should not be used within this function.
function ForForce(whichForce, callback) end

-- ============================================================================
-- Region and Location API


---@param minx number default: ``
---@param miny number default: ``
---@param maxx number default: ``
---@param maxy number default: ``
---@return rect
function Rect(minx, miny, maxx, maxy) end

---@param min location default: ``
---@param max location default: ``
---@return rect
function RectFromLoc(min, max) end

---@param whichRect rect default: ``
function RemoveRect(whichRect) end

---@param whichRect rect default: ``
---@param minx number default: ``
---@param miny number default: ``
---@param maxx number default: ``
---@param maxy number default: ``
function SetRect(whichRect, minx, miny, maxx, maxy) end

---@param whichRect rect default: ``
---@param min location default: ``
---@param max location default: ``
function SetRectFromLoc(whichRect, min, max) end

--- 'Region - Move'. This has no effect unless the specified region is a variable.
--- <br> "Center `Region` on point (`x1`,`y1`)"
---@param whichRect rect
---@param newCenterX number default: `GetRectCenterX`
---@param newCenterY number default: `GetRectCenterY`
function MoveRectTo(whichRect, newCenterX, newCenterY) end

--- 'Region - Move'. This has no effect unless the specified region is a variable.
--- <br> "Center `Region` on `Point`"
---@see MoveRectTo
---@param whichRect rect
---@param newCenterLoc location default: `GetRectCenter`
function MoveRectToLoc(whichRect, newCenterLoc) end

--- 'Region - Center X Of Region'. <br> "Center X of `Region`"
---@param whichRect rect default: `GetPlayableMapRect`
---@return number centerX
function GetRectCenterX(whichRect) end

--- 'Region - Center Y Of Region'. <br> "Center Y of `Region`"
---@param whichRect rect default: `GetPlayableMapRect`
---@return number centerY
function GetRectCenterY(whichRect) end

--- 'Region - Min X Of Region'. <br> "Min X of `Region`"
---@param whichRect rect default: `GetPlayableMapRect`
---@return number minX
function GetRectMinX(whichRect) end

--- 'Region - Min Y Of Region'. <br> "Min Y of `Region`"
---@param whichRect rect default: `GetPlayableMapRect`
---@return number minY
function GetRectMinY(whichRect) end

--- 'Region - Max X Of Region'. <br> "Max X of `Region`"
---@param whichRect rect default: `GetPlayableMapRect`
---@return number maxX
function GetRectMaxX(whichRect) end

--- 'Region - Max Y Of Region'. <br> "Max Y of `Region`"
---@param whichRect rect default: `GetPlayableMapRect`
---@return number maxY
function GetRectMaxY(whichRect) end

---@return region
function CreateRegion() end

---@param whichRegion region default: ``
function RemoveRegion(whichRegion) end

---@param whichRegion region default: ``
---@param r rect default: ``
function RegionAddRect(whichRegion, r) end

---@param whichRegion region default: ``
---@param r rect default: ``
function RegionClearRect(whichRegion, r) end

---@param whichRegion region default: ``
---@param x number default: ``
---@param y number default: ``
function RegionAddCell(whichRegion, x, y) end

---@param whichRegion region default: ``
---@param whichLocation location default: ``
function RegionAddCellAtLoc(whichRegion, whichLocation) end

---@param whichRegion region default: ``
---@param x number default: ``
---@param y number default: ``
function RegionClearCell(whichRegion, x, y) end

---@param whichRegion region default: ``
---@param whichLocation location default: ``
function RegionClearCellAtLoc(whichRegion, whichLocation) end

--- 'Conversion - Convert Coordinates To Point'. <br> "Point(`X`, `Y`)"
---@param x number default: `0`
---@param y number default: `0`
---@return location
function Location(x, y) end

---@param whichLocation location default: ``
function RemoveLocation(whichLocation) end

---@param whichLocation location default: ``
---@param newX number default: ``
---@param newY number default: ``
function MoveLocation(whichLocation, newX, newY) end

--- 'Nothing - X Of Point'. <br> "X of `Point`"
---@param whichLocation location default: `GetRectCenter`
---@return number x
function GetLocationX(whichLocation) end

--- 'Nothing - Y Of Point'. <br> "Y of `Point`"
---@param whichLocation location default: `GetRectCenter`
---@return number y
function GetLocationY(whichLocation) end

-- This function is asynchronous. The values it returns are not guaranteed synchronous between each player.
--  If you attempt to use it in a synchronous manner, it may cause a desync.
---@param whichLocation location default: ``
---@return number
function GetLocationZ(whichLocation) end

---@param whichRegion region default: ``
---@param whichUnit unit default: ``
---@return boolean
function IsUnitInRegion(whichRegion, whichUnit) end

---@param whichRegion region default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function IsPointInRegion(whichRegion, x, y) end

---@param whichRegion region default: ``
---@param whichLocation location default: ``
---@return boolean
function IsLocationInRegion(whichRegion, whichLocation) end

-- Returns full map bounds, including unplayable borders, in world coordinates
---@return rect
function GetWorldBounds() end

-- ============================================================================
-- Native trigger interface

---@return trigger
function CreateTrigger() end

---@param whichTrigger trigger default: ``
function DestroyTrigger(whichTrigger) end

---@param whichTrigger trigger default: ``
function ResetTrigger(whichTrigger) end

--- 'Trigger - Turn On'. Allows the trigger to be executed.
--- <br> "Turn on `Trigger`"
---@param whichTrigger trigger default: `GetTriggeringTrigger`
function EnableTrigger(whichTrigger) end

--- 'Trigger - Turn Off'.
--- Does not interrupt existing executions of the trigger, but prevents future executions.
--- <br> "Turn off `Trigger`"
---@param whichTrigger trigger default: `GetTriggeringTrigger`
function DisableTrigger(whichTrigger) end

--- 'Trigger - Trigger Is On'. <br> "`Trigger` is on"
---@see EnableTrigger
---@see DisableTrigger
---@param whichTrigger trigger default: `GetTriggeringTrigger`
---@return boolean
function IsTriggerEnabled(whichTrigger) end

---@param whichTrigger trigger default: ``
---@param flag boolean default: ``
function TriggerWaitOnSleeps(whichTrigger, flag) end

---@param whichTrigger trigger default: ``
---@return boolean
function IsTriggerWaitOnSleeps(whichTrigger) end

--- 'Nothing - Matching Unit'. Use this to refer to the unit being considered for 'Units Matching Condition' functions.
--- <br> "Matching unit"
---@see GetUnitsOfPlayerMatching
---@return unit
function GetFilterUnit() end

--- 'Nothing - Picked Unit'. When using the 'Pick Every Unit...' action,
--- this refers to each unit as it is picked.
--- <br> "Picked unit"
---@see ForGroup
---@return unit
function GetEnumUnit() end

--- 'Nothing - Matching Destructible'. Use this to refer to the destructible being considered for the 'Random Destructible' functions.
--- <br> "Matching destructible"
---@see EnumDestructablesInRect
---@return destructable
function GetFilterDestructable() end

--- 'Nothing - Picked Destructible'. When using the 'Pick Every Destructible...' action,
--- this refers to each destructible as it is picked.
--- <br> "Picked destructible"
---@see EnumDestructablesInRect
---@return destructable
function GetEnumDestructable() end

--- 'Nothing - Matching Item'. Use this to refer to the item being considered for the 'Random Item' functions.
--- <br> "Matching item"
---@see EnumItemsInRect
---@return item
function GetFilterItem() end

--- 'Nothing - Picked Item'. When using the 'Pick Every Item...' action,
--- this refers to each item as it is picked.
--- <br> "Picked item"
---@see EnumItemsInRect
---@return item
function GetEnumItem() end

--- 'Ability - Parse String with Tags'. Parse String with Tags
--- <br> "Parse `String`"
---@param taggedString string
---@return string
function ParseTags(taggedString) end

--- 'Nothing - Matching Player'. Use this to refer to the player being considered for the 'All Players Matching Condition' function.
--- <br> "Matching player"
---@see GetPlayersMatching
---@return player
function GetFilterPlayer() end

--- 'Nothing - Picked Player'. When using the 'Pick Every Player...' action,
--- this refers to each player as he/she is picked.
--- <br> "Picked player"
---@see ForceEnumPlayers
---@return player
function GetEnumPlayer() end

--- 'Nothing - This Trigger'. <br> "This trigger"
---@return trigger thisTrigger
function GetTriggeringTrigger() end

---@return eventid
function GetTriggerEventId() end

--- 'Trigger - Trigger Evaluation Count'. <br> "Evaluation count of `Trigger`"
---@param whichTrigger trigger default: `GetTriggeringTrigger`
---@return integer
function GetTriggerEvalCount(whichTrigger) end

--- 'Trigger - Trigger Execution Count'. <br> "Execution count of `Trigger`"
---@param whichTrigger trigger default: `GetTriggeringTrigger`
---@return integer
function GetTriggerExecCount(whichTrigger) end

---@param funcName string default: ``
function ExecuteFunc(funcName) end

-- ============================================================================
-- ============================================================================

---@param operandA? boolexpr
---@param operandB? boolexpr
---@return boolexpr
function And(operandA, operandB) end

---@param operandA? boolexpr
---@param operandB? boolexpr
---@return boolexpr
function Or(operandA, operandB) end

---@param operand? boolexpr
---@return boolexpr
function Not(operand) end

---@param func function default: ``
---@return conditionfunc
function Condition(func) end

---@param c conditionfunc default: ``
function DestroyCondition(c) end

---@param func function default: ``
---@return filterfunc
function Filter(func) end

---@param f filterfunc default: ``
function DestroyFilter(f) end

---@param e? boolexpr
function DestroyBoolExpr(e) end

-- ============================================================================
-- ============================================================================

--- 'Value Of Real Variable'. This only works for non-array variables of type 'Real'.
--- <br>"`Variable` becomes `Operation` `Value`"
---@see ConvertLimitOp
---@param whichTrigger trigger default: ``
---@param varName string default: ``
---@param opcode limitOp default: ``
---@param limitval number default: ``
---@return event
function TriggerRegisterVariableEvent(whichTrigger, varName, opcode, limitval) end

-- EVENT_GAME_VARIABLE_LIMIT
-- constant native string GetTriggeringVariableName takes nothing returns string

--- 'Time Elapsed'. Creates it's own timer and triggers when it expires.
--- <br> "Elapsed game time is `Time` seconds."
---@param whichTrigger trigger default: ``
---@param timeout number default: ``
---@param periodic boolean default: ``
---@return event
function TriggerRegisterTimerEvent(whichTrigger, timeout, periodic) end

--- 'Timer Expires'. A timer expires when it reaches 0. Repeating timers expire every time they reach 0.
--- Use 'Event Response - Expiring Timer' to refer to the timer that is expiring.
--- <br>"`Timer` expires"
---@param whichTrigger trigger default: ``
---@param t timer default: ``
---@return event
function TriggerRegisterTimerExpireEvent(whichTrigger, t) end

---@see ConvertLimitOp
---@param whichTrigger trigger default: ``
---@param whichState gamestate default: ``
---@param opcode limitOp default: ``
---@param limitval number default: ``
---@return event
function TriggerRegisterGameStateEvent(whichTrigger, whichState, opcode, limitval) end

--- Dialog Button Click.
---
--- "A dialog button is clicked for `Dialog`."
---@param whichTrigger trigger default: ``
---@param whichDialog dialog default: ``
---@return event
function TriggerRegisterDialogEvent(whichTrigger, whichDialog) end

---@param whichTrigger trigger default: ``
---@param whichButton button default: ``
---@return event
function TriggerRegisterDialogButtonEvent(whichTrigger, whichButton) end

--  EVENT_GAME_STATE_LIMIT
---@return gamestate
function GetEventGameState() end

--- 'Tournament Event'. This event only occurs during automated tournament games on Battle.net.
--- <br>"The tournament game must end `Event Type`."
---@param whichTrigger trigger default: ``
---@param whichGameEvent gameEvent default: ``
---@return event
function TriggerRegisterGameEvent(whichTrigger, whichGameEvent) end

-- EVENT_GAME_VICTORY
---@return player
function GetWinningPlayer() end

--- 'Unit Enters Region'. Use 'Event Response - Entering Unit' to refer to the unit entering the region.
--- <br>"A unit enters `Region`."
---@see EVENT_GAME_ENTER_REGION
---@param whichTrigger trigger default: ``
---@param whichRegion region default: ``
---@param filter? boolexpr
---@return event
function TriggerRegisterEnterRegion(whichTrigger, whichRegion, filter) end

-- EVENT_GAME_ENTER_REGION
---@return region
function GetTriggeringRegion() end

--- 'Event Response - Entering Unit'. When responding to a 'Unit Enters Region' unit event,
--- this refers to the unit entering the region.
--- <br> "Entering unit"
---@see EVENT_GAME_ENTER_REGION
---@return unit
function GetEnteringUnit() end

--- 'Unit Leaves Region'. Use 'Event Response - Leaving Unit' to refer to the unit leaving the region.
--- Converts a rect to region.
--- <br>"A unit leaves `Region`."
---@see EVENT_GAME_LEAVE_REGION
---@param whichTrigger trigger default: ``
---@param whichRegion region default: ``
---@param filter? boolexpr
---@return event
function TriggerRegisterLeaveRegion(whichTrigger, whichRegion, filter) end

--- 'Event Response - Leaving Unit'. When responding to a 'Unit Leaves Region' event,
--- this refers to the unit leaving the region.
--- <br> "Leaving unit"
---@see EVENT_GAME_LEAVE_REGION
---@return unit
function GetLeavingUnit() end

---@param whichTrigger trigger default: ``
---@param t trackable default: ``
---@return event
function TriggerRegisterTrackableHitEvent(whichTrigger, t) end

---@param whichTrigger trigger default: ``
---@param t trackable default: ``
---@return event
function TriggerRegisterTrackableTrackEvent(whichTrigger, t) end

-- EVENT_COMMAND_BUTTON_CLICK
---@param whichTrigger trigger default: ``
---@param whichAbility integer default: ``
---@param order string default: ``
---@return event
function TriggerRegisterCommandEvent(whichTrigger, whichAbility, order) end

---@param whichTrigger trigger default: ``
---@param whichUpgrade integer default: ``
---@return event
function TriggerRegisterUpgradeCommandEvent(whichTrigger, whichUpgrade) end

-- EVENT_GAME_TRACKABLE_HIT
-- EVENT_GAME_TRACKABLE_TRACK
---@return trackable
function GetTriggeringTrackable() end

--- 'Event Response - Clicked Dialog Button'. When responding to a 'Dialog - Button Clicked' event,
--- this refers to the dialog button that is being clicked.
--- <br> "Clicked dialog button"
---@see EVENT_DIALOG_BUTTON_CLICK
---@return button
function GetClickedButton() end

--- 'Event Response - Clicked Dialog'. When responding to a 'Dialog - Dialog Button Click' event,
--- this refers to the dialog containing the clicked button.
--- <br> "Clicked dialog"
---@return dialog
function GetClickedDialog() end

--- 'Event Response - Tournament Time Remaining'.
--- When responding to a 'Game must end soon' tournament event,
--- this returns the amount of time remaining, in real-time seconds.
--- <br> "Tournament time remaining"
---@see EVENT_GAME_TOURNAMENT_FINISH_SOON
---@return number
function GetTournamentFinishSoonTimeRemaining() end

--- 'Game - Tournament Finish Rule'.
--- A value of 1 indicates that the game is in a bracket and therefore cannot end in a draw.
--- Any other value indicates that this is a preliminary game and may end in a draw.
--- <br> "Tournament finish rule"
---@return integer
function GetTournamentFinishNowRule() end

---@return player
function GetTournamentFinishNowPlayer() end

--- 'Game - Tournament Melee Score'. This returns the melee score for a player,
--- which is used by melee games to determine victory/defeat/draw if a tournament game runs too long.
--- <br> "Tournament melee score for `Player`"
---@see EVENT_GAME_TOURNAMENT_FINISH_NOW
---@param whichPlayer player default: `Player(0)`
---@return integer playerScore
function GetTournamentScore(whichPlayer) end

--- 'Event Response - Saved-Game Filename'. When responding to a 'Game - Game Save' event,
--- this refers to the name of the file being saved.
--- <br> "Saved-game filename"
---@see EVENT_GAME_SAVE
---@return string
function GetSaveBasicFilename() end

-- ============================================================================
-- ============================================================================

---@param whichTrigger trigger default: ``
---@param whichPlayer player default: ``
---@param whichPlayerEvent playerEvent default: ``
---@return event
function TriggerRegisterPlayerEvent(whichTrigger, whichPlayer, whichPlayerEvent) end

--- 'Event Response - Triggering Player'. <br> "Triggering player"
---@see GetOwningPlayer of the `GetTriggerUnit` for Unit events.
---@see EVENT_PLAYER_DEFEAT
---@see EVENT_PLAYER_VICTORY
---@return player triggerPlayer
function GetTriggerPlayer() end

--- 'Player-Owned Unit Event'. <br> "A unit owned by `Player` `Event`."
---@see ConvertPlayerUnitEvent
---@param whichTrigger trigger default: ``
---@param whichPlayer player default: ``
---@param whichPlayerUnitEvent playerUnitEvent default: ``
---@param filter? boolexpr
---@return event
function TriggerRegisterPlayerUnitEvent(whichTrigger, whichPlayer, whichPlayerUnitEvent, filter) end

--- 'Event Response - Leveling Hero'. When responding to a 'Gains A Level' unit event,
--- this refers to the unit gaining the level.
--- <br> "Leveling Hero"
---@see EVENT_PLAYER_HERO_LEVEL
---@see EVENT_UNIT_HERO_LEVEL
---@return unit
function GetLevelingUnit() end

--- 'Event Response - Learning Hero'. When responding to a 'Learns A Skill' unit event,
--- this refers to the unit learning the skill.
--- <br> "Learning Hero"
---@see EVENT_PLAYER_HERO_SKILL
---@see EVENT_UNIT_HERO_SKILL
---@return unit
function GetLearningUnit() end

--- 'Event Response - Learned Hero Skill'. <br> "Learned Hero Skill"
---@see EVENT_PLAYER_HERO_SKILL
---@see EVENT_UNIT_HERO_SKILL
---@return integer
function GetLearnedSkill() end

--- 'Event Response - Learned Skill Level'. <br> "Learned skill level"
---@see EVENT_PLAYER_HERO_SKILL
---@see EVENT_UNIT_HERO_SKILL
---@return integer
function GetLearnedSkillLevel() end

--- 'Event Response - Revivable Hero'. When responding to a 'Becomes Revivable' unit event,
--- this refers to the unit that has become available for revival.
--- <br> "Revivable Hero"
---@see EVENT_PLAYER_HERO_REVIVABLE
---@return unit
function GetRevivableUnit() end

--- 'Event Response - Reviving Hero'. When responding to 'Begins/Cancels/Finishes Reviving' unit events,
--- this refers to the unit being revived.
--- <br> "Reviving Hero"
---@see EVENT_PLAYER_HERO_REVIVE_START
---@see EVENT_PLAYER_HERO_REVIVE_CANCEL
---@see EVENT_PLAYER_HERO_REVIVE_FINISH
---@see EVENT_UNIT_HERO_REVIVE_START
---@see EVENT_UNIT_HERO_REVIVE_CANCEL
---@see EVENT_UNIT_HERO_REVIVE_FINISH
---@return unit
function GetRevivingUnit() end

--- 'Event Response - Attacking Unit'. When responding to an 'Is Attacked' unit event,
--- this refers to the attacking unit.
--- <br> "Attacking unit"
---@see GetTriggerUnit
---@see EVENT_PLAYER_UNIT_ATTACKED
---@return unit
function GetAttacker() end

-- EVENT_PLAYER_UNIT_RESCUED
---@return unit
function GetRescuer() end

--- 'Event Response - Dying Unit'. When responding to a 'Dies' unit event,
--- this refers to the unit that is dying.
--- <br> "Dying unit"
---@see GetTriggerUnit
---@see EVENT_PLAYER_UNIT_DEATH
---@return unit
function GetDyingUnit() end

--- 'Event Response - Killing Unit'. When responding to a 'Dies' unit event,
--- this refers to the killer of the dying unit.
--- <br> "Killing unit"
---@see GetKillingUnit
---@see EVENT_PLAYER_UNIT_DEATH
---@return unit killer default: `nil` if a unit dies from a source other than a killing unit.
function GetKillingUnit() end

--- 'Event Response - Decaying Unit'. When responding to a 'Decays' unit event,
--- this refers to the unit that is decaying.
--- <br> "Decaying unit"
---@see GetTriggerUnit
---@see EVENT_PLAYER_UNIT_DECAY
---@return unit
function GetDecayingUnit() end

-- EVENT_PLAYER_UNIT_SELECTED
-- constant native GetSelectedUnit takes nothing returns unit

--- 'Event Response - Constructing Structure'. When responding to a 'Begins Construction' unit event,
--- this refers to the unit whose construction has begun.
--- <br> "Constructing structure"
---@see EVENT_PLAYER_UNIT_CONSTRUCT_START
---@return unit
function GetConstructingStructure() end

--- 'Event Response - Cancelled Structure'. When responding to a 'Cancels Construction' unit event,
--- this refers to the unit whose construction has been cancelled.
--- <br> "Cancelled structure"
---@see EVENT_PLAYER_UNIT_CONSTRUCT_CANCEL
---@return unit
function GetCancelledStructure() end

--- 'Event Response - Constructed Structure'. When responding to a 'Finishes Construction' unit event,
--- this refers to the unit whose construction has finished.
--- <br> "Constructed structure"
---@see EVENT_PLAYER_UNIT_CONSTRUCT_FINISH
---@return unit
function GetConstructedStructure() end

--- 'Event Response - Researching Unit'. When responding to 'Begins/Cancels/Finishes Research' unit events,
--- this refers to the unit doing the research.
--- <br> "Researching unit"
---@see EVENT_PLAYER_UNIT_RESEARCH_START
---@see EVENT_PLAYER_UNIT_RESEARCH_CANCEL
---@see EVENT_PLAYER_UNIT_RESEARCH_FINISH
---@return unit
function GetResearchingUnit() end

--- 'Event Response - Researched Tech-Type'.
--- When responding to 'Begins/Cancels/Finishes Research' unit events,
--- this refers to the tech-type being researched.
--- <br> "Researched tech-type"
---@see EVENT_PLAYER_UNIT_RESEARCH_START
---@see EVENT_PLAYER_UNIT_RESEARCH_CANCEL
---@see EVENT_PLAYER_UNIT_RESEARCH_FINISH
---@return integer techId
function GetResearched() end

--- 'Event Response - Trained Unit-Type'.
--- When responding to 'Begins/Cancels/Finishes Training A Unit' unit events,
--- this refers to the unit-type of the unit that is being trained.
--- <br> "Trained unit-type"
---@see EVENT_PLAYER_UNIT_TRAIN_START
---@see EVENT_PLAYER_UNIT_TRAIN_CANCEL
---@return integer
function GetTrainedUnitType() end

--- 'Event Response - Trained Unit'. When responding to a 'Finishes Training A Unit' unit event,
--- this refers to the unit that was trained.
--- <br> "Trained unit"
---@see EVENT_PLAYER_UNIT_TRAIN_FINISH
---@return unit
function GetTrainedUnit() end

-- EVENT_PLAYER_UNIT_DETECTED
---@return unit
function GetDetectedUnit() end

--- 'Event Response - Summoning Unit'. When responding to a 'Spawns A Summoned Unit' unit event,
--- this refers to the unit spawning the summoned unit.
--- <br> "Summoning unit"
---@see EVENT_PLAYER_UNIT_SUMMON
---@return unit
function GetSummoningUnit() end

--- 'Event Response - Summoned Unit'. When responding to a 'Spawns A Summoned Unit' unit event,
--- this refers to the unit being summoned.
--- <br> "Summoned unit"
---@see EVENT_PLAYER_UNIT_SUMMON
---@return unit
function GetSummonedUnit() end

---@see EVENT_PLAYER_UNIT_LOADED
---@return unit
function GetTransportUnit() end

--- 'Event Response - Loading Unit'. When responding to an 'Is Loaded Into A Transport' unit event,
--- this refers to the unit that is being loaded.
--- <br> "Loading unit"
---@see EVENT_PLAYER_UNIT_LOADED
---@return unit
function GetLoadedUnit() end

--- 'Event Response - Selling Unit'. When responding to 'Sells A Unit', 'Sells An Item', or 'Pawns An Item' unit events,
--- this refers to the unit doing the selling.
--- <br> "Selling unit"
---@see EVENT_PLAYER_UNIT_SELL
---@see EVENT_PLAYER_UNIT_SELL_ITEM
---@see EVENT_PLAYER_UNIT_PAWN_ITEM
---@return unit
function GetSellingUnit() end

--- 'Event Response - Sold Unit'. When responding to a 'Sells A Unit' unit event,
--- this refers to the unit being sold.
--- <br> "Sold unit"
---@see EVENT_PLAYER_UNIT_SELL
---@return unit
function GetSoldUnit() end

--- 'Event Response - Buying Unit'.
--- When responding to 'Sells A Unit', 'Sells An Item', or 'Pawns An Item' unit events,
--- this refers to the unit doing the buying.
--- <br> "Buying unit"
---@see EVENT_PLAYER_UNIT_SELL
---@see EVENT_PLAYER_UNIT_SELL_ITEM
---@see EVENT_PLAYER_UNIT_PAWN_ITEM
---@return unit
function GetBuyingUnit() end

--- 'Event Response - Sold Item'. When responding to 'Sells An Item' or 'Pawns An Item' unit events,
--- this refers to the item being sold.
--- <br> "Sold Item"
---@see EVENT_PLAYER_UNIT_SELL_ITEM
---@return item
function GetSoldItem() end

--- 'Event Response - Ownership-Changed Unit'. When responding to a 'Changes Owner' unit event,
--- this refers to the unit whose ownership has changed.
--- <br> "Ownership-changed unit"
---@see EVENT_PLAYER_UNIT_CHANGE_OWNER
---@return unit
function GetChangingUnit() end

--- 'Event Response - Previous Owner'. When responding to a 'Changes Owner' unit event,
--- this refers to the previous owner of the unit.
--- <br> "Previous owner"
---@see EVENT_PLAYER_UNIT_CHANGE_OWNER
---@return player
function GetChangingUnitPrevOwner() end

--- 'Event Response - Hero Manipulating Item'. When responding to 'Uses/Acquires/Loses An Item' unit events,
--- this refers to the Hero that is manipulating the item.
--- <br> "Hero manipulating item"
---@see EVENT_PLAYER_UNIT_DROP_ITEM
---@see EVENT_PLAYER_UNIT_PICKUP_ITEM
---@see EVENT_PLAYER_UNIT_USE_ITEM
---@return unit
function GetManipulatingUnit() end

--- 'Event Response - Item Being Manipulated'. When responding to 'Uses/Acquires/Loses An Item' unit events,
--- this refers to the item being manipulated.
--- <br> "Item being manipulated"
---@see EVENT_PLAYER_UNIT_DROP_ITEM
---@see EVENT_PLAYER_UNIT_PICKUP_ITEM
---@see EVENT_PLAYER_UNIT_USE_ITEM
---@return item
function GetManipulatedItem() end

--- 'Event Response - Item Absorbing Manipulated Item'.
--- Returns the item absorbing the picked up item in case it is stacking.
-- Returns null if the item was a powerup and not a stacking item.
--- <br> "Item absorbing manipulated item"
---@see EVENT_PLAYER_UNIT_PICKUP_ITEM
---@return item
function BlzGetAbsorbingItem() end

--- 'Event Response - If Manipulated Item Was Absorbed'. <br> "If Manipulated item was absorbed"
---@see EVENT_PLAYER_UNIT_PICKUP_ITEM
---@return boolean
function BlzGetManipulatedItemWasAbsorbed() end

--- 'Event Response - Item Giving Charges'. Source is the item that is losing charges.
--- <br> "Item giving charges"
---@see EVENT_PLAYER_UNIT_STACK_ITEM
---@return item
function BlzGetStackingItemSource() end

--- 'Event Response - Item Getting Charges'. Target is the item getting charges.
--- <br> "Item getting charges"
---@see EVENT_PLAYER_UNIT_STACK_ITEM
---@return item
function BlzGetStackingItemTarget() end

--- 'Event Response - Previous Charges Of Item Getting Charges'.
--- <br> "Previous charges of item getting charges"
---@see EVENT_PLAYER_UNIT_STACK_ITEM
---@return integer
function BlzGetStackingItemTargetPreviousCharges() end

--- 'Event Response - Ordered Unit'. When responding to an 'Is Issued An Order' unit event,
--- this refers to the unit receiving the order.
--- <br> "Ordered unit"
---@see EVENT_PLAYER_UNIT_ISSUED_ORDER
---@return unit
function GetOrderedUnit() end

--- 'Event Response - Issued Order'. When responding to 'Is Issued An Order' unit events,
--- this refers to the order being issued.
--- <br> "Issued order"
---@see EVENT_PLAYER_UNIT_ISSUED_ORDER
---@see EVENT_PLAYER_UNIT_ISSUED_POINT_ORDER
---@see EVENT_PLAYER_UNIT_ISSUED_UNIT_ORDER
---@see EVENT_PLAYER_UNIT_ISSUED_TARGET_ORDER
---@return integer
function GetIssuedOrderId() end

--- 'Event Response - Target X Of Issued Order'.
--- When responding to an 'Is Issued An Order Targeting A Point' unit event,
--- this refers to the target of the order.
--- <br> "Target X of issued order"
---@see EVENT_PLAYER_UNIT_ISSUED_POINT_ORDER
---@return number targetX
function GetOrderPointX() end

--- 'Event Response - Target Y Of Issued Order'.
--- When responding to an 'Is Issued An Order Targeting A Point' unit event,
--- this refers to the target of the order.
--- <br> "Target Y of issued order"
---@see EVENT_PLAYER_UNIT_ISSUED_POINT_ORDER
---@return number targetY
function GetOrderPointY() end

--- 'Event Response - Target Point Of Issued Order'.
--- When responding to an 'Is Issued An Order Targeting A Point' unit event,
--- this refers to the target of the order.
--- <br> "Target point of issued order"
---@see GetOrderPointX
---@see GetOrderPointY
---@see RemoveLocation Don't forget to clean up
---@see EVENT_PLAYER_UNIT_ISSUED_POINT_ORDER
---@return location targetLoc default: `nil` if target is not a point
function GetOrderPointLoc() end

---@see EVENT_PLAYER_UNIT_ISSUED_TARGET_ORDER
---@return widget targetWidget default: `nil` if target is not a widget
function GetOrderTarget() end

--- 'Event Response - Target Destructible Of Issued Order'.
--- When responding to an 'Is Issued An Order Targeting An Object' unit event
--- with a destructible target, this refers to the target of the order.
--- <br> "Target destructible of issued order"
---@see EVENT_PLAYER_UNIT_ISSUED_TARGET_ORDER
---@return destructable targetDestructable default: `nil` if target is not a destructable
function GetOrderTargetDestructable() end

--- 'Event Response - Target Item Of Issued Order'.
--- When responding to an 'Is Issued An Order Targeting An Object' unit event
--- with an item target, this refers to the target of the order.
--- <br> "Target item of issued order"
---@see EVENT_PLAYER_UNIT_ISSUED_TARGET_ORDER
---@return item targetItem default: `nil` if target is not a item
function GetOrderTargetItem() end

--- 'Event Response - Target Unit Of Issued Order'.
--- When responding to an 'Is Issued An Order Targeting An Object' unit event
--- with a unit target, this refers to the target of the order.
--- <br> "Target unit of issued order"
---@see EVENT_PLAYER_UNIT_ISSUED_TARGET_ORDER
---@return unit targetUnit default: `nil` if target is not a unit
function GetOrderTargetUnit() end

--- 'Event Response - Casting Unit'.
--- When responding to 'Channeling/Casting/etc. casting an ability' unit events,
--- this refers to the unit casting the ability.
--- <br> "Casting unit"
---@see EVENT_PLAYER_UNIT_SPELL_CHANNEL
---@see EVENT_PLAYER_UNIT_SPELL_CAST
---@see EVENT_PLAYER_UNIT_SPELL_EFFECT
---@see EVENT_PLAYER_UNIT_SPELL_FINISH
---@see EVENT_PLAYER_UNIT_SPELL_ENDCAST
---@return unit casterUnit
function GetSpellAbilityUnit() end

--- 'Event Response - Ability Being Cast'.
--- When responding to 'Channeling/Casting/etc. casting an ability' unit events,
--- this refers to the ability being cast.
--- <br> "Ability being cast"
---@see EVENT_PLAYER_UNIT_SPELL_CHANNEL
---@see EVENT_PLAYER_UNIT_SPELL_CAST
---@see EVENT_PLAYER_UNIT_SPELL_EFFECT
---@see EVENT_PLAYER_UNIT_SPELL_FINISH
---@see EVENT_PLAYER_UNIT_SPELL_ENDCAST
---@return integer abilityId
function GetSpellAbilityId() end

--- 'Event Response - Ability Being Cast'.
--- When responding to 'Channeling/Casting/etc. casting an ability' unit events,
--- this refers to the ability instance being cast.
--- <br> "Ability being cast"
---@see EVENT_PLAYER_UNIT_SPELL_CHANNEL
---@see EVENT_PLAYER_UNIT_SPELL_CAST
---@see EVENT_PLAYER_UNIT_SPELL_EFFECT
---@see EVENT_PLAYER_UNIT_SPELL_FINISH
---@see EVENT_PLAYER_UNIT_SPELL_ENDCAST
---@return ability abilityInstance
function GetSpellAbility() end

--- 'Event Response - Target Point Of Ability Being Cast'.
--- When responding to 'Channeling/Casting/etc. casting an ability' unit events,
--- this refers to the target point of the ability being cast.
--- <br> "Target point of ability being cast"
---@see EVENT_PLAYER_UNIT_SPELL_CHANNEL
---@see EVENT_PLAYER_UNIT_SPELL_CAST
---@see EVENT_PLAYER_UNIT_SPELL_EFFECT
---@see EVENT_PLAYER_UNIT_SPELL_FINISH
---@see EVENT_PLAYER_UNIT_SPELL_ENDCAST
---@see RemoveLocation
---@return location targetLoc default: `Location(0,0)` if spell is not targeted
function GetSpellTargetLoc() end

--- 'Event Response - Target X Of Ability Being Cast'.
--- When responding to 'Channeling/Casting/etc. casting an ability' unit events,
--- this refers to the X coordinate target point of the ability being cast.
--- <br> "Target X of ability being cast"
---@see EVENT_PLAYER_UNIT_SPELL_CHANNEL
---@see EVENT_PLAYER_UNIT_SPELL_CAST
---@see EVENT_PLAYER_UNIT_SPELL_EFFECT
---@see EVENT_PLAYER_UNIT_SPELL_FINISH
---@see EVENT_PLAYER_UNIT_SPELL_ENDCAST
---@return number targetx default: `0` if spell is not targeted
function GetSpellTargetX() end

--- 'Event Response - Target X Of Ability Being Cast'.
--- When responding to 'Channeling/Casting/etc. casting an ability' unit events,
--- this refers to the Y coordinate target point of the ability being cast.
--- <br> "Target Y of ability being cast"
---@see EVENT_PLAYER_UNIT_SPELL_CHANNEL
---@see EVENT_PLAYER_UNIT_SPELL_CAST
---@see EVENT_PLAYER_UNIT_SPELL_EFFECT
---@see EVENT_PLAYER_UNIT_SPELL_FINISH
---@see EVENT_PLAYER_UNIT_SPELL_ENDCAST
---@return number targetY default: `0` if spell is not targeted
function GetSpellTargetY() end

--- 'Event Response - Target Destructible Of Ability Being Cast'.
--- When responding to 'Channeling/Casting/etc. casting an ability' unit events with a destructible target,
--- this refers to the target of the ability being cast.
--- <br> "Target destructible of ability being cast"
---@see EVENT_PLAYER_UNIT_SPELL_CHANNEL
---@see EVENT_PLAYER_UNIT_SPELL_CAST
---@see EVENT_PLAYER_UNIT_SPELL_EFFECT
---@see EVENT_PLAYER_UNIT_SPELL_FINISH
---@see EVENT_PLAYER_UNIT_SPELL_ENDCAST
---@return destructable targetDestructable `nil` if target is not a destructible.
function GetSpellTargetDestructable() end

--- 'Event Response - Target Item Of Ability Being Cast'.
--- When responding to 'Channeling/Casting/etc. casting an ability' unit events with an item target,
--- this refers to the target of the ability being cast.
--- <br> "Target item of ability being cast"
---@see EVENT_PLAYER_UNIT_SPELL_CHANNEL
---@see EVENT_PLAYER_UNIT_SPELL_CAST
---@see EVENT_PLAYER_UNIT_SPELL_EFFECT
---@see EVENT_PLAYER_UNIT_SPELL_FINISH
---@see EVENT_PLAYER_UNIT_SPELL_ENDCAST
---@return item targetItem `nil` if target is not an item.
function GetSpellTargetItem() end

--- 'Event Response - Target Unit Of Ability Being Cast'.
--- When responding to 'Channeling/Casting/etc. casting an ability' unit events with a unit target,
--- this refers to the target of the ability being cast.
--- <br> "Target unit of ability being cast"
---@see EVENT_PLAYER_UNIT_SPELL_CHANNEL
---@see EVENT_PLAYER_UNIT_SPELL_CAST
---@see EVENT_PLAYER_UNIT_SPELL_EFFECT
---@see EVENT_PLAYER_UNIT_SPELL_FINISH
---@see EVENT_PLAYER_UNIT_SPELL_ENDCAST
---@return unit targetUnit `nil` if target is not a unit.
function GetSpellTargetUnit() end

--- 'Alliance Change (Specific)'. <br> "`Player` changes `Alliance Type` settings"
---@param whichTrigger trigger default: ``
---@param whichPlayer player default: ``
---@param whichAlliance allianceType default: ``
---@return event eventInstance
function TriggerRegisterPlayerAllianceChange(whichTrigger, whichPlayer, whichAlliance) end

--- 'Properties'. <br> "`Player`'s `Property` becomes `Operation` `Value`"
---@see ConvertLimitOp
---@param whichTrigger trigger default: ``
---@param whichPlayer player default: ``
---@param whichState playerState default: ``
---@param opcode limitOp default: ``
---@param limitval number default: ``
---@return event
function TriggerRegisterPlayerStateEvent(whichTrigger, whichPlayer, whichState, opcode, limitval) end

-- EVENT_PLAYER_STATE_LIMIT
---@return playerState
function GetEventPlayerState() end

--- 'Chat Message'. <br> "`Player` types a chat message containing `Text` as `Match Type`"
---@see GetTriggerPlayer refers to the player who typed the message.
---@see GetEventPlayerChatString refers to the chat message that was entered/matched.
---@see EVENT_PLAYER_CHAT
---@param whichTrigger trigger default: ``
---@param whichPlayer player default: ``
---@param chatMessageToDetect string default: ``
---@param exactMatchOnly boolean default: ``
---@return event
function TriggerRegisterPlayerChatEvent(whichTrigger, whichPlayer, chatMessageToDetect, exactMatchOnly) end

--- 'Event Response - Entered Chat String'. Returns the actual string they typed in.
--- (Same as what you registered for if you required exact match)
--- <br> "Entered chat string"
---@see TriggerRegisterPlayerChatEvent
---@see EVENT_PLAYER_CHAT
---@return string
function GetEventPlayerChatString() end

--- 'Event Response - Matched Chat String'. Returns the string that you registered for.
--- <br> "Matched chat string"
---@see TriggerRegisterPlayerChatEvent
---@see EVENT_PLAYER_CHAT
---@see GetEventPlayerChatString
---@return string
function GetEventPlayerChatStringMatched() end

--- 'Destructible Dies'. "`Destructible` dies." <br>
--- Makes the target trigger execute when specified widget dies.
---
--- Use `GetTriggerWidget` to retrieve the target. These work too if the widget
--- is of the correct sub-type: `GetTriggerUnit`, `GetTriggerDestructable`.
---
--- Note: There's no "GetTriggerItem" so you have to downcast it from `widget` type.
--- See example.
---
--- Note: **Example (Lua):** This event and trigger can be used to operate on
--- widgets, units, destructables, items (with typecasting).
---
--- ```{.lua}
--- -- Create necessary widgets
--- u = CreateUnit(Player(0), FourCC("Hamg"), -30, 0, 90)
--- d = CreateDestructable(FourCC("ZTg1"), 256, 0, 90, 1, 0)
--- item = CreateItem(FourCC("war2"), 256, 384)
---
--- -- This is our trigger action
--- hasht = InitHashtable() -- for type-casting
--- function widgetDied()
--- 	local w,u,d,i
--- 	w,u,d = GetTriggerWidget(),GetTriggerUnit(),GetTriggerDestructable()
--- 	if not u and not d then -- the widget is an item
--- 		-- Downcasting (explicit type casting from widget to a child type)
--- 		SaveWidgetHandle(hasht, 1, 1, w) -- put as widget
--- 		i = LoadItemHandle(hasht, 1, 1) -- retrieve as item
--- 	end
--- 	print("died object (widget, unit, destr, item):", w, u, d, i)
---
--- 	local wXpos, uXpos, dXpos, iXpos
--- 	wXpos = GetWidgetX(w)
--- 	if u then uXpos = GetUnitX(u) end
--- 	if d then dXpos = GetDestructableX(d) end
--- 	if i then iXpos = GetItemX(i) end
--- 	print("died obj x pos (widget, unit, destr, item):", wXpos, uXpos, dXpos, iXpos)
--- end
---
--- -- Create and register widgets to this trigger
--- trig = CreateTrigger()
--- TriggerAddAction(trig, widgetDied)
--- for k,widg in pairs({u,d,item}) do TriggerRegisterDeathEvent(trig, widg) end
---
--- -- Kill widgets and observe what happens
--- SetWidgetLife(u, 0)
--- SetWidgetLife(d, 0)
--- SetWidgetLife(item, 0)
--- ```
---
--- Note: You can use this with units, items, destructables. Explained in `widget`.
---@see GetTriggerDestructable Use 'Event Response - Dying Destructible' to refer to the destructible that is dying.
---@see GetTriggerWidget
---@see widget
---@param whichTrigger trigger death event to execute this trigger.
---@param whichWidget widget when this widget dies.
---@return event
function TriggerRegisterDeathEvent(whichTrigger, whichWidget) end

-- ============================================================================
-- within a trigger action function...returns null handle when used incorrectly

--- 'Event Response - Triggering Unit'. <br> "Triggering unit"
---@return unit triggerUnit default: `nil` outside the UNIT_EVENT scope
function GetTriggerUnit() end

---@param whichTrigger trigger default: ``
---@param whichUnit unit default: ``
---@param whichState unitstate default: ``
---@param opcode limitOp default: ``
---@param limitval number default: ``
---@return event
function TriggerRegisterUnitStateEvent(whichTrigger, whichUnit, whichState, opcode, limitval) end

-- EVENT_UNIT_STATE_LIMIT
---@return unitstate
function GetEventUnitState() end

--- 'Specific Unit Event'. <br> "`Unit` `Event`"
---@param whichTrigger trigger default: ``
---@param whichUnit unit default: ``
---@param whichEvent unitEvent default: ``
---@return event
function TriggerRegisterUnitEvent(whichTrigger, whichUnit, whichEvent) end

--- 'Event Response - Damage Taken'. When responding to a 'Takes Damage' unit event,
--- this refers to the amount of damage being taken.
--- <br> "Damage taken"
---@see EVENT_UNIT_DAMAGED
---@return number
function GetEventDamage() end

--- 'Event Response - Damage Source'. When responding to a 'Takes Damage' unit event,
--- this refers to the source of damage being dealt.
--- <br> "Damage source"
---@see EVENT_UNIT_DAMAGED
---@return unit
function GetEventDamageSource() end

-- EVENT_UNIT_DEATH
-- EVENT_UNIT_DECAY
-- Use the GetDyingUnit and GetDecayingUnit funcs above
-- EVENT_UNIT_DETECTED
---@return player
function GetEventDetectingPlayer() end

---@param whichTrigger trigger default: ``
---@param whichUnit unit default: ``
---@param whichEvent unitEvent default: ``
---@param filter? boolexpr
---@return event
function TriggerRegisterFilterUnitEvent(whichTrigger, whichUnit, whichEvent, filter) end

--- 'Event Response - Targeted Unit'. When responding to an 'Acquires A Target' unit event,
--- this refers to the target being acquired.
--- <br> "Targeted unit"
---@see EVENT_UNIT_ACQUIRED_TARGET
---@see EVENT_UNIT_TARGET_IN_RANGE
---@return unit
function GetEventTargetUnit() end

-- EVENT_UNIT_ATTACKED
-- Use GetAttacker from the Player Unit Event API Below...
-- EVENT_UNIT_RESCUEDED
-- Use GetRescuer from the Player Unit Event API Below...
-- EVENT_UNIT_CONSTRUCT_CANCEL
-- EVENT_UNIT_CONSTRUCT_FINISH
-- See the Player Unit Construction Event API above for event info funcs
-- EVENT_UNIT_TRAIN_START
-- EVENT_UNIT_TRAIN_CANCELLED
-- EVENT_UNIT_TRAIN_FINISH
-- See the Player Unit Training Event API above for event info funcs
-- EVENT_UNIT_SELL
-- See the Player Unit Sell Event API above for event info funcs
-- EVENT_UNIT_DROP_ITEM
-- EVENT_UNIT_PICKUP_ITEM
-- EVENT_UNIT_USE_ITEM
-- See the Player Unit/Item manipulation Event API above for event info funcs
-- EVENT_UNIT_STACK_ITEM
-- See the Player Unit/Item stack Event API above for event info funcs
-- EVENT_UNIT_ISSUED_ORDER
-- EVENT_UNIT_ISSUED_POINT_ORDER
-- EVENT_UNIT_ISSUED_TARGET_ORDER
-- See the Player Unit Order Event API above for event info funcs

--- 'Unit Within Range'. Use 'Event Response - Triggering Unit' to refer to the unit that is entering within range.
--- <br>"A unit comes within `Range` of `Unit`."
---@param whichTrigger trigger default: ``
---@param whichUnit unit default: ``
---@param range number default: ``
---@param filter? boolexpr
---@return event
function TriggerRegisterUnitInRange(whichTrigger, whichUnit, range, filter) end

---@param whichTrigger trigger default: ``
---@param condition? boolexpr
---@return triggercondition
function TriggerAddCondition(whichTrigger, condition) end

---@param whichTrigger trigger default: ``
---@param whichCondition triggercondition default: ``
function TriggerRemoveCondition(whichTrigger, whichCondition) end

---@param whichTrigger trigger default: ``
function TriggerClearConditions(whichTrigger) end

---@param whichTrigger trigger default: ``
---@param actionFunc function default: ``
---@return triggeraction
function TriggerAddAction(whichTrigger, actionFunc) end

---@param whichTrigger trigger default: ``
---@param whichAction triggeraction default: ``
function TriggerRemoveAction(whichTrigger, whichAction) end

---@param whichTrigger trigger default: ``
function TriggerClearActions(whichTrigger) end

--- 'Wait'. The duration of this wait is specified in real-time seconds.
--- Stops execution when used in boolexpr functions.
--- <br>"Wait `Time` seconds."
---@param timeout number default: ``
function TriggerSleepAction(timeout) end

--- 'Wait For Sound'. This action only waits if the sound is currently playing.
--- If the sound has not yet started, or has already finished, this action does nothing.
--- <br>"Wait for `Sound` to be `Time` seconds from finished playing."
---@param s sound default: ``
---@param offset number default: ``
function TriggerWaitForSound(s, offset) end

---@param whichTrigger trigger default: ``
---@return boolean
function TriggerEvaluate(whichTrigger) end

---@param whichTrigger trigger default: ``
function TriggerExecute(whichTrigger) end

---@param whichTrigger trigger default: ``
function TriggerExecuteWait(whichTrigger) end

function TriggerSyncStart() end

function TriggerSyncReady() end

-- ============================================================================
-- Widget API

--- 'Widget - Widget Life'. <br> "Current life of `Widget`"
---@see SetWidgetLife
---@param whichWidget widget default: `GetLastCreatedItem`
---@return number
function GetWidgetLife(whichWidget) end

---@param whichWidget widget default: ``
---@param newLife number default: ``
function SetWidgetLife(whichWidget, newLife) end

---@param whichWidget widget default: ``
---@return number
function GetWidgetX(whichWidget) end

---@param whichWidget widget default: ``
---@return number
function GetWidgetY(whichWidget) end

---@return widget
function GetTriggerWidget() end

-- ============================================================================
-- Facing arguments are specified in degrees

--- 'Destructible - Create'.
--- The facing angle is expected in degrees, with 0 being east and 90 being north.
--- <br> "Create a `Destructible-Type` at `(x,y,z)` facing `Direction` with scale `Scale` and variation `Variation`"
---@see CreateDestructable
---@param objectid integer default: `FourCC 'LTlt'`
---@param x number
---@param y number
---@param facing number default: `GetRandomReal(0, 360)`
---@param scale number default: `1`, limits: `[0,-)`
---@param variation integer default: `0`, limits: `[0,-)`
---@return destructable
function CreateDestructable(objectid, x, y, face, scale, variation) end

--- 'Destructible - Create at height'.
--- The facing angle is expected in degrees, with 0 being east and 90 being north.
--- <br> "Create a `Destructible-Type` at `(x,y,z)` facing `Direction` with scale `Scale` and variation `Variation`"
---@see CreateDestructable
---@param objectid integer default: `FourCC 'LTlt'`
---@param x number
---@param y number
---@param z number
---@param facing number default: `GetRandomReal(0, 360)`
---@param scale number default: `1`, limits: `[0,-)`
---@param variation integer default: `0`, limits: `[0,-)`
---@return destructable
function CreateDestructableZ(objectid, x, y, z, face, scale, variation) end

--- 'Destructible - Create (Dead)'.
--- The facing angle is expected in degrees, with 0 being east and 90 being north.
--- <br> "Create a dead `Destructible-Type` at `(x,y)` facing `Direction` with scale `Scale` and variation `Variation`"
---@see CreateDeadDestructable
---@param objectid integer default: `FourCC 'LTlt'`
---@param x number
---@param y number
---@param facing number default: `GetRandomReal(0, 360)`
---@param scale number default: `1`, limits: `[0,-)`
---@param variation integer default: `0`, limits: `[0,-)`
---@return destructable
function CreateDeadDestructable(objectid, x, y, face, scale, variation) end

--- 'Destructible - Create (Dead) at height'.
--- The facing angle is expected in degrees, with 0 being east and 90 being north.
--- <br> "Create a dead `Destructible-Type` at `(x,y,z)` facing `Direction` with scale `Scale` and variation `Variation`"
---@param objectid integer default: `FourCC 'LTlt'`
---@param x number
---@param y number
---@param z number
---@param facing number default: `GetRandomReal(0, 360)`
---@param scale number default: `1`, limits: `[0,-)`
---@param variation integer default: `0`, limits: `[0,-)`
---@return destructable
function CreateDeadDestructableZ(objectid, x, y, z, face, scale, variation) end

---@param d destructable default: ``
function RemoveDestructable(d) end

--- 'Destructible - Kill'. <br> "Kill `Destructible`"
---@param d destructable default: `GetLastCreatedDestructable`
function KillDestructable(d) end

---@param d destructable default: ``
---@param flag boolean default: ``
function SetDestructableInvulnerable(d, flag) end

---@param d destructable default: ``
---@return boolean
function IsDestructableInvulnerable(d) end

--- 'Destructible - Pick Every Destructible In Region Matching Condition And Do Action'.
--- This works for every destructible in the region, including dead destructibles.
--- <br> "Pick every destructible in `Region` matching `Condition` and do `Action`"
---@see GetFilterDestructable Use 'Matching Destructible' to refer each destructible being considered.
---@see GetEnumDestructable Use 'Picked Destructible' to refer the destructible as it is picked.
---@see EnumDestructablesInRectAll
---@param r rect default: `GetPlayableMapRect`
---@param filter? boolexpr
---@param actionFunc function default: `DoNothing` Wait actions should not be used within this function.
function EnumDestructablesInRect(r, filter, actionFunc) end

--- 'Nothing - Destructible-Type of Destructible'. <br> "Destructible-type of `Destructible`"
---@param d destructable default: `GetLastCreatedDestructable`
---@return integer
function GetDestructableTypeId(d) end

--- 'Destructible - X Coordinate Of Destructible'. <br> "X Coordinate of `Destructible`"
---@param d destructable default: `GetLastCreatedDestructable`
---@return number
function GetDestructableX(d) end

--- 'Destructible - Y Coordinate Of Destructible'. <br> "Y Coordinate of `Destructible`"
---@param d destructable default: `GetLastCreatedDestructable`
---@return number
function GetDestructableY(d) end

---@param d destructable default: ``
---@param life number default: ``
function SetDestructableLife(d, life) end

--- 'Destructible - Life'. Destructibles lose life when attacked or harvested.
--- Like units, destructibles die when their life reaches 0.
--- <br> "Current life of `Destructible`"
---@param d destructable default: `GetLastCreatedDestructable`
---@return number
function GetDestructableLife(d) end

---@param d destructable default: ``
---@param max number default: ``
function SetDestructableMaxLife(d, max) end

--- 'Destructible - Max Life'. Destructibles lose life when attacked or harvested.
--- Like units, destructibles die when their life reaches 0.
--- <br> "Max life of `Destructible`"
---@param d destructable default: `GetLastCreatedDestructable`
---@return number
function GetDestructableMaxLife(d) end

--- 'Destructible - Resurrect'.
--- <br> "Resurrect `Destructible` with `Value` life and `Show/Hide` birth animation"
---@param d destructable default: `GetLastCreatedDestructable`
---@param life number default: `GetDestructableMaxLife`
---@param birth boolean default: `ShowHideShow`
function DestructableRestoreLife(d, life, birth) end

--- 'Queue Destructible Animation'. <br> "Queue `Destructible`'s `Animation Name` animation."
---@param d destructable default: ``
---@param whichAnimation string default: ``
function QueueDestructableAnimation(d, whichAnimation) end

--- 'Play Destructible Animation'. <br> "Play `Destructible`'s `Animation Name` animation."
---@param d destructable default: ``
---@param whichAnimation string default: ``
function SetDestructableAnimation(d, whichAnimation) end

--- 'Change Destructible Animation Speed'. To revert a destructible's animation speed to default, set its animation speed to 1.00.
--- <br>"Change `Destructible`'s animation speed to its original speed multiplied by `speedFactor`."
---@param d destructable default: ``
---@param speedFactor number default: ``
function SetDestructableAnimationSpeed(d, speedFactor) end

---@param d destructable default: ``
---@param flag boolean default: ``
function ShowDestructable(d, flag) end

--- 'Destructible - Occlusion Height'. <br> "Occlusion height of `Destructible`"
---@param d destructable default: `GetLastCreatedDestructable`
---@return number
function GetDestructableOccluderHeight(d) end

---@param d destructable default: ``
---@param height number default: ``
function SetDestructableOccluderHeight(d, height) end

--- 'Destructible - Destructible Name'. <br> "Name of `Destructible`"
---@param d destructable default: `GetLastCreatedDestructable`
---@return string
function GetDestructableName(d) end

---@return destructable
function GetTriggerDestructable() end

-- ============================================================================
-- Item API

--- 'Item - Create'. <br> "Create `Item` at `(x,y)`"
---@param itemId integer default: `texp`
---@param x number
---@param y number
---@return item
function CreateItem(itemid, x, y) end

---@param whichItem item default: ``
function RemoveItem(whichItem) end

--- 'Nothing - Owner Of Item'. <br> "Owner of `Item`"
---@param whichItem item default: `GetLastCreatedItem`
---@return player
function GetItemPlayer(whichItem) end

--- 'Nothing - Item-Type Of Item'. <br> "Item-type of `Item`"
---@param i item default: `GetLastCreatedItem`
---@return integer
function GetItemTypeId(i) end

---@param i item default: ``
---@return number
function GetItemX(i) end

---@param i item default: ``
---@return number
function GetItemY(i) end

---@param i item default: ``
---@param x number default: ``
---@param y number default: ``
function SetItemPosition(i, x, y) end

---@param whichItem item default: ``
---@param flag boolean default: ``
function SetItemDropOnDeath(whichItem, flag) end

---@param i item default: ``
---@param flag boolean default: ``
function SetItemDroppable(i, flag) end

---@param i item default: ``
---@param flag boolean default: ``
function SetItemPawnable(i, flag) end

---@param whichItem item default: ``
---@param whichPlayer player default: ``
---@param changeColor boolean default: ``
function SetItemPlayer(whichItem, whichPlayer, changeColor) end

---@param whichItem item default: ``
---@param flag boolean default: ``
function SetItemInvulnerable(whichItem, flag) end

--- 'Item - Item Is Invulnerable'. <br> "`Item` is invulnerable"
---@param whichItem item default: `GetLastCreatedItem`
---@return boolean
function IsItemInvulnerable(whichItem) end

---@param whichItem item default: ``
---@param show boolean default: ``
function SetItemVisible(whichItem, show) end

--- 'Item - Item Is Visible'. Items held by units are considered not visible.
--- <br> "`Item` is Visible"
---@param whichItem item default: `GetLastCreatedItem`
---@return boolean
function IsItemVisible(whichItem) end

--- 'Item - Item Is Owned'.
--- Any item in a unit's inventory is considered owned, even if the owner is dead.
--- <br> "`Item` is owned"
---@param whichItem item default: `GetLastCreatedItem`
---@return boolean
function IsItemOwned(whichItem) end

---@param whichItem item default: ``
---@return boolean
function IsItemPowerup(whichItem) end

---@param whichItem item default: ``
---@return boolean
function IsItemSellable(whichItem) end

---@param whichItem item default: ``
---@return boolean
function IsItemPawnable(whichItem) end

---@param itemId integer default: ``
---@return boolean
function IsItemIdPowerup(itemId) end

---@param itemId integer default: ``
---@return boolean
function IsItemIdSellable(itemId) end

---@param itemId integer default: ``
---@return boolean
function IsItemIdPawnable(itemId) end

--- 'Item - Pick Every Item In Region Matching Condition And Do Action'.
--- <br> "Pick every item in `Region` matching `Condition` and do `Action`"
---@see GetFilterItem Use 'Matching Item' to refer each item being considered.
---@see GetEnumItem Use 'Picked Item' to refer each item as it is picked.
---@param r rect default: `GetPlayableMapRect`
---@param filter? boolexpr
---@param actionFunc function default: `DoNothing` Wait actions should not be used within this function.
function EnumItemsInRect(r, filter, actionFunc) end

--- 'Item - Item Level'. <br> "Item level of `Item`"
---@param whichItem item default: `GetLastCreatedItem`
---@return integer
function GetItemLevel(whichItem) end

--- 'Nothing - Item-Class Of Item'. <br> "Item-class of `Item`"
---@param whichItem item default: `GetLastCreatedItem`
---@return itemType
function GetItemType(whichItem) end

---@param whichItem item default: ``
---@param unitId integer default: ``
function SetItemDropID(whichItem, unitId) end

--- 'Item - Item Name'. <br> "Name of `Item`"
---@see BlzSetItemName
---@param whichItem item default: `GetLastCreatedItem`
---@return string
function GetItemName(whichItem) end

--- 'Item - Item Charges Remaining'. Items with unlimited charges will return zero.
--- <br> "Charges remaining in `Item`"
---@see SetItemCharges
---@param whichItem item default: `GetLastCreatedItem`
---@return integer
function GetItemCharges(whichItem) end

---@param whichItem item default: ``
---@param charges integer default: ``
function SetItemCharges(whichItem, charges) end

--- 'Item - Custom Value Of Item'.
--- <br> "Custom value of `Item`"
---@see SetItemUserData Use 'Item - Set Custom Value' to set the custom value of an item.
---@param whichItem item
---@return integer
function GetItemUserData(whichItem) end

---@param whichItem item default: ``
---@param data integer default: ``
function SetItemUserData(whichItem, data) end

-- ============================================================================
-- Facing arguments are specified in degrees

--- 'Unit - Create Unit Facing Angle'. The facing angle is expected in degrees,
--- with 0 being east and 90 being north.
--- <br> "Create `Unit` for `Player` at `(x,y)` facing `Direction` degrees"
---@param id player default: `Player00`
---@param unitid integer default: `hfoo`
---@param x number default: ``
---@param y number default: ``
---@param face number default: `RealUnitFacing`, limits: `[0,360]`
---@return unit
function CreateUnit(id, unitid, x, y, face) end

--- 'Unit - Create Unit Facing Angle'. The facing angle is expected in degrees,
--- with 0 being east and 90 being north. Reacts only on english names.
--- Those are not necessarily the ones you see in object editor though.
--- For example, Hall of the Dead is "necropolis1", Black Citadel "necropolis2".
--- The name of custom units is `"custom_" .. rawId`, e.g. `"custom_h000"`.
---
--- It crashes if you put a wrong string for the unit name.
---
--- <br> "Create `Unit` for `Player` at `(x,y)` facing `Direction` degrees"
---@see CreateUnit
---@param id player default: `Player00`
---@param unitname string default: `'footman'`
---@param x number
---@param y number
---@param face number default: `RealUnitFacing`, limits: `[0,360]`
---@return unit
function CreateUnitByName(whichPlayer, unitname, x, y, face) end

--- 'Unit - Create Unit Facing Angle'. The facing angle is expected in degrees,
--- with 0 being east and 90 being north.
--- <br> "Create `Unit` for `Player` at `Point` facing `Direction` degrees"
---@see CreateUnit
---@param id player default: `Player00`
---@param unitId integer default: `hfoo`
---@param whichLocation location default: `GetRectCenter`
---@param face number default: `RealUnitFacing`, limits: `[0,360]`
---@return unit
function CreateUnitAtLoc(id, unitid, whichLocation, face) end

--- 'Unit - Create Unit Facing Angle'. The facing angle is expected in degrees,
--- with 0 being east and 90 being north. Reacts only on english names.
--- Those are not necessarily the ones you see in object editor though.
--- For example, Hall of the Dead is "necropolis1", Black Citadel "necropolis2".
--- The name of custom units is `"custom_" .. rawId`, e.g. `"custom_h000"`.
---
--- It crashes if you put a wrong string for the unit name.
---
--- <br> "Create `Unit` for `Player` at `(x,y)` facing `Direction` degrees"
---@see CreateUnit
---@param id player default: `Player00`
---@param unitname string default: `'footman'`
---@param whichLocation location default: `GetRectCenter`
---@param face number default: `RealUnitFacing`, limits: `[0,360]`
---@return unit
function CreateUnitAtLocByName(id, unitname, whichLocation, face) end

--- 'Unit - Create Corpse'. Not all units have corpse forms.
--- <br> "Create a `Unit` corpse for `Player` at `(x,y)`"
---@see CreatePermanentCorpseLocBJ
---@param whichPlayer player default: `Player(0)`
---@param unitid integer default: `FourCC 'hfoo'`
---@param x number
---@param y number
---@param face number default: `GetRandomReal(0, 360)`
---@return unit
function CreateCorpse(whichPlayer, unitid, x, y, face) end

--- 'Unit - Kill'. <br> "Kill `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
function KillUnit(whichUnit) end

---@param whichUnit unit default: ``
function RemoveUnit(whichUnit) end

---@param whichUnit unit default: ``
---@param show boolean default: ``
function ShowUnit(whichUnit, show) end

---@param whichUnit unit default: ``
---@param whichUnitState unitState default: ``
---@param newVal number default: ``
function SetUnitState(whichUnit, whichUnitState, newVal) end

---@param whichUnit unit default: ``
---@param newX number default: ``
function SetUnitX(whichUnit, newX) end

---@param whichUnit unit default: ``
---@param newY number default: ``
function SetUnitY(whichUnit, newY) end

--- SetUnitPosition is much slower because it checks the unit's pathing and collision, while SetUnitX/Y does not.
---@param whichUnit unit default: ``
---@param newX number default: ``
---@param newY number default: ``
function SetUnitPosition(whichUnit, newX, newY) end

--- SetUnitPosition is much slower because it checks the unit's pathing and collision, while SetUnitX/Y does not.
---@param whichUnit unit default: ``
---@param whichLocation location default: ``
function SetUnitPositionLoc(whichUnit, whichLocation) end

---@param whichUnit unit default: ``
---@param facingAngle number default: ``
function SetUnitFacing(whichUnit, facingAngle) end

---@param whichUnit unit default: ``
---@param facingAngle number default: ``
---@param duration number default: ``
function SetUnitFacingTimed(whichUnit, facingAngle, duration) end

---@param whichUnit unit default: ``
---@param newSpeed number default: ``
function SetUnitMoveSpeed(whichUnit, newSpeed) end

--- 'Change Unit Flying Height'. Only flying units use flying heights.
--- The unit has to be either flying or a morph ability into a flying unit.
--- <br>"Change `Unit` flying height to `Height` at `Rate`."
---@param whichUnit unit default: ``
---@param newHeight number default: ``
---@param rate number default: ``
function SetUnitFlyHeight(whichUnit, newHeight, rate) end

--- 'Change Unit Turn Speed'. A unit's turn speed determines how quickly the unit changes direction.
--- Turn speed values are expected to be between 0 and 1, with smaller numbers indicating slower turning rates.
--- <br>"Change `Unit` turn speed to `Value`."
---@param whichUnit unit default: ``
---@param newTurnSpeed number default: ``
function SetUnitTurnSpeed(whichUnit, newTurnSpeed) end

--- 'Change Unit Prop Window Angle'. <br> "Change `Unit` prop window angle to `Angle` radian."
---@see SetUnitPropWindow
---@param whichUnit unit default: ``
---@param newPropWindowAngle number default: ``
function SetUnitPropWindow(whichUnit, newPropWindowAngle) end

---@param whichUnit unit default: ``
---@param newAcquireRange number default: ``
function SetUnitAcquireRange(whichUnit, newAcquireRange) end

--- 'AI - Lock/Unlock Guard Position'.
--- This action prevents the AI from changing the guard position of a unit.
--- <br> "Lock guard position of `Unit`."
---@param whichUnit unit default: `EnableDisableEnable`
---@param creepGuard boolean
function SetUnitCreepGuard(whichUnit, creepGuard) end

--- 'Unit - Acquisition Range (Current)'. <br> "Current acquisition range of `Unit`"
---@see SetUnitAcquireRange
---@param whichUnit unit default: `GetTriggerUnit`
---@return number acquireRange
function GetUnitAcquireRange(whichUnit) end

--- 'Unit - Turn Speed (Current)'. A unit's turn speed determines how quickly the unit changes direction.
--- Turn speed values are expected to be between 0 and 1, with smaller numbers indicating slower turning rates.
--- <br> "Current turn speed of `Unit`"
---@see SetUnitTurnSpeed
---@see GetUnitDefaultTurnSpeed
---@param whichUnit unit default: `GetTriggerUnit`
---@return number turnSpeed
function GetUnitTurnSpeed(whichUnit) end

--- 'Unit - Prop Window Angle (Current)'. <br> "Current prop window angle of `Unit`"
---@see GetUnitPropWindow
---@see GetUnitDefaultPropWindow
---@param whichUnit unit default: `GetTriggerUnit`
---@return number propWindow
function GetUnitPropWindow(whichUnit) end

--- 'Unit - Flying Height (Current)'. Only flying units use flying heights.
--- Add morph (crow) ability to enable this for a non-flying unit.
--- <br> "Current flying height of `Unit`"
---@see SetUnitFlyHeight
---@see GetUnitDefaultFlyHeight
---@param whichUnit unit default: `GetTriggerUnit`
---@return number height
function GetUnitFlyHeight(whichUnit) end

--- 'Unit - Acquisition Range (Default)'. <br> "Default acquisition range of `Unit`"
---@see SetUnitAcquireRange
---@param whichUnit unit default: `GetTriggerUnit`
---@return number defaultRange
function GetUnitDefaultAcquireRange(whichUnit) end

--- 'Unit - Turn Speed (Default)'. A unit's turn speed determines how quickly
--- the unit changes direction. Turn speed values are expected to be
--- between 0 and 1, with smaller numbers indicating slower turning rates.
--- <br> "Default turn speed of `Unit`"
---@see SetUnitTurnSpeed
---@param whichUnit unit default: `GetTriggerUnit`
---@return number defaultTurnSpeed
function GetUnitDefaultTurnSpeed(whichUnit) end

---@param whichUnit unit default: ``
---@return number
function GetUnitDefaultPropWindow(whichUnit) end

--- 'Unit - Flying Height (Default)'. <br> "Default flying height of `Unit`"
---@see SetUnitFlyHeight
---@param whichUnit unit default: `GetTriggerUnit`
---@return number defaultHeight
function GetUnitDefaultFlyHeight(whichUnit) end

---@param whichUnit unit default: ``
---@param whichPlayer player default: ``
---@param changeColor boolean default: ``
function SetUnitOwner(whichUnit, whichPlayer, changeColor) end

---@param whichUnit unit default: ``
---@param whichColor playerColor default: ``
function SetUnitColor(whichUnit, whichColor) end

--- 'Change Unit Size'. The scaling values apply to (Length, Width, Height) when viewing a unit head-on.
--- 1.00 is the default scale.
--- <br>"Change `Unit`'s size to (`X`, `Y`, `Z`) of its original size."
---@param whichUnit unit default: ``
---@param scaleX number default: ``
---@param scaleY number default: ``
---@param scaleZ number default: ``
function SetUnitScale(whichUnit, scaleX, scaleY, scaleZ) end

--- 'Change Unit Animation Speed'. To revert a unit's animation speed to default, set its animation speed to 1.00.
--- <br>"Change `Unit`'s animation speed to its original speed multiplied by `timeScale`."
---@param whichUnit unit default: ``
---@param timeScale number default: ``
function SetUnitTimeScale(whichUnit, timeScale) end

--- 'Change Unit Blend Time'. A unit's blend time determines how quickly the unit's body parts turn to face a direction.
--- <br>"Change `Unit` blend time to `Value`."
---@param whichUnit unit default: ``
---@param blendTime number default: ``
function SetUnitBlendTime(whichUnit, blendTime) end

--- 'Animation - Change Unit Vertex Coloring'. The color values are (Red, Green, Blue, Alpha).
--- Most units default to 1.00 red, green, blue and alpha.
--- A 0.00 alpha unit is completely invisible.
--- <br>"Change `Unit`'s vertex coloring to (`red`, `green`, `blue`, `alpha`)."
---@param whichUnit unit default: ``
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function SetUnitVertexColor(whichUnit, red, green, blue, alpha) end

--- 'Queue Unit Animation'. <br> "Queue `Unit`'s `Animation Name` animation."
---@param whichUnit unit default: ``
---@param whichAnimation string default: ``
function QueueUnitAnimation(whichUnit, whichAnimation) end

--- 'Animation - Play Unit Animation'. Use 'Reset Unit Animation' to revert to a unit's normal animation.
--- <br>"Play `Unit`'s `Animation Name` animation."
---@param whichUnit unit default: ``
---@param whichAnimation string default: ``
function SetUnitAnimation(whichUnit, whichAnimation) end

---@param whichUnit unit default: ``
---@param whichAnimation integer default: ``
function SetUnitAnimationByIndex(whichUnit, whichAnimation) end

--- 'Animation - Play Unit Animation (Specify Rarity)'. This animation will repeat until reset with 'Reset Unit Animation'.
--- <br>"Play `Unit`'s `Animation Name` animation, using only `Rarity` animations."
---@param whichUnit unit default: ``
---@param whichAnimation string default: ``
---@param rarity rarityControl default: ``
function SetUnitAnimationWithRarity(whichUnit, whichAnimation, rarity) end

--- 'Animation - Add/Remove Unit Animation Tag'. <br> "`Add/Remove` the `Tag` animation tag to `Unit`"
---@see AddUnitAnimationProperties
---@param whichUnit unit
---@param animProperties string default: `'gold'`
---@param add boolean default: `true`
function AddUnitAnimationProperties(whichUnit, animProperties, add) end

--- 'Animation - Lock Body-Part Facing'. The unit's body-part will continue to face the target until 'Reset Body-Part Facing' is used.
--- The offset is taken as (X, Y, Z) from the target's feet.
--- <br>"Lock `Unit`'s `Source` to face `Unit`, offset by (`X`, `Y`, `Z`)."
---@see ResetUnitLookAt
---@param whichUnit unit default: ``
---@param whichBone string default: ``
---@param lookAtTarget unit default: ``
---@param offsetX number default: ``
---@param offsetY number default: ``
---@param offsetZ number default: ``
function SetUnitLookAt(whichUnit, whichBone, lookAtTarget, offsetX, offsetY, offsetZ) end

--- 'Animation - Reset Body-Part Facing'. Returns a unit's body-part facing to normal.
--- <br>"Reset `Unit`'s body-part facing."
---@see SetUnitLookAt
---@param whichUnit unit default: ``
function ResetUnitLookAt(whichUnit) end

---@param whichUnit unit default: ``
---@param byWhichPlayer player default: ``
---@param flag boolean default: ``
function SetUnitRescuable(whichUnit, byWhichPlayer, flag) end

---@param whichUnit unit default: ``
---@param range number default: ``
function SetUnitRescueRange(whichUnit, range) end

--- 'Hero - Set Hero Strength'.
--- If the new strength property is less than current value, the hero will lose HP.
--- Hero cannot lose HP below 1.0, which means that removing X strength and then adding X strength back can result in healing.
--- <br> "Set Strength of `Hero` to `Value` (`Permanently`)."
---@see SetHeroStat
---@param whichHero unit
---@param newStr integer limits: `[1,)`
---@param permanent boolean default: ``
function SetHeroStr(whichHero, newStr, permanent) end

---@param whichHero unit default: ``
---@param newAgi integer default: ``
---@param permanent boolean default: ``
function SetHeroAgi(whichHero, newAgi, permanent) end

---@param whichHero unit default: ``
---@param newInt integer default: ``
---@param permanent boolean default: ``
function SetHeroInt(whichHero, newInt, permanent) end

--- 'Hero - Hero Attribute Strength'. <br> "Strength of `Hero` (`Include/Exclude` bonuses)"
---@param whichHero unit
---@param includeBonuses boolean default: `InclusionExclude`
---@return integer
function GetHeroStr(whichHero, includeBonuses) end

--- 'Hero - Hero Attribute Agility'. <br> "Agility of `Hero` (`Include/Exclude` bonuses)"
---@param whichHero unit
---@param includeBonuses boolean default: `InclusionExclude`
---@return integer
function GetHeroAgi(whichHero, includeBonuses) end

--- 'Hero - Hero Attribute Intelligence'. <br> "Intelligence of `Hero` (`Include/Exclude` bonuses)"
---@param whichHero unit
---@param includeBonuses boolean default: `InclusionExclude`
---@return integer
function GetHeroInt(whichHero, includeBonuses) end

---@param whichHero unit default: ``
---@param howManyLevels integer default: ``
---@return boolean
function UnitStripHeroLevel(whichHero, howManyLevels) end

--- 'Hero - Hero Experience'. <br> "Hero experience of `Hero`"
---@see SetHeroXP
---@param whichHero unit default: `GetTriggerUnit`
---@return integer
function GetHeroXP(whichHero) end

---@param whichHero unit default: ``
---@param newXpVal integer default: ``
---@param showEyeCandy boolean default: ``
function SetHeroXP(whichHero, newXpVal, showEyeCandy) end

--- 'Hero - Unspent Skill Points'. <br> "Unspent skill points of `Hero`"
---@see UnitModifySkillPoints
---@param whichHero unit
---@return integer skillPoints
function GetHeroSkillPoints(whichHero) end

--- 'Hero - Modify Hero Skill Points'.
--- <br> "Modify unspent skill points of `Hero` by `Delta` points."
---@see GetHeroSkillPoints
---@param whichHero unit
---@param skillPointDelta integer default: `1`
---@return boolean isSuccess
function UnitModifySkillPoints(whichHero, skillPointDelta) end

--- 'Hero - Add Experience'. <br> "Add `Quantity` experience to `Hero`, `Show/Hide` level-up graphics"
---@param whichHero unit default: `GetTriggerUnit()`
---@param xpToAdd integer default: 1000
---@param showEyeCandy boolean default: false
function AddHeroXP(whichHero, xpToAdd, showEyeCandy) end

---@param whichHero unit default: ``
---@param level integer default: `0`, limits: `[0,-)`
---@param showEyeCandy boolean default: ``
function SetHeroLevel(whichHero, level, showEyeCandy) end

--- 'Hero - Hero Level'. <br> "Hero level of `Hero`"
---@see SetHeroLevel
---@param whichHero unit default: `GetTriggerUnit`
---@return integer
function GetHeroLevel(whichHero) end

--- 'Unit - Level Of Unit'. This may be used for heroes and regular units.
--- <br> "Level of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
---@return integer level
function GetUnitLevel(whichUnit) end

--- 'Hero - Hero Proper Name'. Calling this on a hero will return his actual name.
--- (e.g. 'Granis Darkhammer' for a Paladin).
--- <br> "Proper name of `Hero`"
---@param whichHero unit default: `GetTriggerUnit`
---@return string
function GetHeroProperName(whichHero) end

---@param whichHero unit default: ``
---@param flag boolean default: ``
function SuspendHeroXP(whichHero, flag) end

--- 'Hero - Experience Is Disabled For Hero'.
--- Use the 'Hero - Enable/Disable Experience' action to disable a Hero's experience.
--- <br> "Experience is disabled for `Hero`"
---@see SuspendHeroXP
---@param whichHero unit default: `GetTriggerUnit`
---@return boolean
function IsSuspendedXP(whichHero) end

---@param whichHero unit default: ``
---@param abilcode integer default: ``
function SelectHeroSkill(whichHero, abilcode) end

--- 'Unit - Level Of Ability For Unit'. <br> "Level of `Ability` for `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
---@param abilcode integer
---@return integer level default: `0`, if the unit does not have the ability.
function GetUnitAbilityLevel(whichUnit, abilcode) end

--- 'Unit - Decrease Level Of Ability For Unit'.
--- If the unit does not have the ability, this does nothing.
--- <br> "Decrease level of `Ability` for `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
---@param abilcode integer
---@return integer
function DecUnitAbilityLevel(whichUnit, abilcode) end

--- 'Unit - Increase Level Of Ability For Unit'.
--- If the unit does not have the ability, this does nothing.
--- <br> "Increase level of `Ability` for `Unit`"
---@see IncUnitAbilityLevel
---@param whichUnit unit default: `GetTriggerUnit`
---@param abilcode integer
---@return integer
function IncUnitAbilityLevel(whichUnit, abilcode) end

---@param whichUnit unit default: ``
---@param abilcode integer default: ``
---@param level integer default: `0`, limits: `[0,-)`
---@return integer
function SetUnitAbilityLevel(whichUnit, abilcode, level) end

---@param whichHero unit default: ``
---@param x number default: ``
---@param y number default: ``
---@param doEyecandy boolean default: ``
---@return boolean
function ReviveHero(whichHero, x, y, doEyecandy) end

---@param whichHero unit default: ``
---@param loc location default: ``
---@param doEyecandy boolean default: ``
---@return boolean
function ReviveHeroLoc(whichHero, loc, doEyecandy) end

---@param whichUnit unit default: ``
---@param exploded boolean default: ``
function SetUnitExploded(whichUnit, exploded) end

---@param whichUnit unit default: ``
---@param flag boolean default: ``
function SetUnitInvulnerable(whichUnit, flag) end


--- 'Unit - Pause/Unpause'. A paused unit stops and performs no orders,
--- but remembers its orders and continues them upon being unpaused.
--- - Buffs/effects are suspended
--- - Orders are stored when paused and fired on unpause
--- - The paused unit does not accept powerups. `UnitAddItem` returns true but the item is not picked up
--- <br> "`Pause/Unpause` `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
---@param flag boolean default: `PauseUnpauseOptionPause`
function PauseUnit(whichUnit, flag) end

--- 'Unit - Unit Is Paused'. <br> "`Unit` is paused"
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitPaused(whichHero) end

---@param whichUnit unit default: ``
---@param flag boolean default: ``
function SetUnitPathing(whichUnit, flag) end

--- 'Selection - Clear'. Deselect all units.
function ClearSelection() end

---@param whichUnit unit default: ``
---@param flag boolean default: ``
function SelectUnit(whichUnit, flag) end

--- 'Unit - Point-Value Of Unit'. <br> "Point-value of `Unit`"
---@see GetUnitPointValueByType
---@param whichUnit unit default: `GetTriggerUnit`
---@return integer pointValue
function GetUnitPointValue(whichUnit) end

--- 'Unit - Point-Value Of Unit-Type'. <br> "Point-value of `Unit-Type`"
---@see GetUnitPointValue
---@param unitType integer default: `hfoo`
---@return integer pointValue
function GetUnitPointValueByType(unitType) end

-- native SetUnitPointValueByType takes integer unitType, integer newPointValue returns nothing
---@param whichUnit unit default: ``
---@param whichItem item default: ``
---@return boolean
function UnitAddItem(whichUnit, whichItem) end

---@param whichUnit unit default: ``
---@param itemId integer default: ``
---@return item
function UnitAddItemById(whichUnit, itemId) end

---@param whichUnit unit default: ``
---@param itemId integer default: ``
---@param itemSlot integer default: ``
---@return boolean
function UnitAddItemToSlotById(whichUnit, itemId, itemSlot) end

---@param whichUnit unit default: ``
---@param whichItem item default: ``
function UnitRemoveItem(whichUnit, whichItem) end

---@param whichUnit unit default: ``
---@param itemSlot integer default: ``
---@return item
function UnitRemoveItemFromSlot(whichUnit, itemSlot) end

---@param whichUnit unit default: ``
---@param whichItem item default: ``
---@return boolean
function UnitHasItem(whichUnit, whichItem) end

---@param whichUnit unit default: ``
---@param itemSlot integer default: ``
---@return item
function UnitItemInSlot(whichUnit, itemSlot) end

---@param whichUnit unit default: ``
---@return integer
function UnitInventorySize(whichUnit) end

---@param whichUnit unit default: ``
---@param whichItem item default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function UnitDropItemPoint(whichUnit, whichItem, x, y) end

---@param whichUnit unit default: ``
---@param whichItem item default: ``
---@param slot integer default: ``
---@return boolean
function UnitDropItemSlot(whichUnit, whichItem, slot) end

---@param whichUnit unit default: ``
---@param whichItem item default: ``
---@param target widget default: ``
---@return boolean
function UnitDropItemTarget(whichUnit, whichItem, target) end

---@param whichUnit unit default: ``
---@param whichItem item default: ``
---@return boolean
function UnitUseItem(whichUnit, whichItem) end

---@param whichUnit unit default: ``
---@param whichItem item default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function UnitUseItemPoint(whichUnit, whichItem, x, y) end

---@param whichUnit unit default: ``
---@param whichItem item default: ``
---@param target widget default: ``
---@return boolean
function UnitUseItemTarget(whichUnit, whichItem, target) end

---@param whichUnit unit default: ``
---@return number
function GetUnitX(whichUnit) end

---@param whichUnit unit default: ``
---@return number
function GetUnitY(whichUnit) end

--- 'Unit - Position Of Unit'. <br> "Position of `Unit`"
---@see RemoveLocation
---@param whichUnit unit default: `GetTriggerUnit`
---@return location unitLoc
function GetUnitLoc(whichUnit) end

--- 'Unit - Facing Angle'. <br> "Facing of `Unit`"
---@see SetUnitFacing
---@param whichUnit unit default: `GetTriggerUnit`
---@return number degrees limits: [0,360), counter-clockwise. `0` is facing east, `90` is facing north.
function GetUnitFacing(whichUnit) end

--- 'Unit - Movement Speed (Current)'. <br> "Current movement speed of `Unit`"
---@see SetUnitMoveSpeed
---@see GetUnitDefaultMoveSpeed
---@param whichUnit unit default: `GetTriggerUnit`
---@return number moveSpeed limits: [0,522]; commonly range from 150 to 300.
function GetUnitMoveSpeed(whichUnit) end

--- 'Unit - Movement Speed (Default)'. <br> "Default movement speed of `Unit`"
---@see GetUnitMoveSpeed
---@see SetUnitMoveSpeed
---@param whichUnit unit default: `GetTriggerUnit`
---@return number defaultSpeed limits: [0,522]; commonly range from 150 to 300.
function GetUnitDefaultMoveSpeed(whichUnit) end

--- 'Unit - Property'. <br> "`Property` of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichUnitState unitState default: `UnitStateLife`
---@return number stateValue
function GetUnitState(whichUnit, whichUnitState) end

--- 'Nothing - Owner Of Unit'. <br> "Owner of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
---@return player
function GetOwningPlayer(whichUnit) end

--- 'Nothing - Unit-Type Of Unit'. <br> "Unit-type of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
---@return integer typeId
function GetUnitTypeId(whichUnit) end

--- 'Nothing - Race Of Unit'. <br> "Race of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
---@return racePick race
function GetUnitRace(whichUnit) end

--- 'Unit - Unit Name'. This returns the internal name of a unit, not the proper name of units or Heroes.
--- <br> "Name of `Unit`"
---@see BlzSetUnitName
---@param whichUnit unit default: `GetTriggerUnit`
---@return string unitName
function GetUnitName(whichUnit) end

--- 'Unit - Supply Used By Unit'. <br> "Supply used by `Unit`"
---@see GetFoodUsed
---@param whichUnit unit default: `GetTriggerUnit`
---@return integer foodUsed
function GetUnitFoodUsed(whichUnit) end

--- 'Unit - Supply Provided By Unit'. <br> "Supply provided by `Unit`"
---@see GetFoodMade
---@param whichUnit unit default: `GetTriggerUnit`
---@return integer foodMade
function GetUnitFoodMade(whichUnit) end

--- 'Unit - Supply Provided By Unit-Type'. <br> "Supply provided by `Unit-Type`"
---@see GetUnitFoodMade
---@param unitId integer default: `hfoo`
---@return integer foodMade
function GetFoodMade(unitId) end

--- 'Unit - Supply Used By Unit-Type'. <br> "Supply used by `Unit-Type`"
---@param unitId integer default: `hfoo`
---@return integer foodUsed
function GetFoodUsed(unitId) end

---@param whichUnit unit default: ``
---@param useFood boolean default: ``
function SetUnitUseFood(whichUnit, useFood) end

--- 'Unit - Rally-Point As Point'. <br> "Rally-Point of `Unit` as a point"
---@see SetUnitRallyPoint
---@see GetUnitRallyDestructable
---@see GetUnitRallyUnit
---@see RemoveLocation
---@param whichUnit unit default: `GetTriggerUnit`
---@return location targetLoc default: `Location(0,0)`, if the unit does not have a rally-point set at all.
function GetUnitRallyPoint(whichUnit) end

--- 'Unit - Rally-Point As Unit'. <br> "Rally-Point of `Unit` as a unit"
---@see SetUnitRallyUnit
---@see GetUnitRallyDestructable
---@see GetUnitRallyPoint
---@param whichUnit unit default: `GetTriggerUnit`
---@return unit targetDestructable default: `nil`, if the unit does not have a rally-point set to a unit.
function GetUnitRallyUnit(whichUnit) end

--- 'Unit - Rally-Point As Destructible'. <br> "Rally-Point of `Unit` as a destructible"
---@see SetUnitRallyDestructable
---@see GetUnitRallyPoint
---@see GetUnitRallyUnit
---@param whichUnit unit default: `GetTriggerUnit`
---@return destructable targetDestructable default: `nil`, if the unit does not have a rally-point set to a destructible.
function GetUnitRallyDestructable(whichUnit) end

--- 'Unit - Unit In Unit Group'. <br> "`Unit` is in `Unit Group`."
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichGroup group default: `GetUnitsInRectAll`
---@return boolean
function IsUnitInGroup(whichUnit, whichGroup) end

---@param whichUnit unit default: ``
---@param whichForce force default: ``
---@return boolean
function IsUnitInForce(whichUnit, whichForce) end

---@param whichUnit unit default: ``
---@param whichPlayer player default: ``
---@return boolean
function IsUnitOwnedByPlayer(whichUnit, whichPlayer) end

--- 'Unit - Unit Belongs To An Ally Of Player'. <br> "`Unit` belongs to an ally of `Player`."
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsUnitAlly(whichUnit, whichPlayer) end

--- 'Unit - Unit Belongs To An Enemy Of Player'. <br> "`Unit` belongs to an enemy of `Player`."
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsUnitEnemy(whichUnit, whichPlayer) end

--- 'Visibility - Unit Is Visible To Player'. <br> "`Unit` is visible to `Player`."
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsUnitVisible(whichUnit, whichPlayer) end

---@param whichUnit unit default: ``
---@param whichPlayer player default: ``
---@return boolean
function IsUnitDetected(whichUnit, whichPlayer) end

--- 'Visibility - Unit Is Invisible To Player'. <br> "`Unit` is invisible to `Player`."
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsUnitInvisible(whichUnit, whichPlayer) end

--- 'Visibility - Unit Fogged To Player'. <br> "`Unit` is fogged to `Player`."
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsUnitFogged(whichUnit, whichPlayer) end

--- 'Visibility - Unit Is Masked To Player'. <br> "`Unit` is masked to `Player`."
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsUnitMasked(whichUnit, whichPlayer) end

--- 'Unit - Unit Selected By Player'. <br> "`Unit` is selected by `Player`."
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsUnitSelected(whichUnit, whichPlayer) end

---@param whichUnit unit default: ``
---@param whichRace Race default: ``
---@return boolean
function IsUnitRace(whichUnit, whichRace) end

--- 'Unit - Unit Classification Check'. <br> "`Unit` is `Type`"
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichUnitType unitType default: `UnitTypeStructure`
---@return boolean
function IsUnitType(whichUnit, whichUnitType) end

---@param whichUnit unit default: ``
---@param whichSpecifiedUnit unit default: ``
---@return boolean
function IsUnit(whichUnit, whichSpecifiedUnit) end

---@param whichUnit unit default: ``
---@param otherUnit unit default: ``
---@param distance number default: ``
---@return boolean
function IsUnitInRange(whichUnit, otherUnit, distance) end

---@param whichUnit unit default: ``
---@param x number default: ``
---@param y number default: ``
---@param distance number default: ``
---@return boolean
function IsUnitInRangeXY(whichUnit, x, y, distance) end

---@param whichUnit unit default: ``
---@param whichLocation location default: ``
---@param distance number default: ``
---@return boolean
function IsUnitInRangeLoc(whichUnit, whichLocation, distance) end

--- 'Unit - Unit Is Hidden'. A unit can be hidden with the 'Unit - Hide' trigger action,
--- or by placing the unit into a transport, Soul Gem, altar, etc.
--- <br> "`Unit` is hidden"
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitHidden(whichUnit) end

--- 'Unit - Unit Is An Illusion'. <br> "`Unit` is an illusion"
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitIllusion(whichUnit) end

--- 'Unit - Unit Is In Transport'. <br> "`Unit` is loaded into `Transport`."
---@param whichUnit unit default: `GetTriggerUnit`
---@param whichTransport unit
---@return boolean
function IsUnitInTransport(whichUnit, whichTransport) end

--- 'Unit - Unit Is Being Transported'. <br> "`Unit` is being transported"
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function IsUnitLoaded(whichUnit) end

---@param unitId integer default: ``
---@return boolean
function IsHeroUnitId(unitId) end

--- 'Unit - Unit-Type Classification Check'. <br> "`Unit-Type` is `Type`"
---@param unitId integer default: `GetUnitTypeId`
---@param whichUnitType unitType default: `UnitTypeStructure`
---@return boolean
function IsUnitIdType(unitId, whichUnitType) end

---@param whichUnit unit default: ``
---@param whichPlayer player default: ``
---@param share boolean default: ``
function UnitShareVision(whichUnit, whichPlayer, share) end

---@param whichUnit unit default: ``
---@param suspend boolean default: ``
function UnitSuspendDecay(whichUnit, suspend) end

---@param whichUnit unit default: ``
---@param whichUnitType unitType default: ``
---@return boolean
function UnitAddType(whichUnit, whichUnitType) end

---@param whichUnit unit default: ``
---@param whichUnitType unitType default: ``
---@return boolean
function UnitRemoveType(whichUnit, whichUnitType) end

---@param whichUnit unit default: ``
---@param abilityId integer default: ``
---@return boolean
function UnitAddAbility(whichUnit, abilityId) end

---@param whichUnit unit default: ``
---@param abilityId integer default: ``
---@return boolean
function UnitRemoveAbility(whichUnit, abilityId) end

---@param whichUnit unit default: ``
---@param permanent boolean default: ``
---@param abilityId integer default: ``
---@return boolean
function UnitMakeAbilityPermanent(whichUnit, permanent, abilityId) end

---@param whichUnit unit default: ``
---@param removePositive boolean default: ``
---@param removeNegative boolean default: ``
function UnitRemoveBuffs(whichUnit, removePositive, removeNegative) end

---@param whichUnit unit default: ``
---@param removePositive boolean default: ``
---@param removeNegative boolean default: ``
---@param magic boolean default: ``
---@param physical boolean default: ``
---@param timedLife boolean default: ``
---@param aura boolean default: ``
---@param autoDispel boolean default: ``
function UnitRemoveBuffsEx(whichUnit, removePositive, removeNegative, magic, physical, timedLife, aura, autoDispel)
  DoNothing()
end

---@param whichUnit unit default: ``
---@param removePositive boolean default: ``
---@param removeNegative boolean default: ``
---@param magic boolean default: ``
---@param physical boolean default: ``
---@param timedLife boolean default: ``
---@param aura boolean default: ``
---@param autoDispel boolean default: ``
---@return boolean
function UnitHasBuffsEx(whichUnit, removePositive, removeNegative, magic, physical, timedLife, aura, autoDispel)
  DoNothing()
end

---@param whichUnit unit default: ``
---@param removePositive boolean default: ``
---@param removeNegative boolean default: ``
---@param magic boolean default: ``
---@param physical boolean default: ``
---@param timedLife boolean default: ``
---@param aura boolean default: ``
---@param autoDispel boolean default: ``
---@return integer
function UnitCountBuffsEx(whichUnit, removePositive, removeNegative, magic, physical, timedLife, aura, autoDispel)
  DoNothing()
end

---@param whichUnit unit default: ``
---@param add boolean default: ``
function UnitAddSleep(whichUnit, add) end

---@param whichUnit unit default: ``
---@return boolean
function UnitCanSleep(whichUnit) end

---@param whichUnit unit default: ``
---@param add boolean default: ``
function UnitAddSleepPerm(whichUnit, add) end

---@param whichUnit unit default: ``
---@return boolean
function UnitCanSleepPerm(whichUnit) end

---@param whichUnit unit default: ``
---@return boolean
function UnitIsSleeping(whichUnit) end

---@param whichUnit unit default: ``
function UnitWakeUp(whichUnit) end

---@param whichUnit unit default: ``
---@param buffId integer default: ``
---@param duration number default: ``
function UnitApplyTimedLife(whichUnit, buffId, duration) end

---@param whichUnit unit default: ``
---@param flag boolean default: ``
---@return boolean
function UnitIgnoreAlarm(whichUnit, flag) end

--- 'Unit - If Unit Ignores Alarms'. <br> "If `Unit` ignores alarms"
---@param whichUnit unit default: `GetTriggerUnit`
---@return boolean
function UnitIgnoreAlarmToggled(whichUnit) end

---@param whichUnit unit default: ``
function UnitResetCooldown(whichUnit) end

---@param whichUnit unit default: ``
---@param constructionPercentage integer default: ``
function UnitSetConstructionProgress(whichUnit, constructionPercentage) end

---@param whichUnit unit default: ``
---@param upgradePercentage integer default: ``
function UnitSetUpgradeProgress(whichUnit, upgradePercentage) end

---@param whichUnit unit default: ``
---@param flag boolean default: ``
function UnitPauseTimedLife(whichUnit, flag) end

---@param whichUnit unit default: ``
---@param flag boolean default: ``
function UnitSetUsesAltIcon(whichUnit, flag) end

---@param whichUnit unit default: ``
---@param delay number default: ``
---@param radius number default: ``
---@param x number default: ``
---@param y number default: ``
---@param amount number default: ``
---@param attack boolean default: ``
---@param ranged boolean default: ``
---@param attackType attackType default: ``
---@param damageType damageType default: ``
---@param weaponType weaponType default: ``
---@return boolean
function UnitDamagePoint(whichUnit, delay, radius, x, y, amount, attack, ranged, attackType, damageType, weaponType)
  DoNothing()
end

---@param whichUnit unit default: ``
---@param target widget default: ``
---@param amount number default: ``
---@param attack boolean default: ``
---@param ranged boolean default: ``
---@param attackType attackType default: ``
---@param damageType damageType default: ``
---@param weaponType weaponType default: ``
---@return boolean
function UnitDamageTarget(whichUnit, target, amount, attack, ranged, attackType, damageType, weaponType) end

--- 'Unit - Issue Order With No Target'. <br> "Order `Unit` to `Order`."
---@see IssueImmediateOrderById
---@param whichUnit unit
---@param order string default: `UnitOrderStop`
---@return boolean
function IssueImmediateOrder(whichUnit, order) end

--- 'Unit - Issue Order With No Target'.
--- Also takes in the unit, building upgrades and tech upgrades IDs as train order.
--- <br> "Order `Unit` to `OrderId`."
---@param whichUnit unit default: ``
---@param order integer default: ``
---@return boolean
function IssueImmediateOrderById(whichUnit, order) end

---@param whichUnit unit default: ``
---@param order string default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function IssuePointOrder(whichUnit, order, x, y) end

--- 'Unit - Issue Order Targeting A Point'. <br> "Order `Unit` to `Order` `Point`"
---@see IssuePointOrderById
---@param whichUnit unit
---@param order string default: `UnitOrderMove`
---@param whichLocation location default: `GetRectCenter`
---@return boolean
function IssuePointOrderLoc(whichUnit, order, whichLocation) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function IssuePointOrderById(whichUnit, order, x, y) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@param whichLocation location default: ``
---@return boolean
function IssuePointOrderByIdLoc(whichUnit, order, whichLocation) end

--- 'Unit - Issue Order Targeting A Unit'. <br> "Order `Unit` to `Order` `Unit`"
---@see IssueTrainOrderById
---@param whichUnit unit
---@param order string default: `UnitOrderAttackUnit`
---@param targetWidget widget
---@return boolean
function IssueTargetOrder(whichUnit, order, targetWidget) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@param targetWidget widget default: ``
---@return boolean
function IssueTargetOrderById(whichUnit, order, targetWidget) end

---@param whichUnit unit default: ``
---@param order string default: ``
---@param x number default: ``
---@param y number default: ``
---@param instantTargetWidget widget default: ``
---@return boolean
function IssueInstantPointOrder(whichUnit, order, x, y, instantTargetWidget) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@param x number default: ``
---@param y number default: ``
---@param instantTargetWidget widget default: ``
---@return boolean
function IssueInstantPointOrderById(whichUnit, order, x, y, instantTargetWidget) end

---@param whichUnit unit default: ``
---@param order string default: ``
---@param targetWidget widget default: ``
---@param instantTargetWidget widget default: ``
---@return boolean
function IssueInstantTargetOrder(whichUnit, order, targetWidget, instantTargetWidget) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@param targetWidget widget default: ``
---@param instantTargetWidget widget default: ``
---@return boolean
function IssueInstantTargetOrderById(whichUnit, order, targetWidget, instantTargetWidget) end

---@param whichPeon unit default: ``
---@param unitToBuild string default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function IssueBuildOrder(whichPeon, unitToBuild, x, y) end

---@param whichPeon unit default: ``
---@param unitId integer default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function IssueBuildOrderById(whichPeon, unitId, x, y) end

---@param forWhichPlayer player default: ``
---@param neutralStructure unit default: ``
---@param unitToBuild string default: ``
---@return boolean
function IssueNeutralImmediateOrder(forWhichPlayer, neutralStructure, unitToBuild) end

---@param forWhichPlayer player default: ``
---@param neutralStructure unit default: ``
---@param unitId integer default: ``
---@return boolean
function IssueNeutralImmediateOrderById(forWhichPlayer, neutralStructure, unitId) end

---@param forWhichPlayer player default: ``
---@param neutralStructure unit default: ``
---@param unitToBuild string default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function IssueNeutralPointOrder(forWhichPlayer, neutralStructure, unitToBuild, x, y) end

---@param forWhichPlayer player default: ``
---@param neutralStructure unit default: ``
---@param unitId integer default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function IssueNeutralPointOrderById(forWhichPlayer, neutralStructure, unitId, x, y) end

---@param forWhichPlayer player default: ``
---@param neutralStructure unit default: ``
---@param unitToBuild string default: ``
---@param target widget default: ``
---@return boolean
function IssueNeutralTargetOrder(forWhichPlayer, neutralStructure, unitToBuild, target) end

---@param forWhichPlayer player default: ``
---@param neutralStructure unit default: ``
---@param unitId integer default: ``
---@param target widget default: ``
---@return boolean
function IssueNeutralTargetOrderById(forWhichPlayer, neutralStructure, unitId, target) end

--- 'Unit - Current Order Of Unit'. <br> "Current order of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit`
---@return integer orderId
function GetUnitCurrentOrder(whichUnit) end

---@param whichUnit unit default: ``
---@param amount integer default: ``
function SetResourceAmount(whichUnit, amount) end

--- 'Neutral Building - Add Gold To Gold Mine'. Use a negative number to subtract.
--- <br> "Add `Quantity` gold to `Gold Mine`"
---@param whichUnit unit
---@param amount integer default: `5000`
function AddResourceAmount(whichUnit, amount) end

--- 'Neutral Building - Gold Remaining'. This is for use with Gold Mines.
--- <br> "Resource quantity contained in `Gold Mine`"
---@param whichUnit unit gold mine
---@return integer goldRemaining
function GetResourceAmount(whichUnit) end

---@param waygate unit default: ``
---@return number
function WaygateGetDestinationX(waygate) end

---@param waygate unit default: ``
---@return number
function WaygateGetDestinationY(waygate) end

---@param waygate unit default: ``
---@param x number default: ``
---@param y number default: ``
function WaygateSetDestination(waygate, x, y) end

---@param waygate unit default: ``
---@param activate boolean default: ``
function WaygateActivate(waygate, activate) end

---@param waygate unit default: ``
---@return boolean
function WaygateIsActive(waygate) end

--- 'Neutral Building - Add Item-Type (To All Marketplaces)'.
--- This affects all buildings that have the 'Sell Items' ability.
--- <br> "Add `Item-Type` to all marketplaces with `Count` in stock and a max stock of `Max`"
---@param itemId integer default: `FourCC 'texp'`
---@param currentStock integer default: 0
---@param stockMax integer default: 1
function AddItemToAllStock(itemId, currentStock, stockMax) end

--- 'Neutral Building - Add Item-Type (To Marketplace)'.
--- This only affects a building if it has the 'Sell Items' ability.
--- <br> "Add `Item-Type` to `Marketplace` with `Count` in stock and a max stock of `Max`"
---@param whichUnit unit default: ``
---@param itemId integer default: `FourCC 'texp'`
---@param currentStock integer default: 0
---@param stockMax integer default: 1
function AddItemToStock(whichUnit, itemId, currentStock, stockMax) end

--- 'Neutral Building - Add Unit-Type (To All Marketplaces)'.
--- This affects all buildings that have the 'Sell Units' ability.
--- <br> "Add `Unit-Type` to all marketplaces with `Count` in stock and a max stock of `Max`"
---@param unitId integer default: `FourCC 'hfoo'`
---@param currentStock integer default: `0`
---@param stockMax integer default: `0`
function AddUnitToAllStock(unitId, currentStock, stockMax) end

--- 'Neutral Building - Add Unit-Type (To Marketplace)'.
--- This only affects a building if it has the 'Sell Units' ability.
--- <br> "Add `Unit-Type` to `Marketplace` with `Count` in stock and a max stock of `Max`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param unitId integer default: `FourCC 'hfoo'`
---@param currentStock integer default: `0`
---@param stockMax integer default: `1`
function AddUnitToStock(whichUnit, unitId, currentStock, stockMax) end

---@param itemId integer default: ``
function RemoveItemFromAllStock(itemId) end

---@param whichUnit unit default: ``
---@param itemId integer default: ``
function RemoveItemFromStock(whichUnit, itemId) end

---@param unitId integer default: ``
function RemoveUnitFromAllStock(unitId) end

---@param whichUnit unit default: ``
---@param unitId integer default: ``
function RemoveUnitFromStock(whichUnit, unitId) end

---@param slots integer default: ``
function SetAllItemTypeSlots(slots) end

---@param slots integer default: ``
function SetAllUnitTypeSlots(slots) end

---@param whichUnit unit default: ``
---@param slots integer default: ``
function SetItemTypeSlots(whichUnit, slots) end

---@param whichUnit unit default: ``
---@param slots integer default: ``
function SetUnitTypeSlots(whichUnit, slots) end

--- 'Unit - Custom Value Of Unit'. <br> "Custom value of `Unit`"
---@see SetUnitUserData Use 'Unit - Set Custom Value' to set the custom value of a unit.
---@param whichUnit unit default: ``
---@return integer
function GetUnitUserData(whichUnit) end

---@param whichUnit unit default: ``
---@param data integer default: ``
function SetUnitUserData(whichUnit, data) end

-- ============================================================================
-- Player API

--- 'Conversion - Convert Player Index To Player'. Player indexes range from 0 to 27.
--- <br> "Player(`Player Index`)"
---@see GetPlayerId
---@param convertedPlayerId integer default: `0`, limits: `[0,27]`
---@return player
function Player(number) end

---@return player
function GetLocalPlayer() end

--- 'Player - Player Is An Ally Of Player'. <br> "`Player` is an ally of `Player`."
---@param whichPlayer player default: `GetTriggerPlayer`
---@param otherPlayer player default: `Player(0)`
---@return boolean
function IsPlayerAlly(whichPlayer, otherPlayer) end

--- 'Player - Player Is An Enemy Of Player'. <br> "`Player` is an enemy of `Player`."
---@param whichPlayer player default: `GetTriggerPlayer`
---@param otherPlayer player default: `Player(0)`
---@return boolean
function IsPlayerEnemy(whichPlayer, otherPlayer) end

--- 'Player - Player In Player Group'. <br> "`Player` is in `Player Group`."
---@param whichPlayer player default: `Player(0)`
---@param whichForce force default: `GetPlayersAll`
---@return boolean
function IsPlayerInForce(whichPlayer, whichForce) end

---@param whichPlayer player default: ``
---@return boolean
function IsPlayerObserver(whichPlayer) end

---@param x number default: ``
---@param y number default: ``
---@param whichPlayer player default: ``
---@return boolean
function IsVisibleToPlayer(x, y, whichPlayer) end

--- 'Visibility - Point Visible To Player'. <br> "`Point` is visible to `Player`."
---@param whichLocation location default: `GetRectCenter`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsLocationVisibleToPlayer(whichLocation, whichPlayer) end

---@param x number default: ``
---@param y number default: ``
---@param whichPlayer player default: ``
---@return boolean
function IsFoggedToPlayer(x, y, whichPlayer) end

--- 'Visibility - Point Fogged To Player'. <br> "`Point` is fogged for `Player`."
---@param whichLocation location default: `GetRectCenter`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsLocationFoggedToPlayer(whichLocation, whichPlayer) end

---@param x number default: ``
---@param y number default: ``
---@param whichPlayer player default: ``
---@return boolean
function IsMaskedToPlayer(x, y, whichPlayer) end

--- 'Visibility - Point Masked To Player'. <br> "`Point` is masked for `Player`."
---@param whichLocation location default: `GetRectCenter`
---@param whichPlayer player default: `Player(0)`
---@return boolean
function IsLocationMaskedToPlayer(whichLocation, whichPlayer) end

--- 'Nothing - Race Of Player'. <br> "Race of `Player`"
---@param whichPlayer player default: `Player(0)`
---@return racePick playerRace
function GetPlayerRace(whichPlayer) end

--- 'Player - Player ID'. Player IDs range from 0 to 27.
--- <br> "Player ID of `Player`"
---@see Player
---@param whichPlayer player default: `GetTriggerPlayer`
---@return integer
function GetPlayerId(whichPlayer) end

--- 'Player - Count Non-Structure Units'.
--- <br> "Count non-structure units controlled by `Player` (`Include/Exclude` incomplete units)"
---@see GetPlayerStructureCount
---@param whichPlayer player default: `Player(0)`
---@param includeIncomplete boolean default: `InclusionExclude`
---@return integer unitCount
function GetPlayerUnitCount(whichPlayer, includeIncomplete) end

---@param whichPlayer player default: ``
---@param unitName string default: ``
---@param includeIncomplete boolean default: ``
---@param includeUpgrades boolean default: ``
---@return integer
function GetPlayerTypedUnitCount(whichPlayer, unitName, includeIncomplete, includeUpgrades) end

--- 'Player - Count Structures'.
--- <br> "Count structures controlled by `Player` (`Include/Exclude` incomplete structures)"
---@see GetPlayerUnitCount
---@param whichPlayer player default: `Player(0)`
---@param includeIncomplete boolean default: `InclusionExclude`
---@return integer structureCount
function GetPlayerStructureCount(whichPlayer, includeIncomplete) end

--- 'Player - Player Property'. <br> "`Player` `Property`"
---@see SetPlayerState
---@param whichPlayer player default: `Player(0)`
---@param whichPlayerState playerState default: `PlayerStateGold`
---@return integer stateValue
function GetPlayerState(whichPlayer, whichPlayerState) end

--- 'Player - Player Score'. <br> "`Player` `Score`"
---@param whichPlayer player default: `Player(0)`
---@param whichPlayerScore playerScore default: `PlayerScoreTotal`
---@return integer
function GetPlayerScore(whichPlayer, whichPlayerScore) end

--- 'Player - Player Alliance Towards Player'. <br> "`Player` is giving `Player`.`Alliance Type`"
---@param sourcePlayer player default: `GetTriggerPlayer`
---@param otherPlayer player default: `Player(0)`
---@param whichAllianceSetting allianceType default: `AllianceTypePassive`
---@return boolean allianceState
function GetPlayerAlliance(sourcePlayer, otherPlayer, whichAllianceSetting) end

--- 'Player - Handicap'. Handicap values are specified as multipliers, with 1.00 being normal.
--- This refers to the Max HP values of player's units.
--- <br> "`Player` handicap"
---@see SetPlayerHandicap
---@param whichPlayer player default: `Player(0)`
---@return number handicapMultiplier
function GetPlayerHandicap(whichPlayer) end

--- 'Player - Experience Rate'. Experience rates are specified as multipliers, with 1.00 being normal.
--- <br> "`Player` experience rate"
---@see SetPlayerHandicapXP
---@param whichPlayer player default: `Player(0)`
---@return number xpMultipler
function GetPlayerHandicapXP(whichPlayer) end

--- 'Player - Revive Time Rate'. Revive Time rates are specified as multipliers, with 1.00 being normal.
--- <br> "`Player` revive time rate"
---@see SetPlayerHandicapReviveTime
---@param whichPlayer player default: `Player(0)`
---@return number reviveTimeMultipler
function GetPlayerHandicapReviveTime(whichPlayer) end

--- 'Player - Damage Handicap'. Damage rates are specified as multipliers, with 1.00 being normal.
--- <br> "`Player` multiplier of normal damage"
---@see SetPlayerHandicapDamage
---@param whichPlayer player default: `Player(0)`
---@return number damageMultipler
function GetPlayerHandicapDamage(whichPlayer) end

---@param whichPlayer player default: ``
---@param handicap number default: ``
function SetPlayerHandicap(whichPlayer, handicap) end

---@param whichPlayer player default: ``
---@param handicap number default: ``
function SetPlayerHandicapXP(whichPlayer, handicap) end

---@param whichPlayer player default: ``
---@param handicap number default: ``
function SetPlayerHandicapReviveTime(whichPlayer, handicap) end

---@param whichPlayer player default: ``
---@param handicap number default: ``
function SetPlayerHandicapDamage(whichPlayer, handicap) end

---@param whichPlayer player default: ``
---@param techid integer default: ``
---@param maximum integer default: ``
function SetPlayerTechMaxAllowed(whichPlayer, techid, maximum) end

--- 'Player - Max Research Level'. Returns 0 or 1 for simple tech, or 0..3 for three-stage upgrades.
--- <br> "Max research level of `Tech` for `Player`"
---@see GetPlayerTechMaxAllowed
---@param techid integer FourCC of the tech
---@param whichPlayer player default: `Player(0)`
---@return integer maxTechLevel
function GetPlayerTechMaxAllowed(whichPlayer, techid) end

---@param whichPlayer player default: ``
---@param techid integer default: ``
---@param levels integer default: ``
function AddPlayerTechResearched(whichPlayer, techid, levels) end

---@param whichPlayer player default: ``
---@param techid integer default: ``
---@param setToLevel integer default: `0`, limits: `[0,-)`
function SetPlayerTechResearched(whichPlayer, techid, setToLevel) end

---@param whichPlayer player default: ``
---@param techid integer default: ``
---@param specificonly boolean default: ``
---@return boolean
function GetPlayerTechResearched(whichPlayer, techid, specificonly) end

--- 'Player - Current Research Level'. Returns 0 or 1 for simple tech, or 0..3 for three-stage upgrades.
--- <br> "Current research level of `Tech` for `Player`"
---@param whichPlayer player default: `Player(0)`
---@param techid integer FourCC of the upgrade
---@param specificonly boolean default: `true`
---@return integer techCount
function GetPlayerTechCount(whichPlayer, techid, specificonly) end

---@param whichPlayer player default: ``
---@param newOwner integer default: ``
function SetPlayerUnitsOwner(whichPlayer, newOwner) end

---@param whichPlayer player default: ``
---@param toWhichPlayers force default: ``
---@param flag boolean default: ``
function CripplePlayer(whichPlayer, toWhichPlayers, flag) end

---@param whichPlayer player default: ``
---@param abilid integer default: ``
---@param avail boolean default: ``
function SetPlayerAbilityAvailable(whichPlayer, abilid, avail) end

---@param whichPlayer player default: ``
---@param whichPlayerState playerState default: ``
---@param value integer default: ``
function SetPlayerState(whichPlayer, whichPlayerState, value) end

---@param whichPlayer player default: `Player(0)`
---@param gameResult playerGameResult default: ``
function RemovePlayer(whichPlayer, gameResult) end

-- Used to store hero level data for the scorescreen
-- before units are moved to neutral passive in melee games

---@param whichPlayer player default: ``
function CachePlayerHeroData(whichPlayer) end

-- ============================================================================
-- Fog of War API

---@param forWhichPlayer player default: ``
---@param whichState fogState default: ``
---@param where rect default: ``
---@param useSharedVision boolean default: ``
function SetFogStateRect(forWhichPlayer, whichState, where, useSharedVision) end

---@param forWhichPlayer player default: ``
---@param whichState fogState default: ``
---@param centerx number default: ``
---@param centerY number default: ``
---@param radius number default: ``
---@param useSharedVision boolean default: ``
function SetFogStateRadius(forWhichPlayer, whichState, centerx, centerY, radius, useSharedVision) end

---@param forWhichPlayer player default: ``
---@param whichState fogState default: ``
---@param center location default: ``
---@param radius number default: ``
---@param useSharedVision boolean default: ``
function SetFogStateRadiusLoc(forWhichPlayer, whichState, center, radius, useSharedVision) end

--- 'Visibility - Enable/Disable Black Mask'. <br> "`Enable/Disable` black mask"
---@see CinematicModeExBJ usage example
---@param enable boolean default: `EnableDisableEnable`
function FogMaskEnable(enable) end

--- 'Visibility - Black Mask Enabled'. <br> "Black mask is enabled"
---@return boolean
function IsFogMaskEnabled() end

--- 'Visibility - Enable/Disable Fog Of War'. <br> "`Enable/Disable` fog of war"
---@see CinematicModeExBJ usage example
---@param enable boolean default: `EnableDisableEnable`
function FogEnable(enable) end

--- 'Visibility - Fog Of War Enabled'. <br> "Fog of war is enabled"
---@return boolean
function IsFogEnabled() end

--- 'Visibility - Create Visibility Modifier Region'.
--- <br> "Create a visibility modifier for `Player` emitting `Visibility State` across `Region`"
---@param forWhichPlayer player default: `Player00`
---@param whichState fogState default: `FOG_OF_WAR_VISIBLE`
---@param where rect default: `GetPlayableMapRect`
---@param useSharedVision boolean default: `true`
---@param afterUnits boolean default: `false`
---@return fogmodifier
function CreateFogModifierRect(forWhichPlayer, whichState, where, useSharedVision, afterUnits) end

---@param forWhichPlayer player default: ``
---@param whichState fogState default: ``
---@param centerx number default: ``
---@param centerY number default: ``
---@param radius number default: ``
---@param useSharedVision boolean default: ``
---@param afterUnits boolean default: ``
---@return fogmodifier
function CreateFogModifierRadius(forWhichPlayer, whichState, centerx, centerY, radius, useSharedVision, afterUnits)
  DoNothing()
end

--- 'Visibility - Create Visibility Modifier Circle'.
--- <br> "Create a visibility modifier for `Player`
--- emitting `Visibility State` from `Point` to a radius of `Radius`."
---@param forWhichPlayer player default: `Player(0)`
---@param whichState fogState default: `FOG_OF_WAR_VISIBLE`
---@param center location default: `GetRectCenter()`
---@param radius number default: `512.0`, limits: `[0,-)`
---@param useSharedVision boolean default: `true`
---@param afterUnits boolean default: `false`
---@return fogmodifier
function CreateFogModifierRadiusLoc(forWhichPlayer, whichState, center, radius, useSharedVision, afterUnits) end

--- 'Visibility - Destroy Visibility Modifier'. <br> "Destroy `Visibility Modifier`"
---@param whichFogModifier fogmodifier default: `GetLastCreatedFogModifier`
function DestroyFogModifier(whichFogModifier) end

--- 'Visibility - Enable Visibility Modifier'. <br> "Enable `Visibility Modifier`"
---@param whichFogModifier fogmodifier default: `GetLastCreatedFogModifier`
function FogModifierStart(whichFogModifier) end

--- 'Visibility - Disable Visibility Modifier'. <br> "Disable `Visibility Modifier`"
---@param whichFogModifier fogmodifier default: `GetLastCreatedFogModifier`
function FogModifierStop(whichFogModifier) end

-- ============================================================================
-- Game API

---@return gameVersion
function VersionGet() end

---@param whichVersion gameVersion default: ``
---@return boolean
function VersionCompatible(whichVersion) end

---@param whichVersion gameVersion default: ``
---@return boolean
function VersionSupported(whichVersion) end

---@param doScoreScreen boolean default: ``
function EndGame(doScoreScreen) end

-- Async only!
---@param newLevel string default: ``
---@param doScoreScreen boolean default: ``
function ChangeLevel(newLevel, doScoreScreen) end

---@param doScoreScreen boolean default: ``
function RestartGame(doScoreScreen) end

function ReloadGame() end

-- %%% SetCampaignMenuRace is deprecated. It must remain to support
-- old maps which use it, but all new maps should use SetCampaignMenuRaceEx
---@param r Race default: ``
function SetCampaignMenuRace(r) end

---@param campaignIndex integer default: ``
function SetCampaignMenuRaceEx(campaignIndex) end

function ForceCampaignSelectScreen() end

--- 'Game - Load Game'. <br> "Load `Filename` (`Show/Skip` scores)"
---@param loadFileName string default: `"LoadFile.w3z"`
---@param doScoreScreen boolean default: `UseSkipOptionSkip`
function LoadGame(saveFileName, doScoreScreen) end

---@param saveFileName string default: ``
function SaveGame(saveFileName) end

---@param sourceDirName string default: ``
---@param destDirName string default: ``
---@return boolean
function RenameSaveDirectory(sourceDirName, destDirName) end

---@param sourceDirName string default: ``
---@return boolean
function RemoveSaveDirectory(sourceDirName) end

--- 'Game - Copy Saved-Game'. This action only works in response to Game Load
--- and Game Save events, and can only be used up to 16 times per event.
--- <br> "Create a copy of the `Filename` saved-game and name it `Filename`"
---@param sourceSaveName string
---@param destSaveName string
---@return boolean
function CopySaveGame(sourceSaveName, destSaveName) end

---@param saveName string default: ``
---@return boolean
function SaveGameExists(saveName) end

---@param maxCheckpointSaves integer default: ``
function SetMaxCheckpointSaves(maxCheckpointSaves) end

---@param saveFileName string default: ``
---@param showWindow boolean default: ``
function SaveGameCheckpoint(saveFileName, showWindow) end

--- 'Game - Synchronize Selections'.
--- Used to avoid desyncs before getting the selection state with custom script calls.
--- This should not be used in trigger conditions (is considered a Wait action).
--- <br> "Synchronize the unit selections."
function SyncSelections() end

---@param whichFloatGameState fGameState default: ``
---@param value number default: ``
function SetFloatGameState(whichFloatGameState, value) end

---@param whichFloatGameState fGameState default: ``
---@return number
function GetFloatGameState(whichFloatGameState) end

---@param whichIntegerGameState iGameState default: ``
---@param value integer default: ``
function SetIntegerGameState(whichIntegerGameState, value) end

---@param whichIntegerGameState iGameState default: ``
---@return integer
function GetIntegerGameState(whichIntegerGameState) end

-- ============================================================================
-- Campaign API

---@param cleared boolean default: ``
function SetTutorialCleared(cleared) end

---@param campaignNumber integer default: ``
---@param missionNumber integer default: ``
---@param available boolean default: ``
function SetMissionAvailable(campaignNumber, missionNumber, available) end

---@param campaignNumber integer default: ``
---@param available boolean default: ``
function SetCampaignAvailable(campaignNumber, available) end

---@param campaignNumber integer default: ``
---@param available boolean default: ``
function SetOpCinematicAvailable(campaignNumber, available) end

---@param campaignNumber integer default: ``
---@param available boolean default: ``
function SetEdCinematicAvailable(campaignNumber, available) end

---@return gameDifficulty
function GetDefaultDifficulty() end

---@param g gameDifficulty default: ``
function SetDefaultDifficulty(g) end

---@param whichButton integer default: ``
---@param visible boolean default: ``
function SetCustomCampaignButtonVisible(whichButton, visible) end

---@param whichButton integer default: ``
---@return boolean
function GetCustomCampaignButtonVisible(whichButton) end

function DoNotSaveReplay() end

-- ============================================================================
-- Dialog API

---@return dialog
function DialogCreate() end

---@param whichDialog dialog default: ``
function DialogDestroy(whichDialog) end

---@param whichDialog dialog default: ``
function DialogClear(whichDialog) end

--- 'Dialog - Change Title'. <br> "Change the title of `Dialog` to `Title`"
---@param whichDialog dialog
---@param message string
function DialogSetMessage(whichDialog, messageText) end

--- 'Dialog - Create Dialog Button'. <br> "Create a dialog button for `Dialog` labelled `Text`"
---@param whichDialog dialog
---@param buttonText string
---@param hotkey integer default: `0`
---@return button
function DialogAddButton(whichDialog, buttonText, hotkey) end

---@param whichDialog dialog default: ``
---@param doScoreScreen boolean default: ``
---@param buttonText string default: ``
---@param hotkey integer default: ``
---@return button
function DialogAddQuitButton(whichDialog, doScoreScreen, buttonText, hotkey) end

--- 'Dialog - Show/Hide'. Dialogs cannot be displayed at map initialization.
--- <br> "`Show/Hide` `Dialog` for `Player`"
---@param whichPlayer player default: `Player(0)`
---@param whichDialog dialog
---@param flag boolean default: `ShowHideShow`
function DialogDisplay(whichPlayer, whichDialog, flag) end

-- Creates a new or reads in an existing game cache file stored
-- in the current campaign profile dir
---@return boolean
function ReloadGameCachesFromDisk() end

---@param campaignFile string default: ``
---@return gamecache
function InitGameCache(campaignFile) end

---@param whichCache gamecache default: ``
---@return boolean
function SaveGameCache(whichCache) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@param value integer default: ``
function StoreInteger(cache, missionKey, key, value) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@param value number default: ``
function StoreReal(cache, missionKey, key, value) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@param value boolean default: ``
function StoreBoolean(cache, missionKey, key, value) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@param whichUnit unit default: ``
---@return boolean
function StoreUnit(cache, missionKey, key, whichUnit) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@param value string default: ``
---@return boolean
function StoreString(cache, missionKey, key, value) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function SyncStoredInteger(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function SyncStoredReal(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function SyncStoredBoolean(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function SyncStoredUnit(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function SyncStoredString(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@return boolean
function HaveStoredInteger(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@return boolean
function HaveStoredReal(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@return boolean
function HaveStoredBoolean(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@return boolean
function HaveStoredUnit(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@return boolean
function HaveStoredString(cache, missionKey, key) end

--- 'Game Cache - Clear Game Cache'. Clears all labels of all categories in a game cache.
--- <br> "Clear `Game Cache`"
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
function FlushGameCache(cache) end

--- 'Game Cache - Clear Category'. Clears all labels of a specific category in a game cache.
--- <br> "Clear all labels of `Category` in `Game Cache`."
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@param missionKey string default: `"Category"`
function FlushStoredMission(cache, missionKey) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function FlushStoredInteger(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function FlushStoredReal(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function FlushStoredBoolean(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function FlushStoredUnit(cache, missionKey, key) end

---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
function FlushStoredString(cache, missionKey, key) end

--- 'Game Cache - Load Integer Value'. <br> "Load `Label` of `Category` from `Game Cache`"
---@param key string
---@param missionKey string default: `"Category"`
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@return integer value default: `0` if the label is not found.
function GetStoredInteger(cache, missionKey, key) end

--- 'Game Cache - Load Real Value'. <br> "Load `Label` of `Category` from `Game Cache`"
---@param key string
---@param missionKey string default: `"Category"`
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@return number value default: `0` if the label is not found.
function GetStoredReal(cache, missionKey, key) end

--- 'Game Cache - Load Boolean Value'. <br> "Load `Label` of `Category` from `Game Cache`"
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@param missionKey string default: `"Category"`
---@param key string
---@return boolean value default: `false` if the label is not found
function GetStoredBoolean(cache, missionKey, key) end

--- 'Game Cache - Load String Value'. <br> "Load `Label` of `Category` from `Game Cache`"
---@param cache gamecache default: `GetLastCreatedGameCacheBJ`
---@param missionKey string default: `"Category"`
---@param key string
---@return string value default: `an empty string` if the label is not found.
function GetStoredString(cache, missionKey, key) end

---@see GetLastRestoredUnitBJ
---@param cache gamecache default: ``
---@param missionKey string default: ``
---@param key string default: ``
---@param forWhichPlayer player default: ``
---@param x number default: ``
---@param y number default: ``
---@param facing number default: ``
---@return unit
function RestoreUnit(cache, missionKey, key, forWhichPlayer, x, y, facing) end

---@return hashtable
function InitHashtable() end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param value integer default: ``
function SaveInteger(table, parentKey, childKey, value) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param value number default: ``
function SaveReal(table, parentKey, childKey, value) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param value boolean default: ``
function SaveBoolean(table, parentKey, childKey, value) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param value string default: ``
---@return boolean
function SaveStr(table, parentKey, childKey, value) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichPlayer player default: ``
---@return boolean
function SavePlayerHandle(table, parentKey, childKey, whichPlayer) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichWidget widget default: ``
---@return boolean
function SaveWidgetHandle(table, parentKey, childKey, whichWidget) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichDestructable destructable default: ``
---@return boolean
function SaveDestructableHandle(table, parentKey, childKey, whichDestructable) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichItem item default: ``
---@return boolean
function SaveItemHandle(table, parentKey, childKey, whichItem) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichUnit unit default: ``
---@return boolean
function SaveUnitHandle(table, parentKey, childKey, whichUnit) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichAbility ability default: ``
---@return boolean
function SaveAbilityHandle(table, parentKey, childKey, whichAbility) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichTimer timer default: ``
---@return boolean
function SaveTimerHandle(table, parentKey, childKey, whichTimer) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichTrigger trigger default: ``
---@return boolean
function SaveTriggerHandle(table, parentKey, childKey, whichTrigger) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichTriggercondition triggercondition default: ``
---@return boolean
function SaveTriggerConditionHandle(table, parentKey, childKey, whichTriggercondition) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichTriggeraction triggeraction default: ``
---@return boolean
function SaveTriggerActionHandle(table, parentKey, childKey, whichTriggeraction) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichEvent event default: ``
---@return boolean
function SaveTriggerEventHandle(table, parentKey, childKey, whichEvent) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichForce force default: ``
---@return boolean
function SaveForceHandle(table, parentKey, childKey, whichForce) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichGroup group default: ``
---@return boolean
function SaveGroupHandle(table, parentKey, childKey, whichGroup) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichLocation location default: ``
---@return boolean
function SaveLocationHandle(table, parentKey, childKey, whichLocation) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichRect rect default: ``
---@return boolean
function SaveRectHandle(table, parentKey, childKey, whichRect) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichBoolexpr? boolexpr
---@return boolean
function SaveBooleanExprHandle(table, parentKey, childKey, whichBoolexpr) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichSound sound default: ``
---@return boolean
function SaveSoundHandle(table, parentKey, childKey, whichSound) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichEffect effect default: ``
---@return boolean
function SaveEffectHandle(table, parentKey, childKey, whichEffect) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichUnitpool unitpool default: ``
---@return boolean
function SaveUnitPoolHandle(table, parentKey, childKey, whichUnitpool) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichItempool itempool default: ``
---@return boolean
function SaveItemPoolHandle(table, parentKey, childKey, whichItempool) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichQuest quest default: ``
---@return boolean
function SaveQuestHandle(table, parentKey, childKey, whichQuest) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichQuestitem questitem default: ``
---@return boolean
function SaveQuestItemHandle(table, parentKey, childKey, whichQuestitem) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichDefeatcondition defeatcondition default: ``
---@return boolean
function SaveDefeatConditionHandle(table, parentKey, childKey, whichDefeatcondition) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichTimerdialog timerdialog default: ``
---@return boolean
function SaveTimerDialogHandle(table, parentKey, childKey, whichTimerdialog) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichLeaderboard leaderboard default: ``
---@return boolean
function SaveLeaderboardHandle(table, parentKey, childKey, whichLeaderboard) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichMultiboard multiboard default: ``
---@return boolean
function SaveMultiboardHandle(table, parentKey, childKey, whichMultiboard) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichMultiboarditem multiboarditem default: ``
---@return boolean
function SaveMultiboardItemHandle(table, parentKey, childKey, whichMultiboarditem) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichTrackable trackable default: ``
---@return boolean
function SaveTrackableHandle(table, parentKey, childKey, whichTrackable) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichDialog dialog default: ``
---@return boolean
function SaveDialogHandle(table, parentKey, childKey, whichDialog) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichButton button default: ``
---@return boolean
function SaveButtonHandle(table, parentKey, childKey, whichButton) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichTexttag texttag default: ``
---@return boolean
function SaveTextTagHandle(table, parentKey, childKey, whichTexttag) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichLightning lightning default: ``
---@return boolean
function SaveLightningHandle(table, parentKey, childKey, whichLightning) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichImage image default: ``
---@return boolean
function SaveImageHandle(table, parentKey, childKey, whichImage) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichUbersplat ubersplat default: ``
---@return boolean
function SaveUbersplatHandle(table, parentKey, childKey, whichUbersplat) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichRegion region default: ``
---@return boolean
function SaveRegionHandle(table, parentKey, childKey, whichRegion) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichFogState fogState default: ``
---@return boolean
function SaveFogStateHandle(table, parentKey, childKey, whichFogState) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichFogModifier fogmodifier default: ``
---@return boolean
function SaveFogModifierHandle(table, parentKey, childKey, whichFogModifier) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichAgent agent default: ``
---@return boolean
function SaveAgentHandle(table, parentKey, childKey, whichAgent) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichHashtable hashtable default: ``
---@return boolean
function SaveHashtableHandle(table, parentKey, childKey, whichHashtable) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@param whichFrameHandle framehandle default: ``
---@return boolean
function SaveFrameHandle(table, parentKey, childKey, whichFrameHandle) end

--- 'Hashtable - Load Integer Value (hashtable)'. <br> "Load `Value` of `Value` from `Hashtable`."
---@param key integer
---@param missionKey integer
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@return integer value default: `0` if the l
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@return integer
function LoadInteger(table, parentKey, childKey) end

--- 'Hashtable - Load Real Value (hashtable)'. <br> "Load `Value` of `Value` from `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return number value default: `0` if the label is not found.
function LoadReal(table, parentKey, childKey) end

--- 'Hashtable - Load Boolean Value (hashtable)'. <br> "Load `Value` of `Value` from `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return boolean value default: `False` if the label is not found.
function LoadBoolean(table, parentKey, childKey) end

--- 'Hashtable - Load String Value (hashtable)'. <br> "Load `Value` of `Value` from `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return string value default: `NULL` if the label is not found.
function LoadStr(table, parentKey, childKey) end

--- 'Hashtable - Load Player Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return player value default: `NULL` if the label is not found.
function LoadPlayerHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Widget Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return widget value default: `NULL` if the label is not found.
function LoadWidgetHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Destructable Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return destructable value default: `NULL` if the label is not found.
function LoadDestructableHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Item Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return item value default: `NULL` if the label is not found.
function LoadItemHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Unit Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return unit value default: `NULL` if the label is not found.
function LoadUnitHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Ability Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return ability value default: `NULL` if the label is not found.
function LoadAbilityHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Timer Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return timer value default: `NULL` if the label is not found.
function LoadTimerHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Trigger Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return trigger value default: `NULL` if the label is not found.
function LoadTriggerHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Triggercondition Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return triggercondition value default: `NULL` if the label is not found.
function LoadTriggerConditionHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Triggeraction Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return triggeraction value default: `NULL` if the label is not found.
function LoadTriggerActionHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Eventid Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return event value default: `NULL` if the label is not found.
function LoadTriggerEventHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Force Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return force value default: `NULL` if the label is not found.
function LoadForceHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Group Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return group value default: `NULL` if the label is not found.
function LoadGroupHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Location Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return location value default: `NULL` if the label is not found.
function LoadLocationHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Rect Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return rect value default: `NULL` if the label is not found.
function LoadRectHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Boolexpr Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return boolexpr value default: `NULL` if the label is not found.
function LoadBooleanExprHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Sound Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return sound value default: `NULL` if the label is not found.
function LoadSoundHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Effect Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return effect value default: `NULL` if the label is not found.
function LoadEffectHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Unitpool Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return unitpool value default: `NULL` if the label is not found.
function LoadUnitPoolHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Itempool Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return itempool value default: `NULL` if the label is not found.
function LoadItemPoolHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Quest Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return quest value default: `NULL` if the label is not found.
function LoadQuestHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Questitem Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return questitem value default: `NULL` if the label is not found.
function LoadQuestItemHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Defeatcondition Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return defeatcondition value default: `NULL` if the label is not found.
function LoadDefeatConditionHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Timerdialog Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return timerdialog value default: `NULL` if the label is not found.
function LoadTimerDialogHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Leaderboard Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return leaderboard value default: `NULL` if the label is not found.
function LoadLeaderboardHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Multiboard Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return multiboard value default: `NULL` if the label is not found.
function LoadMultiboardHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Multiboarditem Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return multiboarditem value default: `NULL` if the label is not found.
function LoadMultiboardItemHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Trackable Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return trackable value default: `NULL` if the label is not found.
function LoadTrackableHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Dialog Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return dialog value default: `NULL` if the label is not found.
function LoadDialogHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Button Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return button value default: `NULL` if the label is not found.
function LoadButtonHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Texttag Handle'. <br> "Load `Value` of `Value` in `Hashtable`"
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return texttag value default: `N
function LoadTextTagHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Lightning Handle'` if the label is not found. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return lightning value default: `NULL` if the label is not found.
function LoadLightningHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Image Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return image value default: `NULL` if the label is not found.
function LoadImageHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Ubersplat Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return ubersplat value default: `NULL` if the label is not found.
function LoadUbersplatHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Region Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return region value default: `NULL` if the label is not found.
function LoadRegionHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Fogstate Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return fogState value default: `NULL` if the label is not found.
function LoadFogStateHandle(table, parentKey, childKey) end

--- 'Hashtable - Load Fogmodifier Handle'. <br> "Load `Value` of `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer
---@param childKey integer
---@return fogmodifier value default: `NULL` if the label is not found.
function LoadFogModifierHandle(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@return hashtable
function LoadHashtableHandle(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@return framehandle
function LoadFrameHandle(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@return boolean
function HaveSavedInteger(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@return boolean
function HaveSavedReal(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@return boolean
function HaveSavedBoolean(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@return boolean
function HaveSavedString(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
---@return boolean
function HaveSavedHandle(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
function RemoveSavedInteger(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
function RemoveSavedReal(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
function RemoveSavedBoolean(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
function RemoveSavedString(table, parentKey, childKey) end

---@param table hashtable default: ``
---@param parentKey integer default: ``
---@param childKey integer default: ``
function RemoveSavedHandle(table, parentKey, childKey) end

--- 'Hashtable - Clear Parent Hashtable'. Clears all parent and child hashtables.
--- <br> "Clear `Hashtable`"
---@param table hashtable default: `GetLastCreatedHashtableBJ`
function FlushParentHashtable(table) end

--- 'Hashtable - Clear Child Hashtable'. Clears all childen of a specific parent in a hashtable.
--- <br> "Clear all child hashtables of child `Value` in `Hashtable`."
---@param table hashtable default: `GetLastCreatedHashtableBJ`
---@param parentKey integer default: ``
function FlushChildHashtable(table, parentKey) end

-- ============================================================================
-- Randomization API

--- 'Math - Random Number'. <br> "Random integer number between `Minimum` and `Maximum`"
---@param lowBound integer default: `1`
---@param highBound integer default: `10`
---@return integer randomInt limits: `[lowBound;highBound]`
function GetRandomInt(lowBound, highBound) end

--- 'Math - Random Number'. <br> "Random real number between `Minimum` and `Maximum`"
---@param lowBound number default: `0`
---@param highBound number default: `1`
---@return number randomReal limits: `[lowBound;highBound]`
function GetRandomReal(lowBound, highBound) end

---@return unitpool
function CreateUnitPool() end

---@param whichPool unitpool default: ``
function DestroyUnitPool(whichPool) end

---@param whichPool unitpool default: ``
---@param unitId integer default: ``
---@param weight number default: ``
function UnitPoolAddUnitType(whichPool, unitId, weight) end

---@param whichPool unitpool default: ``
---@param unitId integer default: ``
function UnitPoolRemoveUnitType(whichPool, unitId) end

---@param whichPool unitpool default: ``
---@param forWhichPlayer player default: ``
---@param x number default: ``
---@param y number default: ``
---@param facing number default: ``
---@return unit
function PlaceRandomUnit(whichPool, forWhichPlayer, x, y, facing) end

---@return itempool
function CreateItemPool() end

---@param whichItemPool itempool default: ``
function DestroyItemPool(whichItemPool) end

---@param whichItemPool itempool default: ``
---@param itemId integer default: ``
---@param weight number default: ``
function ItemPoolAddItemType(whichItemPool, itemId, weight) end

---@param whichItemPool itempool default: ``
---@param itemId integer default: ``
function ItemPoolRemoveItemType(whichItemPool, itemId) end

---@param whichItemPool itempool default: ``
---@param x number default: ``
---@param y number default: ``
---@return item
function PlaceRandomItem(whichItemPool, x, y) end

--- 'Nothing - Random Creep Unit-Type'. Use -1 for any level.
--- <br> "Random level `Level` creep unit-type"
---@param level integer default: `1`, limits: `[-1,10]`
---@return integer
function ChooseRandomCreep(level) end

--- 'Nothing - Random Neutral Building Unit-Type'. <br> "Random neutral building unit-type"
---@return integer
function ChooseRandomNPBuilding() end

--- 'Nothing - Random Item-Type'. This function corresponds to the original
--- unclassified item system with levels 0-10. Use -1 for any level.
--- <br> "Random level `Level` item-type"
---@param level integer default: `1`, limits: `[-1,10]`
---@return integer
function ChooseRandomItem(level) end

--- 'Nothing - Random Item-Type Of Class'. This function corresponds to the
--- newer item classification system with levels 0-8. Use -1 for any level.
--- <br> "Random level `Level`.`Class` item-type"
---@param whichType itemType default: `ITEM_TYPE_ANY`
---@param level integer default: `1`, limits: `[-1,8]`
---@return integer
function ChooseRandomItemEx(whichType, level) end

---@param seed integer default: ``
function SetRandomSeed(seed) end

-- ============================================================================
-- Visual API

---@param a number default: ``
---@param b number default: ``
---@param c number default: ``
---@param d number default: ``
---@param e number default: ``
function SetTerrainFog(a, b, c, d, e) end

function ResetTerrainFog() end

---@param a number default: ``
---@param b number default: ``
---@param c number default: ``
---@param d number default: ``
---@param e number default: ``
function SetUnitFog(a, b, c, d, e) end

---@param style integer default: ``
---@param zstart number default: ``
---@param zend number default: ``
---@param density number default: ``
---@param red number default: ``
---@param green number default: ``
---@param blue number default: ``
function SetTerrainFogEx(style, zstart, zend, density, red, green, blue) end

--- 'Game - Text Message (Auto-Timed)'.
--- The text is shown for an amount of time that automatically increases with the text length.
--- Always shows fully opaque text, regardless of alpha value set.
--- <br> "Display to `Player Group` the text: `Text`"
---@param toPlayer player
---@param x number default: `0`
---@param y number default: `0`
---@param message string
function DisplayTextToPlayer(toPlayer, x, y, message) end

--- 'Game - Text Message (Explicitly Timed)'.
--- Always shows fully opaque text, regardless of alpha value set.
--- <br> "Display to `Player Group` for `Time` seconds the text: `Text`"
---@param toPlayer player
---@param x number default: `0`
---@param y number default: `0`
---@param duration number default: `30`, limits: `[0,-)`
---@param message string
function DisplayTimedTextToPlayer(toPlayer, x, y, duration, message) end

---@param toPlayer player default: ``
---@param x number default: ``
---@param y number default: ``
---@param duration number default: ``
---@param message string default: ``
function DisplayTimedTextFromPlayer(toPlayer, x, y, duration, message) end

--- 'Cinematic - Clear Text Messages'. <br> "Clear the screen of text messages."
---@see CinematicModeExBJ usage example
---@param toForce force default: `GetPlayersAll()`
function ClearTextMessages() end

---@param terrainDNCFile string default: ``
---@param unitDNCFile string default: ``
function SetDayNightModels(terrainDNCFile, unitDNCFile) end

---@param portraitDNCFile string default: ``
function SetPortraitLight(portraitDNCFile) end

---@param skyModelFile string default: ``
function SetSkyModel(skyModelFile) end

---@see CinematicModeExBJ usage example
---@param b boolean default: ``
function EnableUserControl(b) end

---@see CinematicFadeBJ
---@param b boolean default: ``
function EnableUserUI(b) end

---@param b boolean default: ``
function SuspendTimeOfDay(b) end

---@param r number default: ``
function SetTimeOfDayScale(r) end

--- 'Game - Time Of Day Speed'.
--- This returns the time of day speed as a modifier of the default time of day speed.
--- <br> "Current time of day speed"
---@see GAME_STATE_TIME_OF_DAY
---@return number timeScale
function GetTimeOfDayScale() end

---@see CinematicModeExBJ usage example
---@param flag boolean default: ``
---@param fadeDuration number default: `0.2`
function ShowInterface(flag, fadeDuration) end

--- 'Game - Pause Game'. <br> "Pause or Unpause the game"
---@param flag boolean default: `true`
function PauseGame(flag) end

---@param whichUnit unit default: ``
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function UnitAddIndicator(whichUnit, red, green, blue, alpha) end

--- 'Cinematic - Flash Speech Indicator For Widget'.
--- The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- <br> "Flash a speech indicator for `Widget` of color (`Red`, `Green`, `Blue`, `Alpha`)"
---@see AddIndicator
---@param whichWidget widget default: ``
---@param red integer default: `255`, limits: `[0,255]`
---@param green integer default: `255`, limits: `[0,255]`
---@param blue integer default: `255`, limits: `[0,255]`
---@param alpha integer default: `255`, limits: `[0,255]`
function AddIndicator(whichWidget, red, green, blue, alpha) end

--- 'Cinematic - Ping Minimap'.
--- - This ping has the semantics of a "simple" ping (GUI/blizzard.j terminology).
--- As a "simple" ping, pings created with this function have a default shape
--- of a rotating circle with 4 arrows pointing inwards and periodically emitting
--- a growing circle that fades out like a pulse. There is also a dot in the center.
--- - This ping is neon green on default.
--- - There can only be 16 pings at a time.
---   - When a new one is created but there are already 16, the oldest will be deleted in favor of the new one.
---   - This includes user pings: user pings can be deleted by this function and user pings can overwrite scripted pings.
---
--- <br> "Ping minimap at `(x,y)` for `Duration` seconds."
---@see PingMinimapEx
---@param x number default: `GetRectCenterX` horizontal world coordinate of the ping.
---@param y number default: `GetRectCenterY` vertical world coordinate of the ping.
---@param duration number default: `1`, limits: `[0,-)` duration of the ping in seconds.
function PingMinimap(x, y, duration) end

--- 'Cinematic - Ping Minimap With Color'.
--- - The color values are (Red, Green, Blue). Warning pings are always red.
--- - There can only be 16 pings at a time.
---   - When a new one is created but there are already 16, the oldest will be deleted in favor of the new one.
---   - This includes user pings: user pings can be deleted by this function and user pings can overwrite scripted pings.
--- - "Flashy" pings have the same shape as user-generated pings.
---   - On default, they first feature an exclamation mark and a large circle growing and fading out
---   - Before going into a stable state where smaller circles are periodically emitted
--- growing and fading out like a pulse and there is a static exclamation mark in the center.
--- - Pings with (RGB) == (255,0,0) (mod 256) have a special shape, appearing as "attack" or "warning" pings.
---   - On default, if extraEffects is false, it is similar to "simple" pings but the rotating arrows are flying in from outside before getting attached to the circle.
---   - On default, if extraEffects is true, it additionally briefly shows an exclamation mark when the ping vanishes (bug?).
---
--- <br> "Ping minimap at `(x,y)` for `Duration` seconds, using `simple/extra` ping of color ("~Red,"%, `Green`%, `Blue`%)"
---@param x number default: `GetRectCenterX` horizontal world coordinate of the ping.
---@param y number default: `GetRectCenterY` vertical world coordinate of the ping.
---@param duration number default: `1`, limits: `[0,-)` duration of the ping in seconds.
---@param red number default: `100`, limits: `[0,255]` red color (mod 256)
---@param green number default: `100`, limits: `[0,255]` green color (mod 256)
---@param blue number default: `100`, limits: `[0,255]` blue color (mod 256)
---@param extraEffects boolean default: `false` When true, the ping will have the appearance of a "flashy" ping. Otherwise it will be a "simple" ping (see notes).
function PingMinimapEx(x, y, duration, red, green, blue, extraEffects) end

--- 'Cinematic - Create Minimap Icon On Unit'.
--- <br> "Create Minimap Icon on `Unit` of color (`Red`, `Green`, `Blue`)
--- using `Model File` and fog visibility `Hidden in Fog`"
---@param whichUnit unit default: `GetTriggerUnit`
---@param red integer default: `255`
---@param green integer default: `255`
---@param blue integer default: `255`
---@param pingPath string
---@param fogVisibility fogState
---@return minimapicon
function CreateMinimapIconOnUnit(whichUnit, red, green, blue, pingPath, fogVisibility) end

--- 'Cinematic - Create Minimap Icon At Point'.
--- <br> "Create Minimap Icon at `Location` of color (`Red`, `Green`, `Blue`)
--- using `Model File` and fog visibility `Hidden in Fog`"
---@param where location
---@param red integer default: `255`
---@param green integer default: `255`
---@param blue integer default: `255`
---@param pingPath string
---@param fogVisibility fogState
---@return minimapicon
function CreateMinimapIconAtLoc(where, red, green, blue, pingPath, fogVisibility) end

--- 'Cinematic - Create Minimap Icon'.
--- <br> "Create Minimap Icon at (`X`, `Y`) of color (`Red`, `Green`, `Blue`)
--- using `Model File` and fog visibility `Hidden in Fog`"
---@param x number
---@param y number
---@param red integer default: `255`
---@param green integer default: `255`
---@param blue integer default: `255`
---@param pingPath string
---@param fogVisibility fogState
---@return minimapicon
function CreateMinimapIcon(x, y, red, green, blue, pingPath, fogVisibility) end

---@param key string default: ``
---@return string
function SkinManagerGetLocalPath(key) end

--- 'Quest - Destroy Minimap Icon'. <br> "Destroy Minimap Icon for `Minimap Icon`"
---@param pingId minimapicon default: ``
function DestroyMinimapIcon(pingId) end

---@param whichMinimapIcon minimapicon default: ``
---@param visible boolean default: ``
function SetMinimapIconVisible(whichMinimapIcon, visible) end

---@param whichMinimapIcon minimapicon default: ``
---@param doDestroy boolean default: ``
function SetMinimapIconOrphanDestroy(whichMinimapIcon, doDestroy) end

--- 'Cinematic - Enable/Disable Occlusion'. When occlusion is enabled, trees that block vision of units become transparent.
--- <br> "`Enable/Disable` occlusion for local player"
---@see CinematicModeExBJ usage example
---@param flag boolean default: `EnableDisableDisable`
function EnableOcclusion(flag) end

---@param introText string default: ``
function SetIntroShotText(introText) end

---@param introModelPath string default: ``
function SetIntroShotModel(introModelPath) end

--- 'Cinematic - Enable/Disable Boundary Tinting'.
--- <br> "`Enable/Disable` boundary tinting for local player"
---@see CinematicModeExBJ usage example
---@param enable boolean default: `EnableDisableDisable`
---@param b boolean default: ``
function EnableWorldFogBoundary(b) end

---@param modelName string default: ``
function PlayModelCinematic(modelName) end

---@param movieName string default: ``
function PlayCinematic(movieName) end

--- 'Game - Force UI Key'. <br> "Force local player to press the key `Key`."
---@param key string default: `"A"`
function ForceUIKey(key) end

--- 'Game - Force UI Cancel'. <br> "Force local player to press Escape/Cancel"
function ForceUICancel() end

function DisplayLoadDialog() end

---@param iconPath string default: ``
function SetAltMinimapIcon(iconPath) end

---@param flag boolean default: ``
function DisableRestartMission(flag) end

--- 'Floating Text - Create Floating Text'.
---@see CreateTextTagUnitBJ
---@see CreateTextTagLocBJ
---@return texttag
function CreateTextTag() end

--- 'Floating Text - Destroy'. <br> "Destroy `Floating Text`"
---@param t texttag default: `GetLastCreatedTextTag`
function DestroyTextTag(t) end

---@param t texttag default: ``
---@param s string default: ``
---@param height number default: ``
function SetTextTagText(t, s, height) end

---@param t texttag default: ``
---@param x number default: ``
---@param y number default: ``
---@param heightOffset number default: ``
function SetTextTagPos(t, x, y, heightOffset) end

---@param t texttag default: ``
---@param whichUnit unit default: ``
---@param heightOffset number default: ``
function SetTextTagPosUnit(t, whichUnit, heightOffset) end

---@param t texttag default: ``
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function SetTextTagColor(t, red, green, blue, alpha) end

---@param t texttag default: ``
---@param xvel number default: ``
---@param yvel number default: ``
function SetTextTagVelocity(t, xvel, yvel) end

---@param t texttag default: ``
---@param flag boolean default: ``
function SetTextTagVisibility(t, flag) end

---@param t texttag default: ``
---@param flag boolean default: ``
function SetTextTagSuspended(t, flag) end

---@param t texttag default: ``
---@param flag boolean default: ``
function SetTextTagPermanent(t, flag) end

---@param t texttag default: ``
---@param age number default: ``
function SetTextTagAge(t, age) end

---@param t texttag default: ``
---@param lifespan number default: ``
function SetTextTagLifespan(t, lifespan) end

---@param t texttag default: ``
---@param fadepoint number default: ``
function SetTextTagFadepoint(t, fadepoint) end

---@param reserved integer default: ``
function SetReservedLocalHeroButtons(reserved) end

---@alias allyColorFilterState integer
---|0 filtering is disabled
---|1 filtering is only enabled for the minimap.
---|2 filtering is enabled for the minimap and the game view.

--- 'Game - Ally Color Filter Setting'. <br> "Ally color filter setting"
---@return allyColorFilterState
function GetAllyColorFilterState() end

---@param state allyColorFilterState default: ``
function SetAllyColorFilterState(state) end

--- 'Game - Creep Camp Display Is On'. <br> "Creep camp minimap display is turned on"
---@return boolean
function GetCreepCampFilterState() end

---@param state boolean default: ``
function SetCreepCampFilterState(state) end

--- 'Game - Enable/Disable Minimap Buttons'.
--- <br> "`Enable/Disable` ally color button and `Enable/Disable` creep camp button"
---@param enableAlly boolean default: `EnableDisableDisable`
---@param enableCreep boolean default: `EnableDisableDisable`
function EnableMinimapFilterButtons(enableAlly, enableCreep) end

--- 'Game - Enable/Disable Drag-Selection'.
--- <br> "`Enable/Disable` drag-selection functionality (`Enable/Disable` drag-selection box)"
---@param state boolean default: `EnableDisableEnable`
---@param ui boolean default: `EnableDisableEnable`
function EnableDragSelect(state, ui) end

--- 'Game - Enable/Disable Pre-Selection'.
--- <br> "`Enable/Disable` pre-selection functionality (`Enable/Disable` pre-selection circles, life bars, and object info)"
---@param state boolean default: `EnableDisableEnable`
---@param ui boolean default: `EnableDisableEnable`
function EnablePreSelect(state, ui) end

--- 'Game - Enable/Disable Selection'. Objects can still be selected and deselected via trigger actions. Disabling selection prevents drag-selection as well. Selection circles are only displayed if selection is enabled.
--- <br> "`Enable/Disable` selection and deselection functionality (`Enable/Disable` selection circles)"
---@param state boolean default: `EnableDisableEnable`
---@param ui boolean default: `EnableDisableEnable`
function EnableSelect(state, ui) end

-- ============================================================================
-- Trackable API

---@param trackableModelPath string default: ``
---@param x number default: ``
---@param y number default: ``
---@param facing number default: ``
---@return trackable
function CreateTrackable(trackableModelPath, x, y, facing) end

-- ============================================================================
-- Quest API

--- 'Quest - Create Quest'.
---@see QuestSetTitle
---@see QuestSetDescription
---@see QuestSetIconPath
---@see QuestSetRequired
---@see QuestSetDiscovered
---@see QuestSetCompleted
---@see QuestCreateItem
---@see CreateQuestBJ
---@return quest
function CreateQuest() end

--- 'Quest - Destroy Quest'. Destroyed quests are removed from the quest log.
---@param whichQuest quest default: `GetLastCreatedQuestBJ`
function DestroyQuest(whichQuest) end

---@param whichQuest quest default: ``
---@param title string default: ``
function QuestSetTitle(whichQuest, title) end

---@param whichQuest quest default: ``
---@param description string default: ``
function QuestSetDescription(whichQuest, description) end

---@param whichQuest quest default: ``
---@param iconPath string default: ``
function QuestSetIconPath(whichQuest, iconPath) end

---@param whichQuest quest default: ``
---@param required boolean default: ``
function QuestSetRequired(whichQuest, required) end

---@param whichQuest quest default: ``
---@param completed boolean default: ``
function QuestSetCompleted(whichQuest, completed) end

---@param whichQuest quest default: ``
---@param discovered boolean default: ``
function QuestSetDiscovered(whichQuest, discovered) end

---@param whichQuest quest default: ``
---@param failed boolean default: ``
function QuestSetFailed(whichQuest, failed) end

---@param whichQuest quest default: ``
---@param enabled boolean default: ``
function QuestSetEnabled(whichQuest, enabled) end

--- 'Quest - Quest Is Required'. <br> "`Quest` is required"
---@see QuestSetRequired
---@param whichQuest quest default: `GetLastCreatedQuestBJ`
---@return boolean
function IsQuestRequired(whichQuest) end

--- 'Quest - Quest Is Completed'. <br> "`Quest` is completed"
---@see QuestSetCompleted
---@param whichQuest quest default: `GetLastCreatedQuestBJ`
---@return boolean
function IsQuestCompleted(whichQuest) end

--- 'Quest - Quest Is Discovered'. <br> "`Quest` is discovered"
---@see QuestSetDiscovered
---@param whichQuest quest default: `GetLastCreatedQuestBJ`
---@return boolean
function IsQuestDiscovered(whichQuest) end

--- 'Quest - Quest Is Failed'. <br> "`Quest` is failed"
---@see QuestSetFailed
---@param whichQuest quest default: `GetLastCreatedQuestBJ`
---@return boolean
function IsQuestFailed(whichQuest) end

--- 'Quest - Quest Is Enabled'. <br> "`Quest` is enabled"
---@see QuestSetEnabled
---@param whichQuest quest default: `GetLastCreatedQuestBJ`
---@return boolean
function IsQuestEnabled(whichQuest) end

--- 'Quest - Create Quest Requirement'.
--- <br> "Create a quest requirement for `Quest`"
---@see QuestItemSetDescription
---@see QuestItemSetCompleted
---@see CreateQuestItemBJ
---@param whichQuest quest default: `GetLastCreatedQuestBJ()`
---@return questitem
function QuestCreateItem(whichQuest) end

---@param whichQuestItem questitem default: ``
---@param description string default: ``
function QuestItemSetDescription(whichQuestItem, description) end

---@param whichQuestItem questitem default: ``
---@param completed boolean default: ``
function QuestItemSetCompleted(whichQuestItem, completed) end

--- 'Quest - Quest Requirement Is Completed'. <br> "`Quest Requirement` is completed"
---@see QuestItemSetCompleted
---@param whichQuestItem questitem default: `GetLastCreatedQuestItemBJ`
---@return boolean
function IsQuestItemCompleted(whichQuestItem) end

--- 'Quest - Create Defeat Condition'. Defeat conditions are displayed for every quest.
---@return defeatcondition
function CreateDefeatCondition() end

--- 'Quest - Destroy Defeat Condition'. Destroyed defeat conditions are removed from the quest log.
--- <br> "Destroy `Defeat Condition`"
---@param whichCondition defeatcondition default: `GetLastCreatedDefeatConditionBJ`
function DestroyDefeatCondition(whichCondition) end

--- 'Quest - Change Defeat Condition Description'.
--- <br> "Change the description of `Defeat Condition` to `Description`"
---@param whichCondition defeatcondition default: `GetLastCreatedDefeatConditionBJ`
---@param description string
function DefeatConditionSetDescription(whichCondition, description) end

--- 'Quest - Flash Quest Dialog Button'. <br> "Flash the quest dialog button"
---@see FlashQuestDialogButton
function FlashQuestDialogButton() end

function ForceQuestDialogUpdate() end

-- ============================================================================
-- Timer Dialog API

--- 'Countdown Timer - Create Timer Window'. Timer Windows cannot be displayed at map initialization.
--- <br> "Create a timer window for `Timer`"
---@param t timer default: `GetLastCreatedTimerBJ`
---@return timerdialog
function CreateTimerDialog(t) end

--- 'Countdown Timer - Destroy Timer Window'. <br> "Destroy `Timer Window`"
---@param whichDialog timerdialog default: `GetLastCreatedTimerDialogBJ`
function DestroyTimerDialog(whichDialog) end

---@param whichDialog timerdialog default: ``
---@param title string default: ``
function TimerDialogSetTitle(whichDialog, title) end

---@param whichDialog timerdialog default: ``
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function TimerDialogSetTitleColor(whichDialog, red, green, blue, alpha) end

---@param whichDialog timerdialog default: ``
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function TimerDialogSetTimeColor(whichDialog, red, green, blue, alpha) end

---@param whichDialog timerdialog default: ``
---@param speedMultFactor number default: ``
function TimerDialogSetSpeed(whichDialog, speedMultFactor) end

---@param whichDialog timerdialog default: ``
---@param display boolean default: ``
function TimerDialogDisplay(whichDialog, display) end

---@param whichDialog timerdialog default: ``
---@return boolean
function IsTimerDialogDisplayed(whichDialog) end

---@param whichDialog timerdialog default: ``
---@param timeRemaining number default: ``
function TimerDialogSetRealTimeRemaining(whichDialog, timeRemaining) end

-- ============================================================================
-- Create a leaderboard object

--- 'Leaderboard - Create'. Leaderboards cannot be displayed at map initialization.
---@see LeaderboardSetLabel
---@see LeaderboardDisplay
---@see PlayerSetLeaderboard
---@return leaderboard
function CreateLeaderboard() end

--- 'Leaderboard - Destroy'. <br> "Destroy `Leaderboard`"
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
function DestroyLeaderboard(lb) end

--- 'Leaderboard - Show/Hide'. Leaderboards cannot be displayed at map initialization.
--- <br> "`Show/Hide` `Leaderboard`"
---@param show boolean default: `ShowHideHide`
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
function LeaderboardDisplay(lb, show) end

---@param lb leaderboard default: ``
---@return boolean
function IsLeaderboardDisplayed(lb) end

---@param lb leaderboard default: ``
---@return integer
function LeaderboardGetItemCount(lb) end

---@param lb leaderboard default: ``
---@param count integer default: ``
function LeaderboardSetSizeByItemCount(lb, count) end

--- 'Leaderboard - Add Player'. If the player had an item already, this does nothing.
--- <br> "Add `Player` to `Leaderboard` with label `Label` and value `Value`"
---@see LeaderboardRemoveItem
---@see LeaderboardResizeBJ if the item count is changed
---@param lb leaderboard default: `Player(0)`
---@param label string
---@param value integer default: `0`
---@param p player default: `GetLastCreatedLeaderboard`
function LeaderboardAddItem(lb, label, value, p) end

---@param lb leaderboard default: ``
---@param index integer default: ``
function LeaderboardRemoveItem(lb, index) end

--- 'Leaderboard - Remove Player'. <br> "Remove `Player` from `Leaderboard`."
---@see LeaderboardResizeBJ if the item count is changed
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param p player default: `Player(0)`
function LeaderboardRemovePlayerItem(lb, p) end

---@param lb leaderboard default: ``
function LeaderboardClear(lb) end

--- 'Leaderboard - Sort By Values'. <br> "Sort `Leaderboard` by values in `Ascending/Descending` order"
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param ascending boolean default: `AscendingOptionDescending`
function LeaderboardSortItemsByValue(lb, ascending) end

--- 'Leaderboard - Sort By Player Index'. <br> "Sort `Leaderboard` by player index in `Ascending/Descending` order"
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param ascending boolean default: `AscendingOptionDescending`
function LeaderboardSortItemsByPlayer(lb, ascending) end

--- 'Leaderboard - Sort By Labels'. <br> "Sort `Leaderboard` by labels in `Ascending/Descending` order"
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param ascending boolean default: `AscendingOptionDescending`
function LeaderboardSortItemsByLabel(lb, ascending) end

--- 'Leaderboard - Leaderboard Contains Player'. <br> "`Leaderboard` contains `Player`"
---@see LeaderboardHasPlayerItem
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param p player default: `Player(0)`
---@return boolean
function LeaderboardHasPlayerItem(lb, p) end

--- 'Leaderboard - Leaderboard Position'. <br> "Position of `Player` in `Leaderboard`"
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param p player default: `Player(0)`
---@return integer
function LeaderboardGetPlayerIndex(lb, p) end

--- 'Leaderboard - Change Title'. <br> "Change the title of `Leaderboard` to `Title`"
---@see LeaderboardSetLabel
---@see LeaderboardResizeBJ if label was empty previously
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param label string
function LeaderboardSetLabel(lb, label) end

---@param lb leaderboard default: ``
---@return string
function LeaderboardGetLabelText(lb) end

---@param toPlayer player default: ``
---@param lb leaderboard default: ``
function PlayerSetLeaderboard(toPlayer, lb) end

---@param toPlayer player default: ``
---@return leaderboard
function PlayerGetLeaderboard(toPlayer) end

--- 'Leaderboard - Change Label Colors'.
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
--- <br> "Change the color of all labels for `Leaderboard` to (`Red`, `Green`, `Blue`, `Alpha`)."
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param red integer default: `255`, limits: `[0,255]`
---@param green integer default: `204`, limits: `[0,255]`
---@param blue integer default: `51`, limits: `[0,255]`
---@param alpha integer default: `255`, limits: `[0,255]`
function LeaderboardSetLabelColor(lb, red, green, blue, alpha) end

---@param lb leaderboard default: ``
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function LeaderboardSetValueColor(lb, red, green, blue, alpha) end

---@param lb leaderboard default: ``
---@param showLabel boolean default: ``
---@param showNames boolean default: ``
---@param showValues boolean default: ``
---@param showIcons boolean default: ``
function LeaderboardSetStyle(lb, showLabel, showNames, showValues, showIcons) end

---@param lb leaderboard default: ``
---@param whichItem integer default: ``
---@param val integer default: ``
function LeaderboardSetItemValue(lb, whichItem, val) end

--- 'Leaderboard - Change Player Label'.
--- <br> "Change the label for `Player` in `Leaderboard` to `Label`"
---@see LeaderboardGetItemLabel to find a player's item
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param whichItem integer default: `LeaderboardGetItemLabel`
---@param val string default: ``
function LeaderboardSetItemLabel(lb, whichItem, val) end

--- 'Leaderboard - Change Item Style'.
--- <br> "Change the display style for `Item` in `Leaderboard` to `Show/Hide` the label, `Show/Hide` the value, and `Show/Hide` the icon"
---@see LeaderboardGetItemLabel to find a player's item
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param whichItem integer default: `LeaderboardGetItemLabel`
---@param showLabel boolean default: `ShowHideShow`
---@param showValue boolean default: `ShowHideShow`
---@param showIcon boolean default: `ShowHideShow`
function LeaderboardSetItemStyle(lb, whichItem, showLabel, showValue, showIcon) end

--- 'Leaderboard - Change Item Label Color'.
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
--- <br> "Change the color of the label for `Item` in `Leaderboard` to (`Red`, `Green`, `Blue`, `Alpha`)."
---@see LeaderboardGetItemLabel to find a player's item
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param whichItem integer default: `LeaderboardGetItemLabel`
---@param red integer default: `255`, limits: `[0,255]`
---@param green integer default: `204`, limits: `[0,255]`
---@param blue integer default: `51`, limits: `[0,255]`
---@param alpha integer default: `255`, limits: `[0,255]`
function LeaderboardSetItemLabelColor(lb, whichItem, red, green, blue, alpha) end

--- 'Leaderboard - Change Item Value Color'.
--- The color values are (Red, Green, Blue). A 100% transparent color is completely invisible.
--- <br> "Change the color of the value for `Item` in `Leaderboard` to (`Red`, `Green`, `Blue`, `Alpha`)."
---@see LeaderboardGetItemLabel to find a player's item
---@param lb leaderboard default: `GetLastCreatedLeaderboard`
---@param whichItem integer default: `LeaderboardGetItemLabel`
---@param red integer default: `255`, limits: `[0,255]`
---@param green integer default: `204`, limits: `[0,255]`
---@param blue integer default: `51`, limits: `[0,255]`
---@param alpha integer default: `255`, limits: `[0,255]`
function LeaderboardSetItemValueColor(lb, whichItem, red, green, blue, alpha) end

-- ============================================================================
-- Create a multiboard object

--- 'Multiboard - Create'. Multiboards cannot be displayed at map initialization.
---@see MultiboardSetRowCount
---@see MultiboardSetColumnCount
---@see MultiboardSetTitleText
---@see MultiboardDisplay
---@return multiboard
function CreateMultiboard() end

--- 'Multiboard - Destroy'. <br> "Destroy `Multiboard`"
---@param lb multiboard default: `GetLastCreatedMultiboard`
function DestroyMultiboard(lb) end

--- 'Multiboard - Show/Hide'. Multiboards cannot be displayed at map initialization.
--- <br> "`Show/Hide` `Multiboard`"
---@param mb multiboard default: `GetLastCreatedMultiboard`
---@param show boolean default: `ShowHideHide`
function MultiboardDisplay(lb, show) end

--- 'Multiboard - Multiboard Is Showing'. <br> "`Multiboard` is showing"
---@param lb multiboard default: `GetLastCreatedMultiboard`
---@return boolean
function IsMultiboardDisplayed(lb) end

--- 'Multiboard - Minimize/Maximize'. A minimized multiboard will only display the title.
--- <br> "`Minimize/Maximize` `Multiboard`"
---@param mb multiboard default: `GetLastCreatedMultiboard`
---@param minimize boolean default: `Minimize`
function MultiboardMinimize(lb, minimize) end

--- 'Multiboard - Multiboard Is Minimized'. <br> "`Multiboard` is minimized"
---@param lb multiboard default: `GetLastCreatedMultiboard`
---@return boolean
function IsMultiboardMinimized(lb) end

--- 'Multiboard - Clear'. This will remove all rows and columns from the multiboard.
--- <br> "Clear `Multiboard`"
---@param lb multiboard default: `GetLastCreatedMultiboard`
function MultiboardClear(lb) end

--- 'Multiboard - Change Title'. <br> "Change the title of `Multiboard` to `Title`"
---@param lb multiboard default: `GetLastCreatedMultiboard`
---@param label string default: ``
function MultiboardSetTitleText(lb, label) end

--- 'Multiboard - Multiboard Title'. <br> "Title of `Multiboard`"
---@see MultiboardSetTitleText
---@param lb multiboard default: `GetLastCreatedMultiboard`
---@return string
function MultiboardGetTitleText(lb) end

-- TODO
---@param lb multiboard default: ``
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function MultiboardSetTitleTextColor(lb, red, green, blue, alpha) end

--- 'Multiboard - Row Count'. <br> "Number of rows in `Multiboard`"
---@see MultiboardSetRowCount
---@param lb multiboard default: `GetLastCreatedMultiboard`
---@return integer rows
function MultiboardGetRowCount(lb) end

--- 'Multiboard - Column Count'. <br> "Number of columns in `Multiboard`"
---@see MultiboardSetColumnCount
---@param lb multiboard default: `GetLastCreatedMultiboard`
---@return integer cols
function MultiboardGetColumnCount(lb) end

--- 'Multiboard - Change Number Of Columns'.
--- <br> "Change the number of columns for `Multiboard` to `Columns`"
---@see MultiboardGetColumnCount
---@param _ default: `GetLastCreatedMultiboard` lb multiboard default: ``
---@param _ default: `1`, limits: `[1,28]` count integer default: ``
function MultiboardSetColumnCount(lb, count) end

--- 'Multiboard - Change Number Of Rows'. <br> "Change the number of rows for `Multiboard` to `Rows`"
---@see MultiboardGetRowCount
---@param lb multiboard default: `GetLastCreatedMultiboard`
---@param count integer default: `1`, limits: `[1,32]`
function MultiboardSetRowCount(lb, count) end

-- TODO

-- broadcast settings to all items
---@param lb multiboard default: ``
---@param showValues boolean default: ``
---@param showIcons boolean default: ``
function MultiboardSetItemsStyle(lb, showValues, showIcons) end

---@param lb multiboard default: ``
---@param value string default: ``
function MultiboardSetItemsValue(lb, value) end

---@param lb multiboard default: ``
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function MultiboardSetItemsValueColor(lb, red, green, blue, alpha) end

---@param lb multiboard default: ``
---@param width number default: ``
function MultiboardSetItemsWidth(lb, width) end

---@param lb multiboard default: ``
---@param iconPath string default: ``
function MultiboardSetItemsIcon(lb, iconPath) end

-- funcs for modifying individual items
---@see MultiboardReleaseItem to free the allocated handle
---@param lb multiboard default: ``
---@param row integer default: ``
---@param column integer default: ``
---@return multiboarditem
function MultiboardGetItem(lb, row, column) end

---@param mbi multiboarditem default: ``
function MultiboardReleaseItem(mbi) end


--- 'Multiboard - Set Item Display Style'.
--- <br> "Set the display style for `Item` to `Show/Hide` text and `Show/Hide` icons"
---@see MultiboardSetItemStyle to get the item
---@param mbi multiboarditem default: `MultiboardGetItem`
---@param showValue boolean default: `ShowHideShow`
---@param showIcon boolean default: `ShowHideShow`
function MultiboardSetItemStyle(mbi, showValue, showIcon) end

--- 'Multiboard - Set Item Text'. <br> "Set the text for `Item` to `Text`"
---@see MultiboardGetItem to get the item
---@param mbi multiboarditem default: `MultiboardGetItem`
---@param val string
function MultiboardSetItemValue(mbi, val) end

--- 'Multiboard - Set Item Color'. The color values are (Red, Green, Blue).
--- A 100% transparent color is completely invisible.
--- <br> "Set the color for `Item` to (`Red`, `Green`, `Blue`, `Alpha`)"
---@see MultiboardGetItem to get the item
---@param mbi multiboarditem default: `MultiboardGetItem`
---@param red integer default: `255`, limits: `[0,255]`
---@param green integer default: `204`, limits: `[0,255]`
---@param blue integer default: `51`, limits: `[0,255]`
---@param alpha integer default: `255`, limits: `[0,255]`
function MultiboardSetItemValueColor(mbi, red, green, blue, alpha) end

--- 'Multiboard - Set Item Width'.
--- <br> "Set the width for `Item` to `Width` mod of the total screen width"
---@see MultiboardGetItem to get the item
---@param mbi multiboarditem default: `MultiboardGetItem`
---@param width number default: `0.03`, limits: `[0,1]`
function MultiboardSetItemWidth(mbi, width) end

--- 'Multiboard - Set Item Icon'. <br> "Set the icon for `Item` to `Icon File`"
---@see MultiboardGetItem to get the item
---@param mbi multiboarditem default: `MultiboardGetItem`
---@param iconFileName string default: `"UI\Feedback\Resources\ResourceGold.blp"`
function MultiboardSetItemIcon(mbi, iconFileName) end


--- 'Multiboard - Show/Hide All Multiboards'.
--- Meant to unequivocally suspend display of existing and subsequently displayed multiboards.
--- <br> "`Show/Hide` all multiboards"
---@param flag boolean default: `False`
function MultiboardSuppressDisplay(flag) end

-- ============================================================================
-- Camera API

---@param x number default: ``
---@param y number default: ``
function SetCameraPosition(x, y) end

--- 'Camera - Set Spacebar-Point'. A spacebar-point is a location that the game camera jumps to when the player presses the spacebar.
--- <br>"Set a spacebar-point at `(x,y)`."
---@param x number default: ``
---@param y number default: ``
function SetCameraQuickPosition(x, y) end

--- 'Camera - Set Camera Bounds'. This restricts the game camera to the specified region.
--- Changing the camera bounds does not change the scale of the minimap.
--- This should only be called while the camera is facing north.
--- <br>"Set the camera bounds to rect defined by points `(x1,y1)..(x4,y4)`."
--- (untested -- what if the angles aren't square?)
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param x3 number
---@param y3 number
---@param x4 number
---@param y4 number
function SetCameraBounds(x1, y1, x2, y2, x3, y3, x4, y4) end

--- 'Camera - Stop Camera'. <br> "Stop the camera."
function StopCamera() end

--- 'Camera - Reset Game Camera'. <br> "Reset camera to standard game-view over `Time` seconds."
---@param duration number default: ``
function ResetToGameCamera(duration) end

---@param x number default: ``
---@param y number default: ``
function PanCameraTo(x, y) end

--- 'Camera - Pan Camera (Timed)'. <br> "Pan camera to `(x,y)` over `Time` seconds."
---@param x number default: ``
---@param y number default: ``
---@param duration number default: ``
function PanCameraToTimed(x, y, duration) end

---@param x number default: ``
---@param y number default: ``
---@param zOffsetDest number default: ``
function PanCameraToWithZ(x, y, zOffsetDest) end

--- 'Camera - Pan Camera With Interpolated Height (Timed)'. The camera will not drop below the terrain height during its camera path.
--- <br>"Pan camera to `(x,y)` with height `Z` above the terrain over `Time` seconds."
---@param x number default: ``
---@param y number default: ``
---@param zOffsetDest number default: ``
---@param duration number default: ``
function PanCameraToTimedWithZ(x, y, zOffsetDest, duration) end

--- 'Camera - Play Cinematic Camera'. <br> "Run camera through `Camera File` cinematic camera."
---@param cameraModelFile string default: ``
function SetCinematicCamera(cameraModelFile) end

--- 'Camera - Rotate Camera Around Point'. <br> "Rotate camera `Angle` degrees around `(x,y)` over `Time` seconds."
---@param x number default: ``
---@param y number default: ``
---@param radiansToSweep number default: ``
---@param duration number default: ``
function SetCameraRotateMode(x, y, radiansToSweep, duration) end

--- 'Camera - Set Camera Field (Timed)'. <br> "Set camera `Field` to `Value` over `Time` seconds."
---@param whichField cameraField default: ``
---@param value number default: ``
---@param duration number default: ``
function SetCameraField(whichField, value, duration) end

---@param whichField cameraField default: ``
---@param offset number default: ``
---@param duration number default: ``
function AdjustCameraField(whichField, offset, duration) end

--- 'Camera - Lock Camera Target To Unit'. The camera target is offset by (X, Y) from the center of the unit's feet.
--- <br>"Lock camera target to `Unit`, offset by (`X`, `Y`) using `Rotation Source`."
---@param whichUnit unit default: ``
---@param xoffset number default: ``
---@param yoffset number default: ``
---@param inheritOrientation boolean default: ``
function SetCameraTargetController(whichUnit, xoffset, yoffset, inheritOrientation) end

--- 'Camera - Lock Camera Orientation To Unit'. <br> "Lock camera orientation to `Unit`, offset by (`X`, `Y`)."
---@param whichUnit unit default: ``
---@param xoffset number default: ``
---@param yoffset number default: ``
function SetCameraOrientController(whichUnit, xoffset, yoffset) end

---@see GetCurrentCameraSetup
---@return camerasetup
function CreateCameraSetup() end

---@see GetCurrentCameraSetup
---@param whichSetup camerasetup default: ``
---@param whichField cameraField default: ``
---@param value number default: ``
---@param duration number default: ``
function CameraSetupSetField(whichSetup, whichField, value, duration) end

--- 'Camera - Camera Field Of Camera Object'. <br> "`Camera Field` of `Camera Object`"
---@see GetCurrentCameraSetup
---@param whichSetup camerasetup
---@param whichField cameraField default: `CAMERA_FIELD_TARGET_DISTANCE `
---@return number
function CameraSetupGetField(whichSetup, whichField) end

---@see GetCurrentCameraSetup
---@param whichSetup camerasetup default: ``
---@param x number default: ``
---@param y number default: ``
---@param duration number default: ``
function CameraSetupSetDestPosition(whichSetup, x, y, duration) end

--- 'Camera - Target Of Camera Object'. <br> "Target of `Camera Object`"
---@param whichSetup camerasetup
---@return location
function CameraSetupGetDestPositionLoc(whichSetup) end

---@param whichSetup camerasetup default: ``
---@return number
function CameraSetupGetDestPositionX(whichSetup) end

---@param whichSetup camerasetup default: ``
---@return number
function CameraSetupGetDestPositionY(whichSetup) end

---@param whichSetup camerasetup default: ``
---@param doPan boolean default: ``
---@param panTimed boolean default: ``
function CameraSetupApply(whichSetup, doPan, panTimed) end

---@param whichSetup camerasetup default: ``
---@param zDestOffset number default: ``
function CameraSetupApplyWithZ(whichSetup, zDestOffset) end

--- 'Camera - Apply Camera Object (Timed)'.
--- <br> "`Apply Method` `Camera Object` for `Player` over `Time` seconds"
---@see CameraSetupApplyForceDuration
---@param whichSetup camerasetup
---@param doPan boolean default: `true`
---@param duration number default: `0`, limits: `[0,-)`
function CameraSetupApplyForceDuration(whichSetup, doPan, forceDuration) end

---@param whichSetup camerasetup default: ``
---@param zDestOffset number default: ``
---@param forceDuration number default: ``
function CameraSetupApplyForceDurationWithZ(whichSetup, zDestOffset, forceDuration) end

--- 'Camera - Set Camera Label'. Set a camera label to view scene transitions within the game.
--- <br> "Set `Camera Object` with label `Value`."
---@param whichSetup camerasetup
---@param label string default: `"Camera"`
function BlzCameraSetupSetLabel(whichSetup, label) end

--- 'Camera - Get Camera Label'. Get the label of a Camera Object.
--- <br> "Get the label of `Camera Object`."
---@param whichSetup camerasetup
---@return string
function BlzCameraSetupGetLabel(whichSetup) end

--- 'Camera - Sway Camera Target'. This constantly sways the camera target until
--- it is reset with 'Camera - Reset Game Camera' or 'Camera - Stop Swaying Camera'.
--- <br> "Sway the camera target with magnitude `Magnitude` and velocity `Velocity`."
---@see CameraClearNoiseForPlayer
---@param mag number default: `10`
---@param velocity number default: `0.1`
function CameraSetTargetNoise(mag, velocity) end

--- 'Camera - Sway Camera Source'. This constantly sways the camera source until
--- it is reset with 'Camera - Reset Game Camera' or 'Camera - Stop Swaying Camera'.
--- <br> "Sway the camera source with magnitude `Magnitude` and velocity `Velocity`."
---@see CameraClearNoiseForPlayer
---@param mag number default: `10`
---@param velocity number default: `0.1`
function CameraSetSourceNoise(mag, velocity) end

--- 'Camera - Sway Camera Target'. This constantly sways the camera target until it is
--- reset with 'Camera - Reset Game Camera' or 'Camera - Stop Swaying Camera'.
--- <br>"Sway the camera target with magnitude `Magnitude` and velocity `Velocity`."
---@see CameraClearNoiseForPlayer
---@param mag number default: ``
---@param velocity number default: ``
---@param vertOnly boolean default: ``
function CameraSetTargetNoiseEx(mag, velocity, vertOnly) end

--- 'Camera - Sway Camera Source'. This constantly sways the camera source until it is
--- reset with 'Camera - Reset Game Camera' or 'Camera - Stop Swaying Camera'.
--- <br>"Sway the camera source with magnitude `Magnitude` and velocity `Velocity`."
---@see CameraClearNoiseForPlayer
---@param mag number default: ``
---@param velocity number default: ``
---@param vertOnly boolean default: ``
function CameraSetSourceNoiseEx(mag, velocity, vertOnly) end

--- 'Camera - Change Camera Smoothing Factor'. <br> "Change camera smoothing factor to `Factor`."
---@param factor number default: ``
function CameraSetSmoothingFactor(factor) end

--- 'Camera - Set Camera Focal Distance'. <br> "Set camera focal distance to `Distance`"
---@param distance number default: `100`, limits: `[0,-)`
function CameraSetFocalDistance(distance) end

--- 'Camera - Set Camera Depth of Field Scale'. <br> "Set camera depth of field scale to `Scale`"
---@param scale number default: `40`, limits: `[0,-)`
function CameraSetDepthOfFieldScale(scale) end

---@alias cineFilterTexture string
---| `"ReplaceableTextures\\CameraMasks\\White_mask.blp"` # White Mask
---| `"ReplaceableTextures\\CameraMasks\\Black_mask.blp"` # Black Mask
---| `"ReplaceableTextures\\CameraMasks\\HazeFilter_mask.blp"` # Haze Filter
---| `"ReplaceableTextures\\CameraMasks\\GroundFog_mask.blp"` # Ground Fog
---| `"ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp"` # Haze And Fog
---| `"ReplaceableTextures\\CameraMasks\\DiagonalSlash_mask.blp"` # Diagonal Slash
---| `"ReplaceableTextures\\CameraMasks\\DreamFilter_Mask.blp"` # Dream
---| `"ReplaceableTextures\\CameraMasks\\IceFilter_Mask.blp"` # Ice
---| `"ReplaceableTextures\\CameraMasks\\Scope_Mask.blp"` # Scope
---| `"ReplaceableTextures\\CameraMasks\\SpecialPowMask.blp"` # Pow!
---| `"ReplaceableTextures\\CameraMasks\\SpecialSplatMask.blp"` # Splatt!
---| `"ReplaceableTextures\\CameraMasks\\Panda-n-Cub.blp"` # Panda-n-Cub

---@see CinematicFadeBJ
---@param filename cineFilterTexture default: ``
function SetCineFilterTexture(filename) end

---@see CinematicFadeBJ
---@param whichMode blendMode default: ``
function SetCineFilterBlendMode(whichMode) end

---@see CinematicFadeBJ
---@param whichFlags texMapFlags default: ``
function SetCineFilterTexMapFlags(whichFlags) end

---@see CinematicFadeBJ
---@param minu number default: ``
---@param minv number default: ``
---@param maxu number default: ``
---@param maxv number default: ``
function SetCineFilterStartUV(minu, minv, maxu, maxv) end

---@see CinematicFadeBJ
---@param minu number default: ``
---@param minv number default: ``
---@param maxu number default: ``
---@param maxv number default: ``
function SetCineFilterEndUV(minu, minv, maxu, maxv) end

---@see CinematicFadeBJ
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function SetCineFilterStartColor(red, green, blue, alpha) end

---@see CinematicFadeBJ
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function SetCineFilterEndColor(red, green, blue, alpha) end

---@see CinematicFadeBJ
---@param duration number default: ``
function SetCineFilterDuration(duration) end

--- 'Cinematic - Show/Hide Filter'. <br> "`Show/Hide` filter"
---@see CinematicFadeBJ
---@param flag boolean default: `false`
function DisplayCineFilter(flag) end

---@return boolean
function IsCineFilterDisplayed() end

--- 'Transmission From Unit-Type'. Replaces portrait with face of `portraitUnitId`
--- with `color` for `sceneDuration`, and displays `text` message from a `speakerTitle`.
--- <br>"Send transmission from a `portraitUnitId` unit-type with `color` named
--- `speakerTitle` and display `text` for `sceneDuration`."
---@param portraitUnitId integer default: ``
---@param color playerColor default: ``
---@param speakerTitle string default: ``
---@param text string default: ``
---@param sceneDuration number default: ``
---@param voiceoverDuration number how long the portrait plays the speaking animation
function SetCinematicScene(portraitUnitId, color, speakerTitle, text, sceneDuration, voiceoverDuration) end

function EndCinematicScene() end

--- 'Cinematic - Subtitle Display Override'. Turning this on will cause transmission text to be
--- displayed on the screen even if the user normally has subtitles turned off.
--- <br>"Turn subtitle display override `On/Off`."
---@param flag boolean default: `OnOffOn`
function ForceCinematicSubtitles(flag) end

---@see CinematicModeExBJ usage example
---@param cinematicAudio boolean default: ``
function SetCinematicAudio(cinematicAudio) end

---@param whichMargin cameraMargin default: ``
---@return number
function GetCameraMargin(whichMargin) end

--- 'Nothing - Current Camera Bounds Left'.
--- Query the current bounds of the local player's camera.
--- This is the area to which the camera target is currently restricted.
---@return number minX
function GetCameraBoundMinX() end

--- 'Nothing - Current Camera Bounds Bottom'.
--- Query the current bounds of the local player's camera.
--- This is the area to which the camera target is currently restricted.
---@return number minY
function GetCameraBoundMinY() end

--- 'Nothing - Current Camera Bounds Right'.
--- Query the current bounds of the local player's camera.
--- This is the area to which the camera target is currently restricted.
---@return number maxX
function GetCameraBoundMaxX() end

--- 'Nothing - Current Camera Bounds Top'.
--- Query the current bounds of the local player's camera.
--- This is the area to which the camera target is currently restricted.
---@return number maxY
function GetCameraBoundMaxY() end

--- 'Camera - Camera Field Of Current Camera'. The field of the local player's camera.
--- <br> "`Camera Field` of the current camera view"
---@param whichField cameraField default: `CameraFieldTargetDistance`
---@return number fieldValue
function GetCameraField(whichField) end

--- 'Camera - Target X Of Current Camera'. <br> "Target X of current camera view"
---@return number
function GetCameraTargetPositionX() end

--- 'Camera - Target Y Of Current Camera'. <br> "Target Y of current camera view"
---@return number
function GetCameraTargetPositionY() end

--- 'Camera - Target Z Of Current Camera'. <br> "Target Z of current camera view"
---@return number
function GetCameraTargetPositionZ() end

--- 'Camera - Target Of Current Camera'. <br> "Target of current camera view"
---@return location
function GetCameraTargetPositionLoc() end

--- 'Camera - Source X Of Current Camera'. <br> "Source X of current camera view"
---@return number
function GetCameraEyePositionX() end

--- 'Camera - Source Y Of Current Camera'. <br> "Source Y of current camera view"
---@return number
function GetCameraEyePositionY() end

--- 'Camera - Source Z Of Current Camera'. <br> "Source Z of current camera view"
---@return number
function GetCameraEyePositionZ() end

--- 'Camera - Source Of Current Camera'. <br> "Source of current camera view"
---@return location
function GetCameraEyePositionLoc() end

-- ============================================================================
-- Sound API


---@param environmentName string default: ``
function NewSoundEnvironment(environmentName) end

---@param fileName string default: ``
---@param looping boolean default: ``
---@param is3D boolean default: ``
---@param stopwhenoutofrange boolean default: ``
---@param fadeInRate integer default: ``
---@param fadeOutRate integer default: ``
---@param eaxSetting string default: ``
---@return sound
function CreateSound(fileName, looping, is3D, stopwhenoutofrange, fadeInRate, fadeOutRate, eaxSetting) end

---@param fileName string default: ``
---@param looping boolean default: ``
---@param is3D boolean default: ``
---@param stopwhenoutofrange boolean default: ``
---@param fadeInRate integer default: ``
---@param fadeOutRate integer default: ``
---@param SLKEntryName string default: ``
---@return sound
function CreateSoundFilenameWithLabel(fileName, looping, is3D, stopwhenoutofrange, fadeInRate, fadeOutRate, SLKEntryName)
  DoNothing()
end

---@param soundLabel string default: ``
---@param looping boolean default: ``
---@param is3D boolean default: ``
---@param stopwhenoutofrange boolean default: ``
---@param fadeInRate integer default: ``
---@param fadeOutRate integer default: ``
---@return sound
function CreateSoundFromLabel(soundLabel, looping, is3D, stopwhenoutofrange, fadeInRate, fadeOutRate) end

---@param soundLabel string default: ``
---@param fadeInRate integer default: ``
---@param fadeOutRate integer default: ``
---@return sound
function CreateMIDISound(soundLabel, fadeInRate, fadeOutRate) end

---@param soundHandle sound default: ``
---@param soundLabel string default: ``
function SetSoundParamsFromLabel(soundHandle, soundLabel) end

---@param soundHandle sound default: ``
---@param cutoff number default: ``
function SetSoundDistanceCutoff(soundHandle, cutoff) end

---@param soundHandle sound default: ``
---@param channel integer default: ``
function SetSoundChannel(soundHandle, channel) end

---@param soundHandle sound default: ``
---@param volume integer default: ``
function SetSoundVolume(soundHandle, volume) end

---@param soundHandle sound default: ``
---@param pitch number default: ``
function SetSoundPitch(soundHandle, pitch) end

-- the following method must be called immediately after calling "StartSound"
---@param soundHandle sound default: ``
---@param millisecs integer default: ``
function SetSoundPlayPosition(soundHandle, millisecs) end

-- these calls are only valid if the sound was created with 3d enabled
---@param soundHandle sound default: ``
---@param minDist number default: ``
---@param maxDist number default: ``
function SetSoundDistances(soundHandle, minDist, maxDist) end

---@param soundHandle sound default: ``
---@param inside number default: ``
---@param outside number default: ``
---@param outsideVolume integer default: ``
function SetSoundConeAngles(soundHandle, inside, outside, outsideVolume) end

---@param soundHandle sound default: ``
---@param x number default: ``
---@param y number default: ``
---@param z number default: ``
function SetSoundConeOrientation(soundHandle, x, y, z) end

---@param soundHandle sound default: ``
---@param x number default: ``
---@param y number default: ``
---@param z number default: ``
function SetSoundPosition(soundHandle, x, y, z) end

---@param soundHandle sound default: ``
---@param x number default: ``
---@param y number default: ``
---@param z number default: ``
function SetSoundVelocity(soundHandle, x, y, z) end

--- 'Sound - Attach 3D Sound To Unit'.
--- This should only be used on sounds that have the '3D Sound' flag set in the Sound Editor.
--- <br> "Attach `3D Sound` to `Unit`"
---@param soundHandle sound
---@param whichUnit unit
function AttachSoundToUnit(soundHandle, whichUnit) end

---@param soundHandle sound default: ``
function StartSound(soundHandle) end

---@param soundHandle sound default: ``
---@param fadeIn boolean default: ``
function StartSoundEx(soundHandle, fadeIn) end

---@param soundHandle sound default: ``
---@param killWhenDone boolean default: ``
---@param fadeOut boolean default: ``
function StopSound(soundHandle, killWhenDone, fadeOut) end

--- 'Sound - Destroy Sound'. If the sound is already playing, it will be destroyed upon finishing.
--- <br> "Destroy `Sound`"
---@see StopSound to stop the sound in case it is playing
---@param soundHandle sound default: ``
function KillSoundWhenDone(soundHandle) end

-- Music Interface. Note that if music is disabled, these calls do nothing
---@param musicName string default: ``
---@param random boolean default: ``
---@param index integer default: ``
function SetMapMusic(musicName, random, index) end

--- 'Sound - Clear Music List'.
--- Clearing the music list will cause music to cease after the currently playing music ends.
function ClearMapMusic() end

--- 'Sound - Play Music'. <br> "Play `Music`"
---@see PlayMusicEx overload that specifies a substring to play
---@param musicName string default: ``
function PlayMusic(musicName) end

---@param musicName string default: ``
---@param frommsecs integer default: ``
---@param fadeinmsecs integer default: ``
function PlayMusicEx(musicName, frommsecs, fadeinmsecs) end

---@param fadeOut boolean default: ``
function StopMusic(fadeOut) end

function ResumeMusic() end

---@param musicFileName string default: ``
function PlayThematicMusic(musicFileName) end

---@param musicFileName string default: ``
---@param frommsecs integer default: ``
function PlayThematicMusicEx(musicFileName, frommsecs) end

--- 'Sound - Stop Music Theme'. <br> "Stop the currently playing music theme"
---@see CinematicModeExBJ usage example
function EndThematicMusic() end

---@param volume integer default: ``
function SetMusicVolume(volume) end

---@param millisecs integer default: ``
function SetMusicPlayPosition(millisecs) end

---@param volume integer default: ``
function SetThematicMusicVolume(volume) end

---@param millisecs integer default: ``
function SetThematicMusicPlayPosition(millisecs) end

-- other music and sound calls
---@param soundHandle sound default: ``
---@param duration integer default: ``
function SetSoundDuration(soundHandle, duration) end

--- 'Sound - Sound Length'. This returns the duration of a sound, in milliseconds.
--- <br> "Length of `Sound`"
---@see bj_NOTHING_SOUND_DURATION
---@param soundHandle sound default: `GetLastPlayedSound` Returns 0 in case of `nil`.
---@return number durationMilliseconds
function GetSoundDuration(soundHandle) end

--- 'Sound - Music Length'. This returns the duration of a music score, in milliseconds.
--- <br> "Length of `Music`"
---@param musicFileName string default: `GetLastPlayedMusic`
---@return number durationMilliseconds
function GetSoundFileDuration(musicFileName) end

---@param vgroup volumeGroup default: ``
---@param scale number default: ``
function VolumeGroupSetVolume(vgroup, scale) end

---@see VolumeGroupSetVolume
---@see CinematicModeExBJ usage example
function VolumeGroupReset() end

---@param soundHandle sound default: ``
---@return boolean
function GetSoundIsPlaying(soundHandle) end

---@param soundHandle sound default: ``
---@return boolean
function GetSoundIsLoading(soundHandle) end

---@param soundHandle sound default: ``
---@param byPosition boolean default: ``
---@param rectwidth number default: ``
---@param rectheight number default: ``
function RegisterStackedSound(soundHandle, byPosition, rectwidth, rectheight) end

---@param soundHandle sound default: ``
---@param byPosition boolean default: ``
---@param rectwidth number default: ``
---@param rectheight number default: ``
function UnregisterStackedSound(soundHandle, byPosition, rectwidth, rectheight) end

---@param soundHandle sound default: ``
---@param animationLabel string default: ``
---@return boolean
function SetSoundFacialAnimationLabel(soundHandle, animationLabel) end

---@param soundHandle sound default: ``
---@param groupLabel string default: ``
---@return boolean
function SetSoundFacialAnimationGroupLabel(soundHandle, groupLabel) end

---@param soundHandle sound default: ``
---@param animationSetFilepath string default: ``
---@return boolean
function SetSoundFacialAnimationSetFilepath(soundHandle, animationSetFilepath) end

-- Subtitle support that is attached to the soundHandle rather than as disperate data with the legacy UI
---@param soundHandle sound default: ``
---@param speakerName string default: ``
---@return boolean
function SetDialogueSpeakerNameKey(soundHandle, speakerName) end

---@param soundHandle sound default: ``
---@return string
function GetDialogueSpeakerNameKey(soundHandle) end

---@param soundHandle sound default: ``
---@param dialogueText string default: ``
---@return boolean
function SetDialogueTextKey(soundHandle, dialogueText) end

---@param soundHandle sound default: ``
---@return string
function GetDialogueTextKey(soundHandle) end

-- ============================================================================
-- Effects API

---@alias weathereffectId integer
---| `FourCC 'RAhr'` # Ashenvale Rain Heavy
---| `FourCC 'RAlr'` # Ashenvale Rain Light
---| `FourCC 'MEds'` # Dalaran Shield
---| `FourCC 'FDbh'` # Dungeon Blue Fog Heavy
---| `FourCC 'FDbl'` # Dungeon Blue Fog Light
---| `FourCC 'FDgh'` # Dungeon Green Fog Heavy
---| `FourCC 'FDgl'` # Dungeon Green Fog Light
---| `FourCC 'FDrh'` # Dungeon Red Fog Heavy
---| `FourCC 'FDrl'` # Dungeon Red Fog Light
---| `FourCC 'FDwh'` # Dungeon White Fog Heavy
---| `FourCC 'FDwl'` # Dungeon White Fog Light
---| `FourCC 'RLhr'` # Lordaeron Rain Heavy
---| `FourCC 'RLlr'` # Lordaeron Rain Light
---| `FourCC 'SNbs'` # Northrend Blizzard
---| `FourCC 'SNhs'` # Northrend Snow Heavy
---| `FourCC 'SNls'` # Northrend Snow Light
---| `FourCC 'WOcw'` # Outland Wind Heavy
---| `FourCC 'WOlw'` # Outland Wind Light
---| `FourCC 'LRaa'` # Rays Of Light
---| `FourCC 'LRma'` # Rays Of Moonlight
---| `FourCC 'WNcw'` # Wind Heavy

--- 'Create Weather Effect'. <br> "Create at `Region` the weather effect `Weather Id`"
---@param where rect default: `GetPlayableMapRect()`
---@param effectID weathereffectId default: `FourCC 'RAhr'`
---@return weathereffect
function AddWeatherEffect(where, effectID) end

---@param whichEffect weathereffect default: ``
function RemoveWeatherEffect(whichEffect) end

--- 'Environment - Enable/Disable Weather Effect'. You can create weather effects via the 'Environment - Create Weather Effect' action.
--- <br> "Turn `Weather Effect` `On/Off`"
---@param whichEffect weathereffect default: `GetLastCreatedWeatherEffect`
---@param enable boolean default: `OnOffOn`
function EnableWeatherEffect(whichEffect, enable) end

---@param x number default: ``
---@param y number default: ``
---@param radius number default: ``
---@param depth number default: ``
---@param duration integer default: ``
---@param permanent boolean default: ``
---@return terraindeformation
function TerrainDeformCrater(x, y, radius, depth, duration, permanent) end

---@param x number default: ``
---@param y number default: ``
---@param radius number default: ``
---@param depth number default: ``
---@param duration integer default: ``
---@param count integer default: ``
---@param spaceWaves number default: ``
---@param timeWaves number default: ``
---@param radiusStartPct number default: ``
---@param limitNeg boolean default: ``
---@return terraindeformation
function TerrainDeformRipple(x, y, radius, depth, duration, count, spaceWaves, timeWaves, radiusStartPct, limitNeg)
  DoNothing()
end

---@param x number default: ``
---@param y number default: ``
---@param dirX number default: ``
---@param dirY number default: ``
---@param distance number default: ``
---@param speed number default: ``
---@param radius number default: ``
---@param depth number default: ``
---@param trailTime integer default: ``
---@param count integer default: ``
---@return terraindeformation
function TerrainDeformWave(x, y, dirX, dirY, distance, speed, radius, depth, trailTime, count) end

---@param x number default: ``
---@param y number default: ``
---@param radius number default: ``
---@param minDelta number default: ``
---@param maxDelta number default: ``
---@param duration integer default: ``
---@param updateInterval integer default: ``
---@return terraindeformation
function TerrainDeformRandom(x, y, radius, minDelta, maxDelta, duration, updateInterval) end

---@param deformation terraindeformation default: ``
---@param duration integer default: ``
function TerrainDeformStop(deformation, duration) end

function TerrainDeformStopAll() end

---@param modelName string default: ``
---@param x number default: ``
---@param y number default: ``
---@return effect
function AddSpecialEffect(modelName, x, y) end

--- 'Special Effect - Create Special Effect At Point'.
--- <br> "Create a special effect at `Point` using `Model File`"
---@param modelName string default: `"Abilities\Spells\Human\ThunderClap\ThunderClapCaster.mdl"`
---@param where location default: `GetRectCenter`
---@return effect
function AddSpecialEffectLoc(modelName, where) end

--- 'Special Effect - Create Special Effect On Unit'.
--- <br> "Create a special effect attached to the `Attachment Point` of `Unit` using `Model File`"
---@param modelName string default: `"Abilities\Spells\Other\TalkToMe\TalkToMe.mdl"`
---@param targetWidget widget default: `GetTriggerUnit`
---@param attachPointName string default: `'overhead'`
---@return effect
function AddSpecialEffectTarget(modelName, targetWidget, attachPointName) end

--- 'Special Effect - Destroy Special Effect'. <br> "Destroy `Special Effect`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ`
function DestroyEffect(whichEffect) end

---@param abilityString string default: ``
---@param t effectType default: ``
---@param x number default: ``
---@param y number default: ``
---@return effect
function AddSpellEffect(abilityString, t, x, y) end

---@param abilityString string default: ``
---@param t effectType default: ``
---@param where location default: ``
---@return effect
function AddSpellEffectLoc(abilityString, t, where) end

---@param abilityId integer default: ``
---@param t effectType default: ``
---@param x number default: ``
---@param y number default: ``
---@return effect
function AddSpellEffectById(abilityId, t, x, y) end

---@param abilityId integer default: ``
---@param t effectType default: ``
---@param where location default: ``
---@return effect
function AddSpellEffectByIdLoc(abilityId, t, where) end

---@param modelName string default: ``
---@param t effectType default: ``
---@param targetWidget widget default: ``
---@param attachPoint string default: ``
---@return effect
function AddSpellEffectTarget(modelName, t, targetWidget, attachPoint) end

---@param abilityId integer default: ``
---@param t effectType default: ``
---@param targetWidget widget default: ``
---@param attachPoint string default: ``
---@return effect
function AddSpellEffectTargetById(abilityId, t, targetWidget, attachPoint) end

---@alias lightningCode integer
---| `FourCC 'CLPB'` # 00 Chain Lightning Primary
---| `FourCC 'CLSB'` # 01 Chain Lightning Secondary
---| `FourCC 'MBUR'` # 02 Mana Burn
---| `FourCC 'CHIM'` # 03 Lightning Attack (chimerae)
---| `FourCC 'AFOD'` # 04 Finger of Death
---| `FourCC 'HWPB'` # 05 Healing Wave Primary
---| `FourCC 'HWSB'` # 06 Healing Wave Secondary
---| `FourCC 'MFPB'` # 07 Mana Flare
---| `FourCC 'DRAB'` # 08 Drain
---| `FourCC 'DRAL'` # 09 Drain Life
---| `FourCC 'DRAM'` # 10 Drain Mana
---| `FourCC 'FORK'` # 11 Forked Lightning
---| `FourCC 'SPLK'` # 12 Spirit Link
---| `FourCC 'LEAS'` # 13 Magic Leash

---@see AddLightningEx works faster: https://www.thehelper.net/threads/addlightningex-faster-than-addlightning-s.130308/
---@param codeName lightningCode default: `` default
---@param checkVisibility boolean default: ``
---@param x1 number default: ``
---@param y1 number default: ``
---@param x2 number default: ``
---@param y2 number default: ``
---@return lightning
function AddLightning(codeName, checkVisibility, x1, y1, x2, y2) end

--- 'Lightning - Create Lightning Effect'.
--- <br> "Create a `Type` lightning effect from source `(x1,y1,z1)` to target `(x2,y2,z2)`"
---@param codeName lightningCode default: `'CLPB'`
---@param checkVisibility boolean default: `true`
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return lightning
function AddLightningEx(codeName, checkVisibility, x1, y1, z1, x2, y2, z2) end

--- 'Lightning - Destroy Lightning Effect'. <br> "Destroy `Lightning`"
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@return boolean
function DestroyLightning(whichBolt) end

---@param whichBolt lightning default: ``
---@param checkVisibility boolean default: ``
---@param x1 number default: ``
---@param y1 number default: ``
---@param x2 number default: ``
---@param y2 number default: ``
---@return boolean
function MoveLightning(whichBolt, checkVisibility, x1, y1, x2, y2) end

--- 'Lightning - Move Lightning Effect'. <br> "Move `Lightning` to source (`x1`,`y1`,`z1`) and target (`x2`,`y2`,`z2`)"
---@see MoveLightningEx
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@param checkVisibility boolean default: `True`
---@param x1 number default: `GetUnitX`
---@param y1 number default: `GetUnitY`
---@param z1 number
---@param x2 number default: `GetRectCenterX`
---@param y2 number default: `GetRectCenterY`
---@param z2 number
---@return boolean
function MoveLightningEx(whichBolt, checkVisibility, x1, y1, z1, x2, y2, z2) end

--- 'Lightning - Alpha Value of Lightning'. <br> "Alpha value of `Lightning`"
---@see SetLightningColor Use 'Lightning - Set Lightning Effect Color' to change the alpha value of a Lightning Effect.
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@return number alpha limits: `[0;1]`. A value of 0 corresponds to a completely invisible lightning effect.
function GetLightningColorA(whichBolt) end

---@param whichBolt lightning default: ``
---@return number
function GetLightningColorR(whichBolt) end

--- 'Lightning - Green Color of Lightning'. <br> "Green color of `Lightning`"
---@see SetLightningColor Use 'Lightning - Set Lightning Effect Color' to change the color of a Lightning Effect.
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@return number green limits: `[0;1]`
function GetLightningColorG(whichBolt) end

--- 'Lightning - Blue Color of Lightning'. <br> "Blue Color of `Lightning`"
---@see SetLightningColor Use 'Lightning - Set Lightning Effect Color' to change the color of a Lightning Effect.
---@param whichBolt lightning default: `GetLastCreatedLightningBJ`
---@return number blue limits: `[0;1]`
function GetLightningColorB(whichBolt) end

---@param whichBolt lightning default: ``
---@param r number default: ``
---@param g number default: ``
---@param b number default: ``
---@param a number default: ``
---@return boolean
function SetLightningColor(whichBolt, r, g, b, a) end

---@param abilityString string default: ``
---@param t effectType default: ``
---@param index integer default: ``
---@return string
function GetAbilityEffect(abilityString, t, index) end

--- 'Game - Ability Effect Art Path'. This returns the model file path of an ability's effect art.
--- <br> "Art path of `Ability`.`EffectType` (index `Index`)"
---@param abilityId integer
---@param t effectType default: `EffectTypeEffect`
---@param index integer default: `0`
---@return string
function GetAbilityEffectById(abilityId, t, index) end

---@param abilityString string default: ``
---@param t soundtype default: ``
---@return string
function GetAbilitySound(abilityString, t) end

--- 'Game - Ability Effect Sound Name'. <br> "Name of `Ability`.`SoundType`"
---@param abilityId integer
---@param t soundType default: `SoundTypeEffect`
---@return string
function GetAbilitySoundById(abilityId, t) end

-- ============================================================================
-- Terrain API


--- 'Environment - Terrain Cliff Level'. Cliff level values start at zero.
--- <br> "Terrain cliff level at `Location`"
---@param x number default: `GetRectCenterX`
---@param y number default: `GetRectCenterY`
---@return integer cliffLevel
function GetTerrainCliffLevel(x, y) end

---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function SetWaterBaseColor(red, green, blue, alpha) end

---@param val boolean default: ``
function SetWaterDeforms(val) end

--- 'Environment - Terrain Type'. <br> "Terrain type at `Location`"
---@see GetTerrainType
---@param x number default: `GetRectCenterX`
---@param y number default: `GetRectCenterY`
---@return integer terrainType
function GetTerrainType(x, y) end

---@param x number default: `GetRectCenterX`
---@param y number default: `GetRectCenterY`
---@return integer
function GetTerrainVariance(x, y) end

---@param x number default: `GetRectCenterX`
---@param y number default: `GetRectCenterY`
---@param terrainType integer default: ``
---@param variation integer default: ``
---@param area integer default: ``
---@param shape integer default: ``
function SetTerrainType(x, y, terrainType, variation, area, shape) end

--- 'Environment - Terrain Pathing Is Off'.
--- Terrain pathing is off if it is not pathable to the given pathing type.
--- For example, 'Buildability' is off if the pathing cell is unbuildable.
--- <br> "Terrain pathing at `Location` of type `Pathing Type` is off"
---@see SetTerrainPathable Use 'Environment - Turn Terrain Pathing On/Off' to change terrain pathing.
---@param x number default: `GetRectCenterX`
---@param y number default: `GetRectCenterY`
---@param t pathingType default: `PathingTypeWalkability`
---@return boolean
function IsTerrainPathable(x, y, t) end

---@param x number default: `GetRectCenterX`
---@param y number default: `GetRectCenterY`
---@param t pathingType default: ``
---@param flag boolean default: ``
function SetTerrainPathable(x, y, t, flag) end

-- ============================================================================
-- Image API

--- 'Image - Create'. Use 'Image - Change Render Always State' to toggle display of this image.
--- By default, images are not rendered.
--- The point specified is used as the bottom-left corner of the image.
--- Images need an alpha channel in order to be displayed properly.
--- <br> "Create an image using `Image` of size `Size` at `Point` with Z offset `Z` using image type `Type`"
---@param file string default: `"ReplaceableTextures\Splats\AuraRune9b.blp"`
---@param sizeX number default: `256`
---@param sizeY number default: `256`
---@param sizeZ number default: `256`
---@param posX number
---@param posY number
---@param posZ number default: `0`
---@param originX number default: `0`
---@param originY number default: `0`
---@param originZ number default: `0`
---@param imageType integer default: `ImageTypeIndicator`
---@return image
function CreateImage(file, sizeX, sizeY, sizeZ, posX, posY, posZ, originX, originY, originZ, imageType) end

--- 'Image - Destroy'. <br> "Destroy `Image`"
---@param whichImage image default: `GetLastCreatedImage`
function DestroyImage(whichImage) end

---@param whichImage image default: ``
---@param flag boolean default: ``
function ShowImage(whichImage, flag) end

---@param whichImage image default: ``
---@param flag boolean default: ``
---@param height number default: ``
function SetImageConstantHeight(whichImage, flag, height) end

---@param whichImage image default: ``
---@param x number default: ``
---@param y number default: ``
---@param z number default: ``
function SetImagePosition(whichImage, x, y, z) end

---@param whichImage image default: ``
---@param red integer default: ``
---@param green integer default: ``
---@param blue integer default: ``
---@param alpha integer default: ``
function SetImageColor(whichImage, red, green, blue, alpha) end

---@param whichImage image default: ``
---@param flag boolean default: ``
function SetImageRender(whichImage, flag) end

---@param whichImage image default: ``
---@param flag boolean default: ``
function SetImageRenderAlways(whichImage, flag) end

---@param whichImage image default: ``
---@param flag boolean default: ``
---@param useWaterAlpha boolean default: ``
function SetImageAboveWater(whichImage, flag, useWaterAlpha) end

---@param whichImage image default: ``
---@param imageType integer default: ``
function SetImageType(whichImage, imageType) end

-- ============================================================================
-- Ubersplat API


--- A 100% transparent color is completely invisible.
--- 'Ubersplat - Create'. The color values are (Red, Green, Blue).
--- Use 'Ubersplat - Change Render Always State' to toggle display of this ubersplat.
--- By default, ubersplats are not rendered.
--- <br> "Create ubersplat at `Location` of type `Type` with color (`Red`%, `Green`%, `Blue`%)
--- and `Transparency`% transparency (`Enable/Disable` paused state, `Enble/Disable` skipping birth time)"
---@see DestroyUbersplat
---@see FinishUbersplat
---@param where location default: `GetRectCenter`
---@param name string default: `UbersplatTypeNGOL`
---@param red integer default: `100`
---@param green integer default: `100`
---@param blue integer default: `100`
---@param alpha integer default: `0`
---@param forcePaused boolean default: `EnableDisableDisable`
---@param noBirthTime boolean default: `EnableDisableDisable`
---@return ubersplat
function CreateUbersplat(x, y, name, red, green, blue, alpha, forcePaused, noBirthTime) end

--- 'Ubersplat - Destroy'. <br> "Destroy `Ubersplat`"
---@param whichSplat ubersplat default: `GetLastCreatedUbersplat`
function DestroyUbersplat(whichSplat) end

---@param whichSplat ubersplat default: ``
function ResetUbersplat(whichSplat) end

--- 'Ubersplat - Finish'. <br> "Finish `Ubersplat`"
---@param whichSplat ubersplat default: `GetLastCreatedUbersplat`
function FinishUbersplat(whichSplat) end

---@param whichSplat ubersplat default: ``
---@param flag boolean default: ``
function ShowUbersplat(whichSplat, flag) end

---@param whichSplat ubersplat default: ``
---@param flag boolean default: ``
function SetUbersplatRender(whichSplat, flag) end

---@param whichSplat ubersplat default: ``
---@param flag boolean default: ``
function SetUbersplatRenderAlways(whichSplat, flag) end

-- ============================================================================
-- Blight API


---@param whichPlayer player default: ``
---@param x number default: ``
---@param y number default: ``
---@param radius number default: ``
---@param addBlight boolean default: ``
function SetBlight(whichPlayer, x, y, radius, addBlight) end

---@param whichPlayer player default: ``
---@param r rect default: ``
---@param addBlight boolean default: ``
function SetBlightRect(whichPlayer, r, addBlight) end

---@param whichPlayer player default: ``
---@param x number default: ``
---@param y number default: ``
---@param addBlight boolean default: ``
function SetBlightPoint(whichPlayer, x, y, addBlight) end

---@param whichPlayer player default: ``
---@param whichLocation location default: ``
---@param radius number default: ``
---@param addBlight boolean default: ``
function SetBlightLoc(whichPlayer, whichLocation, radius, addBlight) end

--- This creates a Gold Mine and instantly Haunts it for the player.
---@see BlightGoldMineForPlayerBJ example usage
---@param id player default: ``
---@param x number default: ``
---@param y number default: ``
---@param face number default: ``
---@return unit
function CreateBlightedGoldmine(id, x, y, face) end

--- 'Environment - Point Is Blighted'. <br> "`Point` is blighted"
---@param x number default: ``
---@param y number default: ``
---@return boolean
function IsPointBlighted(x, y) end

-- ============================================================================
-- Doodad API


--- 'Play Animation For Doodads In Circle'. Special animation names: 'show', 'hide', 'soundon', 'soundoff'
--- <br>"Play the `Animation Name` animation for all doodads of type `Doodad Type` within `Radius` of `(x,y)`."
---@param x number default: ``
---@param y number default: ``
---@param radius number default: ``
---@param doodadID integer default: ``
---@param nearestOnly boolean default: ``
---@param animName string default: ``
---@param animRandom boolean default: ``
function SetDoodadAnimation(x, y, radius, doodadID, nearestOnly, animName, animRandom) end

--- 'Play Animation For Doodads In Region'. Special animation names: 'show', 'hide', 'soundon', 'soundoff'
--- <br>"Play the `Animation Name` animation for all doodads of type `Doodad Type` within `Rect`."
---@param r rect default: ``
---@param doodadID integer default: ``
---@param animName string default: ``
---@param animRandom boolean default: ``
function SetDoodadAnimationRect(r, doodadID, animName, animRandom) end

-- ============================================================================
-- Computer AI interface


--- 'Start Melee AI Script'. This should only only be used for computer-controlled player slots.
--- When using this action, it is advised that you enable the 'Fixed Player Settings' force property.
--- <br>"Start melee AI script for `Player`: `Script`."
---@param num player default: ``
---@param script? string
function StartMeleeAI(num, script) end

--- 'Start Campaign AI Script'. This should only only be used for computer-controlled player slots.
--- When using this action, it is advised that you enable the 'Fixed Player Settings' force property.
--- <br>"Start campaign AI script for `Player`: `Script`."
---@param num player default: ``
---@param script string default: ``
function StartCampaignAI(num, script) end

--- 'AI - Send AI Command'. This action is for internal use in AI scripts.
--- <br>"Send `Player` the AI Command (`Command`, `Data`)."
---@param num player default: `Player(0)`
---@param command integer
---@param data integer
function CommandAI(num, command, data) end

---@param p player default: ``
---@param pause boolean default: ``
function PauseCompAI(p, pause) end

--- 'Nothing - Melee AI Of Player'. <br> "Melee AI of `Player`"
---@param num player default: `Player(0)`
---@return aiDifficulty
function GetAIDifficulty(num) end

--- 'Ignore Unit Guard Position'. This action tells the AI to neither use nor replace a given preplaced unit.
--- This has no effect on Heroes and peon-type units.
--- <br>"Ignore `Unit`'s guard position."
---@see RemoveAllGuardPositions
---@param hUnit unit default: ``
function RemoveGuardPosition(hUnit) end

--- 'Recycle Unit Guard Position'. This action requests that the AI recycle the guard position that once belonged to the specified unit.
--- <br>"Recycle `Unit`'s guard position."
---@param hUnit unit default: ``
function RecycleGuardPosition(hUnit) end

--- 'Ignore All Unit Guard Positions'. This action tells the AI for the given player to neither use nor replace any of its preplaced units.
--- This has no effect on Heroes and peon-type units.
--- <br>"Ignore the guard positions of all `Player` units."
---@see RemoveGuardPosition
---@param num player default: ``
function RemoveAllGuardPositions(num) end

-- ============================================================================
---@param cheatStr string default: ``
function Cheat(cheatStr) end

---@return boolean
function IsNoVictoryCheat() end

---@return boolean
function IsNoDefeatCheat() end

---@param filename string default: ``
function Preload(filename) end

---@param timeout number default: ``
function PreloadEnd(timeout) end

function PreloadStart() end

function PreloadRefresh() end

function PreloadEndEx() end

function PreloadGenClear() end

function PreloadGenStart() end

---@param filename string default: ``
function PreloadGenEnd(filename) end

---@param filename string default: ``
function Preloader(filename) end

-- ============================================================================
-- ============================================================================

--- 'Cinematic - Hide Cinematic Panels'. Hide the title bar, subtitle and portrait frame.
--- <br> "Hide Cinematic Panels `Value`"
---@param enable boolean default: `false`
function BlzHideCinematicPanels(enable) end

-- Automation Test
---@param testType string default: ``
function AutomationSetTestType(testType) end

---@param testName string default: ``
function AutomationTestStart(testName) end

function AutomationTestEnd() end

function AutomationTestingFinished() end

-- JAPI Functions

--- 'Player - Trigger Mouse Position X'. <br> "Mouse Position X for Triggered Mouse Event"
---@return number
function BlzGetTriggerPlayerMouseX() end

--- 'Player - Trigger Mouse Position Y'. <br> "Mouse Position Y for Triggered Mouse Event"
---@return number
function BlzGetTriggerPlayerMouseY() end

--- 'Player - Trigger Mouse Position'. <br> "Mouse Position for Triggered Mouse Event"
---@return location
function BlzGetTriggerPlayerMousePosition() end

--- 'Player - Trigger Which Mouse Button'.
---@return mouseButtonType
function BlzGetTriggerPlayerMouseButton() end

--- 'Ability - Set Ability Tooltip'. <br> "Set Tooltip of `Ability` to `Value` for level `Value`"
--- defaults: '_,_,0', limits: '_,_,_,_,0,_'
---@param abilCode integer
---@param tooltip string
---@param level integer default: `0`, limits: `[0,-)`
function BlzSetAbilityTooltip(abilCode, tooltip, level) end

--- 'Ability - Set Ability Tooltip - Auto-Casting Activated'.
--- <br> "Set Tooltip (Auto-Casting Activated) of `Ability` to `Value` for level `Value`"
---@param abilCode integer
---@param tooltip string
---@param level integer default: `0`, limits: `[0,-)`
function BlzSetAbilityActivatedTooltip(abilCode, tooltip, level) end

--- 'Ability - Set Ability Extended Tooltip'.
--- <br> "Set Extended Tooltip of `Ability` to `Value` for level `Value`"
---@param abilCode integer
---@param extendedTooltip string
---@param level integer default: `0`, limits: `[0,-)`
function BlzSetAbilityExtendedTooltip(abilCode, extendedTooltip, level) end

--- 'Ability - Set Ability Extended Tooltip - Auto-Casting Activated'.
--- <br> "Set Extended Tooltip (Auto-Casting Activated) of `Ability` to `Value` for level `Value`"
---@param abilCode integer
---@param extendedTooltip string
---@param level integer default: `0`, limits: `[0,-)`
function BlzSetAbilityActivatedExtendedTooltip(abilCode, extendedTooltip, level) end

--- 'Ability - Set Ability Tooltip - Learn'.
--- <br> "Set Tooltip (Learn) of `Ability` to `Value` for level `Value`"
---@param abilCode integer
---@param researchTooltip string
---@param level integer default: `0`, limits: `[0,-)`
function BlzSetAbilityResearchTooltip(abilCode, researchTooltip, level) end

--- 'Ability - Set Ability Extended Tooltip - Learn'.
--- <br> "Set Extended Tooltip (Learn) of `Ability` to `Value` for level `Value`"
---@param abilCode integer
---@param researchExtendedTooltip string
---@param level integer default: `0`, limits: `[0,-)`
function BlzSetAbilityResearchExtendedTooltip(abilCode, researchExtendedTooltip, level) end

--- 'Ability - Ability Tooltip'. <br> "Tooltip of `Ability` for level `Value`"
---@param abilCode integer
---@param level integer default: `0`, limits: `[0,-)`
---@return string
function BlzGetAbilityTooltip(abilCode, level) end

--- 'Ability - Ability Tooltip - Auto-Casting Activated'.
--- <br> "Tooltip (Auto-Casting Activated) of `Ability` for level `Value`"
---@param abilCode integer
---@param level integer default: `0`, limits: `[0,-)`
---@return string
function BlzGetAbilityActivatedTooltip(abilCode, level) end

--- 'Ability - Extended Ability Tooltip'. <br> "Extended Tooltip of `Ability` for level `Value`"
---@param abilCode integer
---@param level integer default: `0`, limits: `[0,-)`
---@return string
function BlzGetAbilityExtendedTooltip(abilCode, level) end

--- 'Ability - Extended Ability Tooltip - Auto-Casting Activated'.
--- <br> "Extended Tooltip (Auto-Casting Activated) of `Ability` for level `Value`"
---@param abilCode integer
---@param level integer default: `0`, limits: `[0,-)`
---@return string
function BlzGetAbilityActivatedExtendedTooltip(abilCode, level) end

--- 'Ability - Ability Tooltip - Learn'. <br> "Tooltip (Learn) of `Ability` for level `Value`"
---@param abilCode integer
---@param level integer default: `0`, limits: `[0,-)`
---@return string
function BlzGetAbilityResearchTooltip(abilCode, level) end

--- 'Ability - Extended Ability Tooltip - Learn'.
--- <br> "Extended Tooltip (Learn) of `Ability` for level `Value`"
---@param abilCode integer
---@param level integer default: `0`, limits: `[0,-)`
---@return string
function BlzGetAbilityResearchExtendedTooltip(abilCode, level) end

--- 'Ability - Set Ability Icon'. <br> "Set Icon of `Ability` to `Value`"
---@param abilCode integer
---@param iconPath string
function BlzSetAbilityIcon(abilCode, iconPath) end

--- 'Ability - Ability Icon'. <br> "Icon of `Ability`"
---@param abilCode integer
---@return string
function BlzGetAbilityIcon(abilCode) end

--- 'Ability - Set Ability Icon - Auto-Casting Activated'.
--- <br> "Set Icon (Auto-Casting Activated) of `Ability` to `Value`"
---@param abilCode integer
---@param iconPath string
function BlzSetAbilityActivatedIcon(abilCode, iconPath) end

--- 'Ability Icon - Auto-Casting Activated'. <br> "Icon (Auto-Casting Activated) of `Ability`"
---@param abilCode integer
---@return string
function BlzGetAbilityActivatedIcon(abilCode) end

--- 'Ability - Ability Position X'. <br> "Position X of `Ability`"
---@param abilCode integer
---@return integer
function BlzGetAbilityPosX(abilCode) end

--- 'Ability - Ability Position Y'. <br> "Position Y of `Ability`"
---@param abilCode integer
---@return integer
function BlzGetAbilityPosY(abilCode) end

--- 'Ability - Set Ability Position X'. <br> "Set Position X of `Ability` to `Value`"
---@param abilCode integer
---@param x integer default: `0`, limits: `[0,3]`
function BlzSetAbilityPosX(abilCode, x) end

--- 'Ability - Set Ability Position Y'. <br> "Set Position Y of `Ability` to `Value`"
---@param abilCode integer
---@param y integer default: `0`, limits: `[0,2]`
function BlzSetAbilityPosY(abilCode, y) end

--- 'Ability - Ability Position X - Auto-Casting Activated'.
--- <br> "Position X (Auto-Casting Activated) of `Ability`"
---@param abilCode integer
---@return integer
function BlzGetAbilityActivatedPosX(abilCode) end

--- 'Ability - Ability Position Y - Auto-Casting Activated'.
--- <br> "Position Y (Auto-Casting Activated) of `Ability`"
---@param abilCode integer
---@return integer
function BlzGetAbilityActivatedPosY(abilCode) end

--- 'Ability - Set Ability Position X - Auto-Casting Activated'.
--- <br> "Set Position X (Auto-Casting Activated) of `Ability` to `Value`"
---@param abilCode integer
---@param x integer default: `0`, limits: `[0,3]`
function BlzSetAbilityActivatedPosX(abilCode, x) end

--- 'Ability - Set Ability Position Y - Auto-Casting Activated'.
--- <br> "Set Position Y (Auto-Casting Activated) of `Ability` to `Value`"
---@param abilCode integer
---@param y integer default: `0`, limits: `[0,2]`
function BlzSetAbilityActivatedPosY(abilCode, y) end

--- 'Unit - Max HP'. <br> "Max HP of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@return integer
function BlzGetUnitMaxHP(whichUnit) end

--- 'Unit - Set Max HP'. <br> "Set Max HP of `Unit` to `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param hp integer default: `500`, limits: `[1,-)`
function BlzSetUnitMaxHP(whichUnit, hp) end

--- 'Unit - Max Mana'. <br> "Max Mana of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@return integer
function BlzGetUnitMaxMana(whichUnit) end

--- 'Unit - Set Max Mana'. <br> "Set Max Mana of `Unit` to `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param mana integer default: `300`, limits: `[0,-)`
function BlzSetUnitMaxMana(whichUnit, mana) end

--- 'Item - Set Name'. <br> "Set Name of `Item` to `Value`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param name string
function BlzSetItemName(whichItem, name) end

--- 'Item - Set Item Description'. <br> "Set Description of `Item` to `Value`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param description string
function BlzSetItemDescription(whichItem, description) end

--- 'Item - Item Description'. <br> "Description of `Item`"
---@param whichItem item default: `GetLastCreatedItem()`
---@return string
function BlzGetItemDescription(whichItem) end

--- 'Item - Set Item Tooltip'. <br> "Set Tooltip of `Item` to `Value`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param tooltip string
function BlzSetItemTooltip(whichItem, tooltip) end

--- 'Item - Item Tooltip'. <br> "Tooltip of `Item`"
---@param whichItem item default: `GetLastCreatedItem()`
---@return string
function BlzGetItemTooltip(whichItem) end

--- 'Item - Set Extended Tooltip'. <br> "Set Extended Tooltip of `Item` to `Value`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param extendedTooltip string default: ``
function BlzSetItemExtendedTooltip(whichItem, extendedTooltip) end

--- 'Item - Extended Item Tooltip'. <br> "Extended Item Tooltip of `Item`"
---@param whichItem item default: `GetLastCreatedItem()`
---@return string
function BlzGetItemExtendedTooltip(whichItem) end

--- 'Item - Set Icon Path'. <br> "Set Icon Path of `Item` to `Value`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param iconPath string
function BlzSetItemIconPath(whichItem, iconPath) end

--- 'Item - Item Icon'. <br> "Icon of `Item`"
---@param whichItem item default: `GetLastCreatedItem()`
---@return string
function BlzGetItemIconPath(whichItem) end

--- 'Unit - Set Name'. <br> "Set Name of `Unit` to `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param name string
function BlzSetUnitName(whichUnit, name) end

--- 'Hero - Set Hero Proper Name'. Set Hero's actual name (e.g. 'Granis Darkhammer' for a Paladin).
--- <br> "Set Name of `Unit` to `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param heroProperName string
function BlzSetHeroProperName(whichUnit, heroProperName) end

--- 'Unit - Base Damage'. <br> "Base Damage of `Unit` for weapon index `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param weaponIndex integer default: `0`
---@return integer
function BlzGetUnitBaseDamage(whichUnit, weaponIndex) end

--- 'Unit - Set Base Damage'. <br> "Set Base Damage of `Unit` to `Value` for weapon index: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param baseDamage integer default: `10`, limits: `[0,-)`
---@param weaponIndex integer default: `0`, limits: `[0,1]`
function BlzSetUnitBaseDamage(whichUnit, baseDamage, weaponIndex) end

--- 'Unit - Dice Number'. <br> "Dice Number of `Unit` for weapon index `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param weaponIndex integer default: `0`
---@return integer
function BlzGetUnitDiceNumber(whichUnit, weaponIndex) end

--- 'Unit - Set Dice Number'. <br> "Set Dice Number of `Unit` to `Value` for weapon index: `Value`"
--- defaults: 'GetTriggerUnit,4,0', limits: '_,_,0,_,0,1'
---@param whichUnit unit default: `GetTriggerUnit()`
---@param diceNumber integer default: `4`, limits: `[0,-)`
---@param weaponIndex integer default: `0`, limits: `[0,1]`
function BlzSetUnitDiceNumber(whichUnit, diceNumber, weaponIndex) end

--- 'Unit - Dice Sides'. <br> "Dice Sides of `Unit` for weapon index `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param weaponIndex integer default: `0`, limits: `[0,1]`
---@return integer
function BlzGetUnitDiceSides(whichUnit, weaponIndex) end

--- 'Unit - Set Dice Sides'. <br> "Set Dice Sides of `Unit` to `Value` for weapon index: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param diceSides integer default: `1`, limits: `[0,-)`
---@param weaponIndex integer default: `0`, limits: `[0,1]`
function BlzSetUnitDiceSides(whichUnit, diceSides, weaponIndex) end

--- 'Unit - Attack Interval'. <br> "Attack Interval of `Unit` for weapon index `Value`."
---@param whichUnit unit default: `GetTriggerUnit()`
---@param weaponIndex integer default: `0`, limits: `[0,1]`
---@return number
function BlzGetUnitAttackCooldown(whichUnit, weaponIndex) end

--- 'Unit - Set Attack Interval'.
--- <br> "Set Attack Interval of `Unit` to `Value` for weapon index: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param cooldown number default: `2.00`, limits: `[0.001,-)`
---@param weaponIndex integer default: `1`, limits: `[1,2]`
function BlzSetUnitAttackCooldown(whichUnit, cooldown, weaponIndex) end

--- 'Special Effect - Set Special Effect Color by Player'.
--- <br> "Set Color of `Effect` to color of `Player`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param whichPlayer player default: `Player(0)`
function BlzSetSpecialEffectColorByPlayer(whichEffect, whichPlayer) end

--- 'Special Effect - Set Special Effect Color'.
--- <br> "Set Color of `Effect` to r: `Value`, g: `Value`, b: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param r integer default: `255`, limits: `[0,255]`
---@param g integer default: `255`, limits: `[0,255]`
---@param b integer default: `255`, limits: `[0,255]`
function BlzSetSpecialEffectColor(whichEffect, r, g, b) end

--- 'Special Effect - Set Special Effect Alpha'. <br> "Set Alpha of `Effect` to `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param alpha integer default: `255`, limits: `[0,255]`
function BlzSetSpecialEffectAlpha(whichEffect, alpha) end

--- 'Special Effect - Set Special Effect Scale'. <br> "Set Scale of `Effect` to `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param scale number default: `1.0`
function BlzSetSpecialEffectScale(whichEffect, scale) end

--- 'Special Effect - Set Special Effect Position'.
--- <br> "Set Position of `Effect` to x: `Value`, y: `Value`, z: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param x number default: `0.0`
---@param y number default: `0.0`
---@param z number default: `0.0`
function BlzSetSpecialEffectPosition(whichEffect, x, y, z) end

--- 'Special Effect - Set Special Effect Height'. <br> "Set Height of `Effect` to: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param height number default: `0.0`
function BlzSetSpecialEffectHeight(whichEffect, height) end

--- 'Special Effect - Set Special Effect Time Scale'. <br> "Set Time Scale of `Effect` to `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param timeScale number default: `1.0`
function BlzSetSpecialEffectTimeScale(whichEffect, timeScale) end

--- 'Special Effect - Set Special Effect Time'. <br> "Set Time of `Effect` to `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param time number default: `1.0`
function BlzSetSpecialEffectTime(whichEffect, time) end

--- 'Special Effect - Set Special Effect Orientation'.
--- <br> "Set Orientation of `Effect` to yaw: `Value`, pitch: `Value`, roll: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param yaw number default: `0.0`
---@param pitch number default: `0.0`
---@param roll number default: `0.0`
function BlzSetSpecialEffectOrientation(whichEffect, yaw, pitch, roll) end

--- 'Special Effect - Set Special Effect Yaw'. <br> "Set Yaw of `Effect` to: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param yaw number default: `0.0`
function BlzSetSpecialEffectYaw(whichEffect, yaw) end

--- 'Special Effect - Set Special Effect Pitch'. <br> "Set Pitch of `Effect` to: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param pitch number default: `0.0`
function BlzSetSpecialEffectPitch(whichEffect, pitch) end

--- 'Special Effect - Set Special Effect Roll'. <br> "Set Roll of `Effect` to: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param roll number default: `0.0`
function BlzSetSpecialEffectRoll(whichEffect, roll) end

--- 'Special Effect - Set Special Effect Position X'. <br> "Set Position - X of `Effect` to `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param x number default: `0.0`
function BlzSetSpecialEffectX(whichEffect, x) end

--- 'Special Effect - Set Special Effect Position Y'. <br> "Set Position - Y of `Effect` to `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param y number default: `0.0`
function BlzSetSpecialEffectY(whichEffect, y) end

--- 'Special Effect - Set Special Effect Position Z'. <br> "Set Position - Z of `Effect` to `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param z number default: `0.0`
function BlzSetSpecialEffectZ(whichEffect, z) end

--- 'Special Effect - Set Special Effect Position by Location'.
--- <br> "Set Position of `Effect` to `Location`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param loc location default: `GetRectCenter`
function BlzSetSpecialEffectPositionLoc(whichEffect, loc) end

--- 'Special Effect - Special Effect Position - X'. <br> "Position - X of `Effect`."
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@return number
function BlzGetLocalSpecialEffectX(whichEffect) end

--- 'Special Effect - Special Effect Position - Y'. <br> "Position - Y of `Effect`."
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@return number
function BlzGetLocalSpecialEffectY(whichEffect) end

--- 'Special Effect - Special Effect Position - Z'. <br> "Position - Z of `Effect`."
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@return number
function BlzGetLocalSpecialEffectZ(whichEffect) end

--- 'Special Effect - Clear Special Effect Sub-Animation'. Clear all sub-animations.
--- <br> "Clear All Sub-Animation from Special Effect: `Effect`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
function BlzSpecialEffectClearSubAnimations(whichEffect) end

--- 'Special Effect - Remove Sub-Animation from Special Effect'. Remove sub-animation from a special effect.
--- <br> "For Special Effect: `Effect`, Remove Sub-Animation: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param whichSubAnim subAnimType default: `SUBANIM_TYPE_VICTORY`
function BlzSpecialEffectRemoveSubAnimation(whichEffect, whichSubAnim) end

--- 'Special Effect - Add Sub-Animation to Special Effect'. Add sub-animation to
--- a special effect to make a combination with the primary animation when the special effect is played.
--- <br> "For Special Effect: `Effect`, Add Sub-Animation: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param whichSubAnim subAnimType default: `SUBANIM_TYPE_VICTORY`
function BlzSpecialEffectAddSubAnimation(whichEffect, whichSubAnim) end

--- 'Special Effect - Play Special Effect Animation'. Play Special Effect with
--- Specific Animation (Some animations will only apply to certain special effects).
--- <br> "Play Special Effect: `Effect`, Animation: `Value`"
---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param whichAnim animType default: `ANIM_TYPE_BIRTH`
function BlzPlaySpecialEffect(whichEffect, whichAnim) end

---@param whichEffect effect default: `GetLastCreatedEffectBJ()`
---@param whichAnim animType default: ``
---@param timeScale number default: ``
function BlzPlaySpecialEffectWithTimeScale(whichEffect, whichAnim, timeScale) end

---@param whichAnim animType default: ``
---@return string
function BlzGetAnimName(whichAnim) end

--- 'Unit - Armor'. <br> "Armor of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@return number
function BlzGetUnitArmor(whichUnit) end

--- 'Unit - Set Armor'. <br> "Set Armor of `Unit` to `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param armorAmount number default: `0.0`, limits: `[0.0,-)`
function BlzSetUnitArmor(whichUnit, armorAmount) end

--- 'Unit - Hide Ability'. <br> "For `Unit`, Ability `Value`, Hide ability: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilId integer
---@param flag boolean default: `true`
function BlzUnitHideAbility(whichUnit, abilId, flag) end

--- 'Unit - Disable Ability'.
--- <br> "For `Unit`, Ability `Value`, Disable ability: `Value`, Hide UI: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilId integer
---@param flag boolean default: `true`
---@param hideUI boolean default: `true`
function BlzUnitDisableAbility(whichUnit, abilId, flag, hideUI) end

--- 'Unit - Cancel Timed Life'. <br> "Cancel Timed Life for `Unit`"
---@param whichUnit unit default: `GetTriggerUnit()`
function BlzUnitCancelTimedLife(whichUnit) end

--- 'Unit - Unit Is Selectable'. <br> "`Unit` is selectable"
--- defaults: 'GetTriggerUnit'
---@param whichUnit unit default: `GetTriggerUnit()`
---@return boolean
function BlzIsUnitSelectable(whichUnit) end

--- 'Unit - Unit Is Invulnerable'. <br> "`Unit` is invulnerable"
---@param whichUnit unit default: `GetTriggerUnit()`
---@return boolean
function BlzIsUnitInvulnerable(whichUnit) end

--- 'Unit - Interrupt Attack'. <br> "Interrupt `Unit`'s Attack"
---@param whichUnit unit default: `GetTriggerUnit()`
function BlzUnitInterruptAttack(whichUnit) end

--- 'Unit - Collision Size'. <br> "Collision Size of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@return number
function BlzGetUnitCollisionSize(whichUnit) end

--- 'Ability - Ability Mana Cost'. <br> "Mana cost of `Value`, Level `Value`."
---@param abilId integer
---@param level integer default: `0`, limits: `[0,-)`
---@return integer
function BlzGetAbilityManaCost(abilId, level) end

--- 'Game - Ability Cooldown'. <br> "Cooldown of `Value`, Level: `Value`."
---@param abilId integer
---@param level integer default: `0`, limits: `[0,-)`
---@return number
function BlzGetAbilityCooldown(abilId, level) end

--- 'Unit - Set Ability Cooldown'.
--- <br> "For Unit `Unit`, Set cooldown of ability `Value`, Level: `Value` to `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilId integer
---@param level integer default: `0`, limits: `[0,-)`
---@param cooldown number default: `5.0`, limits: `[0.0,-)`
function BlzSetUnitAbilityCooldown(whichUnit, abilId, level, cooldown) end

--- 'Unit - Ability Cooldown'. <br> "Ability Cooldown of `Unit` for ability `Value`, Level: `Value`."
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilId integer
---@param level integer default: `0`, limits: `[0,-)`
---@return number
function BlzGetUnitAbilityCooldown(whichUnit, abilId, level) end

--- 'Unit - Ability Cooldown Remaining'.
--- <br> "Ability Cooldown Remaining of `Unit` for ability `Value`."
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilId integer
---@return number
function BlzGetUnitAbilityCooldownRemaining(whichUnit, abilId) end

--- 'Game - Reset Unit Ability Cooldown'. <br> "For Unit `Unit`, end cooldown of ability `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilCode integer
function BlzEndUnitAbilityCooldown(whichUnit, abilCode) end

--- 'Unit - Start Unit Ability Cooldown'.
--- <br> "For Unit `Unit`, start cooldown of ability `Value` over `Time` seconds."
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilCode integer
---@param cooldown number
function BlzStartUnitAbilityCooldown(whichUnit, abilCode, cooldown) end

--- 'Unit - Ability Mana Cost'. <br> "For `Unit`, Mana cost of `Value`, Level `Value`."
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilId integer
---@param level integer default: `0`, limits: `[0,-)`
---@return integer
function BlzGetUnitAbilityManaCost(whichUnit, abilId, level) end

--- 'Unit - Set Ability Mana Cost'.
--- <br> "For Unit `Unit`, Set mana cost of ability `Value`, Level: `Value` to `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilId integer
---@param level integer default: `0`, limits: `[0,-)`
---@param manaCost integer default: `100`, limits: `[0,-)`
function BlzSetUnitAbilityManaCost(whichUnit, abilId, level, manaCost) end

--- 'Unit - Position - Z'. <br> "Position - Z of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@return number
function BlzGetLocalUnitZ(whichUnit) end

---@param whichPlayer player default: ``
---@param techid integer default: ``
---@param levels integer default: ``
function BlzDecPlayerTechResearched(whichPlayer, techid, levels) end

--- 'Event Response - Set Damage of Unit Damaged Event'.
--- <br> "Set Damage of Unit Damaged Event to `Value`"
---@see EVENT_UNIT_DAMAGED
---@see EVENT_PLAYER_UNIT_DAMAGED
---@param damage number default: `0.0`
function BlzSetEventDamage(damage) end

--- 'Event Response - Damage Target'.
---@see EVENT_UNIT_DAMAGED
---@see EVENT_PLAYER_UNIT_DAMAGED
---@return unit
function BlzGetEventDamageTarget() end

--- 'Event Response - Damage Attack Type'.
---@see EVENT_UNIT_DAMAGED
---@see EVENT_PLAYER_UNIT_DAMAGED
---@return attackType
function BlzGetEventAttackType() end

--- 'Event Response - Damage Type'.
---@see EVENT_UNIT_DAMAGED
---@see EVENT_PLAYER_UNIT_DAMAGED
---@return damageType
function BlzGetEventDamageType() end

--- 'Event Response - Damage Weapon Type'.
---@see EVENT_UNIT_DAMAGED
---@see EVENT_PLAYER_UNIT_DAMAGED
---@return weaponType
function BlzGetEventWeaponType() end

--- 'Event Response - Set Attack Type of Unit Damaged Event'.
--- <br> "Set Attack Type of Unit Damaged Event to `Value`"
---@see EVENT_UNIT_DAMAGED
---@see EVENT_PLAYER_UNIT_DAMAGED
---@param attackType attackType
---@return boolean
function BlzSetEventAttackType(attackType) end

--- 'Event Response - Set Damage Type of Unit Damaged Event'.
--- <br> "Set Damage Type of Unit Damaged Event to `Value`"
---@see EVENT_UNIT_DAMAGED
---@see EVENT_PLAYER_UNIT_DAMAGED
---@param damageType damageType
---@return boolean
function BlzSetEventDamageType(damageType) end

--- 'Event Response - Set Weapon Type of Unit Damaged Event'.
--- <br> "Set Weapon Type of Unit Damaged Event to `Value`"
---@see EVENT_UNIT_DAMAGED
---@see EVENT_PLAYER_UNIT_DAMAGED
---@param weaponType weaponType
---@return boolean
function BlzSetEventWeaponType(weaponType) end

--- 'Event Response - Is Damage From Normal Attack'.
---@see EVENT_UNIT_DAMAGED
---@see EVENT_PLAYER_UNIT_DAMAGED
---@return boolean
function BlzGetEventIsAttack() end

---@param dataType integer default: ``
---@param whichPlayer player default: ``
---@param param1 string default: ``
---@param param2 string default: ``
---@param param3 boolean default: ``
---@param param4 integer default: ``
---@param param5 integer default: ``
---@param param6 integer default: ``
---@return integer
function RequestExtraIntegerData(dataType, whichPlayer, param1, param2, param3, param4, param5, param6) end

---@param dataType integer default: ``
---@param whichPlayer player default: ``
---@param param1 string default: ``
---@param param2 string default: ``
---@param param3 boolean default: ``
---@param param4 integer default: ``
---@param param5 integer default: ``
---@param param6 integer default: ``
---@return boolean
function RequestExtraBooleanData(dataType, whichPlayer, param1, param2, param3, param4, param5, param6) end

---@param dataType integer default: ``
---@param whichPlayer player default: ``
---@param param1 string default: ``
---@param param2 string default: ``
---@param param3 boolean default: ``
---@param param4 integer default: ``
---@param param5 integer default: ``
---@param param6 integer default: ``
---@return string
function RequestExtraStringData(dataType, whichPlayer, param1, param2, param3, param4, param5, param6) end

---@param dataType integer default: ``
---@param whichPlayer player default: ``
---@param param1 string default: ``
---@param param2 string default: ``
---@param param3 boolean default: ``
---@param param4 integer default: ``
---@param param5 integer default: ``
---@param param6 integer default: ``
---@return number
function RequestExtraRealData(dataType, whichPlayer, param1, param2, param3, param4, param5, param6) end

-- Add this function to follow the style of GetUnitX and GetUnitY, it has the same result as BlzGetLocalUnitZ
---@param whichUnit unit default: ``
---@return number
function BlzGetUnitZ(whichUnit) end

--- 'Selection - Enable Selections'. <br> "Enable Selection: `Enable`, Enable Selection Circle: `Enable`."
---@see BlzIsSelectionEnabled
---@param enableSelection boolean default: `true`
---@param enableSelectionCircle boolean default: `true`
function BlzEnableSelections(enableSelection, enableSelectionCircle) end

--- 'Selection - Is Selection Enabled'.
---@see BlzEnableSelections
---@return boolean
function BlzIsSelectionEnabled() end

--- 'Selection - Is Selection Circle Enabled'.
---@see BlzEnableSelections
---@return boolean
function BlzIsSelectionCircleEnabled() end

--- 'Camera - Apply Camera Object (Timed with Ease in/out)'.
--- Camera will accelerate over the specified ease in time, and decelerate
--- over the specified ease out time, smooth factor is the ratio between
--- the Primary coefficient and quadratic coefficient in the velocity equation
--- <br> "`Apply Method` `Camera Object` for `Player` over `Time` seconds
--- with ease in time: `Ease In Time` seconds, ease out time: `Ease Out Time` seconds, and smooth factor: `Smooth Factor`"
---@param whichSetup camerasetup
---@param doPan boolean default: `true`
---@param forcedDuration number default: `0`, limits: `[0,-)`
---@param easeInDuration number default: `0`, limits: `[0,-)`
---@param easeOutDuration number default: `0`, limits: `[0,-)`
---@param smoothFactor number default: `0`, limits: `[-1,-)`
function BlzCameraSetupApplyForceDurationSmooth(whichSetup, doPan, forcedDuration, easeInDuration, easeOutDuration,
                        smoothFactor)
  DoNothing()
end

--- 'Cinematic - Enable Target Indicator'. Target Indicator is normally used in
--- cinematic conversation as blinking circles to indicate who's speaking now.
--- <br> "Enable Target Indicator: `Enable`"
---@see BlzIsTargetIndicatorEnabled
---@param enable boolean default: `false`
function BlzEnableTargetIndicator(enable) end

--- 'Cinematic - Target Indicator Is Enabled'. Target Indicator is normally used
--- in cinematic conversation as blinking circles to indicate who's speaking now
---@see BlzEnableTargetIndicator
---@return boolean
function BlzIsTargetIndicatorEnabled() end

--- 'Visibility - Show Terrain'. <br> "Show Terrain: `Value`"
---@param show boolean default: `true`
function BlzShowTerrain(show) end

--- 'Visibility - Show Sky Box'. <br> "Show Sky Box: `Value`"
---@param show boolean default: `true`
function BlzShowSkyBox(show) end

--- 'Game - Start Recording'. <br> "Start Recording with FPS: `Value`"
---@param fps integer default: `30`
function BlzStartRecording(fps) end

--- 'Game - End Recording'. <br> "End Recording"
---@see BlzStartRecording
function BlzEndRecording() end

--- 'Unit - Change Team Glow Visibility'. Show/Hide Unit Team Glow
--- <br> "Change Team Glow Visibility of `Unit` to `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param show boolean default: `false`
function BlzShowUnitTeamGlow(whichUnit, show) end

---@param frameType originFrameType default: ``
---@param index integer default: ``
---@return framehandle
function BlzGetOriginFrame(frameType, index) end

---@param enable boolean default: ``
function BlzEnableUIAutoPosition(enable) end

---@param enable boolean default: ``
function BlzHideOriginFrames(enable) end

---@param a integer default: ``
---@param r integer default: ``
---@param g integer default: ``
---@param b integer default: ``
---@return integer
function BlzConvertColor(a, r, g, b) end

---@param TOCFile string default: ``
---@return boolean
function BlzLoadTOCFile(TOCFile) end

---@param name string default: ``
---@param owner framehandle default: ``
---@param priority integer default: ``
---@param createContext integer default: ``
---@return framehandle
function BlzCreateFrame(name, owner, priority, createContext) end

---@param name string default: ``
---@param owner framehandle default: ``
---@param createContext integer default: ``
---@return framehandle
function BlzCreateSimpleFrame(name, owner, createContext) end

---@param typeName string default: ``
---@param name string default: ``
---@param owner framehandle default: ``
---@param inherits string default: ``
---@param createContext integer default: ``
---@return framehandle
function BlzCreateFrameByType(typeName, name, owner, inherits, createContext) end

---@param frame framehandle default: ``
function BlzDestroyFrame(frame) end

---@param frame framehandle default: ``
---@param point framePointType default: ``
---@param relative framehandle default: ``
---@param relativePoint framePointType default: ``
---@param x number default: ``
---@param y number default: ``
function BlzFrameSetPoint(frame, point, relative, relativePoint, x, y) end

---@param frame framehandle default: ``
---@param point framePointType default: ``
---@param x number default: ``
---@param y number default: ``
function BlzFrameSetAbsPoint(frame, point, x, y) end

---@param frame framehandle default: ``
function BlzFrameClearAllPoints(frame) end

---@param frame framehandle default: ``
---@param relative framehandle default: ``
function BlzFrameSetAllPoints(frame, relative) end

---@param frame framehandle default: ``
---@param visible boolean default: ``
function BlzFrameSetVisible(frame, visible) end

---@param frame framehandle default: ``
---@return boolean
function BlzFrameIsVisible(frame) end

---@param name string default: ``
---@param createContext integer default: ``
---@return framehandle
function BlzGetFrameByName(name, createContext) end

---@param frame framehandle default: ``
---@return string
function BlzFrameGetName(frame) end

---@param frame framehandle default: ``
function BlzFrameClick(frame) end

---@param frame framehandle default: ``
---@param text string default: ``
function BlzFrameSetText(frame, text) end

---@param frame framehandle default: ``
---@return string
function BlzFrameGetText(frame) end

---@param frame framehandle default: ``
---@param text string default: ``
function BlzFrameAddText(frame, text) end

---@param frame framehandle default: ``
---@param size integer default: ``
function BlzFrameSetTextSizeLimit(frame, size) end

---@param frame framehandle default: ``
---@return integer
function BlzFrameGetTextSizeLimit(frame) end

---@param frame framehandle default: ``
---@param color integer default: ``
function BlzFrameSetTextColor(frame, color) end

---@param frame framehandle default: ``
---@param flag boolean default: ``
function BlzFrameSetFocus(frame, flag) end

---@param frame framehandle default: ``
---@param modelFile string default: ``
---@param cameraIndex integer default: ``
function BlzFrameSetModel(frame, modelFile, cameraIndex) end

---@param frame framehandle default: ``
---@param enabled boolean default: ``
function BlzFrameSetEnable(frame, enabled) end

---@param frame framehandle default: ``
---@return boolean
function BlzFrameGetEnable(frame) end

---@param frame framehandle default: ``
---@param alpha integer default: ``
function BlzFrameSetAlpha(frame, alpha) end

---@param frame framehandle default: ``
---@return integer
function BlzFrameGetAlpha(frame) end

---@param frame framehandle default: ``
---@param primaryProp integer default: ``
---@param flags integer default: ``
function BlzFrameSetSpriteAnimate(frame, primaryProp, flags) end

---@param frame framehandle default: ``
---@param texFile string default: ``
---@param flag integer default: ``
---@param blend boolean default: ``
function BlzFrameSetTexture(frame, texFile, flag, blend) end

---@param frame framehandle default: ``
---@param scale number default: ``
function BlzFrameSetScale(frame, scale) end

---@param frame framehandle default: ``
---@param tooltip framehandle default: ``
function BlzFrameSetTooltip(frame, tooltip) end

---@param frame framehandle default: ``
---@param enable boolean default: ``
function BlzFrameCageMouse(frame, enable) end

---@param frame framehandle default: ``
---@param value number default: ``
function BlzFrameSetValue(frame, value) end

---@param frame framehandle default: ``
---@return number
function BlzFrameGetValue(frame) end

---@param frame framehandle default: ``
---@param minValue number default: ``
---@param maxValue number default: ``
function BlzFrameSetMinMaxValue(frame, minValue, maxValue) end

---@param frame framehandle default: ``
---@param stepSize number default: ``
function BlzFrameSetStepSize(frame, stepSize) end

---@param frame framehandle default: ``
---@param width number default: ``
---@param height number default: ``
function BlzFrameSetSize(frame, width, height) end

---@param frame framehandle default: ``
---@param color integer default: ``
function BlzFrameSetVertexColor(frame, color) end

---@param frame framehandle default: ``
---@param level integer default: ``
function BlzFrameSetLevel(frame, level) end

---@param frame framehandle default: ``
---@param parent framehandle default: ``
function BlzFrameSetParent(frame, parent) end

---@param frame framehandle default: ``
---@return framehandle
function BlzFrameGetParent(frame) end

---@param frame framehandle default: ``
---@return number
function BlzFrameGetHeight(frame) end

---@param frame framehandle default: ``
---@return number
function BlzFrameGetWidth(frame) end

---@param frame framehandle default: ``
---@param fileName string default: ``
---@param height number default: ``
---@param flags integer default: ``
function BlzFrameSetFont(frame, fileName, height, flags) end

---@param frame framehandle default: ``
---@param vert textAlignType default: ``
---@param horz textAlignType default: ``
function BlzFrameSetTextAlignment(frame, vert, horz) end

---@param frame framehandle default: ``
---@return integer
function BlzFrameGetChildrenCount(frame) end

---@param frame framehandle default: ``
---@param index integer default: ``
---@return framehandle
function BlzFrameGetChild(frame, index) end

---@param whichTrigger trigger default: ``
---@param frame framehandle default: ``
---@param eventId frameeventtype default: ``
---@return event
function BlzTriggerRegisterFrameEvent(whichTrigger, frame, eventId) end

---@return framehandle
function BlzGetTriggerFrame() end

---@return frameeventtype
function BlzGetTriggerFrameEvent() end

---@return number
function BlzGetTriggerFrameValue() end

---@return string
function BlzGetTriggerFrameText() end

---@param whichTrigger trigger default: ``
---@param whichPlayer player default: ``
---@param prefix string default: ``
---@param fromServer boolean default: ``
---@return event
function BlzTriggerRegisterPlayerSyncEvent(whichTrigger, whichPlayer, prefix, fromServer) end

---@param prefix string default: ``
---@param data string default: ``
---@return boolean
function BlzSendSyncData(prefix, data) end

---@return string
function BlzGetTriggerSyncPrefix() end

---@return string
function BlzGetTriggerSyncData() end

---@param whichTrigger trigger default: ``
---@param whichPlayer player default: ``
---@param key osKeyType default: ``
---@param metaKey integer default: ``
---@param keyDown boolean default: ``
---@return event
function BlzTriggerRegisterPlayerKeyEvent(whichTrigger, whichPlayer, key, metaKey, keyDown) end

---@return osKeyType
function BlzGetTriggerPlayerKey() end

---@return integer
function BlzGetTriggerPlayerMetaKey() end

---@return boolean
function BlzGetTriggerPlayerIsKeyDown() end

---@param enable boolean default: ``
function BlzEnableCursor(enable) end

---@param x integer default: ``
---@param y integer default: ``
function BlzSetMousePos(x, y) end

---@return integer
function BlzGetLocalClientWidth() end

---@return integer
function BlzGetLocalClientHeight() end

---@return boolean
function BlzIsLocalClientActive() end

---@return unit
function BlzGetMouseFocusUnit() end

---@param texFile string default: ``
---@return boolean
function BlzChangeMinimapTerrainTex(texFile) end

---@return string
function BlzGetLocale() end

---@param whichEffect effect default: ``
---@return number
function BlzGetSpecialEffectScale(whichEffect) end

---@param whichEffect effect default: ``
---@param x number default: ``
---@param y number default: ``
---@param z number default: ``
function BlzSetSpecialEffectMatrixScale(whichEffect, x, y, z) end

---@param whichEffect effect default: ``
function BlzResetSpecialEffectMatrix(whichEffect) end

--- 'Unit - Get Unit Ability'. <br> "Unit: `Unit`'s Ability with Ability Code: `AbilityCode`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param abilId integer default: ``
---@return ability
function BlzGetUnitAbility(whichUnit, abilId) end

---@param whichUnit unit default: `GetTriggerUnit()`
---@param index integer default: ``
---@return ability
function BlzGetUnitAbilityByIndex(whichUnit, index) end

---@param whichAbility ability default: ``
---@return integer
function BlzGetAbilityId(whichAbility) end

---@param whichPlayer player default: ``
---@param recipient integer default: ``
---@param message string default: ``
function BlzDisplayChatMessage(whichPlayer, recipient, message) end

---@param whichUnit unit default: `GetTriggerUnit()`
---@param flag boolean default: ``
function BlzPauseUnitEx(whichUnit, flag) end

--- 'Unit - Make Unit Face Angle Immediately'. <br> "Make `Unit` face `Angle`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param facingAngle number default: `GetUnitFacing()`
function BlzSetUnitFacingEx(whichUnit, facingAngle) end

--- 'Game - Create Ability Button Effect'.
--- <br> "Create Ability Button Effect for `Ability` and `OrderID`"
---@param abilityId integer
---@param order string
---@return commandbuttoneffect
function CreateCommandButtonEffect(abilityId, order) end

--- 'Game - Create Upgrade Button Effect'. <br> "Create Upgrade Button Effect for `Upgrade`"
---@param whichUprgade integer default: ``
---@return commandbuttoneffect
function CreateUpgradeCommandButtonEffect(whichUprgade) end

--- 'Game - Create Learn Button Effect'. <br> "Create Learn Button Effect for `skill`"
---@param abilityId integer
---@return commandbuttoneffect
function CreateLearnCommandButtonEffect(abilityId) end

--- 'Game - Destroy Button Effect'. <br> "Destroy Button Effect `button effect`"
---@param whichEffect commandbuttoneffect
function DestroyCommandButtonEffect(whichEffect) end

-- Bit Operations

--- 'Math - Bit Or'. Bit Or Operation (x | y)
---@param x integer default: `0`
---@param y integer default: `0`
---@return integer
function BlzBitOr(x, y) end

--- 'Math - Bit And'. Bit And Operation (x & y)
---@param x integer default: `0`
---@param y integer default: `0`
---@return integer
function BlzBitAnd(x, y) end

--- 'Math - Bit Xor'. Bit Xor Operation (x ^ y)
---@param x integer default: `0`
---@param y integer default: `0`
---@return integer
function BlzBitXor(x, y) end

-- Intanced Object Operations
-- Ability

--- 'Ability - Ability Boolean Field'. <br> "Ability: `Ability`'s Boolean Field: `BooleanField`"
---@param whichAbility ability
---@param whichField abilitybooleanfield
---@return boolean is_successful
function BlzGetAbilityBooleanField(whichAbility, whichField) end

--- 'Ability - Ability Integer Field'. <br> "Ability: `Ability`'s Integer Field: `IntegerField`"
---@param whichAbility ability
---@param whichField abilityintegerfield
---@return integer
function BlzGetAbilityIntegerField(whichAbility, whichField) end

--- 'Ability - Ability Real Field'. <br> "Ability: `Ability`'s Real Field: `RealField`"
---@param whichAbility ability
---@param whichField abilityrealfield
---@return number
function BlzGetAbilityRealField(whichAbility, whichField) end

--- 'Ability - Ability String Field'. <br> "Ability: `Ability`'s String Field: `StringField`"
---@param whichAbility ability
---@param whichField abilitystringfield
---@return string
function BlzGetAbilityStringField(whichAbility, whichField) end

--- 'Ability - Ability Boolean Level Field'.
--- <br> "Ability: `Ability`'s Boolean Level Field `BooleanLevelField`, of Level: `Level`"
---@param whichAbility ability
---@param whichField abilityBooleanLevelField
---@param level integer default: `0`, limits: `[0,-)`
---@return boolean
function BlzGetAbilityBooleanLevelField(whichAbility, whichField, level) end

--- 'Ability - Ability Integer Level Field'.
--- <br> "Ability: `Ability`'s Integer Level Field `IntegerLevelField`, of Level: `Level`"
---@param whichAbility ability
---@param whichField abilityIntegerLevelField
---@param level integer default: `0`, limits: `[0,-)`
---@return integer
function BlzGetAbilityIntegerLevelField(whichAbility, whichField, level) end

--- 'Ability - Ability Real Level Field'.
--- <br> "Ability: `Ability`'s Real Level Field `RealLevelField`, of Level: `Level`"
---@param whichAbility ability
---@param whichField abilityRealLevelField
---@param level integer default: `0`, limits: `[0,-)`
---@return number
function BlzGetAbilityRealLevelField(whichAbility, whichField, level) end

--- 'Ability - Ability String Level Field'.
--- <br> "Ability: `Ability`'s String Level Field `StringLevelField`, of Level: `Level`"
---@param whichAbility ability
---@param whichField abilityStringLevelField
---@param level integer default: `0`, limits: `[0,-)`
---@return string
function BlzGetAbilityStringLevelField(whichAbility, whichField, level) end

--- 'Ability - Ability Boolean Level Array Field'.
--- <br> "Ability: `Ability`'s Boolean Level Array Field: `BooleanLevelArrayField` of Level: `Level` and Index: `Index`"
---@param whichAbility ability
---@param whichField abilityBooleanLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@return boolean
function BlzGetAbilityBooleanLevelArrayField(whichAbility, whichField, level, index) end

--- 'Ability - Ability Integer Level Array Field'.
--- <br> "Ability: `Ability`'s Integer Level Array Field: `IntegerLevelArrayField` of Level: `Level` and Index: `Index`"
---@param whichAbility ability
---@param whichField abilityIntegerLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@return integer
function BlzGetAbilityIntegerLevelArrayField(whichAbility, whichField, level, index) end

--- 'Ability - Ability Real Level Array Field'.
--- <br> "Ability: `Ability`'s Real Level Array Field: `RealLevelArrayField` of Level: `Level` and Index: `Index`"
---@param whichAbility ability
---@param whichField abilityRealLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@return number
function BlzGetAbilityRealLevelArrayField(whichAbility, whichField, level, index) end

--- 'Ability - Ability String Level Array Field'.
--- <br> "Ability: `Ability`'s String Level Array Field: `StringLevelArrayField` of Level: `Level` and Index: `Index`"
---@param whichAbility ability
---@param whichField abilityStringLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@return string
function BlzGetAbilityStringLevelArrayField(whichAbility, whichField, level, index) end

--- 'Ability - Set Ability Boolean Field'.
--- <br> "Set Ability: `Ability`'s Boolean Field: `BooleanField` to `Value`"
---@param whichAbility ability
---@param whichField abilitybooleanfield
---@param value boolean default: `true`
---@return boolean is_successful
function BlzSetAbilityBooleanField(whichAbility, whichField, value) end

--- 'Ability - Set Ability Integer Field'.
--- <br> "Set Ability: `Ability`'s Integer Field: `IntegerField` to `Value`"
---@param whichAbility ability
---@param whichField abilityintegerfield
---@param value integer default: `0`
---@return boolean is_successful
function BlzSetAbilityIntegerField(whichAbility, whichField, value) end

--- 'Ability - Set Ability Real Field'.
--- <br> "Set Ability: `Ability`'s Real Field: `RealField` to `Value`"
---@param whichAbility ability
---@param whichField abilityrealfield
---@param value number default: `0`
---@return boolean is_successful
function BlzSetAbilityRealField(whichAbility, whichField, value) end

--- 'Ability - Set Ability String Field'.
--- <br> "Set Ability: `Ability`'s String Field: `StringField` to `Value`"
---@param whichAbility ability
---@param whichField abilitystringfield
---@param value string
---@return boolean is_successful
function BlzSetAbilityStringField(whichAbility, whichField, value) end

--- 'Ability - Set Ability Boolean Level Field'.
--- <br> "Set Ability: `Ability`'s Boolean Level Field: `BooleanLevelField` of Level: `Level` to `Value`"
---@param whichAbility ability
---@param whichField abilityBooleanLevelField
---@param level integer default: `0`, limits: `[0,-)`
---@param value boolean default: `true`
---@return boolean is_successful
function BlzSetAbilityBooleanLevelField(whichAbility, whichField, level, value) end

--- 'Ability - Set Ability Integer Level Field'.
--- <br> "Set Ability: `Ability`'s Integer Level Field: `IntegerLevelField` of Level: `Level` to `Value`"
---@param whichAbility ability
---@param whichField abilityIntegerLevelField
---@param level integer default: `0`, limits: `[0,-)`
---@param value integer default: `50`, limits: `[0,-)`
---@return boolean is_successful
function BlzSetAbilityIntegerLevelField(whichAbility, whichField, level, value) end

--- 'Ability - Set Ability Real Level Field'.
--- <br> "Set Ability: `Ability`'s Real Level Field: `RealLevelField` of Level: `Level` to `Value`"
---@param whichAbility ability
---@param whichField abilityRealLevelField
---@param level integer default: `0`, limits: `[0,-)`
---@param value number default: `10`, limits: `[0,-)`
---@return boolean is_successful
function BlzSetAbilityRealLevelField(whichAbility, whichField, level, value) end

--- 'Ability - Set Ability String Level Field'.
--- <br> "Set Ability: `Ability`'s String Level Field: `StringLevelField` of Level: `Level` to `Value`"
---@param whichAbility ability
---@param whichField abilityStringLevelField
---@param level integer default: `0`, limits: `[0,-)`
---@param value string
---@return boolean is_successful
function BlzSetAbilityStringLevelField(whichAbility, whichField, level, value) end

--- 'Ability - Set Ability Boolean Level Array Field'.
--- <br> "Set Ability: `Ability`'s Boolean Level Array Field: `BooleanLevelArrayField` of Level: `Level` and Index: `Index` to `Value`"
---@param whichAbility ability
---@param whichField abilityBooleanLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@param value boolean default: `true`
---@return boolean is_successful
function BlzSetAbilityBooleanLevelArrayField(whichAbility, whichField, level, index, value) end

--- 'Ability - Set Ability Integer Level Array Field'.
--- <br> "Set Ability: `Ability`'s Integer Level Array Field: `IntegerLevelArrayField` of Level: `Level` and Index: `Index` to `Value`"
---@param whichAbility ability
---@param whichField abilityIntegerLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@param value integer default: `'Brej'`
---@return boolean is_successful
function BlzSetAbilityIntegerLevelArrayField(whichAbility, whichField, level, index, value) end

--- 'Ability - Set Ability Real Level Array Field'.
--- <br> "Set Ability: `Ability`'s Real Level Array Field: `RealLevelArrayField` of Level: `Level` and Index: `Index` to `Value`"
---@param whichAbility ability
---@param whichField abilityRealLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@param value number default: `0`
---@return boolean is_successful
function BlzSetAbilityRealLevelArrayField(whichAbility, whichField, level, index, value) end

--- 'Ability - Set Ability String Level Array Field'.
--- <br> "Set Ability: `Ability`'s String Level Array Field: `StringLevelArrayField` of Level: `Level` and Index: `Index` to `Value`"
---@param whichAbility ability
---@param whichField abilityStringLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param index integer default: `0`, limits: `[0,-)`
---@param value string default: ``
---@return boolean is_successful
function BlzSetAbilityStringLevelArrayField(whichAbility, whichField, level, index, value) end

--- 'Ability - Ability Boolean Level Array Field - Add Element'.
--- <br> "For Ability: `Ability`'s Boolean Level Array Field: `BooleanLevelArrayField` of Level: `Level`, Add Value: `Value`"
---@param whichAbility ability
---@param whichField abilityBooleanLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param value boolean default: `true`
---@return boolean is_successful
function BlzAddAbilityBooleanLevelArrayField(whichAbility, whichField, level, value) end

--- 'Ability - Ability Integer Level Array Field - Add Element'.
--- <br> "For Ability: `Ability`'s Integer Level Array Field: `IntegerLevelArrayField` of Level: `Level`, Add Value: `Value`"
---@param whichAbility ability
---@param whichField abilityIntegerLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param value integer default: `0`
---@return boolean is_successful
function BlzAddAbilityIntegerLevelArrayField(whichAbility, whichField, level, value) end

--- 'Ability - Ability Real Level Array Field - Add Element'.
--- <br> "For Ability: `Ability`'s Real Level Array Field: `RealLevelArrayField` of Level: `Level`, Add Value: `Value`"
---@param whichAbility ability
---@param whichField abilityRealLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param value number default: `0`
---@return boolean is_successful
function BlzAddAbilityRealLevelArrayField(whichAbility, whichField, level, value) end

--- 'Ability - Ability String Level Array Field - Add Element'.
--- <br> "For Ability: `Ability`'s String Level Array Field: `StringLevelArrayField` of Level: `Level`, Add Value: `Value`"
---@param whichAbility ability
---@param whichField abilityStringLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param value string
---@return boolean is_successful
function BlzAddAbilityStringLevelArrayField(whichAbility, whichField, level, value) end

--- 'Ability - Ability Boolean Level Array Field - Remove Element'.
--- <br> "For Ability: `Ability`'s Boolean Level Array Field: `BooleanLevelArrayField` of Level: `Level`, Remove Value: `Value`"
---@param whichAbility ability
---@param whichField abilityBooleanLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param value boolean default: `true`
---@return boolean is_successful
function BlzRemoveAbilityBooleanLevelArrayField(whichAbility, whichField, level, value) end

--- 'Ability - Ability Integer Level Array Field - Remove Element'.
--- <br> "For Ability: `Ability`'s Integer Level Array Field: `IntegerLevelArrayField` of Level: `Level`, Remove Value: `Value`"
---@param whichAbility ability
---@param whichField abilityIntegerLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param value integer default: ``
---@return boolean is_successful
function BlzRemoveAbilityIntegerLevelArrayField(whichAbility, whichField, level, value) end

--- 'Ability - Ability Real Level Array Field - Remove Element'.
--- <br> "For Ability: `Ability`'s Real Level Array Field: `RealLevelArrayField` of Level: `Level`, Remove Value: `Value`"
---@param whichAbility ability
---@param whichField abilityRealLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param value number default: `0`
---@return boolean is_successful
function BlzRemoveAbilityRealLevelArrayField(whichAbility, whichField, level, value) end

--- 'Ability - Ability String Level Array Field - Remove Element'.
--- <br> "For Ability: `Ability`'s String Level Array Field: `StringLevelArrayField` of Level: `Level`, Remove Value: `Value`"
---@param whichAbility ability
---@param whichField abilityStringLevelArrayField
---@param level integer default: `0`, limits: `[0,-)`
---@param value string
---@return boolean is_successful
function BlzRemoveAbilityStringLevelArrayField(whichAbility, whichField, level, value) end

-- Item

--- 'Item - Get Item Ability By Index'. <br> "Item: `Item`'s Ability at index: `Index`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param index integer default: `0`, limits: `[0,-)`
---@return ability
function BlzGetItemAbilityByIndex(whichItem, index) end

--- 'Item - Get Item Ability'. <br> "Item: `Item`'s Ability with Ability Code: `AbilityCode`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param abilCode integer
---@return ability
function BlzGetItemAbility(whichItem, abilCode) end

--- 'Item - Item Add Ability'. <br> "For Item: `Item`, Add Ability: `AbilityCode`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param abilCode integer
---@return boolean is_successful
function BlzItemAddAbility(whichItem, abilCode) end

--- 'Item - Get Item Boolean Field'. <br> "Item: `Item`'s Boolean Field: `BooleanField`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itembooleanfield
---@return boolean
function BlzGetItemBooleanField(whichItem, whichField) end

--- 'Item - Get Item Integer Field'. <br> "Item: `Item`'s Integer Field: `IntegerField`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itemintegerfield
---@return integer
function BlzGetItemIntegerField(whichItem, whichField) end

--- 'Item - Get Item Real Field'. <br> "Item: `Item`'s Real Field: `RealField`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itemrealfield
---@return number
function BlzGetItemRealField(whichItem, whichField) end

--- 'Item - Get Item String Field'. <br> "Item: `Item`'s String Field: `StringField`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itemstringfield
---@return string
function BlzGetItemStringField(whichItem, whichField) end

--- 'Item - Set Item Boolean Field'.
--- <br> "Set Item: `Item`'s Boolean Field: `BooleanField` to Value: `Value`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itembooleanfield
---@param value boolean default: `true`
---@return boolean is_successful
function BlzSetItemBooleanField(whichItem, whichField, value) end

--- 'Item - Set Item Integer Field'.
--- <br> "Set Item: `Item`'s Integer Field: `IntegerField` to Value: `Value`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itemintegerfield
---@param value integer default: `1`
---@return boolean is_successful
function BlzSetItemIntegerField(whichItem, whichField, value) end

--- 'Item - Set Item Real Field'. <br> "Set Item: `Item`'s Real Field: `RealField` to Value: `Value`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param value number
---@param whichField itemrealfield default: `100`
---@return boolean is_successful
function BlzSetItemRealField(whichItem, whichField, value) end

--- 'Item - Set Item String Field'.
--- <br> "Set Item: `Item`'s String Field: `StringField` to Value: `Value`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param whichField itemstringfield
---@param value string
---@return boolean is_successful
function BlzSetItemStringField(whichItem, whichField, value) end

--- 'Item - Item Remove Ability'. <br> "For Item: `Item`, Remove Ability: `AbilityCode`"
---@param whichItem item default: `GetLastCreatedItem()`
---@param abilCode integer
---@return boolean is_successful
function BlzItemRemoveAbility(whichItem, abilCode) end

-- Unit

--- 'Unit - Get Unit Boolean Field'. <br> "Unit: `Unit`'s Boolean Field: `BooleanField`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitBooleanField
---@return boolean is_successful
function BlzGetUnitBooleanField(whichUnit, whichField) end

--- 'Unit - Get Unit Integer Field'. <br> "Unit: `Unit`'s Integer Field: `IntegerField`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitIntegerField
---@return integer
function BlzGetUnitIntegerField(whichUnit, whichField) end

--- 'Unit - Get Unit Real Field'. <br> "Unit: `Unit`'s Real Field: `RealField`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitRealField
---@return number
function BlzGetUnitRealField(whichUnit, whichField) end

--- 'Unit - Get Unit String Field'. <br> "Unit: `Unit`'s String Field: `StringField`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitStringField
---@return string
function BlzGetUnitStringField(whichUnit, whichField) end

--- 'Unit - Set Unit Boolean Field'.
--- <br> "Set Unit: `Unit`'s Boolean Field: `BooleanField` to Value: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitBooleanField
---@param value boolean default: `true`
---@return boolean is_successful
function BlzSetUnitBooleanField(whichUnit, whichField, value) end

--- 'Unit - Set Unit Integer Field'.
--- <br> "Set Unit: `Unit`'s Integer Field: `IntegerField` to Value: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitIntegerField
---@param value integer default: `1`
---@return boolean is_successful
function BlzSetUnitIntegerField(whichUnit, whichField, value) end

--- 'Unit - Set Unit Real Field'. <br> "Set Unit: `Unit`'s Real Field: `RealField` to Value: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitRealField
---@param value number default: `300`
---@return boolean is_successful
function BlzSetUnitRealField(whichUnit, whichField, value) end

--- 'Unit - Set Unit String Field'.
--- <br> "Set Unit: `Unit`'s String Field: `StringField` to Value: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitStringField
---@param value string
---@return boolean is_successful
function BlzSetUnitStringField(whichUnit, whichField, value) end

-- Unit Weapon

--- 'Unit - Get Unit Weapon Boolean Field'.
--- <br> "Unit: `Unit`'s Weapon Boolean Field: `BooleanField` at Index:`Index`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitWeaponBooleanField
---@param index integer default: `0`
---@return boolean is_successful
function BlzGetUnitWeaponBooleanField(whichUnit, whichField, index) end

--- 'Unit - Get Unit Weapon Integer Field'.
--- <br> "Unit: `Unit`'s Weapon Integer Field: `IntegerField` at Index:`Index`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitWeaponIntegerField
---@param index integer default: `0`
---@return integer
function BlzGetUnitWeaponIntegerField(whichUnit, whichField, index) end

--- 'Unit - Get Unit Weapon Real Field'.
--- <br> "Unit: `Unit`'s Weapon Real Field: `RealField` at Index:`Index`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitWeaponRealField
---@param index integer default: `0`
---@return number
function BlzGetUnitWeaponRealField(whichUnit, whichField, index) end

--- 'Unit - Get Unit Weapon String Field'.
--- <br> "Unit: `Unit`'s Weapon String Field: `StringField` at Index:`Index`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitWeaponStringField
---@param index integer default: `0`
---@return string
function BlzGetUnitWeaponStringField(whichUnit, whichField, index) end

--- 'Unit - Set Unit Weapon Boolean Field'.
--- <br> "Set Unit: `Unit`'s Weapon Boolean Field: `BooleanField` at Index:`Index` to Value: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitWeaponBooleanField
---@param index integer default: `0`
---@param value boolean default: `true`
---@return boolean is_successful
function BlzSetUnitWeaponBooleanField(whichUnit, whichField, index, value) end

--- 'Unit - Set Unit Weapon Integer Field'.
--- <br> "Set Unit: `Unit`'s Weapon Integer Field: `IntegerField` at Index:`Index` to Value: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitWeaponIntegerField
---@param index integer default: `0`
---@param value integer default: `1`
---@return boolean is_successful
function BlzSetUnitWeaponIntegerField(whichUnit, whichField, index, value) end

--- 'Unit - Set Unit Weapon Real Field'.
--- <br> "Set Unit: `Unit`'s Weapon Real Field: `RealField` at Index:`Index` to Value: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitWeaponRealField
---@param index integer default: `0`
---@param value number default: `300`
---@return boolean is_successful
function BlzSetUnitWeaponRealField(whichUnit, whichField, index, value) end

--- 'Unit - Set Unit Weapon String Field'.
--- <br> "Set Unit: `Unit`'s Weapon String Field: `StringField` at Index:`Index` to Value: `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param whichField unitWeaponStringField
---@param index integer default: `0`
---@param value string
---@return boolean is_successful
function BlzSetUnitWeaponStringField(whichUnit, whichField, index, value) end

-- Skin

--- 'Unit - Skin'. <br> "Skin ID of `Unit`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@return integer
function BlzGetUnitSkin(whichUnit) end

--- 'Item - Skin'. <br> "Skin ID of `Item`"
---@param whichItem item default: `GetLastCreatedItem()`
---@return integer
function BlzGetItemSkin(whichItem) end

-- native BlzGetDestructableSkin             takes destructable whichDestructable returns integer

--- 'Unit - Set Unit Skin'. <br> "Set Unit Skin of `Unit` to `Value`"
---@param whichUnit unit default: `GetTriggerUnit()`
---@param skinId integer default: `FourCC 'Hamg'`
function BlzSetUnitSkin(whichUnit, skinId) end

--- 'Item - Set Item Skin'. <br> "Set Item Skin of `Item` to `Value`"
---@param whichItem item default: `GetTriggerUnit()`
---@param skinId integer default: `FourCC 'tdx2'`
function BlzSetItemSkin(whichItem, skinId) end

-- native BlzSetDestructableSkin             takes destructable whichDestructable, integer skinId returns nothing
---@param itemid integer default: ``
---@param x number default: ``
---@param y number default: ``
---@param skinId integer default: ``
---@return item
function BlzCreateItemWithSkin(itemid, x, y, skinId) end

---@param id player default: ``
---@param unitid integer default: ``
---@param x number default: ``
---@param y number default: ``
---@param face number default: ``
---@param skinId integer default: ``
---@return unit
function BlzCreateUnitWithSkin(id, unitid, x, y, face, skinId) end

---@param objectid integer default: ``
---@param x number default: ``
---@param y number default: ``
---@param face number default: ``
---@param scale number default: ``
---@param variation integer default: ``
---@param skinId integer default: ``
---@return destructable
function BlzCreateDestructableWithSkin(objectid, x, y, face, scale, variation, skinId) end

---@param objectid integer default: ``
---@param x number default: ``
---@param y number default: ``
---@param z number default: ``
---@param face number default: ``
---@param scale number default: ``
---@param variation integer default: ``
---@param skinId integer default: ``
---@return destructable
function BlzCreateDestructableZWithSkin(objectid, x, y, z, face, scale, variation, skinId) end

---@param objectid integer default: ``
---@param x number default: ``
---@param y number default: ``
---@param face number default: ``
---@param scale number default: ``
---@param variation integer default: ``
---@param skinId integer default: ``
---@return destructable
function BlzCreateDeadDestructableWithSkin(objectid, x, y, face, scale, variation, skinId) end

---@param objectid integer default: ``
---@param x number default: ``
---@param y number default: ``
---@param z number default: ``
---@param face number default: ``
---@param scale number default: ``
---@param variation integer default: ``
---@param skinId integer default: ``
---@return destructable
function BlzCreateDeadDestructableZWithSkin(objectid, x, y, z, face, scale, variation, skinId) end

---@param whichPlayer player default: ``
---@return integer
function BlzGetPlayerTownHallCount(whichPlayer) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@return boolean
function BlzQueueImmediateOrderById(whichUnit, order) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function BlzQueuePointOrderById(whichUnit, order, x, y) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@param targetWidget widget default: ``
---@return boolean
function BlzQueueTargetOrderById(whichUnit, order, targetWidget) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@param x number default: ``
---@param y number default: ``
---@param instantTargetWidget widget default: ``
---@return boolean
function BlzQueueInstantPointOrderById(whichUnit, order, x, y, instantTargetWidget) end

---@param whichUnit unit default: ``
---@param order integer default: ``
---@param targetWidget widget default: ``
---@param instantTargetWidget widget default: ``
---@return boolean
function BlzQueueInstantTargetOrderById(whichUnit, order, targetWidget, instantTargetWidget) end

---@param whichPeon unit default: ``
---@param unitId integer default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function BlzQueueBuildOrderById(whichPeon, unitId, x, y) end

---@param forWhichPlayer player default: ``
---@param neutralStructure unit default: ``
---@param unitId integer default: ``
---@return boolean
function BlzQueueNeutralImmediateOrderById(forWhichPlayer, neutralStructure, unitId) end

---@param forWhichPlayer player default: ``
---@param neutralStructure unit default: ``
---@param unitId integer default: ``
---@param x number default: ``
---@param y number default: ``
---@return boolean
function BlzQueueNeutralPointOrderById(forWhichPlayer, neutralStructure, unitId, x, y) end

---@param forWhichPlayer player default: ``
---@param neutralStructure unit default: ``
---@param unitId integer default: ``
---@param target widget default: ``
---@return boolean
function BlzQueueNeutralTargetOrderById(forWhichPlayer, neutralStructure, unitId, target) end

-- returns the number of orders the unit currently has queued up
---@param whichUnit unit default: ``
---@return integer
function BlzGetUnitOrderCount(whichUnit) end

-- clears either all orders or only queued up orders
---@param whichUnit unit default: ``
---@param onlyQueued boolean default: ``
function BlzUnitClearOrders(whichUnit, onlyQueued) end

-- stops the current order and optionally clears the queue
---@param whichUnit unit default: ``
---@param clearQueue boolean default: ``
function BlzUnitForceStopOrder(whichUnit, clearQueue) end
