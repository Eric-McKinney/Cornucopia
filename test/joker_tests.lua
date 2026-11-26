Balatest.TestPlay {
    name = 'apple_simple',
    category = { 'jokers', 'apple' },
    jokers = { 'apple' },
    execute = function()
        Balatest.play_hand { '2S' }
    end,
    assert = function()
        Balatest.assert_chips(7 * 11)
    end
}
