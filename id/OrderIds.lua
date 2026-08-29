OrderIds = {
	--- targeting a friendly or neutral unit, it's like smart, moving to the target, following, highlighting patrol, triggering effects like moon well healtargeting an enemy unit, it attacks the targettargeting a tree, it harvests it or moves to it (latter unlike 851971), eat tree or war club does not worktargeting a point, the unit moves to it while attacking enemies on the waytargeting an item on the ground, it will be issued even without inventory but does nothing
	['smart variant'] = 0xD0002, -- 851970
	--- associated with: Amov, Aatk, Aeat, Agra, Ambt, Asds
	--- Agra, Asds and Amdt as the target require movability
	smart = 0xD0003, -- 851971
	--- associated with: Amov, Aatk
	stop = 0xD0004, -- 851972
	stunned = 0xD0005, -- 851973
	--- is issued when guard position is recycled or when the unit is neutral hostile and it gets an expiration timer (non-exhaustive)
	['?'] = 0xD0006, -- 851974
	instant3 = 0xD0007, -- 851975
	cancel = 0xD0008, -- 851976
	--- can be issued to an altar targeting a hero reviving, but does not have an effect
	['some deprecated cancel?'] = 0xD0009, -- 851977
	--- can also be issued when the unit has other abilities that cause progress (unit training, research, sacrificing, reviving) but does not have an effect there
	['cancel structure/upgrade of structure'] = 0xD000A, -- 851978
	--- used by CUnit, maybe a signal
	['0xD000B'] = 0xD000B, -- 851979
	--- associated with: ARal
	setrally = 0xD000C, -- 851980
	--- makes the unit move within follow range of an item if it is not already in the range, but does not follow the item
	getitem = 0xD000D, -- 851981
	--- used, not sure for what, seems to be a signal
	['0xD000E'] = 0xD000E, -- 851982
	--- associated with: Aatk
	attack = 0xD000F, -- 851983
	--- associated with: Aatk
	attackground = 0xD0010, -- 851984
	--- associated with: Aatk
	attackonce = 0xD0011, -- 851985
	--- associated with: Amov
	move = 0xD0012, -- 851986
	--- is issued when the unit returned to its guard position, idle?
	instant2 = 0xD0013, -- 851987
	--- associated with: Amov
	AImove = 0xD0014, -- 851988
	--- associated with: Amov
	patrol = 0xD0016, -- 851990
	instant1 = 0xD0017, -- 851991
	--- associated with: Amov
	holdposition = 0xD0019, -- 851993
	--- associated with: ANbu?
	--- build (enter build menu)
	build = 0xD001A, -- 851994
	--- associated with: AHbu?
	--- humanbuild (enter build menu)
	humanbuild = 0xD001B, -- 851995
	--- associated with: AObu?
	--- orcbuild (enter build menu)
	orcbuild = 0xD001C, -- 851996
	--- associated with: AEbu?
	--- nightelfbuild (enter build menu)
	nightelfbuild = 0xD001D, -- 851997
	--- associated with: AUbu?
	--- undeadbuild (enter build menu)
	undeadbuild = 0xD001E, -- 851998
	--- resumebuild (enter build menu)
	resumebuild = 0xD001F, -- 851999
	skillmenu = 0xD0020, -- 852000
	dropitem = 0xD0021, -- 852001
	moveslot1 = 0xD0022, -- 852002
	moveslot2 = 0xD0023, -- 852003
	moveslot3 = 0xD0024, -- 852004
	moveslot4 = 0xD0025, -- 852005
	moveslot5 = 0xD0026, -- 852006
	moveslot6 = 0xD0027, -- 852007
	useslot1 = 0xD0028, -- 852008
	useslot2 = 0xD0029, -- 852009
	useslot3 = 0xD002A, -- 852010
	useslot4 = 0xD002B, -- 852011
	useslot5 = 0xD002C, -- 852012
	useslot6 = 0xD002D, -- 852013
	--- associated with: Adta
	--- no target, point target, target
	detectaoe = 0xD002F, -- 852015
	--- associated with: Apoi
	['poison attack'] = 0xD0030, -- 852016
	--- associated with: Ahar, Ahrl
	resumeharvesting = 0xD0031, -- 852017
	--- associated with: Awha, Aaha, Ahar, Ahrl
	harvest = 0xD0032, -- 852018
	--- associated with: Awha?, Ahrl?
	['instant4, harvestlumber?'] = 0xD0033, -- 852019
	--- associated with: Ahar, Ahrl
	returnresources = 0xD0034, -- 852020
	--- associated with: Awha, Aaha
	autoharvestgold = 0xD0035, -- 852021
	--- associated with: Awha
	autoharvestlumber = 0xD0036, -- 852022
	--- associated with: Andt
	neutraldetectaoe = 0xD0037, -- 852023
	--- associated with: Arep
	repair = 0xD0038, -- 852024
	--- associated with: Arep
	repairon = 0xD0039, -- 852025
	--- associated with: Arep
	repairoff = 0xD003A, -- 852026
	--- associated with: Arev
	['start revive unit 1 (altar)'] = 0xD003B, -- 852027
	--- associated with: Arev
	['start revive unit 2 (altar)'] = 0xD003C, -- 852028
	--- associated with: Arev
	['start revive unit 3 (altar)'] = 0xD003D, -- 852029
	--- associated with: Arev
	['start revive unit 4 (altar)'] = 0xD003E, -- 852030
	--- associated with: Arev
	['start revive unit 5 (altar)'] = 0xD003F, -- 852031
	--- associated with: Arev
	['start revive unit 6 (altar)'] = 0xD0040, -- 852032
	--- associated with: Arev
	['start revive unit 7 (altar)'] = 0xD0041, -- 852033
	--- associated with: Arev?
	--- seems revive related
	['0xD0042'] = 0xD0042, -- 852034
	--- associated with: Arev?
	--- seems revive related
	['0xD0043'] = 0xD0043, -- 852035
	--- associated with: Arev?
	--- seems revive related
	['0xD0044'] = 0xD0044, -- 852036
	--- associated with: Arev?
	--- seems revive related
	['0xD0045'] = 0xD0045, -- 852037
	--- associated with: Arev?
	--- seems revive related
	['0xD0046'] = 0xD0046, -- 852038
	--- must be issued targeting the hero to revive
	revive = 0xD0047, -- 852039
	--- associated with: Asds
	selfdestruct = 0xD0048, -- 852040
	--- associated with: Asds
	selfdestructon = 0xD0049, -- 852041
	--- associated with: Asds
	selfdestructoff = 0xD004A, -- 852042
	--- associated with: Amtc, Advc, Abun, Aenc
	board = 0xD004B, -- 852043
	forceboard = 0xD004C, -- 852044
	--- associated with: Aloa
	load = 0xD004E, -- 852046
	--- associated with: Acar, Amtc, Abun, Aenc
	--- Abtl
	unload = 0xD004F, -- 852047
	--- associated with: Adro
	unloadall = 0xD0050, -- 852048
	--- associated with: Adri
	unloadallinstant = 0xD0051, -- 852049
	--- associated with: Amel
	loadcorpse = 0xD0052, -- 852050
	--- associated with: Amel
	['loadcorpse on'] = 0xD0053, -- 852051
	--- associated with: Amel
	['loadcorpse off'] = 0xD0054, -- 852052
	--- associated with: Amel
	loadcorpseinstant = 0xD0055, -- 852053
	--- associated with: Amed
	unloadallcorpses = 0xD0056, -- 852054
	--- associated with: Adef
	defend = 0xD0057, -- 852055
	--- associated with: Adef
	undefend = 0xD0058, -- 852056
	--- associated with: Adis
	dispel = 0xD0059, -- 852057
	--- associated with: Afla
	flare = 0xD005C, -- 852060
	--- associated with: Agyb
	['gyrocopter bombs'] = 0xD005D, -- 852061
	--- associated with: Agyv
	['detect (gyrocopter)'] = 0xD005E, -- 852062
	--- associated with: Ahea
	heal = 0xD005F, -- 852063
	--- associated with: Ahea
	healon = 0xD0060, -- 852064
	--- associated with: Ahea
	healoff = 0xD0061, -- 852065
	--- associated with: Ainf
	innerfire = 0xD0062, -- 852066
	--- associated with: Ainf
	innerfireon = 0xD0063, -- 852067
	--- associated with: Ainf
	innerfireoff = 0xD0064, -- 852068
	--- associated with: Aivs
	invisibility = 0xD0065, -- 852069
	--- associated with: Adts
	['detect (magic sentinel)'] = 0xD0066, -- 852070
	--- associated with: Amil
	militiaconvert = 0xD0067, -- 852071
	--- associated with: Amil
	militia = 0xD0068, -- 852072
	--- associated with: Amil
	militiaoff = 0xD0069, -- 852073
	--- associated with: Aply
	polymorph = 0xD006A, -- 852074
	--- associated with: Aslo, AIso
	slow = 0xD006B, -- 852075
	--- associated with: Aslo
	slowon = 0xD006C, -- 852076
	--- associated with: Aslo
	slowoff = 0xD006D, -- 852077
	--- associated with: Asth
	['storm hammers'] = 0xD006E, -- 852078
	--- associated with: Atdp?
	tankdroppilot = 0xD006F, -- 852079
	--- associated with: Atlp
	--- target must have Atip and Attu
	tankloadpilot = 0xD0070, -- 852080
	--- associated with: Atip
	tankpilot = 0xD0071, -- 852081
	--- associated with: Amic
	townbellon = 0xD0072, -- 852082
	--- associated with: Amic
	townbelloff = 0xD0073, -- 852083
	--- associated with: AHab
	['brilliance aura'] = 0xD0074, -- 852084
	--- associated with: AHad
	['devotion aura'] = 0xD0075, -- 852085
	--- associated with: AHav
	avatar = 0xD0076, -- 852086
	--- associated with: AHav
	unavatar = 0xD0077, -- 852087
	--- associated with: AHbh
	bash = 0xD0078, -- 852088
	--- associated with: AHbz
	blizzard = 0xD0079, -- 852089
	--- associated with: AHds
	divineshield = 0xD007A, -- 852090
	--- associated with: AHds
	undivineshield = 0xD007B, -- 852091
	--- associated with: AHhb
	holybolt = 0xD007C, -- 852092
	--- associated with: AHmt
	massteleport = 0xD007D, -- 852093
	--- associated with: AHre
	resurrection = 0xD007E, -- 852094
	--- associated with: AHtb
	thunderbolt = 0xD007F, -- 852095
	--- associated with: AHtc
	thunderclap = 0xD0080, -- 852096
	--- associated with: AHwe
	waterelemental = 0xD0081, -- 852097
	--- associated with: Aakb
	['koto aura'] = 0xD0082, -- 852098
	--- associated with: Abtl
	battlestations = 0xD0083, -- 852099
	--- associated with: Absk
	berserk = 0xD0084, -- 852100
	--- associated with: Ablo
	bloodlust = 0xD0085, -- 852101
	--- associated with: Ablo
	bloodluston = 0xD0086, -- 852102
	--- associated with: Ablo
	bloodlustoff = 0xD0087, -- 852103
	--- associated with: Adev
	devour = 0xD0088, -- 852104
	--- associated with: Aeye
	evileye = 0xD0089, -- 852105
	--- associated with: Aens
	ensnare = 0xD008A, -- 852106
	--- associated with: Aens
	ensnareon = 0xD008B, -- 852107
	--- associated with: Aens
	ensnareoff = 0xD008C, -- 852108
	--- associated with: Ahwd
	healingward = 0xD008D, -- 852109
	--- associated with: Alsh
	lightningshield = 0xD008E, -- 852110
	--- associated with: Aprg, Achd
	purge = 0xD008F, -- 852111
	--- associated with: Asal
	pillage = 0xD0090, -- 852112
	--- associated with: Astd
	standdown = 0xD0091, -- 852113
	--- associated with: Asta
	stasistrap = 0xD0092, -- 852114
	--- associated with: Aven
	['venom spears'] = 0xD0093, -- 852115
	--- associated with: Awar
	pulverize = 0xD0094, -- 852116
	--- associated with: AOac
	['command aura'] = 0xD0095, -- 852117
	--- associated with: AOae
	['endurance aura'] = 0xD0096, -- 852118
	--- associated with: AOcl
	chainlightning = 0xD0097, -- 852119
	--- associated with: AOcr
	['critical strike'] = 0xD0098, -- 852120
	--- associated with: AOeq
	earthquake = 0xD0099, -- 852121
	--- associated with: AOfs
	farsight = 0xD009A, -- 852122
	--- associated with: AOmi
	mirrorimage = 0xD009B, -- 852123
	--- associated with: AOre
	reincarnation = 0xD009C, -- 852124
	--- associated with: AOsh
	shockwave = 0xD009D, -- 852125
	--- associated with: AOsf
	spiritwolf = 0xD009E, -- 852126
	--- associated with: AOws
	stomp = 0xD009F, -- 852127
	--- associated with: AOww
	whirlwind = 0xD00A0, -- 852128
	--- associated with: AOwk
	windwalk = 0xD00A1, -- 852129
	--- associated with: AOwk
	unwindwalk = 0xD00A2, -- 852130
	--- associated with: Ashm, Ahid
	ambush = 0xD00A3, -- 852131
	--- associated with: Aadm
	---  
	autodispel = 0xD00A4, -- 852132
	--- associated with: Aadm
	autodispelon = 0xD00A5, -- 852133
	--- associated with: Aadm
	autodispeloff = 0xD00A6, -- 852134
	--- associated with: Abar
	barkskin = 0xD00A7, -- 852135
	--- associated with: Abar
	barkskinon = 0xD00A8, -- 852136
	--- associated with: Abar
	barkskinoff = 0xD00A9, -- 852137
	--- associated with: Abrf
	bearform = 0xD00AA, -- 852138
	--- associated with: Abrf
	unbearform = 0xD00AB, -- 852139
	--- associated with: Acor
	corrosivebreath = 0xD00AC, -- 852140
	--- associated with: Acoa, Acoh
	['couple (archer), couple (hippogryph)'] = 0xD00AD, -- 852141
	--- associated with: Acoh
	loadarcher = 0xD00AE, -- 852142
	--- associated with: Acoa
	mounthippogryph = 0xD00AF, -- 852143
	--- associated with: Acyc
	cyclone = 0xD00B0, -- 852144
	--- associated with: Adtn
	detonate = 0xD00B1, -- 852145
	--- associated with: Aeat
	eattree = 0xD00B2, -- 852146
	--- associated with: Aent
	entangle = 0xD00B3, -- 852147
	--- associated with: Aent
	--- used against a goldmine, the goldmine will be entangled instantly
	entangleinstant = 0xD00B4, -- 852148
	--- associated with: Afae
	faeriefire = 0xD00B5, -- 852149
	--- associated with: Afae
	faeriefireon = 0xD00B6, -- 852150
	--- associated with: Afae
	faeriefireoff = 0xD00B7, -- 852151
	--- associated with: Aimp
	['impaling bolt (vorpal blades)'] = 0xD00B8, -- 852152
	--- associated with: Amim
	['item magic immunity'] = 0xD00B9, -- 852153
	--- associated with: Amgl
	['moon glaive'] = 0xD00BA, -- 852154
	--- associated with: Arav
	ravenform = 0xD00BB, -- 852155
	--- associated with: Arav
	unravenform = 0xD00BC, -- 852156
	--- associated with: Ambt
	recharge = 0xD00BD, -- 852157
	--- associated with: Ambt
	rechargeon = 0xD00BE, -- 852158
	--- associated with: Ambt
	rechargeoff = 0xD00BF, -- 852159
	--- associated with: Arej
	rejuvination = 0xD00C0, -- 852160
	--- associated with: Aren
	renew = 0xD00C1, -- 852161
	--- associated with: Aren
	renewon = 0xD00C2, -- 852162
	--- associated with: Aren
	renewoff = 0xD00C3, -- 852163
	--- associated with: Aroa
	roar = 0xD00C4, -- 852164
	--- associated with: Aroo
	root = 0xD00C5, -- 852165
	--- associated with: Aroo
	unroot = 0xD00C6, -- 852166
	--- associated with: Aspo
	['slow poison'] = 0xD00C7, -- 852167
	--- associated with: AEah
	['thorns aura'] = 0xD00C9, -- 852169
	--- associated with: AEar
	['trueshot aura'] = 0xD00CA, -- 852170
	--- associated with: AEer
	entanglingroots = 0xD00CB, -- 852171
	--- associated with: AEev
	evasion = 0xD00CC, -- 852172
	--- associated with: AHfa
	flamingarrowstarg = 0xD00CD, -- 852173
	--- associated with: AHfa
	flamingarrows = 0xD00CE, -- 852174
	--- associated with: AHfa
	unflamingarrows = 0xD00CF, -- 852175
	--- associated with: AEfn
	forceofnature = 0xD00D0, -- 852176
	--- associated with: AEim
	immolation = 0xD00D1, -- 852177
	--- associated with: AEim
	unimmolation = 0xD00D2, -- 852178
	--- associated with: AEmb
	manaburn = 0xD00D3, -- 852179
	--- associated with: AEme
	metamorphosis = 0xD00D4, -- 852180
	--- associated with: AEst
	scout = 0xD00D5, -- 852181
	--- associated with: Aesn
	sentinel = 0xD00D6, -- 852182
	--- associated with: AEsf
	starfall = 0xD00D7, -- 852183
	--- associated with: AEtq
	tranquility = 0xD00D8, -- 852184
	--- not used anymore? acolytes used to harvest gold from mines and trees and return both
	acolyteharvest = 0xD00D9, -- 852185
	--- associated with: Aami, Aams
	antimagicshell = 0xD00DA, -- 852186
	blight = 0xD00DB, -- 852187
	--- associated with: Acan
    ---@diagnostic disable-next-line: duplicate-index
	cannibalize = 0xD00DC, -- 852188
	--- associated with: Acri
	cripple = 0xD00DD, -- 852189
	--- associated with: Acrs
	curse = 0xD00DE, -- 852190
	--- associated with: Acrs
	curseon = 0xD00DF, -- 852191
	--- associated with: Acrs
	curseoff = 0xD00E0, -- 852192
	--- associated with: Aapl
	['plague aura'] = 0xD00E1, -- 852193
	--- associated with: Apts
	['plague toss'] = 0xD00E2, -- 852194
	--- associated with: Afrz
	freezingbreath = 0xD00E3, -- 852195
	--- associated with: Apos, Aps2
	possession = 0xD00E4, -- 852196
	--- associated with: Arai
	raisedead = 0xD00E5, -- 852197
	--- associated with: Arai
	raisedeadon = 0xD00E6, -- 852198
	--- associated with: Arai
	raisedeadoff = 0xD00E7, -- 852199
	--- associated with: Arai
	--- raisedeadinstant
	instant = 0xD00E8, -- 852200
	--- associated with: Alam
	requestsacrifice = 0xD00E9, -- 852201
	--- associated with: Arst
	restoration = 0xD00EA, -- 852202
	--- associated with: Arst
	restorationon = 0xD00EB, -- 852203
	--- associated with: Arst
	restorationoff = 0xD00EC, -- 852204
	--- associated with: Asac
	sacrifice = 0xD00ED, -- 852205
	--- associated with: Astn
	stoneform = 0xD00EE, -- 852206
	--- associated with: Astn
	unstoneform = 0xD00EF, -- 852207
	--- associated with: Atru
	['detect (shade)'] = 0xD00F0, -- 852208
	--- associated with: auhf
	unholyfrenzy = 0xD00F1, -- 852209
	--- associated with: Auns
	unsummon = 0xD00F2, -- 852210
	--- associated with: Aweb
	web = 0xD00F3, -- 852211
	--- associated with: Aweb
	webon = 0xD00F4, -- 852212
	--- associated with: Aweb
	weboff = 0xD00F5, -- 852213
	wispharvest = 0xD00F6, -- 852214
	--- associated with: AUau
	auraunholy = 0xD00F7, -- 852215
	--- associated with: AUav
	auravampiric = 0xD00F8, -- 852216
	--- associated with: AUan
	animatedead = 0xD00F9, -- 852217
	--- associated with: AUcs
	carrionswarm = 0xD00FA, -- 852218
	--- associated with: AUdr
	darkritual = 0xD00FB, -- 852219
	--- associated with: AUds
	darksummoning = 0xD00FC, -- 852220
	--- associated with: AUdd
	deathanddecay = 0xD00FD, -- 852221
	--- associated with: AUdc
	deathcoil = 0xD00FE, -- 852222
	--- associated with: AUdp
	deathpact = 0xD00FF, -- 852223
	--- associated with: AUin
	dreadlordinferno = 0xD0100, -- 852224
	--- associated with: AUfa, AUfu
	frostarmor = 0xD0101, -- 852225
	--- associated with: AUfn
	frostnova = 0xD0102, -- 852226
	--- associated with: AUsl
	sleep = 0xD0103, -- 852227
	--- associated with: ANdc
	darkconversion = 0xD0104, -- 852228
	--- associated with: ANdp
	darkportal = 0xD0105, -- 852229
	--- associated with: ANfd
	fingerofdeath = 0xD0106, -- 852230
	--- associated with: ANfb
	firebolt = 0xD0107, -- 852231
	--- associated with: ANin
	inferno = 0xD0108, -- 852232
	--- associated with: ANgl
	gold2lumber = 0xD0109, -- 852233
	--- associated with: ANlg
	lumber2gold = 0xD010A, -- 852234
	--- associated with: ANsp
	spies = 0xD010B, -- 852235
	--- associated with: ANpi
	['permanent immolation'] = 0xD010C, -- 852236
	--- associated with: ANrc
	rainofchaos = 0xD010D, -- 852237
	--- associated with: ANrf
	rainoffire = 0xD010E, -- 852238
	request_hero = 0xD010F, -- 852239
	disassociate = 0xD0110, -- 852240
	--- associated with: Arng
	revenge = 0xD0111, -- 852241
	--- associated with: ANsl
	soulpreservation = 0xD0112, -- 852242
	--- associated with: AHca
	coldarrowstarg = 0xD0113, -- 852243
	--- associated with: AHca
	coldarrows = 0xD0114, -- 852244
	--- associated with: AHca
	uncoldarrows = 0xD0115, -- 852245
	--- associated with: ACad
	creepanimatedead = 0xD0116, -- 852246
	--- associated with: ACdv
	creepdevour = 0xD0117, -- 852247
	--- associated with: Anhe
	creepheal = 0xD0118, -- 852248
	--- associated with: Anhe
	creephealon = 0xD0119, -- 852249
	--- associated with: Anhe
	creephealoff = 0xD011A, -- 852250
	--- associated with: ACrn
	creepreincarnation = 0xD011B, -- 852251
	--- associated with: Actb
	creepthunderbolt = 0xD011C, -- 852252
	--- associated with: Actc
	creepthunderclap = 0xD011D, -- 852253
	--- associated with: AEpa
	poisonarrowstarg = 0xD011E, -- 852254
	--- associated with: AEpa
	poisonarrows = 0xD011F, -- 852255
	--- associated with: AEpa
	unpoisonarrows = 0xD0120, -- 852256
	--- associated with: AIam
	['agility mod'] = 0xD0121, -- 852257
	--- associated with: AIan
	['item animate dead'] = 0xD0122, -- 852258
	--- associated with: AIaa
	['attack mod'] = 0xD0123, -- 852259
	--- associated with: AIem
	['experience mod'] = 0xD0124, -- 852260
	--- associated with: Aifs, AIfs
	['figurine summon'] = 0xD0125, -- 852261
	--- associated with: AIim
	['intelligence mod'] = 0xD0126, -- 852262
	--- associated with: AIlm
	['level mod'] = 0xD0127, -- 852263
	--- associated with: AImi
	['hp mod'] = 0xD0128, -- 852264
	--- associated with: AImn
	--- AImn not in the current abilitydata.slk
	['mp mod'] = 0xD0129, -- 852265
	--- associated with: AIsm
	['strength mod'] = 0xD012A, -- 852266
	--- associated with: AIco
	['item command'] = 0xD012B, -- 852267
	--- associated with: AIdm
	['item damage aoe (goblin landmine)'] = 0xD012C, -- 852268
	--- associated with: AIda
	['item defense aoe (scroll of protection)'] = 0xD012D, -- 852269
	--- associated with: AIta
	['area detection (crystal ball, arcane tower)'] = 0xD012E, -- 852270
	--- associated with: AIdi
	--- no target, point target, unit target
	['item dispel aoe'] = 0xD012F, -- 852271
	--- associated with: AIhe
	['item heal'] = 0xD0130, -- 852272
	--- associated with: AIha
	['item heal aoe'] = 0xD0131, -- 852273
	--- associated with: AIil
	wandillusion = 0xD0132, -- 852274
	--- associated with: AIlp
	['lightning purge'] = 0xD0133, -- 852275
	--- associated with: AIma
	['item mana restore'] = 0xD0134, -- 852276
	--- associated with: AImr
	['item mana restore aoe'] = 0xD0135, -- 852277
	--- associated with: AIpm
	['item place mine (goblin landmine)'] = 0xD0136, -- 852278
	--- associated with: AIrt
	['item recall'] = 0xD0137, -- 852279
	--- associated with: AIre
	['item restore'] = 0xD0139, -- 852281
	--- associated with: AIra
	['item restore aoe'] = 0xD013A, -- 852282
	--- associated with: AIrs
	['item resurrection'] = 0xD013B, -- 852283
	--- associated with: AIso
	['item soul trap'] = 0xD013C, -- 852284
	--- associated with: AIsp, AIsa
	['item speed, item speed aoe (scroll of speed)'] = 0xD013D, -- 852285
	--- associated with: AItp, AIte
	['item town portal'] = 0xD013E, -- 852286
	--- associated with: AIvi
	['item invisibility'] = 0xD013F, -- 852287
	--- associated with: AIvu
	['invulnerability potion'] = 0xD0140, -- 852288
	--- associated with: AIcf
	['item cloak of flames (immolation)'] = 0xD0141, -- 852289
	--- associated with: AIxm, Ablp, APai, Adet, ANsu
	['all mod, blight placement (sacrificial skull), passives, detection (also flyer), submerge'] = 0xD0142, -- 852290
	--- associated with: AUfu
	frostarmoron = 0xD01EA, -- 852458
	--- associated with: AUfu
	frostarmoroff = 0xD01EB, -- 852459
	--- can be issued on targets (unit/item/destructable), target must not be the unit itself, target unit must be visible, ordered unit must generally be able to move
	['?? (can be issued on targets)'] = 0xD01EC, -- 852460
	--- associated with: Aasl
	['slow aura'] = 0xD01ED, -- 852461
	--- associated with: Aawa
	--- must be issued targeting the hero to awaken
	['awaken unit 1 (tavern)'] = 0xD01EE, -- 852462
	--- associated with: Aawa
	--- must be issued targeting the hero to awaken
	['awaken unit 2 (tavern)'] = 0xD01EF, -- 852463
	--- associated with: Aawa
	--- must be issued targeting the hero to awaken
	['awaken unit 3 (tavern)'] = 0xD01F0, -- 852464
	--- associated with: Aawa
	--- must be issued targeting the hero to awaken
	['awaken unit 4 (tavern)'] = 0xD01F1, -- 852465
	--- must be issued targeting the hero to awaken
	awaken = 0xD01F2, -- 852466
	--- associated with: AGbu
	--- nagabuild (enter build menu)
	nagabuild = 0xD01F3, -- 852467
	--- associated with: Amou?
	mount = 0xD01F5, -- 852469
	--- associated with: Amou?
	dismount = 0xD01F6, -- 852470
	--- associated with: Aret
	['retrain (tome of retraining)'] = 0xD01F7, -- 852471
	--- associated with: Aroc
	['rocket attack (barrage)'] = 0xD01F8, -- 852472
	--- associated with: Aclf
	cloudoffog = 0xD01F9, -- 852473
	--- associated with: Acmg
	controlmagic = 0xD01FA, -- 852474
	--- associated with: Afbk
	feedback = 0xD01FB, -- 852475
	--- associated with: Aflk
	['flak cannon'] = 0xD01FC, -- 852476
	--- associated with: Afsh
	['frag shards'] = 0xD01FD, -- 852477
	--- associated with: Amdf
	magicdefense = 0xD01FE, -- 852478
	--- associated with: Amdf
	magicundefense = 0xD01FF, -- 852479
	--- associated with: Amls
	--- magicleash (aerial shackles)
	magicleash = 0xD0200, -- 852480
	--- associated with: Apxf
	phoenixfire = 0xD0201, -- 852481
	--- associated with: Aphx
	phoenixmorph = 0xD0202, -- 852482
	--- associated with: Asps
	spellsteal = 0xD0203, -- 852483
	--- associated with: Asps
	spellstealon = 0xD0204, -- 852484
	--- associated with: Asps
	spellstealoff = 0xD0205, -- 852485
	--- associated with: AHbn
	banish = 0xD0206, -- 852486
	--- associated with: AHdr
	drain = 0xD0207, -- 852487
	--- associated with: AHfs
	flamestrike = 0xD0208, -- 852488
	--- associated with: AHpx
	summonphoenix = 0xD0209, -- 852489
	--- associated with: Aast
	ancestralspirit = 0xD020A, -- 852490
	--- associated with: Aast
	--- unit target
	ancestralspirittarget = 0xD020B, -- 852491
	--- associated with: Abof
	['balls of fire (burning oil)'] = 0xD020C, -- 852492
	--- associated with: Acpf?
	corporealform = 0xD020D, -- 852493
	--- associated with: Acpf?
	uncorporealform = 0xD020E, -- 852494
	--- associated with: Adch
	disenchant = 0xD020F, -- 852495
	--- associated with: Aeth?
	etherealform = 0xD0210, -- 852496
	--- associated with: Aeth?
	unetherealform = 0xD0211, -- 852497
	--- associated with: Aliq
	['liquid fire'] = 0xD0212, -- 852498
	--- associated with: Aspl
	spiritlink = 0xD0213, -- 852499
	--- associated with: Auco
	unstableconcoction = 0xD0214, -- 852500
	--- associated with: AOhw
	healingwave = 0xD0215, -- 852501
	--- associated with: AOhx
	hex = 0xD0216, -- 852502
	--- associated with: AOvd
	voodoo = 0xD0217, -- 852503
	--- associated with: AOwd
	ward = 0xD0218, -- 852504
	--- associated with: Aent
	--- without target
	autoentangle = 0xD0219, -- 852505
	--- associated with: Aent
	--- without target
	autoentangleinstant = 0xD021A, -- 852506
	--- associated with: Acoi
	coupletarget = 0xD021B, -- 852507
	--- associated with: Acoi
	coupleinstant = 0xD021C, -- 852508
	--- associated with: Acoh, Acoi, Adec
	decouple = 0xD021D, -- 852509
	--- associated with: Aetl
	ethereal = 0xD021E, -- 852510
	--- associated with: Agra
	grabtree = 0xD021F, -- 852511
	--- associated with: Amfl
	manaflareon = 0xD0220, -- 852512
	--- associated with: Amfl
	manaflareoff = 0xD0221, -- 852513
	--- associated with: Apsh
	phaseshift = 0xD0222, -- 852514
	--- associated with: Apsh
	phaseshifton = 0xD0223, -- 852515
	--- associated with: Apsh
	phaseshiftoff = 0xD0224, -- 852516
	phaseshiftinstant = 0xD0225, -- 852517
	--- associated with: Arsk
	['resistant skin'] = 0xD0226, -- 852518
	--- associated with: Assk
	['hardened skin'] = 0xD0227, -- 852519
	--- associated with: Atau
	taunt = 0xD0228, -- 852520
	--- associated with: Avng
	vengeance = 0xD0229, -- 852521
	--- associated with: Avng
	vengeanceon = 0xD022A, -- 852522
	--- associated with: Avng
	vengeanceoff = 0xD022B, -- 852523
	--- associated with: Avng
	vengeanceinstant = 0xD022C, -- 852524
	--- associated with: AEbl
	blink = 0xD022D, -- 852525
	--- associated with: AEfk
	fanofknives = 0xD022E, -- 852526
	--- associated with: AEsh
	shadowstrike = 0xD022F, -- 852527
	--- associated with: AEsv
	spiritofvengeance = 0xD0230, -- 852528
	--- associated with: Aabs
	absorb = 0xD0231, -- 852529
	--- associated with: Aabr
	['blight regen aura'] = 0xD0232, -- 852530
	--- associated with: Aave
	avengerform = 0xD0233, -- 852531
	--- associated with: Aave
	unavengerform = 0xD0234, -- 852532
	--- associated with: Abur
	burrow = 0xD0235, -- 852533
	--- associated with: Abur
	unburrow = 0xD0236, -- 852534
	--- associated with: Acan
	--- unit target, can even be cast if the unit has full life (Acan)
    ---@diagnostic disable-next-line: duplicate-index
	cannibalize = 0xD0237, -- 852535
	--- associated with: Advm
	devourmagic = 0xD0238, -- 852536
	--- associated with: Aexh
	exhume = 0xD0239, -- 852537
	--- associated with: Aexh?
	--- seems to be exhume related
	['0xD023A'] = 0xD023A, -- 852538
	--- associated with: Afak
	flamingattacktarg = 0xD023B, -- 852539
	--- associated with: Afak
	flamingattack = 0xD023C, -- 852540
	--- associated with: Afak
	unflamingattack = 0xD023D, -- 852541
	--- associated with: Arpb
	replenish = 0xD023E, -- 852542
	--- associated with: Arpb
	replenishon = 0xD023F, -- 852543
	--- associated with: Arpb
	replenishoff = 0xD0240, -- 852544
	--- associated with: Arpl
	--- replenishlife (essence of blight)
	replenishlife = 0xD0241, -- 852545
	--- associated with: Arpl
	replenishlifeon = 0xD0242, -- 852546
	--- associated with: Arpl
	replenishlifeoff = 0xD0243, -- 852547
	--- associated with: Arpm
	--- replenishmana (spirit touch)
	replenishmana = 0xD0244, -- 852548
	--- associated with: Arpm
	replenishmanaon = 0xD0245, -- 852549
	--- associated with: Arpm
	replenishmanaoff = 0xD0246, -- 852550
	--- associated with: AUcb
	carrionscarabs = 0xD0247, -- 852551
	--- associated with: AUcb
	carrionscarabson = 0xD0248, -- 852552
	--- associated with: AUcb
	carrionscarabsoff = 0xD0249, -- 852553
	--- associated with: AUcb
	carrionscarabsinstant = 0xD024A, -- 852554
	--- associated with: AUim
	impale = 0xD024B, -- 852555
	--- associated with: AUls
	locustswarm = 0xD024C, -- 852556
	--- associated with: Aloc
	['locust wander'] = 0xD024D, -- 852557
	--- associated with: Aloc
	['locust return'] = 0xD024E, -- 852558
	--- associated with: AUts
	['spiked carapace'] = 0xD024F, -- 852559
	--- associated with: ACfb
	breathoffrost = 0xD0250, -- 852560
	--- associated with: Afzy
	frenzy = 0xD0251, -- 852561
	--- associated with: Afzy
	frenzyon = 0xD0252, -- 852562
	--- associated with: Afzy
	frenzyoff = 0xD0253, -- 852563
	--- associated with: Amec
	mechanicalcritter = 0xD0254, -- 852564
	--- associated with: ANmr
	mindrot = 0xD0255, -- 852565
	--- associated with: Aneu, Aall
	neutralinteract = 0xD0256, -- 852566
	--- associated with: Apig
	['permanent immolation graphic'] = 0xD0257, -- 852567
	--- associated with: ANpr
	preservation = 0xD0258, -- 852568
	--- associated with: ANsa
	sanctuary = 0xD0259, -- 852569
	--- associated with: Ashs
	shadowsight = 0xD025A, -- 852570
	--- associated with: ANss
	spellshield = 0xD025B, -- 852571
	--- associated with: ANse
	spellshieldaoe = 0xD025C, -- 852572
	--- associated with: AIsh
	spirittroll = 0xD025D, -- 852573
	--- associated with: Aste
	steal = 0xD025E, -- 852574
	--- associated with: ANth
	thorns = 0xD025F, -- 852575
	--- associated with: Aamk
	attributemodskill = 0xD0260, -- 852576
	--- associated with: ANba, ANbs
	blackarrow = 0xD0261, -- 852577
	--- associated with: ANba
	blackarrowon = 0xD0262, -- 852578
	--- associated with: ANba
	blackarrowoff = 0xD0263, -- 852579
	--- associated with: ANbf
	breathoffire = 0xD0264, -- 852580
	--- associated with: ANch
	charm = 0xD0265, -- 852581
	--- associated with: ANca
	['cleaving attack'] = 0xD0266, -- 852582
	--- associated with: ANdo
	doom = 0xD0267, -- 852583
	--- associated with: ANdb
	['drunken brawler'] = 0xD0268, -- 852584
	--- associated with: ANdh
	drunkenhaze = 0xD0269, -- 852585
	--- associated with: ANef
	elementalfury = 0xD026A, -- 852586
	--- associated with: ANfl
	forkedlightning = 0xD026B, -- 852587
	--- associated with: ANht
	howlofterror = 0xD026C, -- 852588
	--- associated with: ANms
	manashieldon = 0xD026D, -- 852589
	--- associated with: ANms
	manashieldoff = 0xD026E, -- 852590
	--- associated with: ANmo
	monsoon = 0xD026F, -- 852591
	--- associated with: ANsi
	silence = 0xD0270, -- 852592
	--- associated with: ANst
	stampede = 0xD0271, -- 852593
	--- associated with: ANsg
	summongrizzly = 0xD0272, -- 852594
	--- associated with: ANsq
	summonquillbeast = 0xD0273, -- 852595
	--- associated with: ANsw
	summonwareagle = 0xD0274, -- 852596
	--- associated with: ANto
	tornado = 0xD0275, -- 852597
	--- associated with: ANwm
	wateryminion = 0xD0276, -- 852598
	--- associated with: ANbr
	battleroar = 0xD0277, -- 852599
	--- associated with: ANcl
	channel = 0xD0278, -- 852600
	--- associated with: ANpa
	parasite = 0xD0279, -- 852601
	--- associated with: ANpa
	parasiteon = 0xD027A, -- 852602
	--- associated with: ANpa
	parasiteoff = 0xD027B, -- 852603
	--- associated with: ANsu
	submerge = 0xD027C, -- 852604
	--- associated with: ANsu
	unsubmerge = 0xD027D, -- 852605
	--- associated with: AIfc
	flyingcarpet = 0xD027E, -- 852606
	--- associated with: AIdd
	["item defend, elune's grace"] = 0xD027F, -- 852607
	--- associated with: Aspb
	['spell book'] = 0xD0280, -- 852608
	--- associated with: AIrg
	['item regeneration (rejuvination potions, ...)'] = 0xD0281, -- 852609
	--- associated with: AIgo
	['give gold'] = 0xD0282, -- 852610
	--- associated with: AIlu
	['give lumber'] = 0xD0283, -- 852611
	--- associated with: AIrv
	['item reveal map'] = 0xD0284, -- 852612
	--- associated with: AIwb
	['item web'] = 0xD0285, -- 852613
	--- associated with: AImo
	['item monster lure'] = 0xD0286, -- 852614
	--- associated with: AIdc
	['chain dispel'] = 0xD0287, -- 852615
	--- associated with: AIca
	--- no target, point target, target
	['cure aoe'] = 0xD0288, -- 852616
	--- associated with: AIfa
	['flare gun'] = 0xD028A, -- 852618
	--- associated with: AIbl
	['item tiny structures'] = 0xD028B, -- 852619
	--- associated with: AIct
	['item change time of day (moonstone)'] = 0xD028D, -- 852621
	--- associated with: AIri
	['item random item'] = 0xD028E, -- 852622
	--- associated with: AIpv
	['item potion vampirism'] = 0xD028F, -- 852623
	--- associated with: AIrd
	['item raise dead'] = 0xD0290, -- 852624
	--- associated with: AItb
	['dust of appearance'] = 0xD0291, -- 852625
	--- associated with: AIgl
	['ultra vision glyph'] = 0xD0293, -- 852627
	--- associated with: AIrb
	['rune of rebirth'] = 0xD0294, -- 852628
	--- associated with: AAsp
	spell = 0xD0295, -- 852629
	--- associated with: AAns
	--- neutralspell (charge gold and lumber)
	neutralspell = 0xD0296, -- 852630
	--- associated with: Amil
	militiaunconvert = 0xD02AB, -- 852651
	--- associated with: ANcs
	clusterrockets = 0xD02AC, -- 852652
	--- associated with: ANde
	demolish = 0xD02AD, -- 852653
	--- associated with: ANeg
	['engineering upgrade'] = 0xD02AE, -- 852654
	--- associated with: ANfy
	factory = 0xD02AF, -- 852655
	--- associated with: ANrg
	robogoblin = 0xD02B0, -- 852656
	--- associated with: ANrg
	unrobogoblin = 0xD02B1, -- 852657
	--- associated with: ANsy
	summonfactory = 0xD02B2, -- 852658
	--- associated with: Ahrl
	['resumeharvestlumber?'] = 0xD02B3, -- 852659
	--- associated with: Ahar
	--- no target
	['return resources?'] = 0xD02B4, -- 852660
	--- associated with: Apo2
	['orb of venom (poison attack)'] = 0xD02B5, -- 852661
	--- associated with: ANab
	acidbomb = 0xD02B6, -- 852662
	--- associated with: ANcr
	chemicalrage = 0xD02B7, -- 852663
	--- associated with: ANhs
	healingspray = 0xD02B8, -- 852664
	--- associated with: ANtm
	transmute = 0xD02B9, -- 852665
	--- associated with: ANic
	incinerate = 0xD02BA, -- 852666
	--- associated with: ANlm
	lavamonster = 0xD02BB, -- 852667
	--- associated with: ANso
	soulburn = 0xD02BC, -- 852668
	--- associated with: ANvc
	volcano = 0xD02BD, -- 852669
	--- associated with: ANia
	incineratearrow = 0xD02BE, -- 852670
	--- associated with: ANia
	incineratearrowon = 0xD02BF, -- 852671
	--- associated with: ANia
	incineratearrowoff = 0xD02C0, -- 852672
	--- related to human build maybe
	['0xD02C1'] = 0xD02C1, -- 852673
	--- associated with: AIdg, AIg2
	--- ritualdagger
	--- item ritual dagger
	ritualdagger = 0xD02C2, -- 852674
	--- associated with: Auuf
	--- unholyfrenzyaoe
	--- incite unholy frenzy
	unholyfrenzyaoe = 0xD02C3, -- 852675
	--- associated with: Aaab
	['sundering blades'] = 0xD02C4, -- 852676
	--- associated with: Aatp
	--- Aatp: used for both activating and deactivating the ability
	['attack target priority'] = 0xD02C5, -- 852677
	--- associated with: AIvm
	['variable attribute mod (circlet of nobility)'] = 0xD02C6, -- 852678
}
