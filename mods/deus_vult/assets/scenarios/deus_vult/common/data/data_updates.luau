--[[
==============================================================================================
  DEUS VULT – common/data/data_updates.luau
==============================================================================================

  This file runs AFTER the base grand_campaign data has loaded.
  It is the main place where Deus Vult changes or replaces records.
  
  TABLE OF CONTENTS
  ---------------------------
  •  0) Local Functions
  •  1) FACTIONS             → local remapping & data:extend
  •  2) LAND UNITS           → data:clear & full rebuild
]]

-- ==============================================================================================================
--  0) Local Functions - where reusable functions are defined for use, but are only usable by script that comes after them in this file.
-- ==============================================================================================================

-- Reusable faction sets for building and other access lists.
local all_factions = { "sco", "ail", "mun", "gwy", "eng", "fra", "lca", "bar", "nor", "den", "swe", "hre", "ven", "pis", "pap", "apu", "hun", "byz", "rum", "alm", "ham", "zir", "bsu", "fat", "ant", "jer", "sel", "pom", "pol", "plt", "rus", "cum", "vbg", "kha", "prt", "fla", "fin", "boh", "gen", "srb", "amh", "kwz", "gzv", "ygr", "nov", "trv", "ryz", "mak", "eth", "dam", "yem", "oma", "aba", "arm", "grg", "raj", "qrk", }

local celtic_culture = { id = "celtic", factions = { "sco", "ail", "mun", "gwy", } }
local francien_culture = { id = "francien", factions = { "eng", "fra", "ant", "jer", } }
local germanic_culture = { id = "germanic", factions = { "hre", "fla", } }
local iberian_culture = { id = "iberian", factions = { "lca", "bar", "prt", } }
local norse_culture = { id = "norse", factions = { "nor", "den", "swe", "fin", } }
local italic_culture = { id = "italic", factions = { "ven", "gen", "pis", "pap", "apu", } }
local byzantine_culture = { id = "byzantine", factions = { "byz", } }
local slavic_culture = { id = "slavic", factions = { "srb", "hun", "pom", "plt", "boh", "pol", } }
local russian_culture = { id = "russian", factions = { "nov", "trv", "ryz", "rus", } }
local arabic_culture = { id = "arabic", factions = { "bsu", "fat", "yem", "oma", "aba", } }
local turkic_culture = { id = "turkic", factions = { "vbg", "gzv", "sel", "rum", "kwz" } }
local berber_culture = { id = "berber", factions = { "alm", "ham", "zir", "amh", } }
local nomadic_culture = { id = "nomadic", factions = { "cum", "kha", "ygr", } }
local african_culture = { id = "african", factions = { "dam", "eth", "mak", } }
local caucasian_culture = { id = "caucasian", factions = { "arm", "grg", } }
local indian_culture = { id = "indian", factions = { "raj", } }
local altai_culture = { id = "altai", factions = { "qrk", } }

local all_cultures = { celtic_culture, francien_culture, germanic_culture, iberian_culture, norse_culture, italic_culture, byzantine_culture, slavic_culture, russian_culture, arabic_culture, turkic_culture, berber_culture, nomadic_culture, african_culture, caucasian_culture, indian_culture, altai_culture, }

local function combine_cultures(...)
    return { ... }
end

local function exclude_cultures(cultures, excluded)
    local excluded_set = {}

    for _, culture in ipairs(excluded) do
        excluded_set[culture.id] = true
    end

    local result = {}

    for _, culture in ipairs(cultures) do
        if not excluded_set[culture.id] then
            table.insert(result, culture)
        end
    end

    return result
end

local function exclude_factions(factions, excluded)
    local excluded_set = {}
    for _, faction in ipairs(excluded) do
        excluded_set[faction] = true
    end

    local result = {}
    for _, faction in ipairs(factions) do
        if not excluded_set[faction] then
            table.insert(result, faction)
        end
    end

    return result
end

-- ===========================================================================================
--  1) FACTIONS – common/data/factions.luau
-- Update existing faction religions and starting territories, then add new factions.
-- ===========================================================================================

-- ==========================              Edits              ==========================
data.raw.faction.sco.religion = "christian_latin"
data.raw.faction.ail.religion = "christian_latin"
data.raw.faction.mun.religion = "christian_latin"
data.raw.faction.gwy.religion = "christian_latin"
data.raw.faction.eng.religion = "christian_latin"
data.raw.faction.fra.religion = "christian_latin"
data.raw.faction.lca.religion = "christian_latin"
data.raw.faction.bar.religion = "christian_latin"
data.raw.faction.nor.religion = "christian_latin"
data.raw.faction.den.religion = "christian_latin"
data.raw.faction.swe.religion = "christian_latin"
data.raw.faction.hre.religion = "christian_latin"
data.raw.faction.ven.religion = "christian_latin"
data.raw.faction.pis.religion = "christian_latin"
data.raw.faction.pap.religion = "christian_latin"
data.raw.faction.apu.religion = "christian_latin"
data.raw.faction.hun.religion = "christian_latin"
data.raw.faction.byz.religion = "christian_byzantine"
data.raw.faction.rum.religion = "islam_sunni"
data.raw.faction.alm.religion = "islam_sunni"
data.raw.faction.ham.religion = "islam_sunni"
data.raw.faction.zir.religion = "islam_sunni"
data.raw.faction.bsu.religion = "islam_sunni"
data.raw.faction.fat.religion = "islam_shia"
data.raw.faction.ant.religion = "christian_latin"
data.raw.faction.jer.religion = "christian_latin"
data.raw.faction.sel.religion = "islam_sunni"
data.raw.faction.pom.religion = "pagan_baltic"
data.raw.faction.pol.religion = "christian_latin"
data.raw.faction.plt.religion = "pagan_baltic" -- Unique case, religion is changing from base christian to pagan
data.raw.faction.rus.religion = "christian_byzantine"
data.raw.faction.cum.religion = "pagan_tengri"
data.raw.faction.vbg.religion = "islam_sunni"
data.raw.faction.kha.religion = "judaism" -- Unique case, religion is changing from base pagan to new religion, judaism

data.raw.faction.fra.start_territories = { "ile_de_france", "aisne", "champagne", "orleanais", "touraine", "poitou", "brittany", "guyenne", "labourd", "languedoc", "melgueil", "septimania", "bourgogne", }
data.raw.faction.nor.start_territories = { "hordaland", "viken", "man", "orkney", "hebrides", "iceland", }
data.raw.faction.lca.start_territories = { "galicia", "tierra_de_campos", "castile", "levante", "tagus_march", }
data.raw.faction.swe.start_territories = { "uppland", "vastergotland", "smaland", "gota_alv", "gotland", }
data.raw.faction.hre.start_territories = { "sticht", "provence", "rhodania", "franche_comte", "lower_rhine", "rheingau", "franconia", "rhenish_franconia", "mainfranken", "upper_franconia", "nordgau", "bavaria", "swabia", "alemannia", "saxony", "eastphalia", "lower_saxony", "stormarn", "holstein", "milceni", "salzach", "styria", "carniola", "lombardy", "po_plain", "adige", "emilia", "tuscany", }
data.raw.faction.pap.start_territories = { "latium", "samnium", "marches", }
data.raw.faction.byz.start_territories = { "shopluk", "dardania", "prespa", "dobruja", "haemimontus", "thrace", "macedonia", "thessaly", "boeotia", "peloponnese", "crete", "crimea", "bithynia", "optimatoi", "ionia", "aeolis", "pamphylia", "cibyrrhaeots", "chaldia", "paphlagonia", "honoriade", "cyprus", }
data.raw.faction.alm.start_territories = { "lower_guadalquivir", "baetica", "andarax", "lower_guadiana", "estremadura", "elvira", "balearics", "morocco", "maghreb", "tingitana", }
data.raw.faction.fat.start_territories = { "misr", "lower_egypt", "nile_delta", "manzala", "upper_egypt", "galilee", "hejaz", "makkah", "sinai", }
data.raw.faction.jer.start_territories = { "lebanon", "judea", "philistia", }
data.raw.faction.sel.start_territories = { "jibal", "northern_syria", "orontes", "syria", "jazira", "armenia", "azerbaijan", "qazvin", "rayy", "yazd", }
data.raw.faction.plt.start_territories = { "lithuania", "lower_daugava", "dvina", "saaremaa", }
data.raw.faction.rus.start_territories = { "dnieper", "trubizh", "severia", "upper_dnieper", }
data.raw.faction.cum.start_territories = { "szekely_land", "podolia", "porossia", "sarkel", "ukek", }
data.raw.faction.vbg.start_territories = { "volga_bulgaria", "mordovia", }
data.raw.faction.kha.start_territories = { "volgadon_portage", "middle_volga", "circassia", "bashkir", }

data.raw.faction.alm.culture = "berber"
data.raw.faction.ham.culture = "berber"
data.raw.faction.zir.culture = "berber"
data.raw.faction.bsu.culture = "arabic"
data.raw.faction.fat.culture = "arabic"
data.raw.faction.vbg.culture = "turkic"
data.raw.faction.rus.culture = "russian"

-- =========================             Additions             =========================
data:extend({
    {
        type = "faction",
        id = "prt",
        color = "#c8d0cb",
        rebellion_color = "#a6ada8",
        icon_path = "common/heraldry/prt/prt.ktx2",
        menu_flag_path = "common/heraldry/prt/prt.png",
        rebellion_icon_path = "common/heraldry/prt/prt_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/prt/prt_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/prt/prt_uprising.png",
        start_territories = { "entre_douro" },
        capital = "entre_douro",
        starting_money = 5000,
        culture = "iberian",
        religion = "christian_latin",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_3_1.wav",
            "battle/audio/horns/charge_horn_3_2.wav",
            "battle/audio/horns/charge_horn_3_3.wav",
            "battle/audio/horns/charge_horn_3_4.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_prt" },
    },
    {
        type = "faction",
        id = "fla",
        color = "#b69a43",
        rebellion_color = "#a57d4d",
        icon_path = "common/heraldry/fla/fla.ktx2",
        menu_flag_path = "common/heraldry/fla/fla.png",
        rebellion_icon_path = "common/heraldry/fla/fla_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/fla/fla_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/fla/fla_uprising.png",
        start_territories = { "flanders", "scheldt" },
        capital = "flanders",
        starting_money = 5000,
        culture = "germanic",
        religion = "christian_latin",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_fla" },
    },
    {
        type = "faction",
        id = "fin",
        color = "#e1e6ff", -- e8e8ff
        rebellion_color = "#d1d2f2", -- d6d6f2
        icon_path = "common/heraldry/fin/fin.ktx2",
        menu_flag_path = "common/heraldry/fin/fin.png",
        rebellion_icon_path = "common/heraldry/fin/fin_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/fin/fin_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/fin/fin_uprising.png",
        start_territories = { "finland", "karelia" },
        capital = "finland",
        starting_money = 5000,
        culture = "norse",
        religion = "pagan_baltic",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_fin" },
    },
    {
        type = "faction",
        id = "boh",
        color = "#647F99",
        rebellion_color = "#BECBD6",
        icon_path = "common/heraldry/boh/boh.ktx2",
        menu_flag_path = "common/heraldry/boh/boh.png",
        rebellion_icon_path = "common/heraldry/boh/boh_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/boh/boh_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/boh/boh_uprising.png",
        start_territories = { "bohemia", "moravia" },
        capital = "bohemia",
        starting_money = 5000,
        culture = "slavic",
        religion = "christian_latin",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_2_1.wav",
            "battle/audio/horns/charge_horn_2_2.wav",
            "battle/audio/horns/charge_horn_2_3.wav",
            "battle/audio/horns/charge_horn_2_4.wav",
            "battle/audio/horns/charge_horn_2_5.wav",
            "battle/audio/horns/charge_horn_2_6.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_boh" },
    },
    {
        type = "faction",
        id = "gen",
        color = "#FFF0F0",
        rebellion_color = "#FF2828",
        icon_path = "common/heraldry/gen/gen.ktx2",
        menu_flag_path = "common/heraldry/gen/gen.png",
        rebellion_icon_path = "common/heraldry/gen/gen_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/gen/gen_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/gen/gen_uprising.png",
        start_territories = { "liguria" },
        capital = "liguria",
        starting_money = 5000,
        culture = "italic",
        religion = "christian_latin",
        charge_horn_sounds = { "battle/audio/horns/charge_horn_4_1.wav", "battle/audio/horns/charge_horn_4_2.wav" },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_gen" },
    },
    {
        type = "faction",
        id = "srb",
        color = "#9B1B30",
        rebellion_color = "#2A9D8F",
        icon_path = "common/heraldry/srb/srb.ktx2",
        menu_flag_path = "common/heraldry/srb/srb.png",
        rebellion_icon_path = "common/heraldry/srb/srb_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/srb/srb_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/srb/srb_uprising.png",
        start_territories = { "macva", "travunia", "usora" },
        capital = "macva",
        starting_money = 5000,
        culture = "slavic",
        religion = "christian_byzantine",
        charge_horn_sounds = { "battle/audio/horns/charge_horn_4_1.wav", "battle/audio/horns/charge_horn_4_2.wav" },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_srb" },
    },
    {
        type = "faction",
        id = "amh",
        color = "#2E8B57",
        rebellion_color = "#D87A93",
        icon_path = "common/heraldry/amh/amh.ktx2",
        menu_flag_path = "common/heraldry/amh/amh.png",
        rebellion_icon_path = "common/heraldry/amh/amh_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/amh/amh_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/amh/amh_uprising.png",
        start_territories = { "tinmal", "central_maghreb", "chelif" },
        capital = "tinmal",
        starting_money = 5000,
        culture = "berber",
        religion = "islam_almohad",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_5_2.wav",
            "battle/audio/horns/charge_horn_5_3.wav",
            "battle/audio/horns/charge_horn_5_4.wav",
            "battle/audio/horns/charge_horn_5_5.wav",
            "battle/audio/horns/charge_horn_5_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_amh" },
    },
    {
        type = "faction",
        id = "kwz",
        color = "#FFFFBC",
        rebellion_color = "#FFFF87",
        icon_path = "common/heraldry/kwz/kwz.ktx2",
        menu_flag_path = "common/heraldry/kwz/kwz.png",
        rebellion_icon_path = "common/heraldry/kwz/kwz_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/kwz/kwz_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/kwz/kwz_uprising.png",
        start_territories = { "amu_darya", "golestan", "khorasan" },
        capital = "amu_darya",
        starting_money = 5000,
        culture = "turkic",
        religion = "islam_sunni",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_5_2.wav",
            "battle/audio/horns/charge_horn_5_3.wav",
            "battle/audio/horns/charge_horn_5_4.wav",
            "battle/audio/horns/charge_horn_5_5.wav",
            "battle/audio/horns/charge_horn_5_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_kwz" },
    },
    {
        type = "faction",
        id = "gzv",
        color = "#3F6E3F",
        rebellion_color = "#388238",
        icon_path = "common/heraldry/gzv/gzv.ktx2",
        menu_flag_path = "common/heraldry/gzv/gzv.png",
        rebellion_icon_path = "common/heraldry/gzv/gzv_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/gzv/gzv_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/gzv/gzv_uprising.png",
        start_territories = { "zabulistan", "kabulistan", "sindh", "hormozgan" },
        capital = "zabulistan",
        starting_money = 5000,
        culture = "turkic",
        religion = "islam_sunni",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_5_2.wav",
            "battle/audio/horns/charge_horn_5_3.wav",
            "battle/audio/horns/charge_horn_5_4.wav",
            "battle/audio/horns/charge_horn_5_5.wav",
            "battle/audio/horns/charge_horn_5_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_gzv" },
    },
    {
        type = "faction",
        id = "ygr", -- Confederation of the Khanty, Mansi, and Permians
        color = "#780909",
        rebellion_color = "#660707",
        icon_path = "common/heraldry/ygr/ygr.ktx2",
        menu_flag_path = "common/heraldry/ygr/ygr.png",
        rebellion_icon_path = "common/heraldry/ygr/ygr_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/ygr/ygr_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/ygr/ygr_uprising.png",
        start_territories = { "perm", "khanty", "mansi" },
        capital = "perm",
        starting_money = 5000,
        culture = "nomadic",
        religion = "pagan_baltic",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_2_1.wav",
            "battle/audio/horns/charge_horn_2_2.wav",
            "battle/audio/horns/charge_horn_2_3.wav",
            "battle/audio/horns/charge_horn_2_4.wav",
            "battle/audio/horns/charge_horn_2_5.wav",
            "battle/audio/horns/charge_horn_2_6.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_ygr" },
    },
    {
        type = "faction",
        id = "nov",
        color = "#bdba22",
        rebellion_color = "#bda630",
        icon_path = "common/heraldry/nov/nov.ktx2",
        menu_flag_path = "common/heraldry/nov/nov.png",
        rebellion_icon_path = "common/heraldry/nov/nov_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/nov/nov_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/nov/nov_uprising.png",
        start_territories = { "ilmen", "peipus", "zavolochye", "torzhok" },
        capital = "ilmen",
        starting_money = 5000,
        culture = "russian",
        religion = "christian_byzantine",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_2_1.wav",
            "battle/audio/horns/charge_horn_2_2.wav",
            "battle/audio/horns/charge_horn_2_3.wav",
            "battle/audio/horns/charge_horn_2_4.wav",
            "battle/audio/horns/charge_horn_2_5.wav",
            "battle/audio/horns/charge_horn_2_6.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_nov" },
    },
    {
        type = "faction",
        id = "trv",
        color = "#ac3340",
        rebellion_color = "#a34c56",
        icon_path = "common/heraldry/trv/trv.ktx2",
        menu_flag_path = "common/heraldry/trv/trv.png",
        rebellion_icon_path = "common/heraldry/trv/trv_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/trv/trv_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/trv/trv_uprising.png",
        start_territories = { "pripyat", "polesia", "volhynia" },
        capital = "pripyat",
        starting_money = 5000,
        culture = "russian",
        religion = "christian_byzantine",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_2_1.wav",
            "battle/audio/horns/charge_horn_2_2.wav",
            "battle/audio/horns/charge_horn_2_3.wav",
            "battle/audio/horns/charge_horn_2_4.wav",
            "battle/audio/horns/charge_horn_2_5.wav",
            "battle/audio/horns/charge_horn_2_6.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_trv" },
    },
    {
        type = "faction",
        id = "ryz",
        color = "#0d6b3c",
        rebellion_color = "#325f48",
        icon_path = "common/heraldry/ryz/ryz.ktx2",
        menu_flag_path = "common/heraldry/ryz/ryz.png",
        rebellion_icon_path = "common/heraldry/ryz/ryz_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/ryz/ryz_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/ryz/ryz_uprising.png",
        start_territories = { "meshchera", "zalesye", "novosil" },
        capital = "meshchera",
        starting_money = 5000,
        culture = "russian",
        religion = "christian_byzantine",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_2_1.wav",
            "battle/audio/horns/charge_horn_2_2.wav",
            "battle/audio/horns/charge_horn_2_3.wav",
            "battle/audio/horns/charge_horn_2_4.wav",
            "battle/audio/horns/charge_horn_2_5.wav",
            "battle/audio/horns/charge_horn_2_6.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_ryz" },
    },
    {
        type = "faction",
        id = "mak",
        color = "#4A6FA5",
        rebellion_color = "#9BB8D4",
        icon_path = "common/heraldry/mak/mak.ktx2",
        menu_flag_path = "common/heraldry/mak/mak.png",
        rebellion_icon_path = "common/heraldry/mak/mak_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/mak/mak_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/mak/mak_uprising.png",
        start_territories = { "dongola", "nobadia" },
        capital = "dongola",
        starting_money = 5000,
        culture = "african",
        religion = "christian_oriental",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_mak" },
    },
    {
        type = "faction",
        id = "eth",
        color = "#d4aa04",
        rebellion_color = "#c49a2c",
        icon_path = "common/heraldry/eth/eth.ktx2",
        menu_flag_path = "common/heraldry/eth/eth.png",
        rebellion_icon_path = "common/heraldry/eth/eth_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/eth/eth_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/eth/eth_uprising.png",
        start_territories = { "lasta", "tigray" },
        capital = "lasta",
        starting_money = 5000,
        culture = "african",
        religion = "christian_oriental",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_eth" },
    },
    {
        type = "faction",
        id = "dam", -- Kingdom of Damot and Kingdom of Wolaita are considered the same nation
        color = "#9d2110",
        rebellion_color = "#9d3310",
        icon_path = "common/heraldry/dam/dam.ktx2",
        menu_flag_path = "common/heraldry/dam/dam.png",
        rebellion_icon_path = "common/heraldry/dam/dam_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/dam/dam_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/dam/dam_uprising.png",
        start_territories = { "damot", "berbera" },
        capital = "damot",
        starting_money = 5000,
        culture = "african",
        religion = "pagan_african",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_dam" },
    },
    {
        type = "faction",
        id = "yem",
        color = "#6B1A2A",
        rebellion_color = "#A05060",
        icon_path = "common/heraldry/yem/yem.ktx2",
        menu_flag_path = "common/heraldry/yem/yem.png",
        rebellion_icon_path = "common/heraldry/yem/yem_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/yem/yem_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/yem/yem_uprising.png",
        start_territories = { "sanaa", "tihamah", "aden" },
        capital = "sanaa",
        starting_money = 5000,
        culture = "arabic",
        religion = "islam_shia",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_yem" },
    },
    {
        type = "faction",
        id = "oma",
        color = "#ddd6c4", -- EDE6D2
        rebellion_color = "#bfb7a2", -- C9C1AA
        icon_path = "common/heraldry/oma/oma.ktx2",
        menu_flag_path = "common/heraldry/oma/oma.png",
        rebellion_icon_path = "common/heraldry/oma/oma_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/oma/oma_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/oma/oma_uprising.png",
        start_territories = { "nizwa", "muscat", "bahrain" },
        capital = "nizwa",
        starting_money = 5000,
        culture = "arabic",
        religion = "islam_ibadi",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_oma" },
    },
    {
        type = "faction",
        id = "aba",
        color = "#222222",
        rebellion_color = "#2c2525",
        icon_path = "common/heraldry/aba/aba.ktx2",
        menu_flag_path = "common/heraldry/aba/aba.png",
        rebellion_icon_path = "common/heraldry/aba/aba_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/aba/aba_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/aba/aba_uprising.png",
        start_territories = { "mesopotamia", "sawad", "lower_mesopotamia" },
        capital = "mesopotamia",
        starting_money = 5000,
        culture = "arabic",
        religion = "islam_shia",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_aba" },
    },
    {
        type = "faction",
        id = "arm",
        color = "#d5c7a4",
        rebellion_color = "#c1af82",
        icon_path = "common/heraldry/arm/arm.ktx2",
        menu_flag_path = "common/heraldry/arm/arm.png",
        rebellion_icon_path = "common/heraldry/arm/arm_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/arm/arm_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/arm/arm_uprising.png",
        start_territories = { "cilicia" },
        capital = "cilicia",
        starting_money = 5000,
        culture = "caucasian",
        religion = "christian_oriental",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_arm" },
    },
    {
        type = "faction",
        id = "grg",
        color = "#ffede9", -- fff3ed
        rebellion_color = "#f1e9e8",
        icon_path = "common/heraldry/grg/grg.ktx2",
        menu_flag_path = "common/heraldry/grg/grg.png",
        rebellion_icon_path = "common/heraldry/grg/grg_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/grg/grg_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/grg/grg_uprising.png",
        start_territories = { "kartli", "shirvan" },
        capital = "kartli",
        starting_money = 5000,
        culture = "caucasian",
        religion = "christian_oriental",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_1_1.wav",
            "battle/audio/horns/charge_horn_1_2.wav",
            "battle/audio/horns/charge_horn_1_3.wav",
            "battle/audio/horns/charge_horn_1_4.wav",
            "battle/audio/horns/charge_horn_1_5.wav",
            "battle/audio/horns/charge_horn_1_6.wav",
        },
        army_visual = "eastern_knight",
        fleet_visual = "eastern_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_grg" },
    },
    {
        type = "faction",
        id = "raj",
        color = "#E6489C",
        rebellion_color = "#E65F71",
        icon_path = "common/heraldry/raj/raj.ktx2",
        menu_flag_path = "common/heraldry/raj/raj.png",
        rebellion_icon_path = "common/heraldry/raj/raj_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/raj/raj_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/raj/raj_uprising.png",
        start_territories = { "hindustan", "rajashan", "maharashtra", "malwa" },
        capital = "hindustan",
        starting_money = 5000,
        culture = "indian",
        religion = "hinduism",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_2_1.wav",
            "battle/audio/horns/charge_horn_2_2.wav",
            "battle/audio/horns/charge_horn_2_3.wav",
            "battle/audio/horns/charge_horn_2_4.wav",
            "battle/audio/horns/charge_horn_2_5.wav",
            "battle/audio/horns/charge_horn_2_6.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_raj" },
    },
    {
        type = "faction",
        id = "qrk",
        color = "#616161",
        rebellion_color = "#868686",
        icon_path = "common/heraldry/qrk/qrk.ktx2",
        menu_flag_path = "common/heraldry/qrk/qrk.png",
        rebellion_icon_path = "common/heraldry/qrk/qrk_rebellion.ktx2",
        uprising_icon_path = "common/heraldry/qrk/qrk_uprising.ktx2",
        uprising_menu_flag_path = "common/heraldry/qrk/qrk_uprising.png",
        start_territories = { "zhetysu", "xinjiang", "syr_daria" },
        capital = "zhetysu",
        starting_money = 5000,
        culture = "altai",
        religion = "buddhism",
        charge_horn_sounds = {
            "battle/audio/horns/charge_horn_2_1.wav",
            "battle/audio/horns/charge_horn_2_2.wav",
            "battle/audio/horns/charge_horn_2_3.wav",
            "battle/audio/horns/charge_horn_2_4.wav",
            "battle/audio/horns/charge_horn_2_5.wav",
            "battle/audio/horns/charge_horn_2_6.wav",
        },
        army_visual = "western_knight",
        fleet_visual = "western_fleet",
        castle_visual = "default_castles",
        unit_roles = { character = "bodyguards_qrk" },
    },
})

-- ===========================================================================================
--  2) LAND UNITS – common/data/land_units.luau
--  Full replacement. V1 intends to overhaul the land units to be recruited from religious populations.
-- ===========================================================================================

-- DO NOT clear land_unit_templates.
data:clear("land_unit")

local land_units = { }

-- =======================           Culture Units           =======================

-- Unit Exclusions should ALWAYS coincide with a faction-specific unit down below.
local unit_exclusions = {
    longbowmen_francien = { "eng" },
    knights_francien = { "fra" },
    spearmen_celtic = { "sco" },
    halberdiers_germanic = { "hre" },
    men_at_arms_dm_norse = { "den" },
    knights_dm_francien = { "jer" },
    crossbowmen_italic = { "pis" },
    men_at_arms_iberian = { "lca" },
}
-- Some cultures have only a single faction; if they have an exclusion, DO NOT add the unit to that culture - just have a faction-specific unit instead.

local function add_culture_land_units(units, template, cultures)
    for _, culture in ipairs(cultures) do
        local unit_id = template .. "_" .. culture.id
        local excluded = {}

        for _, faction in ipairs(unit_exclusions[unit_id] or {}) do
            excluded[faction] = true
        end

        local factions = {}
        for _, faction in ipairs(culture.factions) do
            if not excluded[faction] then
                table.insert(factions, faction)
            end
        end
        
        table.insert(units, {
            type = "land_unit",
            id = unit_id,
            template = template,
            factions = factions,
        })
    end
end

add_culture_land_units(land_units, "spearmen", all_cultures)
add_culture_land_units(land_units, "halberdiers", all_cultures)
add_culture_land_units(land_units, "men_at_arms_dm", all_cultures)
add_culture_land_units(land_units, "knights_dm", all_cultures)
add_culture_land_units(land_units, "longbowmen", all_cultures)
add_culture_land_units(land_units, "crossbowmen", all_cultures)
add_culture_land_units(land_units, "men_at_arms", all_cultures)
add_culture_land_units(land_units, "knights", all_cultures)
add_culture_land_units(land_units, "two_handed_swordsmen", exclude_cultures(all_cultures, combine_cultures(norse_culture, russian_culture)))
add_culture_land_units(land_units, "two_handed_axemen", combine_cultures(norse_culture, russian_culture))

-- ======================           Bodyguard Units           ======================

local function add_bodyguards(units, template, factions)
    for _, faction in ipairs(factions) do
        table.insert(units, {
            type = "land_unit",
            id = template .. "_" .. faction,
            template = template,
            factions = { faction },
        })
    end
end

add_bodyguards(land_units, "bodyguards", exclude_factions(all_factions, { "fra" }))

table.insert(land_units, {
    type = "land_unit",
    id = "bodyguards_fra",
    template = "bodyguards",
    factions = { "fra" },
    defense_skill = 10,
    loadouts = {
        { left_attachment = "heatershield_fine", right_attachment = "lance", animation_set = "rider" },
        { left_attachment = "heatershield_fine", right_attachment = "mace", animation_set = "rider" },
    },
})

-- =======================           Faction Units           =======================

table.insert(land_units, {
    type = "land_unit",
    id = "longbowmen_eng",
    template = "longbowmen",
    text_id = "english_longbowmen",
    auto_resolve_strength = 2310,
    factions = { "eng" },
    ranged_hard_attack = 3,
    defense_skill = 4,
    stamina = 4,
    base_accuracy = 10,
    loadouts = {
        { right_attachment = "bow", animation_set = "bow" },
        {
            left_attachment = "bucklershield_common",
            right_attachment = "arming_sword_common",
            animation_set = "onehanded_sword_shield",
        },
    },
})
table.insert(land_units, {
    type = "land_unit",
    id = "bodyguards_fra",
    template = "bodyguards",
    factions = { "fra" },
    defense_skill = 10,
    loadouts = {
        { left_attachment = "heatershield_fine", right_attachment = "lance", animation_set = "rider" },
        { left_attachment = "heatershield_fine", right_attachment = "mace", animation_set = "rider" },
    },
})
table.insert(land_units, {
    type = "land_unit",
    id = "spearmen_sco",
    template = "spearmen",
    text_id = "scottish_spearmen",
    auto_resolve_strength = 1540,
    factions = { "sco" },
    defense_skill = 6,
    stamina = 3,
    loadouts = {
        {
            left_attachment = "kiteshield_northern_common",
            right_attachment = "spear_common",
            animation_set = "onehanded_spear_shield",
        },
    },
})
table.insert(land_units, {
    type = "land_unit",
    id = "halberdiers_hre",
    template = "halberdiers",
    text_id = "imperial_halberdiers",
    auto_resolve_strength = 1560,
    factions = { "hre" },
    defense_skill = 5,
    stamina = 4,
})
table.insert(land_units, {
    type = "land_unit",
    id = "men_at_arms_dm_den",
    template = "men_at_arms_dm",
    text_id = "danish_foot_men_at_arms",
    auto_resolve_strength = 2640,
    factions = { "den" },
    defense_skill = 8,
    loadouts = {
        {
            left_attachment = "heatershield_northern",
            right_attachment = "arming_sword",
            animation_set = "onehanded_sword_shield",
        },
    },
})
table.insert(land_units, {
    type = "land_unit",
    id = "knights_dm_jer",
    template = "knights_dm",
    text_id = "dismounted_knights_of_jerusalem",
    auto_resolve_strength = 2860,
    factions = { "jer" },
    defense_skill = 8,
})
table.insert(land_units, {
    type = "land_unit",
    id = "crossbowmen_pis",
    template = "crossbowmen",
    text_id = "pisan_crossbowmen",
    auto_resolve_strength = 2415,
    factions = { "pis" },
    ranged_hard_attack = 9,
    defense_skill = 3,
    stamina = 4,
    base_accuracy = 11,
    loadouts = {
        { right_attachment = "crossbow", animation_set = "crossbow" },
        {
            left_attachment = "paveseshield",
            right_attachment = "arming_sword",
            animation_set = "onehanded_sword_shield",
        },
    },
})
table.insert(land_units, {
    type = "land_unit",
    id = "men_at_arms_lca",
    template = "men_at_arms",
    text_id = "castilian_men_at_arms",
    auto_resolve_strength = 3300,
    factions = { "lca" },
    defense_skill = 7,
    loadouts = {
        { left_attachment = "heatershield_fine", right_attachment = "spear", animation_set = "rider" },
        {
            left_attachment = "heatershield_fine",
            right_attachment = "arming_sword",
            animation_set = "rider",
        },
    },
})

-- ========================          Regional Units          ========================

-- WIP - V1!

data:extend(land_units)
