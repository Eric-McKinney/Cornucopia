assert(SMODS.load_file('src/pia_jokers.lua'))()

if Balatest then
    assert(SMODS.load_file('test/joker_tests.lua'))()
end
