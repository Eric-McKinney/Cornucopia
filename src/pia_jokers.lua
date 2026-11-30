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
            "{C:chips}+#1#{} Chips {C:mult}+#2#{} Mult",
            "Gains {C:chips}+#3#{} Chips {C:mult}+#3#{} Mult when {C:attention}Blind{} is selected"
        }
    },
    config = {
        extra = {
            chips = 0,
            mult = 0,
            increase = 5
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.chips,
                card.ability.extra.mult,
                card.ability.extra.increase
            }
        }
    end,
    discovered = true,
    rarity = 1,
    atlas = 'atlas',
    pos = { x = 0, y = 0 },
    cost = 2,
    calculate = function(self, card, context)
        if context.joker_main then
            return { chips = card.ability.extra.chips, mult = card.ability.extra.mult }
        end
        if context.setting_blind and not context.blueprint and not card.getting_sliced then
            SMODS.scale_card(card, {
                ref_value = 'chips',
                scalar_value = 'increase',
                message_key = 'a_chips',
                message_colour = G.C.CHIPS
            })
            SMODS.scale_card(card, {
                ref_value = 'mult',
                scalar_value = 'increase',
                message_key = 'a_mult',
                message_colour = G.C.MULT
            })
            return nil, true
        end
    end
}
