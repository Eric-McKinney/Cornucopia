SMODS.Atlas {
    key = 'atlas',
    path = 'atlas.png',
    px = 71,
    py = 95
}

SMODS.current_mod.optional_features = function()
    return {
        retrigger_joker = true
    }
end

SMODS.Joker {
    key = 'apple',
    atlas = 'atlas',
    pos = { x = 0, y = 0 },
    rarity = 2,
    cost = 6,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = {
        extra = {
            chips = 0,
            mult = 0,
            increase = 2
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

SMODS.Joker {
    key = 'bradford_pear',
    atlas = 'atlas',
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 4,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = {
        extra = {
            chips = 0,
            mult = 30,
            numerator = 1,
            denominator = 2,
            chips_decrease = -5
        }
    },
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card,
            card.ability.extra.numerator, card.ability.extra.denominator)
        return {
            vars = {
                card.ability.extra.chips,
                card.ability.extra.mult,
                numerator,
                denominator,
                card.ability.extra.chips_decrease,
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local extra_mult = 0
            if next(context.poker_hands['Pair']) then
                extra_mult = card.ability.extra.mult
            end
            return { chips = card.ability.extra.chips, mult = extra_mult }
        end
        if context.end_of_round and not context.game_over and context.main_eval and not context.blueprint then
            if SMODS.pseudorandom_probability(card, 'bradford pear seed',
                                              card.ability.extra.numerator,
                                              card.ability.extra.denominator) then
                SMODS.scale_card(card, {
                    ref_value = 'chips',
                    scalar_value = 'chips_decrease',
                    message_key = 'a_chips',
                    message_colour = G.C.CHIPS
                })
            end
        end
    end
}

SMODS.Joker {
    key = 'bartlett_pear',
    atlas = 'atlas',
    pos = { x = 2, y = 0 },
    rarity = 2,
    cost = 5,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = {
        extra = {
            xmult = 1.5,
            numerator = 1,
            denominator = 2
        }
    },
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card,
            card.ability.extra.numerator, card.ability.extra.denominator)
        return {
            vars = {
                card.ability.extra.xmult,
                numerator,
                denominator
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main and next(context.poker_hands['Pair']) then
            return { xmult = card.ability.extra.xmult }
        end
        if context.retrigger_joker_check and context.other_card == card and
            SMODS.pseudorandom_probability(card, 'bartlett pear seed',
                                           card.ability.extra.numerator,
                                           card.ability.extra.denominator) then
            return { repetitions = 1 }
        end
    end
}

SMODS.Joker {
    key = 'blueberry',
    atlas = 'atlas',
    pos = { x = 3, y = 0 },
    rarity = 3,
    cost = 8,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    -- see lovely/lovely.toml for patch to blue seal that does the rest
}

SMODS.Joker {
    key = 'pomegranate',
    atlas = 'atlas',
    pos = { x = 4, y = 0 },
    rarity = 1,
    cost = 3,
    discovered = true,
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = true,
    config = {
        extra = {
            numerator = 1,
            denominator = 2
        }
    },
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card,
            card.ability.extra.numerator, card.ability.extra.denominator)
        return {
            vars = {
                numerator,
                denominator
            }
        }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over and context.main_eval and
            SMODS.pseudorandom_probability(card, 'pomegranate seed',
                                           card.ability.extra.numerator,
                                           card.ability.extra.denominator) then
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.hand_text_area.blind_chips:juice_up()
                    G.hand_text_area.game_chips:juice_up()
                    return true
                end
            }))
            local numerator, denominator = SMODS.get_probability_vars(card,
                card.ability.extra.numerator, card.ability.extra.denominator)
            if numerator / denominator >= 1 then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound('tarot1')
                        SMODS.destroy_cards(card, { bypass_eternal = true })
                        return true
                    end
                }))
            end
            return {
                message = localize('k_saved_ex'),
                saved = 'ph_pia_pomegranate',
                colour = G.C.RED
            }
        end
    end
}
