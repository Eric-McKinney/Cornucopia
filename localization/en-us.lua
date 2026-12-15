return {
    descriptions = {
        Joker = {
            j_pia_apple = {
                name = 'An Apple A Day',
                text = {
                    "{C:chips}+#1#{} Chips {C:mult}+#2#{} Mult",
                    "Gains {C:chips}+#3#{} Chips {C:mult}+#3#{} Mult when {C:attention}Blind{} is selected"
                }
            },
            j_pia_bradford_pear = {
                name = 'Bradford Pear',
                text = {
                    "{C:chips}#1#{} Chips",
                    "{C:mult}+#2#{} Mult if played hand contains a {C:attention}Pair{}",
                    "{C:green}#3# in #4#{} chance this card gets {C:chips}#5#{} Chips at the end of round"
                }
            },
            j_pia_bartlett_pear = {
                name = 'Bartlett Pear',
                text = {
                    "{X:mult,C:white}X#1#{} Mult if hand contains a {C:attention}Pair{}",
                    "{C:green}#2# in #3#{} chance to retrigger once"
                }
            },
            j_pia_blueberry = {
                name = 'Blueberry',
                text = {
                    "{C:blue}Blue Seals{} create {C:dark_edition}Negative{} {C:planet}Planet{} cards"
                }
            },
            j_pia_pomegranate = {
                name = 'Pomegranate',
                text = {
                    "{C:green}#1# in #2#{} chance to prevent Death"
                }
            },
        }
    },
    misc = {
        dictionary = {
            ph_pia_pomegranate = 'Saved by Pomegranate'
        },
    },
}
