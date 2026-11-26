SMODS.Atlas {
    key = 'atlas',
    path = 'apple.png',
    px = 71,
    py = 95
}

SMODS.Joker {
    key = 'apple',
    loc_txt = {
        name = 'An Apple A Day',
        text = {
            "{C:mult}+#1#{} Mult"
        }
    },
    config = { extra = { mult = 10 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    discovered = true,
    rarity = 1,
    atlas = 'atlas',
    pos = { x = 0, y = 0 },
    cost = 2,
    calculate = function(self, card, context)
        if context.joker_main then
            return { mult = card.ability.extra.mult }
        end
    end
}
