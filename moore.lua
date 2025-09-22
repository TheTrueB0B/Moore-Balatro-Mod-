
-- Mod Icon
SMODS.Atlas({
	key = "modicon",
	path = "modicon.png",
	px = 32,
	py = 32
})

-- Config Menu (code by ChatGpt)
local CFG = SMODS.current_mod.config
SMODS.current_mod.config_tab = function()
    return {
        n = G.UIT.ROOT,
        config = { align = "cm", padding = 0.1, colour = G.C.BLACK, r = 0.1, emboss = 0.025 },
        nodes = {
            {
                n = G.UIT.R, config = { align = "cm", padding = 0 }, -- center the whole row
                nodes = {
                    {
                        n = G.UIT.C,
                        config = { align = "cr", padding = 0.025 },
                        nodes = {
                            create_toggle{
                                label = "Weston Mode",
                                active_colour = G.C.GREEN,
                                ref_table = CFG,
                                ref_value = "weston_mode"
                            }
                        }
                    },
                    {
                        n = G.UIT.C,
                        nodes = {
                        }
                    },
                    {
                        n = G.UIT.C,
                        config = { align = "cl", padding = 0 },
                        nodes = {
                            { n = G.UIT.T, config = {
                                text = "Restart Required",
                                colour = G.C.UI.TEXT_LIGHT,
                                scale = 0.4,
                                align = "lc"
                            }}
                        }
                    }
                }
            }
        }
    }
end




-- Weston Moore
local weston_sprite = CFG.weston_mode and "westonmode.png" or "westonjonkler.png" -- determines which weston sprite to use

SMODS.Atlas{
    key = 'westonjonkler',
    path = weston_sprite,
    px = 71,
    py = 95
}

SMODS.Joker {
    key = "weston_moore",
    pos = { x = 0, y = 0 },
    rarity = 2,
    blueprint_compat = true,
    cost = 7,
    pools = { ["Meme"] = true }, -- adds Weston Moore to Cryptid's Meme Pack
    discovered = true,
    atlas = 'westonjonkler',
    config = { extra = { mult = 7 }, },
    loc_txt = {
        name = "Weston Moore",
        text = {
            "Each played {C:attention}7{} gives",
            "{C:red,s:1.1}+#1#{} Mult",
        },
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:get_id() == 7 then
            return { mult = card.ability.extra.mult }
        end
    end
}

