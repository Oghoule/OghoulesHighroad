-- Oghoule's Highroad : donnees fixes (ordre des zones, donjons, transports, points de vol)
local ADDON, ns = ...
local D = {}
ns.Data = D

D.CHAIN = {
    Human = { "elwynn" },
}
-- v1.52 : zones sautees par le parcours Bande de guerre (donjons imbriques), cle de guide -> true.
-- A remplir avec le contenu du parcours (etude_donjons.md, outils) ; verifier qu'aucune quete d'une autre
-- zone n'en depend (prerequis) avant d'en ajouter une.
D.WARBAND_SKIP = {}
-- v1.52 : duree d'un premier passage efficace (min, premier -> dernier monstre), pour l'estimation de l'etape
-- « Donjon » (meme table que le simulateur audit/time.lua : BFD chronometre sur Forever, les autres d'apres les forums)
D.DUNGEON_RUN = { rfc = 30, wc = 70, rol = 45, sfk = 50, bfd = 50, rfk = 55, sm_gy = 25, sm_lib = 35, dalaran = 50,
    rfd = 60, sm_arm = 40, sm_cath = 45, uld = 75, mara_out = 60, mara_in = 50, zf = 65, st = 75, brd = 180, lbrs = 80,
    scholo = 100, strat_live = 80, strat_ud = 80 }
-- Notes ecrites a la main pour l'etape « Faire » des chaines de quetes (guide « chain ») : { fr, en }
D.CHAINNOTES = {
    -- A Moon-Kissed Blade (paladin, Diplomatic Incident) : lieux confirmes par l'auteur le 2026-11-24
    [95036] = { "Trois donjons : Whitestone Oak Lumber dans Deadmines (Westfall), la gemme Kor dans Blackfathom Deeps (cote ouest d'Ashenvale) et Enchanted Silver Ingot dans Shadowfang Keep (Silverpine).",
                "Three dungeons: Whitestone Oak Lumber in the Deadmines (Westfall), the Kor gem in Blackfathom Deeps (west coast of Ashenvale) and the Enchanted Silver Ingot in Shadowfang Keep (Silverpine)." },
}
D.MAXLVL = { elwynn = 11 }

-- Donjons proposes (niveaux conseilles). name = francais, en = anglais si different (sinon « : » colle, DungeonName)
D.DUNGEONS = {}
D.IS_DUNGEON = {}
for _, d in ipairs(D.DUNGEONS) do D.IS_DUNGEON[d.key] = d end

D.MINLVL = { elwynn = 1 }
D.MAIN_ORDER = { "elwynn" }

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
D.TRANSPORTS = {}

-- Points de vol Horde (positions des maitres de vol : base Questie de Forever).
-- key = morceau du nom affiche sur la carte de vol du jeu, pour reconnaitre les trajets appris.
-- Passages a pied entre zones (estimations ; l'addon apprend les vrais passages quand tu les traverses).
-- m,x,y : position sur une des deux cartes ; z : les deux zones reliees ; cost : surcout (ascenseur, etc.)
D.GATES = {}

-- v1.58 (preparation de la version Alliance) : ce qui depend du camp, sorti du moteur.
D.FACTION = "Alliance"
D.FACTION_NAME = { fr = "l'Alliance", en = "the Alliance" }   -- message de veille
D.SKY_BIT = 2 ^ 32                  -- bit de race des Skyborne Alliance dans Questie
-- villes fermees : on y entre par la porte (Near.CityGatePoint), pas de porte entre zones (Legs.lua)
D.WALLED = { [1453] = true, [1455] = true, [1457] = true }                       -- Stormwind, Ironforge, Darnassus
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
}

-- v1.55 : duree de base des vols, en secondes (depart > arrivee, cles de D.FLIGHTS), pour choisir entre
-- voler et marcher (Route.FlyTime). Source : base de l'addon InFlight Classic (TotalPackage), WoW Classic,
-- relevee le 2026-11-28 ; comparee aux 15 vols mesures par l'auteur sur Forever : 13 a 1 s pres, pire ecart 8 s.
-- Ta propre mesure (HighroadDropDB._flyT) remplace la valeur de cette table. Rog'mar (Forever) : pas de duree.
D.FLY_TIME = {}
