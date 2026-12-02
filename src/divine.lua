-- Soul of Mime
SMODS.Consumable {
    key = 'soul_of_mime',
    set = 'divi_divine',
    pos = { x = 8, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_mime") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_mime" -- The Original Joker
    end
}

-- Soul of Banner
SMODS.Consumable {
    key = 'soul_of_banner',
    set = 'divi_divine',
    pos = { x = 7, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_banner") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_banner" -- The Original Joker
    end
}

-- Soul of Summit
SMODS.Consumable {
    key = 'soul_of_summit',
    set = 'divi_divine',
    pos = { x = 0, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_summit") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_mystic_summit" -- The Original Joker
    end
}

-- Soul of 8_Ball
SMODS.Consumable {
    key = 'soul_of_8_ball',
    set = 'divi_divine',
    pos = { x = 1, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_8_ball") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_8_ball" -- The Original Joker
    end
}

-- Soul of Fist
SMODS.Consumable {
    key = 'soul_of_fist',
    set = 'divi_divine',
    pos = { x = 9, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_fist") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_raised_fist" -- The Original Joker
    end
}

-- Soul of Fibonacci
SMODS.Consumable {
    key = 'soul_of_fibonacci',
    set = 'divi_divine',
    pos = { x = 2, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_fibonacci") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_fibonacci" -- The Original Joker
    end
}

-- Soul of Scholar
SMODS.Consumable {
    key = 'soul_of_scholar',
    set = 'divi_divine',
    pos = { x = 3, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_scholar") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_scholar" -- The Original Joker
    end
}

-- Soul of Space
SMODS.Consumable {
    key = 'soul_of_space',
    set = 'divi_divine',
    pos = { x = 5, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_space") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_space" -- The Original Joker
    end
}

-- Soul of Hiker
SMODS.Consumable {
    key = 'soul_of_hiker',
    set = 'divi_divine',
    pos = { x = 1, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_hiker") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_hiker" -- The Original Joker
    end
}

-- Soul of Riff-Raff
SMODS.Consumable {
    key = 'soul_of_riffraff',
    set = 'divi_divine',
    pos = { x = 2, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_riffraff") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_riff_raff" -- The Original Joker
    end
}

-- Soul of Rebate
SMODS.Consumable {
    key = 'soul_of_rebate',
    set = 'divi_divine',
    pos = { x = 3, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_mail") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_mail" -- The Original Joker
    end
}

-- Soul of Vagabond
SMODS.Consumable {
    key = 'soul_of_vagabond',
    set = 'divi_divine',
    pos = { x = 4, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_vagabond") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_vagabond" -- The Original Joker
    end
}

-- Soul of Baseball
SMODS.Consumable {
    key = 'soul_of_baseball',
    set = 'divi_divine',
    pos = { x = 4, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_baseball") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_baseball" -- The Original Joker
    end
}

-- Soul of Walkie Talkie
SMODS.Consumable {
    key = 'soul_of_walkie_talkie',
    set = 'divi_divine',
    pos = { x = 5, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_walkie_talkie") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_walkie_talkie" -- The Original Joker
    end
}

-- Soul of Trousers
SMODS.Consumable {
    key = 'soul_of_trousers',
    set = 'divi_divine',
    pos = { x = 6, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_trousers") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_trousers" -- The Original Joker
    end
}

-- Soul of Ticket
SMODS.Consumable {
    key = 'soul_of_ticket',
    set = 'divi_divine',
    pos = { x = 6, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_ticket") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_ticket" -- The Original Joker
    end
}

-- Soul of Swashbuckler
SMODS.Consumable {
    key = 'soul_of_swashbuckler',
    set = 'divi_divine',
    pos = { x = 7, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_buckler") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_swashbuckler" -- The Original Joker
    end
}

-- Soul of Smeared
SMODS.Consumable {
    key = 'soul_of_smeared',
    set = 'divi_divine',
    pos = { x = 8, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_smeared") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_smeared" -- The Original Joker
    end
}

-- Soul of Stuntman
SMODS.Consumable {
    key = 'soul_of_stuntman',
    set = 'divi_divine',
    pos = { x = 9, y = 0 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_stuntman") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_stuntman" -- The Original Joker
    end
}

-- Soul of License
SMODS.Consumable {
    key = 'soul_of_license',
    set = 'divi_divine',
    pos = { x = 0, y = 1 },
    cost = 3,
    unlocked = true,
    discovered = false,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'DiviConsumables',
    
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
                    evolution:set_ability("j_divi_divine_license") -- The Divine Joker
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
            G.jokers.highlighted[1].config.center.key == "j_drivers_license" -- The Original Joker
    end
}