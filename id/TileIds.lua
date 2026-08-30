---@meta
Ids = Ids or {}
-- ref: https://www.thehelper.net/threads/terrain-type-raw-value.105981/

Ids.Tile = {
	-- Lordaeron Summer
	lordaeron_Summer_Dirt = 'Ldrt',
	lordaeron_Summer_Rough_Dirt = 'Ldro',
	lordaeron_Summer_Grassy_Dirt = 'Ldrg',
	lordaeron_Summer_Rock = 'Lrok',
	lordaeron_Summer_Grass = 'Lgrs',
	lordaeron_Summer_Dark_Grass = 'Lgrd',

	-- Lordaeron Fall
	lordaeron_Fall_Dirt = 'Fdrt',
	lordaeron_Fall_Rough_Dirt = 'Fdro',
	lordaeron_Fall_Grassy_Dirt = 'Fdrg',
	lordaeron_Fall_Rock = 'Frok',
	lordaeron_Fall_Grass = 'Fgrs',
	lordaeron_Fall_Dark_Grass = 'Fgrd',

	-- Lordaeron Winter
	lordaeron_Winter_Dirt = 'Wdrt',
	lordaeron_Winter_Rough_Dirt = 'Wdro',
	lordaeron_Winter_Grassy_Snow = 'Wsng',
	lordaeron_Winter_Rock = 'Wrok',
	lordaeron_Winter_Grass = 'Wgrs',
	lordaeron_Winter_Snow = 'Wsnw',

	-- Barrens
	barrens_Dirt = 'Bdrt',
	barrens_Rough_Dirt = 'Bdrh',
	barrens_Pebbles = 'Bdrr',
	barrens_Grassy_Dirt = 'Bdrg',
	barrens_Desert = 'Bdsr',
	barrens_Dark_Desert = 'Bdsd',
	barrens_Rock = 'Bflr',
	barrens_Grass = 'Bgrr',

	-- Ashenvale
	ashenvale_Dirt = 'Adrt',
	ashenvale_Rough_Dirt = 'Adrd',
	ashenvale_Grass = 'Agrs',
	ashenvale_Rock = 'Arck',
	ashenvale_Lumpy_Grass = 'Agrd',
	ashenvale_Vines = 'Avin',
	ashenvale_Grassy_Dirt = 'Adrg',
	ashenvale_Leaves = 'Alvd',

	-- Felwood
	felwood_Dirt = 'Cdrt',
	felwood_Rough_Dirt = 'Cdrd',
	felwood_Poison = 'Cpos',
	felwood_Rock = 'Crck',
	felwood_Vines = 'Cvin',
	felwood_Grass = 'Cgrs',
	felwood_Leaves = 'Clvg',

	-- Northrend
	northrend_Dirt = 'Ndrt',
	northrend_Dark_Dirt = 'Ndrd',
	northrend_Rock = 'Nrck',
	northrend_Grass = 'Ngrs',
	northrend_Ice = 'Nice',
	northrend_Snow = 'Nsnw',
	northrend_Rocky_Snow = 'Nsnr',

	-- Cityscape
	cityscape_Dirt = 'Ydrt',
	cityscape_Rough_Dirt = 'Ydtr',
	cityscape_Black_Marble = 'Yblm',
	cityscape_Brick = 'Ybtl',
	cityscape_Square_Tiles = 'Ysqd',
	cityscape_Round_Tiles = 'Yrtl',
	cityscape_Grass = 'Ygsb',
	cityscape_Grass_Trim = 'Yhdg',
	cityscape_White_Marble = 'Ywmb',

	-- Village
	village_Dirt = 'Vdrt',
	village_Rough_Dirt = 'Vdrr',
	village_Crops = 'Vcrp',
	village_Cobble_Path = 'Vcbp',
	village_Stone_Path = 'Vstp',
	village_Short_Grass = 'Vgrs',
	village_Rocks = 'Vrck',
	village_Thick_Grass = 'Vgrt',

	-- Village_Fall
	village_Fall_Dirt = 'Qdrt',
	village_Fall_Rough_Dirt = 'Qdrr',
	village_Fall_Crops = 'Qcrp',
	village_Fall_Cobble_Path = 'Qcbp',
	village_Fall_Stone_Path = 'Qstp',
	village_Fall_Short_Grass = 'Qgrs',
	village_Fall_Rocks = 'Qrck',
	village_Fall_Thick_Grass = 'Qgrt',

	-- Dalaran
	dalaran_Dirt = 'Xdrt',
	dalaran_Rough_Dirt = 'Xdtr',
	dalaran_Black_Marble = 'Xblm',
	dalaran_Brick_Tiles = 'Xbtl',
	dalaran_Square_Tiles = 'Xsqd',
	dalaran_Round_Tiles = 'Xrtl',
	dalaran_Grass = 'Xgsb',
	dalaran_Trim_Grass = 'Xhdg',
	dalaran_White_Marble = 'Xwmb',

	-- Dungeon
	dungeon_Dirt = 'Ddrt',
	dungeon_Brick = 'Dbrk',
	dungeon_Red_Stones = 'Drds',
	dungeon_Lava_Cracks = 'Dlvc',
	dungeon_Lava = 'Dlav',
	dungeon_Dark_Rocks = 'Ddkr',
	dungeon_Grey_Stones = 'Dgrs',
	dungeon_Square_Tiles = 'Dsqd',

	-- Underground
	underground_Dirt = 'Gdrt',
	underground_Brick = 'Gbrk',
	underground_Red_Stones = 'Grds',
	underground_Lava_Cracks = 'Glvc',
	underground_Lava = 'Glav',
	underground_Dark_Rocks = 'Gdkr',
	underground_Grey_Stones = 'Ggrs',
	underground_Square_Tiles = 'Gsqd',

	-- Sunken_Ruins
	sunken_Ruins_Dirt = 'Zdrt',
	sunken_Ruins_Rough_Dirt = 'Zdtr',
	sunken_Ruins_Grassy_Dirt = 'Zdrg',
	sunken_Ruins_Small_Bricks = 'Zbks',
	sunken_Ruins_Sand = 'Zsan',
	sunken_Ruins_Large_Bricks = 'Zbkl',
	sunken_Ruins_Round_Tiles = 'Ztil',
	sunken_Ruins_Grass = 'Zgrs',
	sunken_Ruins_Dark_Grass = 'Zvin',

	-- Icecrown_Glacier
	icecrown_Glacier_Dirt = 'Idrt',
	icecrown_Glacier_Rough_Dirt = 'Idtr',
	icecrown_Glacier_Dark_Ice = 'Idki',
	icecrown_Glacier_Black_Bricks = 'Ibkb',
	icecrown_Glacier_Rune_Bricks = 'Irbk',
	icecrown_Glacier_Tiled_Bricks = 'Itbk',
	icecrown_Glacier_Ice = 'Iice',
	icecrown_Glacier_Black_Squares = 'Ibsq',
	icecrown_Glacier_Snow = 'Isnw',

	-- Outland
	outland_Dirt = 'Odrt',
	outland_Light_Dirt = 'Odtr',
	outland_Rough_Dirt = 'Osmb',
	outland_Cracked_Dirt = 'Ofst',
	outland_Flat_Stones = 'Olgb',
	outland_Rock = 'Orok',
	outland_Light_Flat_Stones = 'Ofsl',
	outland_Abyss = 'Oaby',


	-- Black_Citadel
	black_Citadel_Dirt = 'Kdrt',
	black_Citadel_Light_Dirt = 'Kfsl',
	black_Citadel_Rough_Dirt = 'Kdtr',
	black_Citadel_Flat_Stones = 'Kfst',
	black_Citadel_Small_Bricks = 'Ksmb',
	black_Citadel_Large_Bricks = 'Klgb',
	black_Citadel_Square_Tiles = 'Ksqt',
	black_Citadel_Dark_Tiles = 'Kdkt',

	-- Dalaran_Ruins
	dalaran_Ruins_Dirt = 'Jdrt',
	dalaran_Ruins_Rough_Dirt = 'Jdtr',
	dalaran_Ruins_Black_Marble = 'Jblm',
	dalaran_Ruins_Brick_Tiles = 'Jbtl',
	dalaran_Ruins_Square_Tiles = 'Jsqd',
	dalaran_Ruins_Round_Tiles = 'Jrtl',
	dalaran_Ruins_Grass = 'Jgsb',
	dalaran_Ruins_Trim_Grass = 'Jhdg',
	dalaran_Ruins_White_Marble = 'Jwmb',

	-- Cliffs
	ashenvale_Dirt_Cliff = 'cAc2',
	ashenvale_Grass_Cliff = 'cAc1',
	barrens_Desert_Cliff = 'cBc2',
	barrens_Grass_Cliff = 'cBc1',
	black_Citadel_Dirt_Cliff = 'cKc1',
	black_Citadel_Dark_Tiles_Cliff = 'cKc2',
	cityscape_Dirt_Cliff = 'cYc2',
	cityscape_Square_Tiles_Cliff = 'cYc1',
	dalaran_Dirt_Cliff = 'cXc2',
	dalaran_Square_Tiles_Cliff = 'cXc1',
	dalaran_Ruins_Dirt_Cliff = 'cJc2',
	dalaran_Ruins_Square_Tiles_Cliff = 'cJc1',
	dungeon_Dirt_Cliff = 'cDc2',
	dungeon_Square_Tiles_Cliff = 'cDc1',
	felwood_Dirt_Cliff = 'cCc2',
	felwood_Grass_Cliff = 'cCc1',
	icecrown_Glacier_Rune_Bricks_Cliff = 'cIc2',
	icecrown_Glacier_Snow_Cliff = 'cIc1',
	lordaeron_Fall_Dirt_Cliff = 'cFc2',
	lordaeron_Fall_Grass_Cliff = 'cFc1',
	lordaeron_Summer_Dirt_Cliff = 'cLc2',
	lordaeron_Summer_Grass_Cliff = 'cLc1',
	lordaeron_Winter_Grass_Cliff = 'cWc2',
	lordaeron_Winter_Snow_Cliff = 'cWc1',
	northrend_Dirt_Cliff = 'cNc2',
	northrend_Snow_Cliff = 'cNc1',
	outland_Abyss_Cliff = 'cOc1',
	outland_Rough_Dirt_Cliff = 'cOc2',
	sunken_Ruins_Dirt_Cliff = 'cZc2',
	sunken_Ruins_Large_Bricks_Cliff = 'cZc1',
	underground_Dirt_Cliff = 'cGc2',
	underground_Square_Tiles_Cliff = 'cGc1',
	village_Dirt_Cliff = 'cVc2',
	village_Grass_Thick_Cliff = 'cVc1',
	village_Fall_Dirt_Cliff = 'cQc2',
	village_Fall_Grass_Thick_Cliff = 'cQc1',
}
