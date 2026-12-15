--#region An Apple A Day
Balatest.TestPlay {
    name = 'apple_one_blind',
    category = { 'jokers', 'apple' },
    jokers = { 'j_pia_apple' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips((7 + 2) * (1 + 2))
    end
}
Balatest.TestPlay {
    name = 'apple_two_blinds',
    category = { 'jokers', 'apple' },
    jokers = { 'j_pia_apple' },
    execute = function()
        Balatest.next_round()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips((7 + 4) * (1 + 4))
    end
}
Balatest.TestPlay {
    name = 'apple_five_blinds',
    category = { 'jokers', 'apple' },
    jokers = { 'j_pia_apple' },
    execute = function()
        Balatest.next_round()
        Balatest.next_round()
        Balatest.next_round()
        Balatest.next_round()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips((7 + 10) * (1 + 10))
    end
}
--#endregion

--#region Bradford Pear
Balatest.TestPlay {
    name = 'bradford_pear_high_card',
    category = { 'jokers', 'bradford_pear' },
    jokers = { 'j_pia_bradford_pear' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7)
    end
}
Balatest.TestPlay {
    name = 'bradford_pear_pair',
    category = { 'jokers', 'bradford_pear' },
    jokers = { 'j_pia_bradford_pear' },
    execute = function()
        Balatest.play_hand { '2S', '2D' }
    end,
    assert = function()
        Balatest.assert_chips(14 * 32)
    end
}
Balatest.TestPlay {
    name = 'bradford_pear_straight',
    category = { 'jokers', 'bradford_pear' },
    jokers = { 'j_pia_bradford_pear' },
    execute = function()
        Balatest.play_hand { '2S', '3D', '4S', '5D', '6C' }
    end,
    assert = function()
        Balatest.assert_chips(50 * 4)
    end
}
Balatest.TestPlay {
    name = 'bradford_pear_full_house',
    category = { 'jokers', 'bradford_pear' },
    jokers = { 'j_pia_bradford_pear' },
    execute = function()
        Balatest.play_hand { '2S', '2D', '3S', '3D', '3H' }
    end,
    assert = function()
        Balatest.assert_chips((40 + 13) * (4 + 30))
    end
}
Balatest.TestPlay {
    name = 'bradford_pear_losing_chips_two_blinds',
    category = { 'jokers', 'bradford_pear' },
    jokers = { 'j_pia_bradford_pear', 'j_oops' },
    execute = function()
        Balatest.next_round()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(2)
    end
}
Balatest.TestPlay {
    name = 'bradford_pear_losing_chips_five_blinds',
    category = { 'jokers', 'bradford_pear' },
    jokers = { 'j_pia_bradford_pear', 'j_oops' },
    execute = function()
        Balatest.next_round()
        Balatest.next_round()
        Balatest.next_round()
        Balatest.next_round()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(-13)
    end
}
--#endregion

--#region Bartlett Pear
Balatest.TestPlay {
    name = 'bartlett_pear_high_card',
    category = { 'jokers', 'bartlett_pear' },
    jokers = { 'j_pia_bartlett_pear' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7)
    end
}
Balatest.TestPlay {
    name = 'bartlett_pear_pair',
    category = { 'jokers', 'bartlett_pear' },
    jokers = { 'j_pia_bartlett_pear', 'j_oops' },
    execute = function()
        Balatest.play_hand { '2S', '2D' }
    end,
    assert = function()
        Balatest.assert_chips(14 * 2 * 1.5 * 1.5)
    end
}
Balatest.TestPlay {
    name = 'bartlett_pear_pair_jimbo',
    category = { 'jokers', 'bartlett_pear' },
    jokers = { 'j_joker', 'j_pia_bartlett_pear', 'j_oops' },
    execute = function()
        Balatest.play_hand { '2S', '2D' }
    end,
    assert = function()
        Balatest.assert_chips(14 * 6 * 1.5 * 1.5)
    end
}
Balatest.TestPlay {
    name = 'bartlett_pear_four_of_a_kind',
    category = { 'jokers', 'bartlett_pear' },
    jokers = { 'j_pia_bartlett_pear', 'j_oops' },
    execute = function()
        Balatest.play_hand { '2S', '2D', '2C', '2H' }
    end,
    assert = function()
        Balatest.assert_chips(68 * 7 * 1.5 * 1.5)
    end
}
Balatest.TestPlay {
    name = 'bartlett_pear_straight',
    category = { 'jokers', 'bartlett_pear' },
    jokers = { 'j_pia_bartlett_pear', 'j_oops' },
    execute = function()
        Balatest.play_hand { '2S', '3D', '4S', '5D', '6C' }
    end,
    assert = function()
        Balatest.assert_chips(50 * 4)
    end
}
--#endregion

--#region Blueberry
set_all_blue_seal = function()
    for _, card in ipairs(G.playing_cards) do
        card:set_seal('Blue')
    end
end
assert_planets = function(qty, key, edition)
    Balatest.assert(#G.consumeables.cards == qty)
    for i = 1, qty do
        local card = G.consumeables.cards[i]
        Balatest.assert(card.config.center.key == key)
        if not edition then
            Balatest.assert(not card.edition)
        else
            Balatest.assert(card.edition.key == edition)
        end
    end
end
Balatest.TestPlay {
    name = 'no_blueberry_plain_blue_seal_four_of_a_kind',
    category = { 'jokers', 'blueberry' },
    execute = function()
        set_all_blue_seal()
        Balatest.play_hand { 'As', 'Ac', 'Ah', 'Ad' }
    end,
    assert = function()
        assert_planets(2, 'c_mars')
    end
}
Balatest.TestPlay {
    name = 'no_blueberry_plain_blue_seal_full_house',
    category = { 'jokers', 'blueberry' },
    execute = function()
        set_all_blue_seal()
        Balatest.play_hand { 'As' , 'Ac', 'Ah', 'Ks', 'Kc' }
    end,
    assert = function()
        assert_planets(2, 'c_earth')
    end
}
Balatest.TestPlay {
    name = 'blueberry_four_of_a_kind',
    category = { 'jokers', 'blueberry' },
    jokers = { 'j_pia_blueberry' },
    execute = function()
        set_all_blue_seal()
        Balatest.play_hand { 'As', 'Ac', 'Ah', 'Ad' }
    end,
    assert = function()
        assert_planets(52 - 4, 'c_mars', 'e_negative')
    end
}
Balatest.TestPlay {
    name = 'blueberry_full_house',
    category = { 'jokers', 'blueberry' },
    jokers = { 'j_pia_blueberry' },
    execute = function()
        set_all_blue_seal()
        Balatest.play_hand { 'As', 'Ac', 'Ah', 'Ks', 'Kc' }
    end,
    assert = function()
        assert_planets(52 - 5, 'c_earth', 'e_negative')
    end
}
--#endregion
