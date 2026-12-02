-- Numinous Deck
SMODS.Back {
    key = 'numinous',
    pos = { x = 0, y = 0 },
    config = { divine_rate = 4 },
    unlocked = true,
    atlas = 'DiviDecks',

    apply = function(self, back)
        -- Apply the spectral rate
        G.GAME.divi_divine_rate = self.config.divine_rate
    end,
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.divine_rate } }
    end
}