-- Divine Pack
SMODS.Booster {
    key = "divine_pack",
    weight = 0.1,
    atlas = "DiviBoosters",
    loc_txt = { group_name = "Divine Pack" },
    cost = 5,
    pos = { x = 0, y = 0 },
    config = { extra = 3, choose = 1 },
    draw_hand = false,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = { cfg.choose, cfg.extra },
        }
    end,
    ease_background_colour = function(self)
        ease_colour(G.C.DYN_UI.MAIN, HEX("5c61c5"))
        ease_background_colour({ new_colour = HEX('424466'), special_colour = HEX("5c61c5"), contrast = 2 })
    end,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.1,
            initialize = true,
            lifespan = 3,
            speed = 0.2,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(G.C.GOLD, 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    create_card = function(self, card, i)
        local _card
            _card = {
                set = "divi_divine",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append = "divi_divine_pack"
        }
    return _card
end
}