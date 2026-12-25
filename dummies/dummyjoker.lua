
SMODS.Atlas {
    key = "pissj",
    path = "dummygang/Chat_DummyJokers.png",
    px = 71,
    py = 95
}


SMODS.Joker{
    key = "piss", 
    rarity = "chat_shiny",
    pools = { ["shiny"] = true },
    atlas = "pissj",
    blueprint_compat = true,
    forcetrigger_compat = true,
    discovered = true,
    unlocked = true,
    ppu_coder = {"OneAct"},
    ppu_artist = {"Jade"},
    eternal_compat = true,
    pos = { x = 0, y = 0 },
    cost = 16,
    attributes = { "passive", "asc", "x_axc", "exp_asc" },
    config = {
        extra = {
            value = 2.5
        },
        immutable = {
        },
    },
    loc_vars = function(self, info_queue, card)
        local a = card.ability.extra.value
        return {
            vars = {
                a, a/2, (a/2)/2,
            },
        }
    end,
    calculate = function(self, card, context)
        local asc = card.ability.extra.value
        if context.joker_main then
            return { asc = asc, x_asc = asc/2, exp_asc = (asc/2)/2 }
        end
end
}
SMODS.Joker{
    key = "dummy_hacker", 
    rarity = 3,
    atlas = "pissj",
    blueprint_compat = true,
    demicolon_compat = true,
    discovered = true,
    unlocked = true,
    ppu_coder = {"OneAct"},
    ppu_artist = {"Jade"},
    eternal_compat = true,
    pos = { x = 1, y = 0 },
    cost = 16,
    fandoms = { "UTDR" },
    attributes = { "seals", "spectral", "generation" },
    config = {
        extra = {
        },
        immutable = {
            req = 0,
            req_add = 1,
            req_max = 3,
            active = false
        },
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS["Blue"]
        return {
            vars = {
            card.ability.immutable.req,
            card.ability.immutable.req_max,
            },
        }
    end,
    calculate = function(self, card, context)
        local eval = function(card) return card.ability.immutable.active == true end
        juice_card_until(card, eval, false)
        --Does not say needs room, so why should it? No reset splash.
        if (context.end_of_round and context.main_eval and (card.ability.immutable.req == card.ability.immutable.req_max)) and not context.game_over then
            card.ability.immutable.req = 0
            G.E_MANAGER:add_event(Event({
                func = function()
                local c = SMODS.add_card{set = "Spectral" }
                SMODS.calculate_effect({ message = localize("k_spectral"), colour = G.C.SECONDARY_SET.Spectral}, c)
                return true
            end,
            }))
        end
        -- Progress idk
        if context.individual and context.cardarea == G.play then
            if context.other_card and context.other_card:get_seal() == 'Blue' then
            if (card.ability.immutable.req < card.ability.immutable.req_max) then
            card.ability.immutable.req = card.ability.immutable.req + card.ability.immutable.req_add
            SMODS.calculate_effect({ message = tostring(card.ability.immutable.req).."/"..tostring(card.ability.immutable.req_max)}, card)                
            end
        end
    end
end
}
SMODS.Joker{
    key = "dummy_bacon_god", 
    rarity = 2,
    atlas = "pissj",
    blueprint_compat = false,
    demicolon_compat = true,
    discovered = true,
    unlocked = true,
    ppu_coder = {"OneAct"},
    ppu_artist = {"Jade"},
    eternal_compat = true,
    pos = { x = 2, y = 0 },
    cost = 16,
    fandoms = { "Pizza Tower" },
    attributes = { "generation", "food" },
    config = {
        extra = {
        },
        immutable = {
        },
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
            },
        }
    end,
    calculate = function(self, card, context)
        if context.selling_card and context.card.ability.set == "Joker" and not context.card:has_attribute("food") and not context.card.config.center.key == "j_joker" then
            if G.jokers and #G.jokers.cards < G.jokers.config.card_limit then
                SMODS.add_card{set = "Joker", attributes = { "food" }, area = G.jokers}
            end
        end
end
}
