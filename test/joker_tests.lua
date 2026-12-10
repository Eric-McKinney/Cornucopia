--#region An Apple A Day
Balatest.TestPlay {
    name = 'apple_one_blind',
    category = { 'jokers', 'apple' },
    jokers = { 'j_pia_apple' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips((7 + 5) * (1 + 5))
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
        Balatest.assert_chips((7 + 10) * (1 + 10))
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
        Balatest.assert_chips((7 + 25) * (1 + 25))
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
