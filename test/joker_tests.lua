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
--#endregion
