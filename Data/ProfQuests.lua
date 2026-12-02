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
    { s = 164, m = 250, r = 50, l = 60, q = 5305, d = 1 }, -- Sweet Serenity
    { s = 164, m = 250, r = 50, l = 60, q = 5306, d = 1 }, -- Snakestone of the Shadow Huntress
    { s = 164, m = 250, r = 50, l = 60, q = 5307, d = 1 }, -- Corruption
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
