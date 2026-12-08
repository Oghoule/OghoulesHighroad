-- Oghoule's Warpath : quetes de metier (GENERE par profq.py). s = metier (skillLine), m = niveau de metier requis,
-- r = niveau requis, l = niveau de la quete, q = quete (fin de chaine), x = choix de specialisation, d = en donjon.
local ADDON, ns = ...
ns.ProfQuests = {
    { s = 129, m = 1, r = 4, l = 6, q = 96047 }, -- Camping 101: First Aid
    { s = 129, m = 1, r = 4, l = 6, q = 97919 }, -- Camping 101: First Aid
    { s = 129, m = 1, r = 4, l = 6, q = 97942 }, -- Camping 101: First Aid
    { s = 129, m = 1, r = 4, l = 6, q = 97965 }, -- Camping 101: First Aid
    { s = 129, m = 225, r = 35, l = 45, q = 6624 }, -- Triage
    { s = 164, m = 25, r = 1, l = 12, q = 1578 }, -- Supplying the Front
    { s = 164, m = 35, r = 1, l = 16, q = 1618 }, -- Gearing Redridge
    { s = 164, m = 1, r = 4, l = 6, q = 96044 }, -- Camping 101: Blacksmithing
    { s = 164, m = 1, r = 4, l = 6, q = 97916 }, -- Camping 101: Blacksmithing
    { s = 164, m = 1, r = 4, l = 6, q = 97939 }, -- Camping 101: Blacksmithing
    { s = 164, m = 1, r = 4, l = 6, q = 97964 }, -- Camping 101: Blacksmithing
    { s = 164, m = 1, r = 7, l = 10, q = 95217 }, -- The Quarry's Smith
    { s = 164, m = 210, r = 40, l = 45, q = 2765 }, -- Expert Blacksmith!
    { s = 164, m = 210, r = 40, l = 50, q = 3321, d = 1 }, -- Did You Lose This?
    { s = 164, m = 200, r = 40, l = 40, q = 5283, x = 1 }, -- The Art of the Armorsmith
    { s = 164, m = 200, r = 40, l = 40, q = 5284, x = 1 }, -- The Way of the Weaponsmith
    { s = 164, m = 250, r = 50, l = 60, q = 5305, x = 1, d = 1 }, -- Sweet Serenity
    { s = 164, m = 250, r = 50, l = 60, q = 5306, x = 1, d = 1 }, -- Snakestone of the Shadow Huntress
    { s = 164, m = 250, r = 50, l = 60, q = 5307, x = 1, d = 1 }, -- Corruption
    { s = 164, m = 270, r = 55, l = 60, q = 5103 }, -- Hot Fiery Death
    { s = 164, m = 270, r = 55, l = 60, q = 5127, d = 1 }, -- The Demon Forge
    { s = 165, m = 1, r = 4, l = 6, q = 96031 }, -- Camping 101: Leatherworking
    { s = 165, m = 1, r = 4, l = 6, q = 97922 }, -- Camping 101: Leatherworking
    { s = 165, m = 1, r = 4, l = 6, q = 97946 }, -- Camping 101: Leatherworking
    { s = 165, m = 1, r = 4, l = 6, q = 97969 }, -- Camping 101: Leatherworking
    { s = 165, m = 90, r = 8, l = 18, q = 1582 }, -- Moonglow Vest
    { s = 165, m = 225, r = 40, l = 55, q = 5141, x = 1 }, -- Dragonscale Leatherworking
    { s = 165, m = 225, r = 40, l = 55, q = 5143, x = 1 }, -- Tribal Leatherworking
    { s = 165, m = 225, r = 40, l = 55, q = 5144, x = 1 }, -- Elemental Leatherworking
    { s = 171, m = 20, r = 4, l = 8, q = 1581 }, -- Elixirs for the Bladeleafs
    { s = 171, m = 1, r = 4, l = 6, q = 96045 }, -- Camping 101: Alchemy
    { s = 171, m = 1, r = 4, l = 6, q = 97915 }, -- Camping 101: Alchemy
    { s = 171, m = 1, r = 4, l = 6, q = 97938 }, -- Camping 101: Alchemy
    { s = 171, m = 1, r = 4, l = 6, q = 97963 }, -- Camping 101: Alchemy
    { s = 171, m = 1, r = 10, l = 10, q = 92110 }, -- My First Real Potion
    { s = 171, m = 210, r = 40, l = 44, q = 2501 }, -- Badlands Reagent Run II
    { s = 182, m = 1, r = 4, l = 6, q = 96055 }, -- Camping 101: Herbalism
    { s = 182, m = 1, r = 4, l = 6, q = 97921 }, -- Camping 101: Herbalism
    { s = 182, m = 1, r = 4, l = 6, q = 97944 }, -- Camping 101: Herbalism
    { s = 182, m = 1, r = 4, l = 6, q = 97968 }, -- Camping 101: Herbalism
    { s = 182, m = 1, r = 9, l = 16, q = 866 }, -- Root Samples
    { s = 182, m = 200, r = 48, l = 55, q = 4105 }, -- Salve via Gathering
    { s = 185, m = 1, r = 1, l = 7, q = 4161 }, -- Recipe of the Kaldorei
    { s = 185, m = 10, r = 9, l = 12, q = 2178 }, -- Easy Strider Living
    { s = 185, m = 50, r = 18, l = 25, q = 90 }, -- Seasoned Wolf Kabobs
    { s = 185, m = 225, r = 35, l = 45, q = 6610 }, -- Clamlette Surprise
    { s = 185, m = 285, r = 54, l = 57, q = 8317 }, -- Kitchen Assistance
    { s = 186, m = 1, r = 4, l = 6, q = 96046 }, -- Camping 101: Mining
    { s = 186, m = 1, r = 4, l = 6, q = 97923 }, -- Camping 101: Mining
    { s = 186, m = 1, r = 4, l = 6, q = 97948 }, -- Camping 101: Mining
    { s = 186, m = 1, r = 4, l = 6, q = 97970 }, -- Camping 101: Mining
    { s = 186, m = 1, r = 15, l = 30, q = 86776 }, -- Ingredients for the Forge
    { s = 186, m = 230, r = 40, l = 55, q = 4083, d = 1 }, -- The Spectral Chalice
    { s = 186, m = 200, r = 48, l = 55, q = 4104 }, -- Salve via Mining
    { s = 197, m = 1, r = 4, l = 6, q = 96057 }, -- Camping 101: Tailoring
    { s = 197, m = 1, r = 4, l = 6, q = 97925 }, -- Camping 101: Tailoring
    { s = 197, m = 1, r = 4, l = 6, q = 97950 }, -- Camping 101: Tailoring
    { s = 197, m = 1, r = 4, l = 6, q = 97973 }, -- Camping 101: Tailoring
    { s = 197, m = 230, r = 43, l = 50, q = 3402 }, -- The Undermarket
    { s = 197, m = 280, r = 50, l = 55, q = 6032 }, -- Sacred Cloth
    { s = 202, m = 1, r = 4, l = 6, q = 96058 }, -- Camping 101: Engineering
    { s = 202, m = 1, r = 4, l = 6, q = 97918 }, -- Camping 101: Engineering
    { s = 202, m = 1, r = 4, l = 6, q = 97941 }, -- Camping 101: Engineering
    { s = 202, m = 1, r = 4, l = 6, q = 98285 }, -- Camping 101: Engineering
    { s = 202, m = 1, r = 8, l = 15, q = 92911 }, -- Harvesting the Harvesters
    { s = 202, m = 200, r = 30, l = 47, q = 3639, x = 1 }, -- Show Your Work
    { s = 202, m = 200, r = 30, l = 47, q = 3641, x = 1 }, -- Show Your Work
    { s = 333, m = 1, r = 4, l = 6, q = 96059 }, -- Camping 101: Enchanting
    { s = 333, m = 1, r = 4, l = 6, q = 97917 }, -- Camping 101: Enchanting
    { s = 333, m = 1, r = 4, l = 6, q = 97940 }, -- Camping 101: Enchanting
    { s = 333, m = 1, r = 4, l = 6, q = 98286 }, -- Camping 101: Enchanting
    { s = 333, m = 1, r = 5, l = 7, q = 91753 }, -- An Enchanting Lesson
    { s = 333, m = 200, r = 48, l = 55, q = 4107 }, -- Salve via Disenchanting
    { s = 356, m = 1, r = 4, l = 6, q = 96050 }, -- Camping 101: Fishing
    { s = 356, m = 1, r = 4, l = 6, q = 97920 }, -- Camping 101: Fishing
    { s = 356, m = 1, r = 4, l = 6, q = 97943 }, -- Camping 101: Fishing
    { s = 356, m = 1, r = 4, l = 6, q = 97967 }, -- Camping 101: Fishing
    { s = 356, m = 30, r = 10, l = 12, q = 1580 }, -- Electropellers
    { s = 356, m = 225, r = 35, l = 45, q = 6607 }, -- Nat Pagle, Angler Extreme
    { s = 393, m = 1, r = 4, l = 6, q = 96056 }, -- Camping 101: Skinning
    { s = 393, m = 1, r = 4, l = 6, q = 97924 }, -- Camping 101: Skinning
    { s = 393, m = 1, r = 4, l = 6, q = 97949 }, -- Camping 101: Skinning
    { s = 393, m = 1, r = 4, l = 6, q = 97971 }, -- Camping 101: Skinning
    { s = 393, m = 1, r = 5, l = 8, q = 91751 }, -- Rough Wolf Pelts
    { s = 393, m = 200, r = 48, l = 55, q = 4106 }, -- Salve via Skinning
}
-- [id de fin de chaine] = { s = resume {fr, en}, w = pourquoi {fr, en}, sp = sorts appris, r = recompenses (id = recu, { ids } = au choix) }
-- Ecrit a la main dans profq_info.py (outils).
ns.ProfQuestInfo = {
    [866] = { s = { "Mebok Mizzyrix, à Ratchet, veut 8 échantillons de racines, cueillis sur les plantes des Barrens.", "Mebok Mizzyrix, in Ratchet, wants 8 Root Samples, gathered from Barrens plants." }, w = { "Une tunique en récompense (Spore-covered Tunic) et de l'XP facile en cueillant.", "A tunic as a reward (Spore-covered Tunic) and easy XP while gathering." }, r = { 5341 } },
    [2765] = { s = { "Aturk the Anvil (Orgrimmar) t'envoie à l'Ordre du mithril : Galvan the Ancient, à Stranglethorn, te demande beaucoup de barres de mithril, de fer et de vrai-argent.", "Aturk the Anvil (Orgrimmar) sends you to the Mithril Order: Galvan the Ancient, in Stranglethorn, asks for lots of mithril, iron and truesilver bars." }, w = { "Trois recettes d'armure Ornate Mithril, puis le Signet of Expertise.", "Three Ornate Mithril armor recipes, then the Signet of Expertise." }, r = { 7983, 7984, 7985, 8703 } },
    [3321] = { s = { "Suite de l'Ordre du mithril : Trenton Lighthammer, à Gadgetzan, te commande des pièces de mithril.", "More of the Mithril Order: Trenton Lighthammer, in Gadgetzan, orders mithril pieces from you." }, w = { "La recette Ornate Mithril Pants, puis la Glimmering Mithril Insignia.", "The Ornate Mithril Pants recipe, then the Glimmering Mithril Insignia." }, r = { 7983, 10418 } },
    [3402] = { s = { "Nilith Lokrav, à Searing Gorge, te fait éliminer des braconniers de soie d'ombre, puis le marchand Kovic, puis t'envoie voir Vizzklick à Gadgetzan.", "Nilith Lokrav, in the Searing Gorge, has you take out shadow silk poachers, then trader Kovic, then sends you to Vizzklick in Gadgetzan." }, w = { "Des brassards et une ceinture Shadowy, puis la recette Pattern: Shadoweave Mask.", "Shadowy bracers and belt, then the Pattern: Shadoweave Mask recipe." }, r = { 10461, 10462, 10463 } },
    [3639] = { s = { "Nixx Sprocketspring, à Gadgetzan : jure le secret, puis apporte 20 grosses bombes de fer, 20 dynamites et 5 moutons explosifs.", "Nixx Sprocketspring, in Gadgetzan: swear secrecy, then bring 20 Big Iron Bombs, 20 Solid Dynamite and 5 Explosive Sheep." }, w = { "Choix de spécialisation : ingénierie gobeline (explosifs). Tu reçois la Goblin Engineer Membership Card. Tu ne peux choisir qu'une spécialisation.", "Specialization choice: Goblin Engineering (explosives). You get the Goblin Engineer Membership Card. You can only pick one specialization." }, sp = { 20222 }, r = { 10791 } },
    [4083] = { s = { "Dans Blackrock Depths, offre des minerais au Spectral Chalice.", "In Blackrock Depths, offer ore to the Spectral Chalice." }, w = { "Importante pour le minage : tu apprends à fondre le fer noir (Smelt Dark Iron). Demande le donjon Blackrock Depths.", "Important for Mining: you learn Smelt Dark Iron. Requires the Blackrock Depths dungeon." }, sp = { 14891 } },
    [5103] = { s = { "Des gantelets trouvés sur des restes humains : trouve quelqu'un qui sait quoi en faire.", "Gauntlets found on human remains: find someone who knows what to do with them." }, w = { "Une quête de forge de haut niveau, pour les curieux.", "A high-level blacksmithing quest, for the curious." } },
    [5127] = { s = { "Écoute l'histoire de Lorax (Winterspring), puis va dans Blackrock Spire tuer Goraluk Anvilcrack et charger la pique de son âme.", "Hear Lorax's tale (Winterspring), then go into Blackrock Spire to slay Goraluk Anvilcrack and charge the pike with his soul." }, w = { "La recette Plans: Demon Forged Breastplate, avec un Elixir of Demonslaying et un sac. Demande le donjon Blackrock Spire.", "The Plans: Demon Forged Breastplate recipe, with an Elixir of Demonslaying and a bag. Requires the Blackrock Spire dungeon." }, r = { 12696, 9224, 12849 } },
    [5305] = { s = { "Va dans Stratholme tuer le Crimson Hammersmith et rapporter son tablier.", "Go into Stratholme to kill the Crimson Hammersmith and bring back his apron." }, w = { "Recette de haut niveau : Plans: Enchanted Battlehammer. Demande le donjon Stratholme.", "High-level recipe: Plans: Enchanted Battlehammer. Requires the Stratholme dungeon." }, r = { 12824 } },
    [5306] = { s = { "Va dans Blackrock Spire tuer Shadow Hunter Vosh'gajin et rapporter sa pierre-serpent.", "Go into Blackrock Spire to slay Shadow Hunter Vosh'gajin and bring back her Snakestone." }, w = { "Recette de haut niveau : Plans: Dawn's Edge. Demande le donjon Blackrock Spire.", "High-level recipe: Plans: Dawn's Edge. Requires the Blackrock Spire dungeon." }, r = { 12821 } },
    [5307] = { s = { "Va dans Stratholme détruire le Black Guard Swordsmith et rapporter son insigne.", "Go into Stratholme to destroy the Black Guard Swordsmith and bring back his insignia." }, w = { "Recette de haut niveau : Plans: Blazing Rapier. Demande le donjon Stratholme.", "High-level recipe: Plans: Blazing Rapier. Requires the Stratholme dungeon." }, r = { 12825 } },
    [6032] = { s = { "Meilosh, à Timbermaw Hold (Felwood), veut 2 étoffes lunaires (Mooncloth).", "Meilosh, in Timbermaw Hold (Felwood), wants 2 Mooncloth." }, w = { "Une quête de couture de haut niveau chez les Timbermaw.", "A high-level tailoring quest with the Timbermaw." } },
    [6607] = { s = { "Nat Pagle, à Dustwallow Marsh, te demande de pêcher quelques poissons rares.", "Nat Pagle, in Dustwallow Marsh, asks you to catch a few rare fish." }, w = { "Indispensable pour monter la pêche au-delà de 225 (niveau Artisan).", "Needed to raise Fishing past 225 (Artisan level)." } },
    [6610] = { s = { "Dirge Quikcleave, à Gadgetzan, veut des ingrédients pour son Clamlette Surprise.", "Dirge Quikcleave, in Gadgetzan, wants ingredients for his Clamlette Surprise." }, w = { "Indispensable pour monter la cuisine au-delà de 225 (niveau Artisan).", "Needed to raise Cooking past 225 (Artisan level)." }, r = { 16971 } },
    [8317] = { s = { "Trouve comment cuisiner la viande de ver des sables, au camp du Twilight's Hammer près de Cenarion Hold (Silithus), puis prépare 10 Smoked Desert Dumplings pour Calandrath.", "Find out how to cook sandworm meat at the Twilight's Hammer camp near Cenarion Hold (Silithus), then make 10 Smoked Desert Dumplings for Calandrath." }, w = { "Une quête de cuisine de fin de leveling, en Silithus.", "An end-of-leveling cooking quest, in Silithus." } },
    [97963] = { s = { "Une nouveauté de Forever : après « The Great Outdoors » (le feu de camp et son bonus de repos), un maître de alchimie de ta région t'apprend à fabriquer un objet de camping.", "A Forever addition: after \"The Great Outdoors\" (the campfire and its rest bonus), a Alchemy trainer near you teaches you to craft a camping item." }, w = { "Tu apprends une recette d'objet de camping propre à la alchimie, pour profiter du repos en pleine nature. Courte et proche de ta zone de départ.", "You learn a camping item recipe specific to Alchemy, to rest out in the wild. Short and close to your starting area." } },
    [97964] = { s = { "Une nouveauté de Forever : après « The Great Outdoors » (le feu de camp et son bonus de repos), un maître de forge de ta région t'apprend à fabriquer un objet de camping.", "A Forever addition: after \"The Great Outdoors\" (the campfire and its rest bonus), a Blacksmithing trainer near you teaches you to craft a camping item." }, w = { "Tu apprends une recette d'objet de camping propre à la forge, pour profiter du repos en pleine nature. Courte et proche de ta zone de départ.", "You learn a camping item recipe specific to Blacksmithing, to rest out in the wild. Short and close to your starting area." } },
    [97965] = { s = { "Une nouveauté de Forever : après « The Great Outdoors » (le feu de camp et son bonus de repos), un maître de secourisme de ta région t'apprend à fabriquer un objet de camping.", "A Forever addition: after \"The Great Outdoors\" (the campfire and its rest bonus), a First Aid trainer near you teaches you to craft a camping item." }, w = { "Tu apprends une recette d'objet de camping propre à la secourisme, pour profiter du repos en pleine nature. Courte et proche de ta zone de départ.", "You learn a camping item recipe specific to First Aid, to rest out in the wild. Short and close to your starting area." } },
    [97967] = { s = { "Une nouveauté de Forever : après « The Great Outdoors » (le feu de camp et son bonus de repos), un maître de pêche de ta région t'apprend à fabriquer un objet de camping.", "A Forever addition: after \"The Great Outdoors\" (the campfire and its rest bonus), a Fishing trainer near you teaches you to craft a camping item." }, w = { "Tu apprends une recette d'objet de camping propre à la pêche, pour profiter du repos en pleine nature. Courte et proche de ta zone de départ.", "You learn a camping item recipe specific to Fishing, to rest out in the wild. Short and close to your starting area." } },
    [97968] = { s = { "Une nouveauté de Forever : après « The Great Outdoors » (le feu de camp et son bonus de repos), un maître de herboristerie de ta région t'apprend à fabriquer un objet de camping.", "A Forever addition: after \"The Great Outdoors\" (the campfire and its rest bonus), a Herbalism trainer near you teaches you to craft a camping item." }, w = { "Tu apprends une recette d'objet de camping propre à la herboristerie, pour profiter du repos en pleine nature. Courte et proche de ta zone de départ.", "You learn a camping item recipe specific to Herbalism, to rest out in the wild. Short and close to your starting area." } },
    [97969] = { s = { "Une nouveauté de Forever : après « The Great Outdoors » (le feu de camp et son bonus de repos), un maître de travail du cuir de ta région t'apprend à fabriquer un objet de camping.", "A Forever addition: after \"The Great Outdoors\" (the campfire and its rest bonus), a Leatherworking trainer near you teaches you to craft a camping item." }, w = { "Tu apprends une recette d'objet de camping propre à la travail du cuir, pour profiter du repos en pleine nature. Courte et proche de ta zone de départ.", "You learn a camping item recipe specific to Leatherworking, to rest out in the wild. Short and close to your starting area." } },
    [97970] = { s = { "Une nouveauté de Forever : après « The Great Outdoors » (le feu de camp et son bonus de repos), un maître de minage de ta région t'apprend à fabriquer un objet de camping.", "A Forever addition: after \"The Great Outdoors\" (the campfire and its rest bonus), a Mining trainer near you teaches you to craft a camping item." }, w = { "Tu apprends une recette d'objet de camping propre à la minage, pour profiter du repos en pleine nature. Courte et proche de ta zone de départ.", "You learn a camping item recipe specific to Mining, to rest out in the wild. Short and close to your starting area." } },
    [97971] = { s = { "Une nouveauté de Forever : après « The Great Outdoors » (le feu de camp et son bonus de repos), un maître de dépeçage de ta région t'apprend à fabriquer un objet de camping.", "A Forever addition: after \"The Great Outdoors\" (the campfire and its rest bonus), a Skinning trainer near you teaches you to craft a camping item." }, w = { "Tu apprends une recette d'objet de camping propre à la dépeçage, pour profiter du repos en pleine nature. Courte et proche de ta zone de départ.", "You learn a camping item recipe specific to Skinning, to rest out in the wild. Short and close to your starting area." } },
    [98285] = { s = { "Une nouveauté de Forever : après « The Great Outdoors » (le feu de camp et son bonus de repos), un maître de ingénierie de ta région t'apprend à fabriquer un objet de camping.", "A Forever addition: after \"The Great Outdoors\" (the campfire and its rest bonus), a Engineering trainer near you teaches you to craft a camping item." }, w = { "Tu apprends une recette d'objet de camping propre à la ingénierie, pour profiter du repos en pleine nature. Courte et proche de ta zone de départ.", "You learn a camping item recipe specific to Engineering, to rest out in the wild. Short and close to your starting area." } },
}
