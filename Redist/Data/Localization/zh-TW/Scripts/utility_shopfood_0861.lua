--- Best guess: Manages a food shop interaction, allowing the purchase of items (e.g., ham, trout) with quantity and price validation, handling inventory and gold checks.
function utility_shopfood_0861()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    var_0000 = get_lord_or_lady()
    save_answers()
    var_0001 = true
    var_0002 = {"再看看", "羊肉乾糧", "鱒魚", "銀葉", "蛋糕", "火腿"}
    var_0003 = {0, 377, 377, 377, 377, 377}
    var_0004 = {-359, 15, 12, 31, 5, 11}
    var_0005 = {0, 12, 2, 25, 2, 10}
    var_0006 = ""
    var_0007 = {0, 1, 0, 0, 0, 0}
    var_0008 = {"", " （十份）", " （一份）", " （一份）", " （每塊）", " （一片）"}
    var_0009 = {0, 10, 1, 1, 1, 1}
    add_dialogue("「你想買些什麼？」")
    while var_0001 do
        var_000A = utility_select_option_index_1036(var_0002)
        if var_000A == 1 then
            add_dialogue("「好吧， " .. var_0000 .. ".\"")
            var_0001 = false
        elseif var_000A == 4 and not get_flag(299) then
            add_dialogue("「Phearcy 交代過我們不能再賣銀葉了，因為店裡已經斷貨，也再也進不到這道餐點。我真的很抱歉。或許你對其他餐點感興趣？」")
        else
            var_000B = utility_shop_1051(var_0008[var_000A], var_0005[var_000A], var_0007[var_000A], var_0002[var_000A], var_0006)
            var_000C = 0
            add_dialogue("\"^" .. var_000B .. " 你接受這個價格嗎？」")
            var_000D = ask_yes_no()
            if var_000D then
                var_000B = "你想要多少"
                if var_0004[var_000A] == 15 then
                    var_000B = var_000B .. "組 "
                end
                var_000B = var_000B .. "呢？"
                add_dialogue("\"" .. var_000B .. "\"")
                var_000C = utility_shop_1016(true, 1, 20, var_0005[var_000A], var_0009[var_000A], var_0004[var_000A], var_0003[var_000A])
            end
            if var_000C == 1 then
                add_dialogue("「一言為定。」")
            elseif var_000C == 2 then
                add_dialogue("「你拿不了那麼多！」")
            elseif var_000C == 3 then
                add_dialogue("「你身上的金幣不夠買那個！」")
            end
            add_dialogue("「還想買點別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
end