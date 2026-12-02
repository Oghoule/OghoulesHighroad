-- Oghoule's Warpath : services des capitales (GENERE par services.py). { x, y, nom } par carte et par type.
local ADDON, ns = ...
ns.Services = {
    [1453] = {
        bank = { { 64.3, 80.8, "Olivia Burnside" }, { 63.9, 81.1, "Newton Burnside" }, { 63.5, 81.5, "John Burnside" } },
        inn = { { 60.4, 75.3, "Innkeeper Allison" } },
        ah = { { 60.9, 71.5, "Auctioneer Chilton" }, { 61.2, 71.3, "Auctioneer Fitch" }, { 61.2, 70.7, "Auctioneer Jaxon" } },
    },
    [1455] = {
        bank = { { 35.0, 58.4, "Barnum Stonemantle" }, { 35.9, 60.1, "Bailey Stonemantle" }, { 36.8, 61.9, "Soleil Stonemantle" } },
        inn = { { 18.1, 51.5, "Innkeeper Firebrew" } },
        ah = { { 23.8, 71.8, "Auctioneer Buckler" }, { 24.2, 74.7, "Auctioneer Redmuse" }, { 25.8, 75.5, "Auctioneer Lympkin" } },
    },
    [1457] = {
        bank = { { 39.4, 42.4, "Idriana" }, { 39.7, 41.5, "Lairn" }, { 39.6, 42.0, "Garryeth" } },
        inn = { { 67.4, 15.7, "Innkeeper Saelienne" } },
        ah = { { 56.4, 51.8, "Auctioneer Tolon" }, { 56.2, 54.0, "Auctioneer Golothas" }, { 57.3, 53.6, "Auctioneer Silva'las" }, { 55.6, 52.5, "Auctioneer Cazarez" } },
    },
}
