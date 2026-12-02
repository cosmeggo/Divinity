return {
    descriptions = { -- Backs start below
        Back = {
            b_divi_numinous = {
                name = "Numinous Deck",
                text = {
                    "{C:dark_edition}Divine{} cards",
                    "may appear in the shop",
                },
            },
            bl_divi_axe = {
                name = "The Axe",
                text = {
                    "Destroy first played card",
                    "after every played hand"
                },
            },
            bl_divi_sack = {
                name = "The Sack",
                text = {
                    "Downgrade scored",
                    "cards by rank"
                },
            },
            bl_divi_whip = {
                name = "The Whip",
                text = {
                    "All enhanced cards",
                    "are debuffed"
                },
            },
            bl_divi_cudgel = {
                name = "The Cudgel",
                text = {
                    "Decrease hand size",
                    "per played hand"
                },
            },
            bl_divi_claw = {
                name = "The Claw",
                text = {
                    "Decrease play size",
                    "per discard"
                },
            },
        }, -- Editions start below
        Edition = {
            e_divi_divine = {
                name = "Divine",
                text = {
                    "A {C:attention}temporary{} evolution",
                    "{C:inactive}(Shader by {}{C:attention}cassknows{}{C:inactive}){}"
                },
            },
        }, -- Jokers start below
        Joker = {
            j_divi_divine_hatchet = {
                name = "Divine Hatchet",
                text = {
                    {
                        "{X:red,C:white}X#1#{} Mult",
                        "{C:red}Destroy{} played cards"
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                    }
                },
            },
            j_divi_divine_loveletter = {
                name = "Divine Letter",
                text = {
                    {
                        "{C:white,X:mult}X#1#{} Mult for",
                        "every {C:dark_edition}Polychrome{}",
                        "card in deck",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    }
                },
            },
            j_divi_divine_wildside = {
                name = "Divine Wildside",
                text = {
                    {
                        "Scored {C:attention}Wild Cards{} give",
                        " {C:white,X:mult}X#2#{} Mult, then retrigger",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    }
                },
            },
            j_divi_divine_fourleaf = {
                name = "Divine Clover",
                text = {
                    {
                        "{C:attention}Five of a Kinds",
                        "can be created with",
                        "{C:attention}Three of a Kind"
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#1#{}{C:inactive} round(s){}",
                    }
                },
            },
            j_divi_divine_ball = {
                name = "Divine Steel Ball",
                text = {
                    {
                        "Gain {C:white,X:mult}X#2#{} Mult",
                        "per {C:attention}Steel Card{} scored",
                        "{C:inactive}(Currently{} {C:white,X:mult}X#1#{} {C:inactive}Mult){}"
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    }
                },
            },
            j_divi_divine_banner = {
                name = "Divine Banner",
                text = {
                    {
                        "{C:white,X:blue}X#1#{} Chips for",
                        "each remaining {C:attention}discard{}",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                    }
                },
            },
            j_divi_divine_mime = {
                name = "Divine Mime",
                text = {
                    {
                        "Retrigger all card",
                        "{C:attention}held in hand{}",
                        "abilities {C:attention}twice{}"
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                        "{C:inactive}(Art by {}{C:attention}Inky{}{C:inactive}){}"
                    },
                },
            },
            j_divi_divine_fist = {
                name = "Divine Fist",
                text = {
                    {
                        "Adds {C:attention}double{} the rank",
                        "of {C:attention}lowest{} ranked card",
                        "held in hand to {C:white,X:mult}XMult{}"
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#1#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_space = {
                name = "Divine Space Joker",
                text = {
                    {
                        "Always upgrade level of",
                        "played {C:attention}poker hand{}",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#1#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_trousers = {
                name = "Divine Trousers",
                text = {
                    {
                        "Gain {C:white,X:mult}X#2#{} Mult and {C:money}$#3#{}",
                        "if played hand",
                        "contains a {C:attention}#5#{}",
                        "{C:inactive}(Currently{} {C:white,X:mult}X#1#{} {C:inactive}Mult){}",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#4#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_musketeer = {
                name = "Divine Musketeer",
                text = {
                    {
                        "Create an {C:attention}Investment Tag{}",
                        "if played hand contains",
                        "a {C:attention}#1#{}"
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_guard = {
                name = "Divine Guard",
                text = {
                    {
                        "{C:white,X:mult}X#1#{} Mult per",
                        "{C:attention}face card in deck",
                        "{C:inactive}(Currently{} {X:mult,C:white}X#2#{}{C:inactive} Mult){}",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_ritual = {
                name = "Divine Ritual",
                text = {
                    {
                        "Create a {C:dark_edition}Negative{}",
                        "{C:green}Sephirot Card{} if {C:attention}5{} cards",
                        "are discarded at once",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_ballot = {
                name = "Divine Ballot",
                text = {
                    {
                        "All {C:attention}scored cards{} in",
                        "the {C:attention}first hand{} of round",
                        "become {C:attention}Salt Cards{}",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#1#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_tree = {
                name = "Divine Tree",
                text = {
                    {
                        "{C:white,X:mult}X#1#{} Mult",
                        "Gain {C:white,X:mult}X#2#{} Mult",
                        "per card {C:attention}destroyed{}",
                        "{C:inactive}(Currently{} {X:mult,C:white}X#1#{}{C:inactive} Mult){}",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_summit = {
                name = "Divine Summit",
                text = {
                    {
                        "{C:white,X:mult}X#1#{} Mult",
                        "when {C:attention}#2#{} discards",
                        "remaining"
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_8_ball = {
                name = "Divine 8 Ball",
                text = {
                    {
                        "Each played {C:attention}8{} creates a",
                        "{C:spectral}Spectral{} card when scored",
                        "{C:inactive}(Must have room)",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#1#{}{C:inactive} round(s){}",
                        "{C:inactive}(Art by {}{C:attention}Jewel Sparkles{}{C:inactive}){}"
                    },
                },
            },
            j_divi_divine_fibonacci = {
                name = "Divine Fibonacci",
                text = {
                    {
                        "Each played {C:attention}Ace{},",
                        "{C:attention}2{}, {C:attention}3{}, {C:attention}5{}, or {C:attention}8{} gives",
                        "{C:white,X:mult}X#1#{} Mult when scored",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_scholar = {
                name = "Divine Scholar",
                text = {
                    {
                        "Each played {C:attention}Ace{} either gives,",
                        "{C:blue}+#3#{} Chips or {C:white,X:mult}X#4#{} Mult",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#5#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_hiker = {
                name = "Divine Hiker",
                text = {
                    {
                        "Every played {C:attention}card{}",
                        "permanently gains",
                        "{C:white,X:chips}X#1#{} Chips when scored",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                        "{C:inactive}(Art by {}{C:attention}Inky{}{C:inactive}){}"
                    },
                },
            },
            j_divi_divine_riffraff = {
                name = "Divine Riffraff",
                text = {
                    {
                        "When {C:attention}Blind{} is selected,",
                        "create {C:attention}#1# {C:red}Rare{C:attention} Jokers",
                        "{C:inactive}(Must have room)",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                        "{C:inactive}(Art by {}{C:attention}LasagnaFelidae{}{C:inactive}){}"
                    },
                },
            },
            j_divi_divine_mail = {
                name = "Divine Rebate",
                text = {
                    {
                        "Earn {C:money}$#1#{} for each,",
                        "discarded {C:attention}card{}"
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_vagabond = {
                name = "Divine Vagabond",
                text = {
                    {
                        "Create a {C:dark_edition}Divine{} card",
                        "if hand is played",
                        "with {C:money}$#1#{} or less",
                        "{C:inactive}(Must have room)",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_baseball = {
                name = "Divine Baseball",
                text = {
                    {
                        "{C:attention}Held{} Jokers each",
                        "give {X:mult,C:white} X#1# {} Mult",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_walkie_talkie = {
                name = "Divine Walkie Talkie",
                text = {
                    {
                        "Each played {C:attention}10{} or {C:attention}4",
                        "gives {C:chips}+#1#{} Chips and",
                        "{C:mult}+#2#{} Mult when scored",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_ticket = {
                name = "Divine Ticket",
                text = {
                    {
                        "Each played {C:attention}Enhanced card{}",
                        "earns {C:attention}$#1#{} when scored",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#2#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_buckler = {
                name = "Divine Swashbuckler",
                text = {
                    {
                        "{C:white,X:mult}X#4#{} Mult per {C:money}dollar{}",
                        "of sell value of all other",
                        "{C:attention}Jokers{} owned",
                        "{C:inactive}(Currently {C:white,X:mult}X#2#{C:inactive} Mult)",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_smeared = {
                name = "Divine Smeared Joker",
                text = {
                    {
                        "All {C:attention}suits{} count as each other",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#1#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_stuntman = {
                name = "Divine Stuntman",
                text = {
                    {
                        "{C:white,X:chips}X#1#{} Chips,",
                        "{C:attention}-#2#{} hand size",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    },
                },
            },
            j_divi_divine_license = {
                name = "Divine License",
                text = {
                    {
                        "{C:white,X:mult}X#1#{} Mult per",
                        "{C:attention}Enhanced card{}",
                        "in {C:attention}deck{}",
                        "{C:inactive}(Currently {C:white,X:mult}X#2#{C:inactive} Mult)",
                    },
                    {
                        "{C:inactive}Devolves after {}{C:attention}#3#{}{C:inactive} round(s){}",
                    },
                },
            },
        }, -- Divine (Cards) starts below
        divi_divine = {
            c_divi_soul_of_hatchet = {
                name = "Soul of Hatchet",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_loveletter = {
                name = "Soul of Love Letter",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_wildside = {
                name = "Soul of Wildside",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_ball = {
                name = "Soul of Steel Ball",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_clover = {
                name = "Soul of Clover",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_banner = {
                name = "Soul of Banner",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_mime = {
                name = "Soul of Mime",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_fist = {
                name = "Soul of Fist",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_space = {
                name = "Soul of Space Joker",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_trousers = {
                name = "Soul of Trousers",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_musketeer = {
                name = "Soul of Musketeer",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_guard = {
                name = "Soul of Guard",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_ritual = {
                name = "Soul of Ritual",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_ballot = {
                name = "Soul of Ballot",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_tree = {
                name = "Soul of Tree",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_summit = {
                name = "Soul of Summit",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_8_ball = {
                name = "Soul of 8-Ball",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_fibonacci = {
                name = "Soul of Fibonacci",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_scholar = {
                name = "Soul of Scholar",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_hiker = {
                name = "Soul of Hiker",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_riffraff = {
                name = "Soul of Riff-Raff",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_rebate = {
                name = "Soul of Rebate",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_vagabond = {
                name = "Soul of Vagabond",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_baseball = {
                name = "Soul of Baseball",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_walkie_talkie = {
                name = "Soul of Walkie Talkie",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_ticket = {
                name = "Soul of Ticket",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_swashbuckler = {
                name = "Soul of Swashbuckler",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_smeared = {
                name = "Soul of Smeared",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_stuntman = {
                name = "Soul of Stuntman",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },
            c_divi_soul_of_license = {
                name = "Soul of License",
                text = {
                    "A mysterious card with",
                    "a {C:enhanced}unique effect{}",
                },
            },

        }, -- Stakes starts below
        Stake = {
            stake_divi_infernal = {
                name = "Infernal Stake",
                text = {
                    "{C:red}-1{} hand size",
                    "{s:0.8}Applies all previous Stakes",
                },
            },
            stake_divi_tempest = {
                name = "Tempest Stake",
                text = {
                    "Must beat {C:attention}Ante 10{} to win",
                    "{s:0.8}Applies all previous Stakes",
                },
            },
            stake_divi_abyssal = {
                name = "Abyssal Stake",
                text = {
                    "{C:attention}Big Blind{} gives",
                    "no reward money",
                    "{s:0.8}Applies all previous Stakes",
                },
            },
            stake_divi_vernal = {
                name = "Vernal Stake",
                text = {
                    "Shop can have {C:attention}Burdened{} Jokers",
                    "{C:inactive,s:0.8}(Take up an extra slot)",
                    "{s:0.8}Applies all previous Stakes",
                },
            },
            stake_divi_ethereal = {
                name = "Ethereal Stake",
                text = {
                    "Required score scales even",
                    "faster for each {C:attention}Ante",
                    "{s:0.8}Applies all previous Stakes",
                },
            },
        }, -- Other starts below
        Other = {
            divi_infernal_sticker = {
                name = "Infernal Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Infernal",
                    "{C:attention}Stake{} difficulty",
                },
            },
            divi_tempest_sticker = {
                name = "Tempest Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Tempest",
                    "{C:attention}Stake{} difficulty",
                },
            },
            divi_abyssal_sticker = {
                name = "Abyssal Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Abyssal",
                    "{C:attention}Stake{} difficulty",
                },
            },
            divi_verdant_sticker = {
                name = "Verdant Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Verdant",
                    "{C:attention}Stake{} difficulty",
                },
            },
            divi_ethereal_sticker = {
                name = "Ethereal Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:attention}Ethereal",
                    "{C:attention}Stake{} difficulty",
                },
            },
            p_divi_divine_pack = {
                name = "Divine Pack",
                text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:dark_edition} Divine{} cards to",
                    "be used immediately",
                },
            },
        },
    },
    misc = {
        dictionary = {
            b_divi_divine_cards = "Divine Cards",
            k_divi_evolved = "Evolved",
        },
        labels = {
            divi_evolved = "Common",
            divi_divine = "Divine",
        },
    }
}
