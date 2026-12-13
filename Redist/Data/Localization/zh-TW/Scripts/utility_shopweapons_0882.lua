--- Best guess: Manages purchase of weapons (e.g., bolts, sword).
function utility_shopweapons_0882()
    local var_0000, var_0001, var_0002, var_0004, var_0008, var_0009, var_000B
    local amount
    var_0000 = true
    var_0001 = {"「你想要什麼？」", "十字弓矢 - 15 G／打", "箭矢 - 10 G／打", "弓 - 30 G", "投石索 - 10 G", "木棒 - 15 G", "雙手劍 - 80 G", "雙手戰錘 - 60 G", "長劍 - 50 G", "釘頭錘 - 15 G", "匕首 - 10 G", "再看看"}
    var_0002 = {723, 722, 597, 474, 590, 602, 600, 599, 659, 594, 0}
    var_0004 = {15, 10, 30, 10, 15, 80, 60, 50, 15, 10, 0}
    var_0008 = {12, 12, 1, 1, 1, 1, 1, 1, 1, 1, 0}
    -- For the confirmation line (articles as in the original, func_0872).
    local names = {"十字弓矢", "箭矢", "弓", "投石索", "木棒", "雙手劍", "雙手戰錘", "長劍", "釘頭錘", "匕首"}
    local articles = {"", "", "a ", "a ", "a ", "a ", "a ", "a ", "a ", "a "}
    while var_0000 do
        var_0009 = get_purchase_option(var_0001)
        if var_0009 == 0 then
            add_dialogue("「好。」")
            var_0000 = false
        else
            var_0009 = 11 - var_0009
            -- Bolts and arrows can be bought in multiple sets
            if var_0002[var_0009] == 722 or var_0002[var_0009] == 723 then
                amount = ask_number("「你想要幾組？」", 0, 20, 1)
            else
                amount = 1
            end
            -- Confirm the total before buying.
            local what
            if amount == 0 then
                what = nil
            elseif var_0008[var_0009] > 1 then
                what = (amount == 1 and "一打 " or amount .. " 打 ") .. names[var_0009]
            else
                what = articles[var_0009] .. names[var_0009]
                what = what:sub(1, 1):upper() .. what:sub(2)
            end
            if what and not ask_yes_no("\"" .. what .. " ，共 " .. (var_0004[var_0009] * amount) .. " 枚金幣，這樣可以嗎？」") then
                amount = 0
            end
            -- The price is per set: a dozen arrows or bolts, or one of anything else.
            var_000B = purchase_object(var_0002[var_0009], 0, var_0004[var_0009], amount, var_0008[var_0009])
            if var_000B == 0 then
                add_dialogue("「好。」")
            elseif var_000B == 1 then
                add_dialogue("「很好，總算有點進展了！」")
            elseif var_000B == 2 then
                add_dialogue("「你兩手都拿滿了，蠢貨！」")
            elseif var_000B == 3 then
                add_dialogue("「你身上連足夠的金幣都沒有，竟敢來我店裡買東西，真是好大的膽子！」")
            end
            var_0000 = ask_yes_no("「今天還需要別的東西嗎？」")
        end
    end
end