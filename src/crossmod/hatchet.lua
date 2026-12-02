-- JOKERS

-- Divine Hatchet
SMODS.Joker({
    key = "divine_hatchet",
    config = { extra = { xmult = 4, energy = 5, } },
    pos = { x = 0, y = 0 },
    soul_pos = { x = 1, y = 0 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.energy } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult
            }
        end
        if context.after then
            SMODS.destroy_cards(context.full_hand, nil, nil, true)
            return {
                message = "Felled!",
                colour = G.C.RED,
            }
        end

        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_hatchet") -- The Original Joker
                        card:set_edition()                  -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end
    end
})

-- Divine Love Letter
SMODS.Joker {
    key = "divine_loveletter",
    config = { extra = { xmult = 1.5, energy = 5, } },
    pos = { x = 2, y = 0 },
    soul_pos = { x = 3, y = 0 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.e_polychrome

        local poly_tally = 0
        if G.playing_cards then
            for _, playing_card in ipairs(G.playing_cards) do
                if playing_card.edition and playing_card.edition.key == "e_polychrome" then poly_tally = poly_tally + 1 end
            end
        end
        return { vars = { card.ability.extra.xmult, card.ability.extra.xmult * poly_tally, card.ability.extra.energy } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            local poly_tally = 0
            for _, playing_card in ipairs(G.playing_cards) do
                if playing_card.edition and playing_card.edition.key == "e_polychrome" then poly_tally = poly_tally + 1 end
            end
            return {
                Xmult = 1 + card.ability.extra.xmult * poly_tally,
            }
        end

        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_loveletter") -- The Original Joker
                        card:set_edition()                     -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end

        in_pool = function(self, args)
            for _, playing_card in ipairs(G.playing_cards or {}) do
                if playing_card.edition and playing_card.edition.key == "e_polychrome" then
                    return true
                end
            end
            return false
        end
    end
}

-- Divine Wildside
SMODS.Joker {
    key = "divine_wildside",
    config = { extra = { repetitions = 1, xmult = 1.5, energy = 5 } },
    pos = { x = 4, y = 0 },
    soul_pos = { x = 5, y = 0 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
        return { vars = { card.ability.extra.repetitions, card.ability.extra.xmult, card.ability.extra.energy } }
    end,

    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            if SMODS.get_enhancements(context.other_card)["m_wild"] == true then
                return {
                    repetitions = card.ability.extra.repetitions,
                    message = localize('k_again_ex'),
                    xmult = card.ability.extra.xmult,
                }
            end
        end

        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_wildside") -- The Original Joker
                        card:set_edition()                   -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end
    end
}

-- Divine Clover Localisations
local x_same_ref = get_X_same
function get_X_same(num, hand, or_more)
    if next(SMODS.find_card("j_divi_divine_fourleaf")) and num == 5 then
        num = 3
    end
    return x_same_ref(num, hand, or_more)
end

-- Divine Clover
SMODS.Joker {
    key = "divine_fourleaf",
    config = { extra = { energy = 5 } },
    pos = { x = 6, y = 0 },
    soul_pos = { x = 7, y = 0 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.energy } }
    end,

    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main then
            return {}
        end

        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_fourleaf") -- The Original Joker
                        card:set_edition()                   -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end
    end
}

-- Divine Steel Ball
SMODS.Joker {
    key = "divine_ball",
    config = { extra = { xmult = 1, xmult_mod = 0.5, energy = 5 } },
    pos = { x = 8, y = 0 },
    soul_pos = { x = 9, y = 0 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        return { vars = { card.ability.extra.xmult, card.ability.extra.xmult_mod, card.ability.extra.energy } }
    end,

    calculate = function(self, card, context) -- Steel Gain
        if context.individual and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, 'm_steel') then
            card.ability.extra.xmult = card.ability.extra.xmult + card.ability.extra.xmult_mod
        end
        if context.joker_main then -- Joker Main
            return {
                xmult = card.ability.extra.xmult
            }
        end

        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_steelball") -- The Original Joker
                        card:set_edition()                    -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end
    end
}

-- Divine Musketeer
SMODS.Joker {
    key = "divine_musketeer",
    config = { extra = { type = 'Four of a Kind', energy = 5 } },
    pos = { x = 2, y = 1 },
    soul_pos = { x = 3, y = 1 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        return { vars = { localize(card.ability.extra.type, 'poker_hands'), card.ability.extra.energy } }
    end,

    calculate = function(self, card, context)
        if context.joker_main and next(context.poker_hands[card.ability.extra.type]) then
            G.E_MANAGER:add_event(Event({
                func = (function()
                    add_tag({ key = 'tag_investment' })
                    play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                    play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                    return true
                end)
            }))
            return nil, true -- This is for Joker retrigger purposes
        end

        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_musketeer") -- The Original Joker
                        card:set_edition()                    -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end
    end
}

-- Divine Guard
SMODS.Joker {
    key = "divine_guard",
    config = { extra = { xmult = 0.2, energy = 5 } },
    pos = { x = 4, y = 1 },
    soul_pos = { x = 5, y = 1 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        local face_tally = 0
        if G.playing_cards then
            for _, playing_card in ipairs(G.playing_cards) do
                if playing_card:is_face {} then face_tally = face_tally + 1 end
            end
        end
        return { vars = { card.ability.extra.xmult, card.ability.extra.xmult * face_tally, card.ability.extra.energy } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            local face_tally = 0
            for _, playing_card in ipairs(G.playing_cards) do
                if playing_card:is_face {} then face_tally = face_tally + 1 end
            end
            return {
                xmult = card.ability.extra.xmult * face_tally
            }
        end

        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_royalguard") -- The Original Joker
                        card:set_edition()                     -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end
    end
}

-- Divine Ritual
SMODS.Joker {
    key = "divine_ritual",
    config = { extra = { discards = 5, energy = 5 } },
    pos = { x = 6, y = 1 },
    soul_pos = { x = 7, y = 1 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.discards, card.ability.extra.energy } }
    end,

    calculate = function(self, card, context)
        if context.pre_discard and not context.blueprint and #context.full_hand == 5 then
            return {
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card {
                            set = 'divi_sephirot',
                            edition = 'e_negative'
                        }
                        G.GAME.consumeable_buffer = 0
                        return true
                    end
                }))
            }
        end

        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_ritual") -- The Original Joker
                        card:set_edition()                 -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end
    end
}

-- Divine Ballot
SMODS.Joker {
    key = "divine_ballot",
    config = { extra = { energy = 5 } },
    pos = { x = 8, y = 1 },
    soul_pos = { x = 9, y = 1 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.energy } }
    end,

    calculate = function(self, card, context)
        if context.joker_main and G.GAME.current_round.hands_played == 0 then
            for i = 1, #context.full_hand do
                local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
                local target = context.full_hand[i]
                G.E_MANAGER:add_event(Event({
                    trigger = "after",
                    delay = 0.15,
                    func = function()
                        target:flip()
                        play_sound("card1", percent)
                        target:juice_up(0.3, 0.3)
                        return true
                    end,
                }))
            end
            for i = 1, #context.full_hand do
                local target = context.full_hand[i]
                G.E_MANAGER:add_event(Event({
                    func = function()
                        target:set_ability("m_divi_salt")
                        return true
                    end,
                }))
            end
            for i = 1, #context.full_hand do
                local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
                local target = context.full_hand[i]
                G.E_MANAGER:add_event(Event({
                    trigger = "after",
                    delay = 0.15,
                    func = function()
                        target:flip()
                        play_sound("card1", percent)
                        target:juice_up(0.3, 0.3)
                        return true
                    end,
                }))
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_spoiledballot") -- The Original Joker
                        card:set_edition()                        -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end
    end
}

-- Divine Tree
SMODS.Joker {
    key = "divine_tree",
    config = { extra = { xmult = 1, xmult_mod = 0.2, energy = 5 } },
    pos = { x = 0, y = 1 },
    soul_pos = { x = 1, y = 1 },
    cost = 11,
    rarity = "divi_evolved",
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = false,
    atlas = 'DiviCrossJokers',

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.xmult_mod, card.ability.extra.energy } }
    end,

    calculate = function(self, card, context)
        if context.remove_playing_cards and not context.blueprint then
            card.ability.extra.xmult = card.ability.extra.xmult + (card.ability.extra.xmult_mod * #context.removed)
            return {
                message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.xmult } }
            }
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult
            }
        end

        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then -- Devolution
            if card.ability.extra.energy <= 0 then
                G.E_MANAGER:add_event(Event({                                                                       -- Devolve Effect
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local evolution = card
                        play_sound('timpani')
                        card:set_ability("j_hatch_fallentree") -- The Original Joker
                        card:set_edition()                     -- No edition
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                return { -- Devolve Message
                    message = "Reverted!",
                    colour = G.C.BLUE
                }
            else -- Losing Energy...
                card.ability.extra.energy = card.ability.extra.energy - 1
                return {
                    message = "Losing energy...",
                    colour = G.C.BLUE
                }
            end
        end
    end
}

-- CONSUMABLES

-- Soul of Hatchet
SMODS.Consumable {
    key = 'soul_of_hatchet',
    set = 'divi_divine',
    pos = { x = 0, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_hatchet") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_hatchet" -- The Original Joker
    end
}

-- Soul of Love Letter
SMODS.Consumable {
    key = 'soul_of_loveletter',
    set = 'divi_divine',
    pos = { x = 1, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_loveletter") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_loveletter" -- The Original Joker
    end
}

-- Soul of Wildside
SMODS.Consumable {
    key = 'soul_of_wildside',
    set = 'divi_divine',
    pos = { x = 2, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_wildside") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_wildside" -- The Original Joker
    end
}

-- Soul of Steel Ball
SMODS.Consumable {
    key = 'soul_of_ball',
    set = 'divi_divine',
    pos = { x = 3, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_ball") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_steelball" -- The Original Joker
    end
}

-- Soul of Clover
SMODS.Consumable {
    key = 'soul_of_clover',
    set = 'divi_divine',
    pos = { x = 4, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_fourleaf") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_fourleaf" -- The Original Joker
    end
}

-- Soul of Musketeer
SMODS.Consumable {
    key = 'soul_of_musketeer',
    set = 'divi_divine',
    pos = { x = 5, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_musketeer") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_musketeer" -- The Original Joker
    end
}

-- Soul of Guard
SMODS.Consumable {
    key = 'soul_of_guard',
    set = 'divi_divine',
    pos = { x = 6, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_guard") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_royalguard" -- The Original Joker
    end
}

-- Soul of Ritual
SMODS.Consumable {
    key = 'soul_of_ritual',
    set = 'divi_divine',
    pos = { x = 7, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_ritual") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_ritual" -- The Original Joker
    end
}

-- Soul of Ballot
SMODS.Consumable {
    key = 'soul_of_ballot',
    set = 'divi_divine',
    pos = { x = 8, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_ballot") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_spoiledballot" -- The Original Joker
    end
}

-- Soul of Tree
SMODS.Consumable {
    key = 'soul_of_tree',
    set = 'divi_divine',
    pos = { x = 9, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviCrossConsumables',
    
    use = function(self, card, area, copier) -- Sound event
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('divi_mega')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        for i = 1, #G.jokers.highlighted do -- Flip Animation #1
            local percent = 1.15 - (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Set Ability
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local evolution = G.jokers.highlighted[1]
                    evolution:set_ability("j_divi_divine_tree") -- The Divine Joker
                    evolution:set_edition("e_divi_divine", true)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.jokers.highlighted do -- Flip Animation #2
            local percent = 0.85 + (i - 0.999) / (#G.jokers.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.jokers.highlighted[i]:flip()
                    G.jokers.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        SMODS.calculate_effect({message = "Evolve!", colour = G.C.SECONDARY_SET.Spectral}, G.jokers.highlighted[1])
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.jokers and G.jokers.highlighted and #G.jokers.highlighted == 1 and
            G.jokers.highlighted[1].config.center.key == "j_hatch_fallentree" -- The Original Joker
    end
}