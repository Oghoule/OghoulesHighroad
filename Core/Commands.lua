-- Oghoule's Highroad : moteur (Commands.lua) - voir Core.lua
local ADDON, ns = ...
-- v1.50 : etat partage du guide (Core.lua, ns.State)
local State = ns.State
local Core = ns.Mod.Core -- v1.50 : module
local Perf = ns.Mod.Perf -- v1.50 : module
-- v1.50 : module ns.Mod.Commands (publie en fin de fichier pour les autres fichiers)
local BugWindow, ShowWelcome
local Tutorial = ns.Mod.Tutorial -- v1.50 : module
local Choice = ns.Mod.Choice -- v1.52 : ecran de choix du parcours
local DungeonSheet = ns.Mod.DungeonSheet -- v1.50 : module
local Quartermaster = ns.Mod.Quartermaster -- v1.50 : module
local PvP = ns.Mod.PvP -- v1.50 : module
local Chronicle = ns.Mod.Chronicle -- v1.50 : module
local Journal = ns.Mod.Journal -- v1.50 : module
local LevelUp = ns.Mod.LevelUp -- v1.53 : bilan par niveau
local Group = ns.Mod.Group -- v1.53 : mode equipe
local Window = ns.Mod.Window -- v1.50 : module
local Skin = ns.Mod.Skin -- v1.50 : module
local Flow = ns.Mod.Flow -- v1.50 : module
local Near = ns.Mod.Near -- v1.50 : module
local Est = ns.Mod.Est -- v1.50 : module
local Route = ns.Mod.Route -- v1.50 : module
-- v1.50 : noms propres a ce fichier (sortis de DECL, Core.lua)
local ListGuides, ShowNews

------------------------------------------------------------------
-- Commandes
------------------------------------------------------------------
function ListGuides()
    local keys = {}
    for k in pairs(Core.Guides) do if not Core.IS_DUNGEON[k] then keys[#keys + 1] = k end end
    table.sort(keys)
    for _, k in ipairs(keys) do
        Core.say(string.format("  %s%s - %s", k, k == State.DB.guide and Core.T("active") or "", Core.Title(Core.Guides[k])))
    end
    Core.say(Core.T("dList"))
    Core.say(Core.T("guideHelp"))
end

SLASH_HIGHROAD1 = "/highroad"
SLASH_HIGHROAD2 = "/hroad"
SLASH_HIGHROAD3 = "/hrd"
SlashCmdList["HIGHROAD"] = function(msg)
    if not State.DB or not Core.f then return end
    local cmd, arg = (msg or ""):match("^(%S*)%s*(.-)$")
    cmd = (cmd or ""):lower()
    if cmd == "" or cmd == "toggle" then
        Window.ShowGuide(State.DB.shown == false)
    elseif cmd == "compact" or cmd == "mini" then
        Window.ToggleMini()
    elseif cmd == "parcours" or cmd == "path" then
        -- v1.52 : parcours Bande de guerre (warband, donjons imbriques) / Eclaireur (scout, classique) ;
        -- sans argument : l'ecran de choix (UI/Choice.lua). Changer de parcours ne perd rien (tout est recalcule).
        -- vanguard / avant-garde : nom du parcours dans Highroad (version Alliance), accepte des deux cotes
        local a = (arg or ""):lower()
        local want = (a == "warband" or a == "bande" or a == "vanguard" or a == "avant-garde") and "warband" or ((a == "scout" or a == "eclaireur" or a == "éclaireur") and "scout") or nil
        if want then
            Choice.SetRoute(want)
        elseif a == "" then
            Choice.ShowChoice()
        else
            Core.say(Core.T("routeUsage", Core.T(Core.Parcours() == "warband" and "routeWarband" or "routeScout")))
        end
    elseif cmd == "art" then
        -- v1.52 : images personnelles de l'ecran de parcours (Media/Choix*.tga, hors Git), par compte
        -- (pas une bascule : /highroad art = oui, /highroad art off = non ; tape deux fois, on restait sans images)
        if HighroadDropDB then HighroadDropDB._artPerso = ((arg or ""):lower() ~= "off") or nil end
        Core.say(Core.T(HighroadDropDB and HighroadDropDB._artPerso and "artOn" or "artOff"))
    elseif cmd == "intendance" or cmd == "quartermaster" or cmd == "qm" then
        if arg == "stop" or arg == "quitter" or arg == "quit" then Quartermaster.QMQuit() else Quartermaster.QMOpen() end
    elseif cmd == "skip" or cmd == "ignore" then
        Flow.Ignore()
    elseif cmd == "unskip" then
        if arg == "all" or arg == "tout" then
            wipe(State.DB.ignored); wipe(State.DB.seen); State.DB.lvlWait = nil; Core.say(Core.T("unskipAll"))
        elseif tonumber(arg) then
            State.DB.ignored[tonumber(arg)] = nil; Core.say(Core.T("unskipOne", arg))
        else
            local list = {}
            for id in pairs(State.DB.ignored) do list[#list + 1] = tostring(id) end
            table.sort(list)
            Core.say(Core.T("ignoredList", #list > 0 and table.concat(list, ", ") or Core.T("none")))
            Core.say(Core.T("unskipHelp"))
        end
        Flow.Advance(); Skin.Refresh(true)
    elseif cmd == "next" then
        Flow.Peek(1)
    elseif cmd == "prev" then
        Flow.Peek(-1)
    elseif cmd == "now" or cmd == "sync" then
        State.peek = nil; if Route.optCache then Route.optCache.key = nil end; Flow.Advance(); Skin.Refresh(true)
        if State.steps then
            if State.current > #State.steps then Core.say(Core.T("doneByQuests", Core.Title(State.G)))
            else Core.say(Core.T("stepNow", State.current, #State.steps)) end
        end
    elseif cmd == "trajet" or cmd == "route" then
        -- detail du trajet vers l'etape affichee : a pied (chemin reel) contre le meilleur vol connu
        local st = State.steps and State.steps[State.peek or State.focus or State.current]
        local here = Route.PlayerWP()
        local dest = st and st.m and st.x and Route.WP(st.m, st.x, st.y)
        if not (here and dest) then Core.say(Core.T("routeNone")); return end
        if here[3] ~= dest[3] then Core.say(Core.T("routeOther")); return end
        local walk = Route.Walk(here, dest)
        local fl, c = Route.BestFlight(here, dest, (State.DB.useFlights ~= false) and Route.KnownFlights() or {})
        Core.say(Core.T("routeWalk", math.floor(walk / Est.RUN / 60 + 0.5), math.floor(Route.Dist(here[1], here[2], dest[1], dest[2]) + 0.5)))
        if fl then Core.say(Core.T("routeFly", fl.from.name, fl.to.name, math.floor(c / Est.RUN / 60 + 0.5)))
        else Core.say(Core.T("routeNoFly")) end
    elseif cmd == "goto" then
        local n = tonumber(arg)
        if State.steps and n and n >= 1 and n <= #State.steps then
            State.peek = (n ~= State.current) and n or nil; Skin.Refresh(true)
        else
            Core.say(Core.T("gotoHelp"))
        end
    elseif cmd == "guide" then
        if arg == "" then ListGuides()
        elseif arg:lower() == "auto" then
            State.DB.manual = nil
            local k = Flow.AutoPick()
            if k then Flow.SetGuide(k) end
        elseif Core.IS_DUNGEON[arg:lower()] then Flow.StartDungeon(arg:lower())
        elseif Flow.SetGuide(arg:lower()) then State.DB.manual = true
        else Core.say(Core.T("unknownGuide", arg)); ListGuides() end
    elseif cmd == "options" or cmd == "config" or cmd == "o" then
        ns.UI.ToggleOptions()
    elseif cmd == "perf" then
        Perf.PerfStart(tonumber(arg))   -- v1.47 : mesure des performances (60 s par defaut)
    elseif cmd == "fleche" or cmd == "flèche" or cmd == "arrow" or cmd == "apparence" or cmd == "appearance" then
        ns.UI.OpenOptionsTab(4)   -- v1.52 : onglet Guidage (fleche, trajets, cartes)
    elseif cmd == "lang" or cmd == "langue" or cmd == "language" then
        local l = arg:lower()
        if l == "fr" or l == "en" then ns.UI.SetLang(l) else ns.UI.SetLang(Core.Lang() == "fr" and "en" or "fr") end
    elseif cmd == "minimap" then
        State.DB.mmHide = not State.DB.mmHide
        if ns.UI.mm then ns.UI.mm:SetShown(not State.DB.mmHide) end
        Core.say(State.DB.mmHide and Core.T("mmHidden") or Core.T("mmShown"))
    elseif cmd == "donjon" or cmd == "dungeon" or cmd == "d" then
        local a = arg:lower()
        if a == "" then Flow.ListDungeons()
        elseif a == "stop" then Flow.StopDungeon()
        elseif a == "fiche" or a == "sheet" or a == "quetes" or a == "quests" or a:match("^fiche ") or a:match("^sheet ") or a:match("^quests ") then
            local k = a:match("^%S+%s+(%S+)")
            if not ((k and DungeonSheet.DungeonSheetOpen and DungeonSheet.DungeonSheetOpen(k)) or (not k and DungeonSheet.DungeonSheetDefault and DungeonSheet.DungeonSheetDefault())) then Core.say(Core.T("dsNone")) end
        elseif a == "reset" then wipe(State.DB.dAnswer); wipe(State.DB.dLater); Core.say(Core.T("dReset")); Flow.CheckDungeons()
        elseif Core.IS_DUNGEON[a] then Flow.StartDungeon(a)
        else Core.say(Core.T("unknownDungeon", arg)); Flow.ListDungeons() end
    elseif cmd == "wp" then
        State.DB.wp = not State.DB.wp
        if not State.DB.wp then Route.ClearWaypoint() end
        State.lastWP = nil
        Skin.Refresh(true)
        Core.say(State.DB.wp and Core.T("wpOn") or Core.T("wpOff"))
    elseif cmd == "here" then
        local zone = GetRealZoneText and GetRealZoneText() or "?"
        local mapID = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
        local pos = mapID and ns.MapAPI.PlayerPos(mapID, "player")
        if pos then
            local x, y = pos:GetXY()
            Core.say(Core.T("here", zone, x * 100, y * 100, mapID))
        else
            Core.say(Core.T("noPos", zone))
        end
    elseif cmd == "bug" and arg == "" and BugWindow then
        BugWindow()
    elseif cmd == "bug" then
        -- signalement : enregistre ou tu en es (envoie ensuite le fichier WTF\Account\...\SavedVariables\OghoulesHighroad.lua)
        local g = State.DB.guide
        local i = g and State.DB.step[g]
        local s = g and Core.Guides[g] and i and Core.Guides[g].steps[i]
        local mapID = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
        local pos = mapID and ns.MapAPI.PlayerPos(mapID, "player")
        local x, y = 0, 0
        if pos then x, y = pos:GetXY() end
        HighroadDropDB._bugs = HighroadDropDB._bugs or {}
        local b = HighroadDropDB._bugs
        if #b >= 100 then table.remove(b, 1) end
        b[#b + 1] = { when = date and date("%Y-%m-%d %H:%M") or "", v = Core.VERSION, guide = g, step = i,
            id = s and s.id, text = s and Core.StepText(s), map = mapID, x = math.floor(x * 1000) / 10, y = math.floor(y * 1000) / 10,
            lvl = UnitLevel("player"), race = State.myRace, class = State.myClass, note = arg ~= "" and arg or nil }
        Core.say(Core.T("bugSaved", #b))
    elseif cmd == "passage" or cmd == "pass" then
        Near.PassageCmd(arg)
    elseif cmd == "diag" and arg ~= "plus" and arg ~= "more" then
        -- version courte : ce qui sert a comprendre un souci en jeu (grotte, position, specialisation)
        local function yn(v) return v and ("|cff9cc7a8" .. Core.T("yes") .. "|r") or ("|cffc24a3e" .. Core.T("no") .. "|r") end
        local zone = State.G and Core.Title(State.G):gsub("%s*%b()", ""):gsub("%s+%d+%-%d+$", "") or "?"
        Core.say(Core.T("dgxHead", Core.VERSION, zone, State.current or 0, State.steps and #State.steps or 0))
        local c = Near.CaveDiag and Near.CaveDiag() or {}
        Core.say("|cffd4b46a" .. Core.T("dgxCave") .. "|r")
        Core.say("   " .. Core.T("dgxWhere", c.indoors and ("|cff9cc7a8" .. Core.T("diagIn") .. "|r") or Core.T("diagOut")))
        Core.say("   " .. Core.T("dgxCaveStep", yn(c.cave)))
        if c.cave then
            if c.entry then
                Core.say("   " .. Core.T("dgxEntry", yn(true), c.dist and Core.T("dist", c.dist) or "?", Core.T(c.own and "dgxByYou" or "dgxByOthers")))
            else
                Core.say("   " .. Core.T("dgxEntry", yn(false), "-", Core.T("dgxLearn")))
            end
        end
        if c.indoors then Core.say("   " .. Core.T("dgxExit", yn(c.exitKnown))) end
        local AIM = { pass = "dgxAimPass", zone = "dgxAimZone", enter = "dgxAimEnter", exit = "dgxAimExit", obj = "dgxAimObj", corpse = "dgxAimCorpse", step = "dgxAimStep" }
        Core.say("   " .. Core.T("dgxAim", Core.T(AIM[c.aim] or "dgxAimStep")))
        local pm, px, py = Route.PlayerPos()
        Core.say(Core.T("dgxPos", Est.MAPNAME[pm] or tostring(pm), px and string.format("%.1f, %.1f", px, py) or "?"))
        local spec = Est.MySpec and Est.MySpec()
        Core.say(Core.T("dgxSpec", tostring(spec or "?"), math.floor((Est.KillTime()) + 0.5)))
        -- v1.62 : etapes « Donjon » a venir et leur etat (bouton « Prochain donjon »)
        if State.steps then
            local parts = {}
            for j = (State.current or 1) + 1, #State.steps do
                local s = State.steps[j]
                if s.t == "dungeon" and s.dg then
                    local st = not Core.Applies(s) and "x" or tostring(State.doneCache[j] or "-")
                    local dq = Core.DungeonStepQuests(s.dg)
                    local n = 0
                    for _, q in ipairs(dq or {}) do if Core.logById[q] ~= nil then n = n + 1 end end
                    parts[#parts + 1] = s.dg .. "@" .. j .. "=" .. st .. "(" .. n .. "/" .. #(dq or {}) .. ")"
                end
            end
            Core.say(Core.T("dgxNextDg", Core.Parcours(), #parts > 0 and table.concat(parts, " ") or "-"))
        end
        Core.say("|cff6f7f9e" .. Core.T("dgxMore") .. "|r")
    elseif cmd == "diag" then
        -- version complete (/highroad diag plus) : API du jeu, talents, donnees
        -- ce que le jeu fournit a l'addon (pour verifier ce qui marche sur Forever)
        local function yn(v) return v and "|cff9cc7a8OK|r" or "|cffc24a3eNON|r" end
        local okS, sp = pcall(function() return GetSpecialization and GetSpecialization() end)
        local okT, tab = pcall(function()
            if not GetTalentTabInfo then return "absente" end
            local r = { GetTalentTabInfo(1) }
            for k = 1, math.min(#r, 6) do r[k] = tostring(r[k]) end
            return table.concat(r, "|", 1, math.min(#r, 6))
        end)
        local apis = {}
        for _, n in ipairs({ "GetNumTalentTabs", "GetTalentInfo", "GetSpecializationInfo", "IsPlayerSpell" }) do apis[#apis + 1] = n .. "=" .. (_G[n] and "oui" or "non") end
        for _, n in ipairs({ "C_ClassTalents", "C_Traits", "C_SpecializationInfo", "C_Talent" }) do apis[#apis + 1] = n .. "=" .. (_G[n] and "oui" or "non") end
        Core.say("API talents : " .. table.concat(apis, ", "))
        local okC2, cs = pcall(function() return C_SpecializationInfo and C_SpecializationInfo.GetSpecialization and C_SpecializationInfo.GetSpecialization() end)
        local trees, why = Est.TraitTrees()
        local tl = {}
        for t, tr in ipairs(trees or {}) do tl[#tl + 1] = t .. ":" .. tostring(tr.id) .. " (" .. tr.n .. " noeuds, " .. tr.spent .. " pts)" end
        Core.say("C_SpecializationInfo=" .. tostring(okC2 and cs) .. " ; traits " .. tostring(why) .. " ; arbres " .. (#tl > 0 and table.concat(tl, ", ") or "aucun"))
        local spec = Est.MySpec and Est.MySpec()
        Core.say(Core.T("diagHead", Core.VERSION))
        Core.say(Core.T("diagSpec", tostring(okS and sp), tostring(okT and tab), tostring(spec), math.floor((Est.KillTime()) + 0.5)))
        local indoors = IsIndoors and IsIndoors()
        local pm, px, py = Route.PlayerPos()
        Core.say(Core.T("diagPos", tostring(pm), px and string.format("%.1f, %.1f", px, py) or "?", indoors and Core.T("diagIn") or Core.T("diagOut"),
            yn(Route.PlayerWP() ~= nil)))
        local s = State.steps and State.steps[State.current]
        local q = s and Core.Ids(s)[1]
        local objs = q and C_QuestLog and C_QuestLog.GetQuestObjectives and select(2, pcall(C_QuestLog.GetQuestObjectives, q))
        local o1 = type(objs) == "table" and objs[1]
        Core.say(Core.T("diagQuest", tostring(q), o1 and (tostring(o1.text) .. " " .. tostring(o1.numFulfilled) .. "/" .. tostring(o1.numRequired)) or "-",
            yn(C_Item and C_Item.GetItemCount)))
        local own = HighroadDropDB and HighroadDropDB._caves or {}
        local nC = 0; for _, v in pairs(own) do if type(v) == "table" then nC = nC + 1 end end
        local nB = 0; for _ in pairs(ns.BakedCaves or {}) do nB = nB + 1 end
        local wm = 0; for _ in pairs((ns.ClassTrainers or {}).WEAPON or {}) do wm = wm + 1 end
        Core.say((Core.Lang() == "en" and "Step item: " or "Objet de l'étape : ") ..tostring(ns.Comfort and ns.Comfort.ItemDiag and select(2, pcall(ns.Comfort.ItemDiag))))
        Core.say(Core.T("diagData", nC, nB, wm, (GetLocale and GetLocale()) or "?", Core.Lang()))
    elseif cmd == "classe" or cmd == "class" then
        local list = Flow.ClassQuestList()
        local n = tonumber(arg)
        if n and list[n] and list[n].q and not list[n].done then Flow.AskChain(list[n].q, true); return end
        if #list == 0 then Core.say(Core.T("classNone")); return end
        for k, c in ipairs(list) do
            Core.say(string.format("  %d. %s%s (%s)|r%s", k, (c.done or c.alt) and "|cff6f7f9e" or "|cffd4b46a", c.label or c.name, c.lvl2 > c.lvl and (c.lvl .. "-" .. c.lvl2) or tostring(c.lvl), c.done and (" - " .. Core.T("classDone")) or c.alt and (" - " .. Core.T("classAlt")) or ""))
        end
    elseif cmd == "tisser" or cmd == "weave" then
        -- v1.47 : /highroad tisser <id> integre une chaine de classe au guide ; « off » les retire toutes
        if arg == "off" then Flow.Unweave(nil); return end
        local q = tonumber(arg)
        if q then Flow.Weave(q); return end
        local n = 0
        for wq in pairs(State.DB.woven or {}) do n = n + 1; Core.say("  " .. wq .. " " .. (Est.EST[wq] and Est.EST[wq].n or "?")) end
        if n == 0 then Core.say(Core.T("wovenNone")) end
    elseif cmd == "tuto" or cmd == "tutorial" or cmd == "visite" or cmd == "tour" then
        Tutorial.ShowTutorial(true)
    elseif cmd == "news" or cmd == "nouveautes" or cmd == "quoi" then
        if not ShowNews(true) then Core.say(Core.T("newsNone")) end
    elseif cmd == "chronique" or cmd == "chronicle" or cmd == "chron" then
        Chronicle.ChronShow(arg == "now" and 0 or nil)
    elseif cmd == "niveau" or cmd == "level" or cmd == "lvl" then
        LevelUp.LvReport(arg)
    elseif (cmd == "apercu" or cmd == "aperçu" or cmd == "preview") and (arg:match("^niveau") or arg:match("^level")) then
        -- v1.53 : la cinematique de montee de niveau ; un nombre apres = numero d'animation du perso a essayer
        -- « fin » / « final » = la version du niveau 60
        -- « cam 1.5 » = recul de la camera a essayer (alors pas de numero d'animation)
        local cam = tonumber(arg:match("cam%s*([%d%.]+)"))
        local anim = (not cam) and tonumber(arg:match("(%d+)")) or nil
        if not LevelUp.LvPreview(anim, arg:match("fin") ~= nil, cam) then Core.say(Core.T("lvNone")) end
    elseif cmd == "apercu" or cmd == "aperçu" or cmd == "preview" then
        -- v1.42 : montre tout de suite la banniere de la Chronique et le « Quoi de neuf » (fondus, reflet),
        -- sans rien changer aux sauvegardes
        if not (Chronicle.ChronPreview and Chronicle.ChronPreview()) then Core.say(Core.T("chPreviewNone")) end
        Skin.Toast(Core.T("popNews"), Core.T("newsToast", Core.VERSION), function() ShowNews(true) end)
    elseif cmd == "pvp" then
        PvP.PvPReport(arg)
    elseif cmd == "temps" or cmd == "time" or cmd == "xp" then
        Journal.JournalReport((arg or ""):lower())
    elseif cmd == "partage" or cmd == "share" then
        if arg == "off" then HighroadDropDB._share = false elseif arg == "on" then HighroadDropDB._share = true end
        local np = 0
        for _ in pairs(HighroadDropDB._from or {}) do np = np + 1 end
        Core.say(Core.T("shareState", ns.ShareOn() and Core.T("shareOn") or Core.T("shareOff"), np))
    elseif cmd == "equipe" or cmd == "équipe" or cmd == "team" then
        -- v1.53 : mode equipe : ce que l'addon sait de chaque coequipier ; on / off ; test / test off
        Group.Report((arg or ""):lower())
    elseif cmd == "reset" then
        wipe(State.DB.ignored); wipe(State.DB.seen); wipe(State.DB.done); State.DB.manual = nil; State.DB.lvlWait = nil
        local k = Flow.AutoPick()
        if k then Flow.SetGuide(k) end
        Core.say(Core.T("resetDone"))
    elseif (cmd == "aide" or cmd == "help") and arg and (arg:lower() == "plus" or arg:lower() == "more") then
        -- v1.65 : liste complete (depannage, diag, perf, passage...)
        Core.say(Core.T("cmdsMore"))
    else
        -- v1.65 : aide courte (commandes de joueur) ; le reste : /highroad aide plus
        Core.say(Core.T("cmds"))
    end
end

------------------------------------------------------------------
-- Raccourcis clavier (Echap > Raccourcis > AddOns > Oghoule's Highroad) : voir Bindings.xml
------------------------------------------------------------------
-- v1.41 : pendant une commande /highroad, les messages s'affichent toujours (meme si le chat est reduit)
do
    local raw = SlashCmdList["HIGHROAD"]
    SlashCmdList["HIGHROAD"] = function(msg)
        if State.asleep then   -- v1.58 : personnage de l'autre camp
            local n = Core.D.FACTION_NAME or {}
            Core.say(Core.T("asleep", (Core.Lang() == "en" and n.en or n.fr) or "?"), true)
            return
        end
        State.inCommand = true
        local ok, err = pcall(raw, msg)
        State.inCommand = false
        if not ok then Core.say(Core.T("errInternal", tostring(err)), "error") end
    end
end

_G.BINDING_HEADER_HIGHROAD = "Oghoule's Highroad"
-- v1.46 : noms des raccourcis selon la langue du jeu (lus avant les sauvegardes, donc pas la langue de l'addon)
do
    local fr = (GetLocale and GetLocale() == "frFR")
    local function B(f, e) return fr and f or e end
    _G.BINDING_NAME_HIGHROAD_OK = B("Valider / passer l'étape", "Confirm / skip the step")
    _G.BINDING_NAME_HIGHROAD_PREV = B("Voir l'étape précédente", "Show the previous step")
    _G.BINDING_NAME_HIGHROAD_NEXT = B("Voir l'étape suivante", "Show the next step")
    _G.BINDING_NAME_HIGHROAD_TOGGLE = B("Afficher / cacher le guide", "Show / hide the guide")
    _G.BINDING_NAME_HIGHROAD_OPTIONS = B("Ouvrir les options", "Open the options")
    _G.BINDING_NAME_HIGHROAD_NOW = B("Revenir à l'étape actuelle", "Back to the current step")
    _G.BINDING_NAME_HIGHROAD_MINI = B("Mode compact / normal", "Compact / normal mode")
    _G["BINDING_NAME_CLICK HighroadTarget1:LeftButton"] = B("Cibler la 1re cible de l'étape", "Target the step's 1st target")
    _G["BINDING_NAME_CLICK HighroadTarget2:LeftButton"] = B("Cibler la 2e cible de l'étape", "Target the step's 2nd target")
end
_G.HighroadBinding = function(action)
    if State.asleep then return end   -- v1.58 : personnage de l'autre camp
    if action == "ok" then Flow.Ignore()
    elseif action == "prev" then Flow.Peek(-1)
    elseif action == "next" then Flow.Peek(1)
    elseif action == "now" then Flow.BackToNow()
    elseif action == "toggle" then SlashCmdList.HIGHROAD("toggle")
    elseif action == "mini" then Window.ToggleMini()
    elseif action == "options" then SlashCmdList.HIGHROAD("options") end
end

-- Premier lancement : courte presentation
-- Quoi de neuf : les nouveautes depuis la derniere version que tu as vue (une fois par compte)
local NEWS = {
    { v = "1.65", fr = "Fenêtre du guide plus claire : une ligne d'action en gros (« Parle à X »), le nom du PNJ en entier avec le lieu en dessous, les autres quêtes à prendre chez lui dans la même case (« Aussi ici »). Aperçu des étapes : boutons < > en haut, fenêtre violette pendant l'aperçu. Options > Fenêtre : taille du texte et guide plus transparent en combat. Options > Extras : messages du chat en trois niveaux (Essentiel, Normal, Tout) et copie des réglages d'un autre perso ; /highroad aide donne une aide courte (toutes les commandes : /highroad aide plus). Une zone commencée n'est plus quittée dès son niveau maximum s'il y reste des quêtes. Duskwood : Eight-Legged Menaces se rend maintenant à Watcher Dodds en rentrant de Raven Hill (avant, elle restait dans ton journal).",
      en = "Clearer guide window: a big action line (\"Talk to X\"), the full NPC name with the place below it, the other quests to pick up from them in the same box (\"Also here\"). Step preview: < > buttons at the top, purple window during the preview. Options > Window: text size and fade the guide in combat. Options > Extras: chat messages in three levels (Essential, Normal, Everything) and copying another character's settings; /highroad help gives a short help (all commands: /highroad help more). A zone you started is no longer left at its maximum level while it still has quests. Duskwood: Eight-Legged Menaces is now turned in to Watcher Dodds on the way back from Raven Hill (before, it stayed in your quest log)." },
    { v = "1.64", fr = "Quêtes sautées sans raison : quand le guide fait rendre plusieurs quêtes d'un coup et que tu en as rendu une en avance, il ne croit plus que tu as dépassé cette étape. Avant, toutes les quêtes à prendre d'ici là étaient sautées.",
      en = "Quests skipped for no reason: when the guide has you turn in several quests at once and you turned one in early, it no longer thinks you have passed that step. Before, every quest to pick up until then was skipped." },
    { v = "1.63", fr = "Quêtes de classe et de métier proposées : la fenêtre dit de quoi parle la chaîne, pourquoi la faire, les sorts appris et les récompenses (survole un objet pour ses stats, Maj-clic : lien, Ctrl-clic : cabine d'essayage). Parcours Avant-garde : bouton « Prochain donjon » dans Options > Donjons (étape, étapes restantes, quêtes du donjon en main et à prendre) ; un donjon n'est plus sauté tant que tu as ses quêtes dans ton journal. Trajets à pied : tout droit vers l'objectif quand il est tout près.",
      en = "Offered class and profession quests: the window now tells what the chain is about, why to do it, the spells you learn and its rewards (hover an item for its stats, Shift-click: link, Ctrl-click: dressing room). Vanguard route: \"Next dungeon\" button in Options > Dungeons (step, steps left, dungeon quests in hand and still to pick up); a dungeon is no longer skipped while its quests are in your log. Walking routes: straight to the objective when it is very close." },
    { v = "1.62", fr = "Bleu Alliance partout : le losange « Tu y es » de la flèche, l'icône de l'objectif sur la minicarte et les cases cochées étaient encore rouges. Montée de niveau : la touche de peinture derrière le titre est maintenant bleue (avant : couleur de ta classe, assombrie). Trajets à pied : les passages notés pendant un vol ou au bord d'une carte ne servent plus de faux raccourcis à travers le continent (le vol conseillé pouvait disparaître).",
      en = "Alliance blue everywhere: the arrow's \"You're here\" diamond, the objective icon on the minimap and the checked boxes were still red. Level up: the paint stroke behind the title is now blue (before: your class color, darkened). Walking routes: passages noted during a flight or at the edge of a map no longer act as fake shortcuts across the continent (the suggested flight could disappear)." },
    { v = "1.60", fr = "Couleurs : les textes du guide (chat, fiche de l'étape, aide, listes) sont maintenant en or et gris-bleu ; il restait du beige de la Horde un peu partout. Skyborne : sur Zephras Isle, la flèche montre le navire du ciel pour Dalaran (The Magical City of Dalaran). Quêtes facultatives : une quête plus loin qui demande un niveau que tu n'as pas encore ne fait plus disparaître les étapes facultatives juste avant elle (ex. Burning Steppes : Dragonkin Menace). Une quête rendue « en passant » ou une remise facultative déjà faite ne fait plus sauter le guide loin devant.",
      en = "Colors: the guide's texts (chat, step card, help, lists) are now gold and grey-blue; some Horde beige was left here and there. Skyborne: on Zephras Isle, the arrow points to the skyship to Dalaran (The Magical City of Dalaran). Optional quests: a quest further on that needs a level you don't have yet no longer hides the optional steps just before it (e.g. Burning Steppes: Dragonkin Menace). A quest turned in \"on the way\" or an optional turn-in already done no longer makes the guide jump far ahead." },
    { v = "1.59", fr = "Première version d'Oghoule's Highroad, le guide de l'Alliance de WoW Forever : même moteur que Warpath (flèche, GPS, vols, bateaux, tram, donjons, mode équipe), habillé de bleu et d'or. Guides écrits à la main de 1 à 60 pour toutes les races de l'Alliance (Skyborne compris), en deux parcours : Éclaireur (quêtes) et Avant-garde (donjons rentables sur le trajet, de The Hall of Thanes et les Deadmines jusqu'à Scholomance et Stratholme). Pas encore testé en jeu de bout en bout : signale tout souci avec /highroad bug.",
      en = "First version of Oghoule's Highroad, the Alliance guide for WoW Forever: same engine as Warpath (arrow, GPS, flights, boats, tram, dungeons, team mode), dressed in blue and gold. Hand-written guides from 1 to 60 for every Alliance race (Skyborne included), in two routes: Scout (quests) and Vanguard (worthwhile dungeons on the way, from The Hall of Thanes and the Deadmines up to Scholomance and Stratholme). Not yet fully tested in game: report any problem with /highroad bug." },
}
local function vnum(v) local a, b = tostring(v or "0"):match("^(%d+)%.(%d+)"); return (tonumber(a) or 0) * 1000 + (tonumber(b) or 0) end

function ShowNews(all)
    local seen = vnum(HighroadDropDB and HighroadDropDB._seenVer or "0")
    local lines, n, more = {}, 0, 0
    local cap = all and 6 or 3
    for _, e in ipairs(NEWS) do
        if all or vnum(e.v) > seen then
            if n < cap then
                n = n + 1
                lines[#lines + 1] = "|cffe6c46b" .. e.v .. "|r  " .. ((Core.Lang and Core.Lang() == "en") and e.en or e.fr)
            else more = more + 1 end
        end
    end
    if HighroadDropDB then HighroadDropDB._seenVer = Core.VERSION end
    if n == 0 then return false end
    if more > 0 and not all then lines[#lines + 1] = "|cff6f7f9e" .. Core.T("newsMore", more) .. "|r" end
    StaticPopupDialogs["HIGHROAD_NEWS"] = { text = "%s", button1 = Core.T("newsOk"), timeout = 0, whileDead = true, hideOnEscape = true }
    -- v1.41 (audit) : apres une mise a jour, un bandeau discret (10 s) plutot qu'une fenetre ; clic = le detail.
    -- /highroad news ouvre toujours la fenetre complete.
    if not all and Skin.Toast then
        local txt = Core.T("newsHead", Core.VERSION) .. "\n\n" .. table.concat(lines, "\n\n")
        Skin.Toast(Core.T("popNews"), Core.T("newsToast", Core.VERSION), function() Skin.Popup("HIGHROAD_NEWS", txt) end)
        return true
    end
    Skin.Popup("HIGHROAD_NEWS", Core.T("newsHead", Core.VERSION) .. "\n\n" .. table.concat(lines, "\n\n"))
    return true
end

function ShowWelcome()
    if State.DB and State.DB.welcomed then
        if HighroadDropDB and HighroadDropDB._seenVer == nil then HighroadDropDB._seenVer = "0.68" end -- deja installe avant le Quoi de neuf
        if HighroadDropDB and vnum(HighroadDropDB._seenVer) < vnum(Core.VERSION) then ShowNews(false) end
        return
    end
    if not State.DB or State.DB.welcomed or not StaticPopup_Show then return end
    -- v1.43 : bienvenue en 2 temps. 1) visite ou non ; 2) options / c'est parti (texte complet sans visite,
    -- version courte apres la visite). Le choix du 1er temps suffit a ne plus redemander la bienvenue.
    local function welcomed()
        State.DB.welcomed = true
        if HighroadDropDB then HighroadDropDB._seenVer = Core.VERSION end
    end
    local function last(key)
        return {
            text = key, button1 = Core.T("welcomeOpts"), button2 = Core.T("welcomeGo"),
            OnAccept = function() SlashCmdList.HIGHROAD("options") end,
            timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
        }
    end
    StaticPopupDialogs["HIGHROAD_WELCOME"] = last(Core.T("welcome", Skin.HighroadName()))
    StaticPopupDialogs["HIGHROAD_WELCOME_DONE"] = last(Core.T("tutoDone"))
    StaticPopupDialogs["HIGHROAD_WELCOME_ASK"] = {
        text = Core.T("welcomeAsk", Skin.HighroadName()), button1 = Core.T("welcomeTour"), button2 = Core.T("welcomeNoTour"),
        OnAccept = function()
            welcomed()
            Tutorial.ShowTutorial(true, function() Skin.Popup("HIGHROAD_WELCOME_DONE") end)
        end,
        OnCancel = function(_, _, reason)
            welcomed(); State.DB.tutoSeen = true
            if reason == "clicked" then Skin.Popup("HIGHROAD_WELCOME") end   -- Echap = on ferme tout
        end,
        timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
    }
    ns.Trace("popup HIGHROAD_WELCOME_ASK"); Skin.Popup("HIGHROAD_WELCOME_ASK")
end

-- Fenetre de signalement : decris ce qui s'est passe, puis Envoyer (= /highroad bug <texte>)
do
    local win
    function BugWindow()
        if not win then
            win = CreateFrame("Frame", "HighroadBugWindow", UIParent)
            win:SetSize(380, 250); win:SetPoint("CENTER", 0, 60)
            win:SetFrameStrata("FULLSCREEN_DIALOG"); win:EnableMouse(true); win:SetClampedToScreen(true)
            win:SetMovable(true); win:RegisterForDrag("LeftButton")
            win:SetScript("OnDragStart", win.StartMoving); win:SetScript("OnDragStop", win.StopMovingOrSizing)
            local bg = Skin.Tex(win, Skin.COL.bg, 0.97, "BACKGROUND"); bg:SetAllPoints()
            for _, side in ipairs({ "TOP", "BOTTOM", "LEFT", "RIGHT" }) do
                local t = Skin.Tex(win, Skin.COL.line)
                if side == "TOP" or side == "BOTTOM" then t:SetHeight(1); t:SetPoint(side .. "LEFT"); t:SetPoint(side .. "RIGHT")
                else t:SetWidth(1); t:SetPoint("TOP" .. side); t:SetPoint("BOTTOM" .. side) end
            end
            -- v1.41 (uniformisation) : en-tete standard (34 px, losange rouge, titre a gauche, « x »)
            win:SetHeight(264)
            local hbg = Skin.Tex(win, Skin.COL.panel or Skin.COL.bg, 1, "BORDER"); hbg:SetHeight(34); hbg:SetPoint("TOPLEFT", 1, -1); hbg:SetPoint("TOPRIGHT", -1, -1)
            local hln = Skin.Tex(win, Skin.COL.line, 1, "ARTWORK"); hln:SetHeight(1); hln:SetPoint("TOPLEFT", 0, -34); hln:SetPoint("TOPRIGHT", 0, -34)
            local gem = Skin.Diamond(win, 8, Skin.COL.red); gem:SetPoint("LEFT", win, "TOPLEFT", 14, -17)
            win.head = Skin.FS(win, 12, Skin.COL.white, Skin.FONT, "LEFT"); win.head:SetPoint("LEFT", win, "TOPLEFT", 30, -17)
            local x = Skin.HeadButton(win, "x"); x:SetPoint("RIGHT", win, "TOPRIGHT", -6, -17)
            x:SetScript("OnClick", function() win:Hide() end)
            win.sub = Skin.FS(win, 11, Skin.COL.soft, Skin.FONT, "LEFT"); win.sub:SetPoint("TOPLEFT", 16, -46); win.sub:SetWidth(348)
            local box = CreateFrame("EditBox", nil, win)
            box:SetPoint("TOPLEFT", 16, -84); box:SetPoint("BOTTOMRIGHT", -16, 46)
            box:SetMultiLine(true); box:SetAutoFocus(true); box:SetMaxLetters(600)
            if box.SetFontObject then box:SetFontObject(ChatFontNormal) end
            if box.SetFont then pcall(box.SetFont, box, Skin.FONT, 12, "") end
            if box.SetTextInsets then box:SetTextInsets(6, 6, 6, 6) end
            local bbg = Skin.Tex(box, Skin.COL.faint, 0.35, "BACKGROUND"); bbg:SetAllPoints()
            box:SetScript("OnEscapePressed", function() win:Hide() end)
            win.box = box
            win.send = Skin.FlatButton(win, 110, 22, function()
                local t = (win.box:GetText() or ""):gsub("[\r\n]+", " "):gsub("^%s+", ""):gsub("%s+$", "")
                SlashCmdList.HIGHROAD("bug " .. (t ~= "" and t or "-"))
                win:Hide()
            end)
            win.send:SetPoint("BOTTOMRIGHT", -16, 14)
            win.cancel = Skin.FlatButton(win, 90, 22, function() win:Hide() end)
            win.cancel:SetPoint("RIGHT", win.send, "LEFT", -8, 0)
            if UISpecialFrames then table.insert(UISpecialFrames, "HighroadBugWindow") end
        end
        win.head:SetText(Skin.Caps(Core.T("bugTitle")))
        win.sub:SetText(Core.T("bugExplain"))
        win.send:SetLabel(Skin.Caps(Core.T("bugSend"))); win.cancel:SetLabel(Skin.Caps(Core.T("chClose")))
        win.box:SetText("")
        win:Show(); if win.Raise then win:Raise() end
        if win.box.SetFocus then win.box:SetFocus() end
    end
end

-- v1.50 : ce que ce fichier offre aux autres (ns.Mod.Commands)
do
    local M = ns.Mod.Commands
    M.BugWindow = BugWindow
    M.ShowWelcome = ShowWelcome
end
