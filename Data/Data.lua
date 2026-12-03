-- Oghoule's Highroad : donnees fixes (ordre des zones, donjons, transports, points de vol)
local ADDON, ns = ...
local D = {}
ns.Data = D

D.CHAIN = {
    Human = { "elwynn", "westfall", "redridge", "wetlands", "ashenvale", "duskwood", "ashenhaut", "wethaut", "hillsbrad", "stv", "desolace", "dustwallow", "arathi2", "badlands", "riverglades", "stv2", "tanaris", "feralas", "hinterlands", "searing", "tanaris2", "ungoro", "azshara", "felwood", "steppes", "wpl", "epl", "winterspring", "hyjal", "silithus" },
    Dwarf = { "dunmorogh", "lochmodan", "redridge", "wetlands", "ashenvale", "duskwood", "ashenhaut", "wethaut", "hillsbrad", "stv", "desolace", "dustwallow", "arathi2", "badlands", "riverglades", "stv2", "tanaris", "feralas", "hinterlands", "searing", "tanaris2", "ungoro", "azshara", "felwood", "steppes", "wpl", "epl", "winterspring", "hyjal", "silithus" },
    Gnome = { "dunmorogh", "lochmodan", "redridge", "wetlands", "ashenvale", "duskwood", "ashenhaut", "wethaut", "hillsbrad", "stv", "desolace", "dustwallow", "arathi2", "badlands", "riverglades", "stv2", "tanaris", "feralas", "hinterlands", "searing", "tanaris2", "ungoro", "azshara", "felwood", "steppes", "wpl", "epl", "winterspring", "hyjal", "silithus" },
    NightElf = { "teldrassil", "darkshore", "redridge", "wetlands", "ashenvale", "duskwood", "ashenhaut", "wethaut", "hillsbrad", "stv", "desolace", "dustwallow", "arathi2", "badlands", "riverglades", "stv2", "tanaris", "feralas", "hinterlands", "searing", "tanaris2", "ungoro", "azshara", "felwood", "steppes", "wpl", "epl", "winterspring", "hyjal", "silithus" },
    Skyborne = { "zephras", "westfall", "redridge", "wetlands", "ashenvale", "duskwood", "ashenhaut", "wethaut", "hillsbrad", "stv", "desolace", "dustwallow", "arathi2", "badlands", "riverglades", "stv2", "tanaris", "feralas", "hinterlands", "searing", "tanaris2", "ungoro", "azshara", "felwood", "steppes", "wpl", "epl", "winterspring", "hyjal", "silithus" },   -- Skyborne cote Alliance (Flow.MyChain : race absente des chaines classiques)
}
-- v1.52 : zones sautees par le parcours Bande de guerre (donjons imbriques), cle de guide -> true.
-- A remplir avec le contenu du parcours (etude_donjons.md, outils) ; verifier qu'aucune quete d'une autre
-- zone n'en depend (prerequis) avant d'en ajouter une.
D.WARBAND_SKIP = { ashenhaut = true, winterspring = true }
-- v1.52 : duree d'un premier passage efficace (min, premier -> dernier monstre), pour l'estimation de l'etape
-- « Donjon » (meme table que le simulateur audit/time.lua : BFD chronometre sur Forever, les autres d'apres les forums)
D.DUNGEON_RUN = { thanes = 40, dmines = 60, stocks = 45, bfd = 75, gnomer = 90, excav = 60, dalaran = 50, rfk = 55, sm_gy = 25, sm_lib = 35, sm_arm = 40, sm_cath = 45, rfd = 60, uld = 75, mara_out = 60, mara_in = 50, zf = 65, st = 75, brd = 180, lbrs = 80, scholo = 100, strat_live = 80, strat_ud = 80 }
-- Notes ecrites a la main pour l'etape « Faire » des chaines de quetes (guide « chain ») : { fr, en }
D.CHAINNOTES = {
    -- A Moon-Kissed Blade (paladin, Diplomatic Incident) : lieux confirmes par l'auteur le 2026-11-24
    [95036] = { "Trois donjons : Whitestone Oak Lumber dans Deadmines (Westfall), la gemme Kor dans Blackfathom Deeps (cote ouest d'Ashenvale) et Enchanted Silver Ingot dans Shadowfang Keep (Silverpine).",
                "Three dungeons: Whitestone Oak Lumber in the Deadmines (Westfall), the Kor gem in Blackfathom Deeps (west coast of Ashenvale) and the Enchanted Silver Ingot in Shadowfang Keep (Silverpine)." },
}
D.MAXLVL = { elwynn = 11, dunmorogh = 12, teldrassil = 12, zephras = 12, westfall = 17, lochmodan = 17, darkshore = 19, redridge = 21, wetlands = 24, ashenvale = 26, duskwood = 31, ashenhaut = 31, wethaut = 32, hillsbrad = 36, stv = 38, desolace = 40, dustwallow = 42, arathi2 = 43, badlands = 44, riverglades = 46, stv2 = 47, tanaris = 48, feralas = 49, hinterlands = 51, searing = 51, tanaris2 = 52, ungoro = 55, azshara = 56, felwood = 57, steppes = 58, wpl = 59, epl = 60, winterspring = 60, hyjal = 60, silithus = 60 }

-- Donjons proposes (niveaux conseilles). name = francais, en = anglais si different (sinon « : » colle, DungeonName)
D.DUNGEONS = {
    { key = "thanes", name = "The Hall of Thanes", min = 10, max = 18 },
    { key = "dmines", name = "Deadmines", min = 17, max = 24 },
    { key = "stocks", name = "The Stockade", min = 22, max = 30 },
    { key = "bfd", name = "Blackfathom Deeps", min = 23, max = 30 },
    { key = "gnomer", name = "Gnomeregan", min = 26, max = 34 },
    { key = "excav", name = "Excavation Site", min = 26, max = 33 },
    { key = "rfk", name = "Razorfen Kraul", min = 25, max = 30 },
    { key = "dalaran", name = "City of Dalaran", min = 30, max = 37 },
    { key = "sm_gy", name = "Scarlet Monastery : Graveyard", min = 28, max = 34 },
    { key = "sm_lib", name = "Scarlet Monastery : Library", min = 31, max = 37 },
    { key = "sm_arm", name = "Scarlet Monastery : Armory", min = 34, max = 40 },
    { key = "sm_cath", name = "Scarlet Monastery : Cathedral", min = 36, max = 42 },
    { key = "rfd", name = "Razorfen Downs", min = 35, max = 42 },
    { key = "uld", name = "Uldaman", min = 37, max = 45 },
    { key = "zf", name = "Zul'Farrak", min = 43, max = 50 },
    { key = "mara_out", name = "Maraudon : ailes orange et violette", en = "Maraudon: Orange and Purple Wings", min = 41, max = 48 },
    { key = "mara_in", name = "Maraudon : intérieur", en = "Maraudon: Inner", min = 45, max = 52 },
    { key = "st", name = "Sunken Temple", min = 47, max = 55 },
    { key = "brd", name = "Blackrock Depths", min = 52, max = 60 },
    { key = "dm_e", name = "Dire Maul : est", en = "Dire Maul: East", min = 54, max = 58 },
    { key = "lbrs", name = "Lower Blackrock Spire", min = 55, max = 60 },
    { key = "dm_w", name = "Dire Maul : ouest", en = "Dire Maul: West", min = 56, max = 60 },
    { key = "ubrs", name = "Upper Blackrock Spire (groupe de 10)", en = "Upper Blackrock Spire (10-player group)", min = 58, max = 60 },
    { key = "scholo", name = "Scholomance", min = 57, max = 60 },
    { key = "strat_live", name = "Stratholme : côté écarlate", en = "Stratholme: Scarlet side", min = 57, max = 60 },
    { key = "strat_ud", name = "Stratholme : côté mort-vivant", en = "Stratholme: Undead side", min = 58, max = 60 },
}
D.IS_DUNGEON = {}
for _, d in ipairs(D.DUNGEONS) do D.IS_DUNGEON[d.key] = d end

D.MINLVL = { elwynn = 1, dunmorogh = 1, teldrassil = 1, zephras = 1, westfall = 10, lochmodan = 11, darkshore = 11, redridge = 15, wetlands = 19, ashenvale = 21, duskwood = 23, ashenhaut = 26, wethaut = 26, hillsbrad = 28, stv = 31, desolace = 34, dustwallow = 35, arathi2 = 38, badlands = 39, riverglades = 40, stv2 = 42, tanaris = 43, feralas = 45, hinterlands = 46, searing = 47, tanaris2 = 48, ungoro = 48, azshara = 50, felwood = 51, steppes = 52, wpl = 53, epl = 54, winterspring = 55, hyjal = 56, silithus = 57 }
D.MAIN_ORDER = { "zephras", "elwynn", "dunmorogh", "teldrassil", "westfall", "lochmodan", "darkshore", "redridge", "wetlands", "ashenvale", "duskwood", "ashenhaut", "wethaut", "hillsbrad", "stv", "desolace", "dustwallow", "arathi2", "badlands", "riverglades", "stv2", "tanaris", "feralas", "hinterlands", "searing", "tanaris2", "ungoro", "azshara", "felwood", "steppes", "wpl", "epl", "winterspring", "hyjal", "silithus" }

D.KALIMDOR, D.EK = 1414, 1415
-- Zones ajoutees par Forever : leur numero de carte est retrouve en jeu par leur nom (Core.lua, ResolveNewMaps).
D.NEWMAPS = {
    [-16591] = { "The Riverglades", "Riverglades" },
    [-16651] = { "Shen'dralas", "Shen'Dralas", "Valley of Bones" },
    [-16593] = { "Zephras Isle" },
    [-616] = { "Mount Hyjal", "Mont Hyjal", "Hyjal" },
}
D.CONT_FALLBACK = {}
for _, m in ipairs({ 1411, 1412, 1413, 1454, 1456, 1450, 1440, 1442, 1441, 1443, 1444, 1445, 1446, 1447, 1448,
                     1449, 1451, 1452, 1438, 1439, 1457 }) do D.CONT_FALLBACK[m] = D.KALIMDOR end
for _, m in ipairs({ 1416, 1417, 1418, 1419, 1420, 1421, 1422, 1423, 1424, 1425, 1426, 1427, 1428, 1429, 1430,
                     1431, 1432, 1433, 1434, 1435, 1436, 1437, 1453, 1455, 1458 }) do D.CONT_FALLBACK[m] = D.EK end

-- Positions des maitres de zeppelin et des shipmasters (Grimble, Grizzlowe) : base Questie de Forever.
D.TRANSPORTS = {
    { id = "boat_men_ther", kind = "boat", from = { 1437, 4.7, 63.8 }, to = { 1445, 71.7, 56.7 }, dest = "Theramore", where = "dockMenethil" },
    { id = "boat_ther_men", kind = "boat", from = { 1445, 71.7, 56.7 }, to = { 1437, 4.7, 63.8 }, dest = "Menethil Harbor", where = "dockTheramore" },
    { id = "boat_men_aub", kind = "boat", from = { 1437, 4.5, 56.7 }, to = { 1439, 32.3, 44.1 }, dest = "Auberdine", where = "dockMenethil" },
    { id = "boat_aub_men", kind = "boat", from = { 1439, 32.3, 44.1 }, to = { 1437, 4.5, 56.7 }, dest = "Menethil Harbor", where = "dockAuberdine" },
    { id = "boat_aub_rut", kind = "boat", from = { 1439, 33.3, 39.8 }, to = { 1438, 54.8, 97.2 }, dest = "Rut'theran Village", where = "dockAuberdine" },
    { id = "boat_rut_aub", kind = "boat", from = { 1438, 54.8, 97.2 }, to = { 1439, 33.3, 39.8 }, dest = "Auberdine", where = "dockRuttheran" },
    -- bateaux ajoutes par Forever : Auberdine <-> port de Stormwind, Menethil <-> sud de Hillsbrad
    { id = "boat_aub_sw", kind = "boat", from = { 1439, 30.5, 40.9 }, to = { 1453, 21.8, 56.9 }, dest = "Stormwind", where = "dockAuberdine" },
    { id = "boat_sw_aub", kind = "boat", from = { 1453, 21.8, 56.9 }, to = { 1439, 30.5, 40.9 }, dest = "Auberdine", where = "dockStormwind" },
    { id = "boat_men_hb", kind = "boat", from = { 1437, 4.5, 56.7 }, to = { 1424, 50.7, 70.4 }, dest = "Hillsbrad", where = "dockMenethil" },
    { id = "boat_hb_men", kind = "boat", from = { 1424, 50.7, 70.4 }, to = { 1437, 4.5, 56.7 }, dest = "Menethil Harbor", where = "dockSouthshore" },
    -- Feralas : Feathermoon Stronghold (ile, D.ISLANDS) <-> la cote ; courte traversee : cost plus bas que RIDE
    { id = "boat_fm_coast", kind = "boat", cost = 1200, from = { 1444, 31.0, 39.5 }, to = { 1444, 43.1, 42.8 }, dest = "Forgotten Coast", where = "dockFeathermoon" },
    { id = "boat_coast_fm", kind = "boat", cost = 1200, from = { 1444, 43.1, 42.8 }, to = { 1444, 31.0, 39.5 }, dest = "Feathermoon Stronghold", where = "dockForgottenCoast" },
    -- tram de Deeprun : entrees (SPF Data/Portals.lua, AreaTrigger 2173 / 2175), cadres de Data/Zones.lua ;
    -- cost = attente moyenne + trajet + marche dans le tunnel (~140 s a 7 m/s)
    { id = "tram_sw_if", kind = "tram", cost = 1000, from = { 1453, 69.6, 30.3 }, to = { 1455, 78.0, 51.4 }, dest = "Ironforge", where = "tramStormwind" },
    { id = "tram_if_sw", kind = "tram", cost = 1000, from = { 1455, 78.0, 51.4 }, to = { 1453, 69.6, 30.3 }, dest = "Stormwind", where = "tramIronforge" },
    -- navire du ciel Zephras Isle <-> Alterac (Forever, Skyborne ; SPF trajet 11398, quais 20 et 21 ; cadre de l'ile :
    -- SPF Data/Taxi.lua › Landmasses), 2026-12-02
    { id = "sky_zeph_dal", kind = "sky", from = { -16593, 65.8, 83.8 }, to = { 1416, 12.8, 51.2 }, dest = "Dalaran", where = "skyZephras" },
    { id = "sky_dal_zeph", kind = "sky", from = { 1416, 12.8, 51.2 }, to = { -16593, 65.8, 83.8 }, dest = "Zephras Isle", where = "skyAlterac" },
    -- neutres (comme Warpath)
    { id = "boat_rat_bb", kind = "boat", from = { 1413, 63.5, 38.6 }, to = { 1434, 26.1, 73.3 }, dest = "Booty Bay", where = "dockRatchet" },
    { id = "boat_bb_rat", kind = "boat", from = { 1434, 26.1, 73.3 }, to = { 1413, 63.5, 38.6 }, dest = "Ratchet", where = "dockBB" },
    { id = "boat_tan_rg", kind = "boat", from = { 1446, 67.5, 23.0 }, to = { -16591, 78.0, 52.5 }, dest = "Powderfuse Port", where = "dockSteamwheedle" },
    { id = "boat_rg_tan", kind = "boat", from = { -16591, 78.0, 52.5 }, to = { 1446, 67.5, 23.0 }, dest = "Steamwheedle Port", where = "dockPowderfuse" },
}

-- Points de vol Horde (positions des maitres de vol : base Questie de Forever).
-- key = morceau du nom affiche sur la carte de vol du jeu, pour reconnaitre les trajets appris.
-- v1.58 : iles sans passage a pied (Route.lua, SpotZone) : { key, m, x, y, r } = centre et rayon en % de la carte ;
-- reliees au reste seulement par leur bateau (D.TRANSPORTS). Aucune pour la Horde (Highroad : Feathermoon).
D.ISLANDS = { { key = "isle_feathermoon", m = 1444, x = 29.5, y = 46.0, r = 6 } }

-- Passages a pied entre zones (estimations ; l'addon apprend les vrais passages quand tu les traverses).
-- m,x,y : position sur une des deux cartes ; z : les deux zones reliees ; cost : surcout (ascenseur, etc.)
D.GATES = {
    -- portes des capitales : calculees avec gps/villes.lua (cartes de marche de SPF ; methode validee sur Orgrimmar et Undercity)
    { m = 1429, x = 31.8, y = 49.3, z = { 1429, 1453 } },              -- porte de Stormwind (bout du pont, vallee des Heros)
    { m = 1426, x = 53.2, y = 35.9, z = { 1426, 1455 } },              -- porte d'Ironforge
    { m = 1438, x = 33.1, y = 55.3, z = { 1438, 1457 } },              -- sortie est de Darnassus (vers Dolanaar)
    { m = 1413, x = 35.2, y = 27.8, z = { 1413, 1442 } },              -- Barrens -> Stonetalon (Windshear)
    { m = 1442, x = 77.5, y = 96.0, z = { 1413, 1442 } },              -- Barrens -> Malaka'Jin
    { m = 1413, x = 48.5, y = 4.8, z = { 1413, 1440 } },               -- Mor'shan -> Ashenvale
    { m = 1441, x = 31.9, y = 21.8, z = { 1413, 1441 }, cost = 60 },   -- Grande Ascension
    { m = 1442, x = 78.6, y = 42.6, z = { 1442, 1440 } },              -- Talondeep Path
    { m = 1443, x = 54.5, y = 5.0, z = { 1442, 1443 } },               -- Stonetalon -> Desolace
    { m = 1424, x = 14.0, y = 46.5, z = { 1421, 1424 } },              -- Silverpine -> Hillsbrad
}

-- v1.58 (preparation de la version Alliance) : ce qui depend du camp, sorti du moteur.
D.FACTION = "Alliance"
D.FACTION_NAME = { fr = "l'Alliance", en = "the Alliance" }   -- message de veille
D.SKY_BIT = 2 ^ 32                  -- bit de race des Skyborne Alliance dans Questie
-- villes fermees : on y entre par la porte (Near.CityGatePoint), pas de porte entre zones (Legs.lua)
D.WALLED = { [1453] = true, [1455] = true, [1457] = true }                       -- Stormwind, Ironforge, Darnassus
-- v1.62 : point a atteindre avant une porte entre zones (Legs.GatePoint), du cote de sa carte : bas d'une montee...
-- Cle = "zone a-zone b" (plus petit numero d'abord). Releve en jeu par l'auteur.
D.GATE_VIA = {
    ["1412-1443"] = { { 1412, 40.1, 17.6 } },   -- Mulgore -> Desolace : bas de la montee du Skywatcher Plateau
}
D.QM_CITIES = { [1453] = "Stormwind", [1455] = "Ironforge", [1457] = "Darnassus" } -- capitales de l'Intendance
D.ZEP_CAPITALS = { [1453] = true, [1455] = true }   -- quetes speciales proposees a Stormwind et Ironforge

-- Grottes dans les villes (v1.41) : PNJ a l'interieur ; la fleche vise l'entree tant que tu es dehors.
-- npcs = noms exacts (Intendance) ; at = positions des PNJ (etapes du guide). Entree relevee en jeu (2026-11-18).
-- /highroad passage grotte remplace l'entree par ta position (HighroadDropDB._cityCave).
D.CITYCAVES = {}

D.FLIGHTS = {
    { key = "Stormwind", name = "Stormwind", m = 1453, x = 71.3, y = 72.2 },
    { key = "Ironforge", name = "Ironforge", m = 1455, x = 55.5, y = 47.7 },
    { key = "Sentinel Hill", name = "Sentinel Hill", m = 1436, x = 56.6, y = 52.6 },
    { key = "Lakeshire", name = "Lakeshire", m = 1433, x = 25.5, y = 59.4 },
    { key = "Darkshire", name = "Darkshire", m = 1431, x = 77.5, y = 44.3 },
    { key = "Thelsamar", name = "Thelsamar", m = 1432, x = 33.9, y = 51.0 },
    { key = "Menethil", name = "Menethil Harbor", m = 1437, x = 9.5, y = 59.7 },
    { key = "Southshore", name = "Southshore", m = 1424, x = 49.3, y = 52.3 },
    { key = "Refuge Pointe", name = "Refuge Pointe", m = 1417, x = 45.7, y = 46.1 },
    { key = "Aerie Peak", name = "Aerie Peak", m = 1425, x = 11.1, y = 46.2 },
    { key = "Morgan's Vigil", name = "Morgan's Vigil", m = 1428, x = 84.3, y = 68.3 },
    { key = "Nethergarde", name = "Nethergarde Keep", m = 1419, x = 65.5, y = 24.3 },
    { key = "Chillwind", name = "Chillwind Camp", m = 1422, x = 42.9, y = 85.1 },
    { key = "Thorium Point", name = "Thorium Point", m = 1427, x = 37.9, y = 30.9 },
    { key = "Booty Bay", name = "Booty Bay", m = 1434, x = 27.5, y = 77.8 },
    { key = "Light's Hope", name = "Light's Hope Chapel", m = 1423, x = 71.8, y = 49.6 },
    { key = "Rut'theran", name = "Rut'theran Village", m = 1438, x = 58.4, y = 94.0 },
    { key = "Auberdine", name = "Auberdine", m = 1439, x = 36.3, y = 45.6 },
    { key = "Astranaar", name = "Astranaar", m = 1440, x = 34.4, y = 48.0 },
    { key = "Stonetalon Peak", name = "Stonetalon Peak", m = 1442, x = 36.4, y = 7.2 },
    { key = "Nijel's Point", name = "Nijel's Point", m = 1443, x = 64.7, y = 10.5 },
    { key = "Theramore", name = "Theramore", m = 1445, x = 67.5, y = 51.3 },
    { key = "Thalanaar", name = "Thalanaar", m = 1444, x = 89.5, y = 45.9 },
    { key = "Feathermoon", name = "Feathermoon", m = 1444, x = 30.2, y = 43.3 },
    { key = "Gadgetzan", name = "Gadgetzan", m = 1446, x = 51.0, y = 29.3 },
    { key = "Talrendis", name = "Talrendis Point", m = 1447, x = 11.9, y = 77.6 },
    { key = "Talonbranch", name = "Talonbranch Glade", m = 1448, x = 62.5, y = 24.2 },
    { key = "Everlook", name = "Everlook", m = 1452, x = 62.3, y = 36.6 },
    { key = "Moonglade", name = "Moonglade", m = 1450, x = 48.1, y = 67.3 },
    { key = "Cenarion Hold", name = "Cenarion Hold", m = 1451, x = 50.6, y = 34.5 },
    { key = "Ratchet", name = "Ratchet", m = 1413, x = 63.1, y = 37.2 },
    { key = "Marshal", name = "Marshal's Refuge", m = 1449, x = 45.2, y = 5.8 },
    { key = "Farholde", name = "Farholde Keep", m = -16591, x = 60.6, y = 81.6 },   -- Forever (Riverglades) : position SPF
}

-- v1.55 : duree de base des vols, en secondes (depart > arrivee, cles de D.FLIGHTS), pour choisir entre
-- voler et marcher (Route.FlyTime). Source : base de l'addon InFlight Classic (TotalPackage), WoW Classic,
-- relevee le 2026-11-28 ; comparee aux 15 vols mesures par l'auteur sur Forever : 13 a 1 s pres, pire ecart 8 s.
-- Ta propre mesure (HighroadDropDB._flyT) remplace la valeur de cette table. Rog'mar (Forever) : pas de duree.
D.FLY_TIME = {
    ["Aerie Peak"] = { ["Booty Bay"] = 711, ["Chillwind"] = 54, ["Darkshire"] = 563, ["Ironforge"] = 256, ["Lakeshire"] = 503, ["Light's Hope"] = 164, ["Menethil"] = 178, ["Morgan's Vigil"] = 439, ["Nethergarde"] = 642, ["Refuge Pointe"] = 75, ["Sentinel Hill"] = 544, ["Southshore"] = 68, ["Stormwind"] = 466, ["Thelsamar"] = 246, ["Thorium Point"] = 343 },
    ["Astranaar"] = { ["Auberdine"] = 148, ["Cenarion Hold"] = 670, ["Everlook"] = 328, ["Feathermoon"] = 511, ["Gadgetzan"] = 548, ["Marshal"] = 652, ["Moonglade"] = 299, ["Nijel's Point"] = 279, ["Ratchet"] = 285, ["Rut'theran"] = 232, ["Stonetalon Peak"] = 153, ["Talonbranch"] = 338, ["Talrendis"] = 150, ["Thalanaar"] = 553, ["Theramore"] = 391 },
    ["Auberdine"] = { ["Astranaar"] = 176, ["Cenarion Hold"] = 632, ["Everlook"] = 282, ["Feathermoon"] = 473, ["Gadgetzan"] = 699, ["Marshal"] = 724, ["Moonglade"] = 151, ["Nijel's Point"] = 291, ["Ratchet"] = 436, ["Rut'theran"] = 84, ["Stonetalon Peak"] = 181, ["Talonbranch"] = 190, ["Talrendis"] = 301, ["Thalanaar"] = 628, ["Theramore"] = 542 },
    ["Booty Bay"] = { ["Aerie Peak"] = 777, ["Chillwind"] = 773, ["Darkshire"] = 175, ["Ironforge"] = 479, ["Lakeshire"] = 235, ["Light's Hope"] = 828, ["Menethil"] = 607, ["Morgan's Vigil"] = 296, ["Nethergarde"] = 272, ["Refuge Pointe"] = 720, ["Sentinel Hill"] = 181, ["Southshore"] = 714, ["Stormwind"] = 220, ["Thelsamar"] = 580, ["Thorium Point"] = 400 },
    ["Cenarion Hold"] = { ["Astranaar"] = 676, ["Auberdine"] = 643, ["Everlook"] = 756, ["Feathermoon"] = 175, ["Gadgetzan"] = 189, ["Marshal"] = 92, ["Moonglade"] = 794, ["Nijel's Point"] = 402, ["Ratchet"] = 458, ["Rut'theran"] = 727, ["Stonetalon Peak"] = 522, ["Talonbranch"] = 833, ["Talrendis"] = 578, ["Thalanaar"] = 330, ["Theramore"] = 343 },
    ["Chillwind"] = { ["Aerie Peak"] = 66, ["Booty Bay"] = 716, ["Darkshire"] = 568, ["Ironforge"] = 261, ["Lakeshire"] = 508, ["Light's Hope"] = 147, ["Menethil"] = 195, ["Morgan's Vigil"] = 444, ["Nethergarde"] = 647, ["Refuge Pointe"] = 141, ["Sentinel Hill"] = 549, ["Southshore"] = 85, ["Stormwind"] = 471, ["Thelsamar"] = 312, ["Thorium Point"] = 348 },
    ["Darkshire"] = { ["Aerie Peak"] = 617, ["Booty Bay"] = 171, ["Chillwind"] = 613, ["Ironforge"] = 319, ["Lakeshire"] = 60, ["Light's Hope"] = 668, ["Menethil"] = 447, ["Morgan's Vigil"] = 121, ["Nethergarde"] = 97, ["Refuge Pointe"] = 560, ["Sentinel Hill"] = 93, ["Southshore"] = 554, ["Stormwind"] = 88, ["Thelsamar"] = 420, ["Thorium Point"] = 225 },
    ["Everlook"] = { ["Astranaar"] = 329, ["Auberdine"] = 264, ["Cenarion Hold"] = 771, ["Feathermoon"] = 737, ["Gadgetzan"] = 574, ["Marshal"] = 678, ["Moonglade"] = 122, ["Nijel's Point"] = 555, ["Ratchet"] = 311, ["Rut'theran"] = 348, ["Stonetalon Peak"] = 445, ["Talonbranch"] = 122, ["Talrendis"] = 176, ["Thalanaar"] = 579, ["Theramore"] = 417 },
    ["Farholde"] = {  },
    ["Feathermoon"] = { ["Astranaar"] = 501, ["Auberdine"] = 468, ["Cenarion Hold"] = 159, ["Everlook"] = 727, ["Gadgetzan"] = 326, ["Marshal"] = 251, ["Moonglade"] = 619, ["Nijel's Point"] = 227, ["Ratchet"] = 429, ["Rut'theran"] = 552, ["Stonetalon Peak"] = 347, ["Talonbranch"] = 658, ["Talrendis"] = 549, ["Thalanaar"] = 155, ["Theramore"] = 314 },
    ["Gadgetzan"] = { ["Astranaar"] = 542, ["Auberdine"] = 690, ["Cenarion Hold"] = 197, ["Everlook"] = 567, ["Feathermoon"] = 356, ["Marshal"] = 104, ["Moonglade"] = 689, ["Nijel's Point"] = 488, ["Ratchet"] = 269, ["Rut'theran"] = 774, ["Stonetalon Peak"] = 608, ["Talonbranch"] = 672, ["Talrendis"] = 389, ["Thalanaar"] = 177, ["Theramore"] = 154 },
    ["Ironforge"] = { ["Aerie Peak"] = 298, ["Booty Bay"] = 455, ["Chillwind"] = 294, ["Darkshire"] = 307, ["Lakeshire"] = 247, ["Light's Hope"] = 349, ["Menethil"] = 128, ["Morgan's Vigil"] = 183, ["Nethergarde"] = 386, ["Refuge Pointe"] = 241, ["Sentinel Hill"] = 288, ["Southshore"] = 235, ["Stormwind"] = 210, ["Thelsamar"] = 101, ["Thorium Point"] = 87 },
    ["Lakeshire"] = { ["Aerie Peak"] = 557, ["Booty Bay"] = 231, ["Chillwind"] = 553, ["Darkshire"] = 60, ["Ironforge"] = 259, ["Light's Hope"] = 608, ["Menethil"] = 387, ["Morgan's Vigil"] = 61, ["Nethergarde"] = 157, ["Refuge Pointe"] = 500, ["Sentinel Hill"] = 133, ["Southshore"] = 494, ["Stormwind"] = 113, ["Thelsamar"] = 360, ["Thorium Point"] = 165 },
    ["Light's Hope"] = { ["Aerie Peak"] = 163, ["Booty Bay"] = 824, ["Chillwind"] = 150, ["Darkshire"] = 676, ["Ironforge"] = 369, ["Lakeshire"] = 616, ["Menethil"] = 341, ["Morgan's Vigil"] = 552, ["Nethergarde"] = 755, ["Refuge Pointe"] = 238, ["Sentinel Hill"] = 657, ["Southshore"] = 231, ["Stormwind"] = 579, ["Thelsamar"] = 409, ["Thorium Point"] = 456 },
    ["Marshal"] = { ["Astranaar"] = 646, ["Auberdine"] = 737, ["Cenarion Hold"] = 94, ["Everlook"] = 671, ["Feathermoon"] = 269, ["Gadgetzan"] = 104, ["Moonglade"] = 793, ["Nijel's Point"] = 496, ["Ratchet"] = 373, ["Rut'theran"] = 821, ["Stonetalon Peak"] = 616, ["Talonbranch"] = 776, ["Talrendis"] = 493, ["Thalanaar"] = 281, ["Theramore"] = 258 },
    ["Menethil"] = { ["Aerie Peak"] = 178, ["Booty Bay"] = 544, ["Chillwind"] = 188, ["Darkshire"] = 396, ["Ironforge"] = 89, ["Lakeshire"] = 336, ["Light's Hope"] = 335, ["Morgan's Vigil"] = 272, ["Nethergarde"] = 475, ["Refuge Pointe"] = 113, ["Sentinel Hill"] = 377, ["Southshore"] = 107, ["Stormwind"] = 299, ["Thelsamar"] = 163, ["Thorium Point"] = 176 },
    ["Moonglade"] = { ["Astranaar"] = 318, ["Auberdine"] = 142, ["Cenarion Hold"] = 774, ["Everlook"] = 131, ["Feathermoon"] = 615, ["Gadgetzan"] = 705, ["Marshal"] = 809, ["Nijel's Point"] = 433, ["Ratchet"] = 442, ["Rut'theran"] = 226, ["Stonetalon Peak"] = 323, ["Talonbranch"] = 61, ["Talrendis"] = 307, ["Thalanaar"] = 710, ["Theramore"] = 548 },
    ["Morgan's Vigil"] = { ["Aerie Peak"] = 496, ["Booty Bay"] = 295, ["Chillwind"] = 492, ["Darkshire"] = 124, ["Ironforge"] = 198, ["Lakeshire"] = 64, ["Light's Hope"] = 547, ["Menethil"] = 326, ["Nethergarde"] = 210, ["Refuge Pointe"] = 439, ["Sentinel Hill"] = 197, ["Southshore"] = 433, ["Stormwind"] = 151, ["Thelsamar"] = 299, ["Thorium Point"] = 104 },
    ["Nethergarde"] = { ["Aerie Peak"] = 703, ["Booty Bay"] = 262, ["Chillwind"] = 699, ["Darkshire"] = 91, ["Ironforge"] = 405, ["Lakeshire"] = 151, ["Light's Hope"] = 754, ["Menethil"] = 533, ["Morgan's Vigil"] = 207, ["Refuge Pointe"] = 646, ["Sentinel Hill"] = 184, ["Southshore"] = 640, ["Stormwind"] = 179, ["Thelsamar"] = 506, ["Thorium Point"] = 311 },
    ["Nijel's Point"] = { ["Astranaar"] = 274, ["Auberdine"] = 282, ["Cenarion Hold"] = 391, ["Everlook"] = 564, ["Feathermoon"] = 232, ["Gadgetzan"] = 465, ["Marshal"] = 483, ["Moonglade"] = 433, ["Ratchet"] = 423, ["Rut'theran"] = 366, ["Stonetalon Peak"] = 120, ["Talonbranch"] = 472, ["Talrendis"] = 424, ["Thalanaar"] = 387, ["Theramore"] = 308 },
    ["Ratchet"] = { ["Astranaar"] = 285, ["Auberdine"] = 433, ["Cenarion Hold"] = 460, ["Everlook"] = 310, ["Feathermoon"] = 447, ["Gadgetzan"] = 263, ["Marshal"] = 367, ["Moonglade"] = 432, ["Nijel's Point"] = 440, ["Rut'theran"] = 517, ["Stonetalon Peak"] = 438, ["Talonbranch"] = 415, ["Talrendis"] = 132, ["Thalanaar"] = 268, ["Theramore"] = 106 },
    ["Refuge Pointe"] = { ["Aerie Peak"] = 72, ["Booty Bay"] = 670, ["Chillwind"] = 126, ["Darkshire"] = 522, ["Ironforge"] = 215, ["Lakeshire"] = 462, ["Light's Hope"] = 236, ["Menethil"] = 126, ["Morgan's Vigil"] = 398, ["Nethergarde"] = 601, ["Sentinel Hill"] = 503, ["Southshore"] = 86, ["Stormwind"] = 425, ["Thelsamar"] = 171, ["Thorium Point"] = 302 },
    ["Rut'theran"] = { ["Astranaar"] = 262, ["Auberdine"] = 86, ["Cenarion Hold"] = 718, ["Everlook"] = 368, ["Feathermoon"] = 559, ["Gadgetzan"] = 785, ["Marshal"] = 810, ["Moonglade"] = 237, ["Nijel's Point"] = 377, ["Ratchet"] = 522, ["Stonetalon Peak"] = 267, ["Talonbranch"] = 276, ["Talrendis"] = 387, ["Thalanaar"] = 714, ["Theramore"] = 628 },
    ["Sentinel Hill"] = { ["Aerie Peak"] = 643, ["Booty Bay"] = 185, ["Chillwind"] = 639, ["Darkshire"] = 97, ["Ironforge"] = 345, ["Lakeshire"] = 130, ["Light's Hope"] = 694, ["Menethil"] = 473, ["Morgan's Vigil"] = 191, ["Nethergarde"] = 194, ["Refuge Pointe"] = 586, ["Southshore"] = 580, ["Stormwind"] = 86, ["Thelsamar"] = 446, ["Thorium Point"] = 295 },
    ["Southshore"] = { ["Aerie Peak"] = 71, ["Booty Bay"] = 654, ["Chillwind"] = 81, ["Darkshire"] = 506, ["Ironforge"] = 199, ["Lakeshire"] = 446, ["Light's Hope"] = 228, ["Menethil"] = 110, ["Morgan's Vigil"] = 382, ["Nethergarde"] = 585, ["Refuge Pointe"] = 74, ["Sentinel Hill"] = 487, ["Stormwind"] = 409, ["Thelsamar"] = 245, ["Thorium Point"] = 286 },
    ["Stonetalon Peak"] = { ["Astranaar"] = 154, ["Auberdine"] = 177, ["Cenarion Hold"] = 517, ["Everlook"] = 459, ["Feathermoon"] = 358, ["Gadgetzan"] = 591, ["Marshal"] = 609, ["Moonglade"] = 328, ["Nijel's Point"] = 126, ["Ratchet"] = 439, ["Rut'theran"] = 261, ["Talonbranch"] = 367, ["Talrendis"] = 304, ["Thalanaar"] = 513, ["Theramore"] = 434 },
    ["Stormwind"] = { ["Aerie Peak"] = 557, ["Booty Bay"] = 245, ["Chillwind"] = 553, ["Darkshire"] = 116, ["Ironforge"] = 259, ["Lakeshire"] = 113, ["Light's Hope"] = 608, ["Menethil"] = 387, ["Morgan's Vigil"] = 157, ["Nethergarde"] = 176, ["Refuge Pointe"] = 500, ["Sentinel Hill"] = 78, ["Southshore"] = 494, ["Thelsamar"] = 360, ["Thorium Point"] = 261 },
    ["Talonbranch"] = { ["Astranaar"] = 364, ["Auberdine"] = 188, ["Cenarion Hold"] = 820, ["Everlook"] = 121, ["Feathermoon"] = 661, ["Gadgetzan"] = 680, ["Marshal"] = 784, ["Moonglade"] = 67, ["Nijel's Point"] = 479, ["Ratchet"] = 417, ["Rut'theran"] = 272, ["Stonetalon Peak"] = 369, ["Talrendis"] = 282, ["Thalanaar"] = 685, ["Theramore"] = 523 },
    ["Talrendis"] = { ["Astranaar"] = 153, ["Auberdine"] = 301, ["Cenarion Hold"] = 595, ["Everlook"] = 178, ["Feathermoon"] = 582, ["Gadgetzan"] = 398, ["Marshal"] = 502, ["Moonglade"] = 300, ["Nijel's Point"] = 432, ["Ratchet"] = 135, ["Rut'theran"] = 385, ["Stonetalon Peak"] = 306, ["Talonbranch"] = 283, ["Thalanaar"] = 403, ["Theramore"] = 241 },
    ["Thalanaar"] = { ["Astranaar"] = 547, ["Auberdine"] = 647, ["Cenarion Hold"] = 338, ["Everlook"] = 572, ["Feathermoon"] = 179, ["Gadgetzan"] = 171, ["Marshal"] = 275, ["Moonglade"] = 694, ["Nijel's Point"] = 406, ["Ratchet"] = 274, ["Rut'theran"] = 731, ["Stonetalon Peak"] = 526, ["Talonbranch"] = 677, ["Talrendis"] = 394, ["Theramore"] = 159 },
    ["Thelsamar"] = { ["Aerie Peak"] = 236, ["Booty Bay"] = 564, ["Chillwind"] = 290, ["Darkshire"] = 416, ["Ironforge"] = 109, ["Lakeshire"] = 356, ["Light's Hope"] = 400, ["Menethil"] = 153, ["Morgan's Vigil"] = 292, ["Nethergarde"] = 495, ["Refuge Pointe"] = 164, ["Sentinel Hill"] = 397, ["Southshore"] = 250, ["Stormwind"] = 319, ["Thorium Point"] = 196 },
    ["Theramore"] = { ["Astranaar"] = 388, ["Auberdine"] = 536, ["Cenarion Hold"] = 354, ["Everlook"] = 413, ["Feathermoon"] = 341, ["Gadgetzan"] = 157, ["Marshal"] = 261, ["Moonglade"] = 535, ["Nijel's Point"] = 334, ["Ratchet"] = 115, ["Rut'theran"] = 620, ["Stonetalon Peak"] = 454, ["Talonbranch"] = 518, ["Talrendis"] = 235, ["Thalanaar"] = 162 },
    ["Thorium Point"] = { ["Aerie Peak"] = 392, ["Booty Bay"] = 391, ["Chillwind"] = 388, ["Darkshire"] = 220, ["Ironforge"] = 94, ["Lakeshire"] = 160, ["Light's Hope"] = 443, ["Menethil"] = 222, ["Morgan's Vigil"] = 96, ["Nethergarde"] = 306, ["Refuge Pointe"] = 335, ["Sentinel Hill"] = 293, ["Southshore"] = 329, ["Stormwind"] = 247, ["Thelsamar"] = 195 },
}
