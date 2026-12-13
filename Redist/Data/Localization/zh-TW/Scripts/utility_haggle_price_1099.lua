--- Gargoyle haggling (original 0x94B). One round per call: the shopkeeper states
--- his price, the player makes an offer, and the shopkeeper either takes it,
--- walks away, or names a new price. Returns the price to sell at, or 0 for no sale.
---   npc    the shopkeeper (unused beyond the original's name lookup)
---   price  the shopkeeper's opening price
function utility_haggle_price_1099(npc, price)
    local asking = price      -- the shopkeeper's current price
    local offer = price       -- the player's offer
    local previous = 0        -- the player's previous offer
    local final = false       -- the shopkeeper has made his last offer
    local roll

    while true do
        if final then
            add_dialogue("「謹此提出最終報價—— " .. asking .. ".\"")
        else
            add_dialogue("「索價 " .. asking .. " 枚金幣。」")
        end

        local most = asking * 3 // 2
        -- Thresholds: [3] half the price, [4] a quarter of it.
        local tiers = {most, asking, asking // 2, asking // 4}

        if final then
            add_dialogue("「可願接受？」")
            if utility_ask_yes_no_1034() then
                add_dialogue("「就此成交。」")
                return asking
            end
            add_dialogue("「不解你為何前來打擾。」")
            return 0
        end

        previous = offer
        add_dialogue("「可還有其他出價？」")
        offer = input_numeric_value(0, most, 1, 0)

        if offer == 0 then
            add_dialogue("「顯見你並無誠意。」")
            return 0
        end
        if offer >= asking then
            add_dialogue("「欣然接受你的出價。」")
            return offer
        end
        if offer < tiers[4] then
            add_dialogue("「甚感欣慰，」他說道。「本就想自己留著！請你離開。」")
            abort()
            return 0
        end

        roll = get_random(100)
        if previous == 0 then
            previous = tiers[3]
        end

        -- Counter-offer: come down by a random amount, but stay above the offer.
        local function counter()
            local step = get_random(math.abs((offer - previous) * 2))
            if asking - step <= offer then
                asking = offer + 1
            else
                asking = asking - step
            end
        end

        if offer >= tiers[3] then
            if roll >= 90 then
                final = true
                counter()
            elseif roll >= 30 then
                counter()
            else
                add_dialogue("「一言為定！」")
                return offer
            end
        else
            if roll >= 40 then
                final = true
                counter()
            elseif roll >= 15 then
                counter()
            elseif roll >= 5 then
                add_dialogue("「豈能愚蠢到接受這點微薄之價！」")
                return 0
            else
                add_dialogue("「下回定當多收些。這次賣給你的價錢實在太低了！」")
            end
        end

        -- The original returns here after one round; the caller states the new price.
        return asking
    end
end
