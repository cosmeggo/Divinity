DIVI = SMODS.current_mod

--ATLASES
SMODS.Atlas({
    key = "modicon",
    path = "ModIcon.png",
    px = 34,
    py = 34,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "balatro",
    path = "balatro.png",
    px = 333,
    py = 216,
    prefix_config = { key = false },
    atlas_table = "ASSET_ATLAS"
})


SMODS.Atlas({
    key = "DiviJokers",
    path = "DiviJokers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "DiviConsumables",
    path = "DiviConsumables.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "DiviBoosters",
    path = "DiviBoosters.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "DiviDecks",
    path = "DiviDecks.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "DiviStickers",
    path = "DiviStickers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "DiviStakes",
    path = "DiviStakes.png",
    px = 29,
    py = 29,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({ -- Crossmod Content
    key = "DiviCrossJokers",
    path = "DiviCrossJokers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({ -- Crossmod Content
    key = "DiviCrossConsumables",
    path = "DiviCrossConsumables.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

--loading src files
assert(SMODS.load_file("src/backs.lua"))()
assert(SMODS.load_file("src/boosters.lua"))()
assert(SMODS.load_file("src/crossmod.lua"))() -- crossmod content
assert(SMODS.load_file("src/divine.lua"))()
assert(SMODS.load_file("src/editions.lua"))()
assert(SMODS.load_file("src/jokers.lua"))()
assert(SMODS.load_file("src/rarities.lua"))()
assert(SMODS.load_file("src/sounds.lua"))()
assert(SMODS.load_file("src/stakes.lua"))()

-- Consumable Definitions
SMODS.ConsumableType {
    key = 'divi_divine',
    default = 'c_divi_soulofhatchet',
    primary_colour = HEX('484cdb'),
    secondary_colour = HEX('484cdb'),
    collection_rows = { 5, 5 },
    shop_rate = 0,
    loc_txt = {
        name = "Divine",
        collection = "Divine Cards",
    },
    select_card = function(self, card, pack)
        return "consumeables"
    end
}

--- Main Menu Colours (Credit to Cryptid and JoyousSpring)
local game_main_menu_ref = Game.main_menu
function Game:main_menu(change_context)
    local ret = game_main_menu_ref(self, change_context)

    local colours = { c1 = HEX("5c61c5"), c2 = HEX("b3abda") }
    G.SPLASH_BACK:define_draw_steps({
        {
            shader = "splash",
            send = {
                { name = "time",       ref_table = G.TIMERS, ref_value = "REAL_SHADER" },
                { name = "vort_speed", val = 0.4 },
                { name = "colour_1",   ref_table = colours,  ref_value = "c1" },
                { name = "colour_2",   ref_table = colours,  ref_value = "c2" },
            },
        },
    })
    return ret
end

-- SMODS Optional Features
SMODS.current_mod.optional_features = {
    retrigger_joker = true,
    post_trigger = true,
    quantum_enhancements = true,
    cardareas = {
        discard = true,
        deck = true
    }
}

-- Credit to NopeTooFast
SMODS.current_mod.menu_cards = function()
    return {
        { key = 'j_divi_divine_smeared' },
        remove_original = true
    }
end
