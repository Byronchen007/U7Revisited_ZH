--- Dell's provisions shop (Trinsic). Restored from func_0874 after rename loss.
--- Same purchase pattern as utility_shopweapons_0882.
function utility_shopprovisions_0874()
    local shopping = true
    local options = {
        "「你想買些什麼？」",
        "睡袋 - 15 G",
        "沼澤靴 - 40 G",
        "水桶 - 2 G",
        "開鎖器 - 8 G",
        "背包 - 12 G",
        "火把 - 4 G",
        "再看看"
    }
    local shapes = {583, 588, 810, 627, 801, 595, 0}
    local prices = {15, 40, 2, 8, 12, 4, 0}
    -- For the confirmation line (articles as in the original, func_0874).
    local one = {"一個睡袋", "一雙沼澤靴", "一個水桶", "一組開鎖器", "一個背包", "一支火把"}
    local many = {"睡袋", "雙沼澤靴", "水桶", "開鎖器", "背包", "火把"}

    while shopping do
        local choice = get_purchase_option(options)
        if choice == 0 then
            add_dialogue("「好。」")
            shopping = false
        else
            -- UI inserts answers in reverse; map back to 1-based shape index (6 items).
            choice = 7 - choice
            if choice < 1 or choice > 6 or shapes[choice] == 0 then
                add_dialogue("「好。」")
                shopping = false
            else
                local amount = 1
                local doPurchase = true
                -- Lockpicks and torches: ask how many (up to 5), matching original usecode.
                if shapes[choice] == 627 or shapes[choice] == 595 then
                    amount = ask_number("「你想要多少？」", 0, 5, 1)
                    if amount == nil or amount < 1 then
                        add_dialogue("「好。」")
                        doPurchase = false
                    end
                end
                if doPurchase then
                    local what = (amount == 1) and one[choice] or (amount .. " " .. many[choice])
                    if not ask_yes_no("\"" .. what .. " ，共 " .. (prices[choice] * amount) .. " 枚金幣，這樣可以嗎？」") then
                        amount = 0
                    end
                    local result = purchase_object(shapes[choice], 0, prices[choice], amount)
                    if result == 0 then
                        add_dialogue("「好。」")
                    elseif result == 1 then
                        add_dialogue("「很好，總算有點進展了！」")
                    elseif result == 2 then
                        add_dialogue("「你兩手都拿滿了，蠢貨！」")
                    elseif result == 3 then
                        add_dialogue("「你身上連足夠的金幣都沒有，竟敢來我店裡買東西，真是好大的膽子！」")
                    end
                end
                shopping = ask_yes_no("「今天還需要別的東西嗎？」")
            end
        end
    end
end

func_0874 = utility_shopprovisions_0874
