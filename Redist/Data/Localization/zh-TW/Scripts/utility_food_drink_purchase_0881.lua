--- Best guess: Handles purchase of food/drink items (e.g., wine, jerky), with a flag check for silverleaf availability.
function utility_food_drink_purchase_0881()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    start_conversation()
    var_0000 = utility_milord_milady_1033()
    save_answers() --- Guess: Saves dialogue answers
    var_0001 = true
    var_0002 = {"再看看", "肉乾", "蜂蜜酒", "鮮魚", "火腿", "銀葉", "麥酒", "葡萄酒"}
    var_0003 = {0, 377, 616, 377, 377, 377, 616, 616}
    var_0004 = {-359, 15, 0, 13, 11, 31, 3, 5}
    var_0005 = {0, 25, 5, 3, 10, 20, 2, 2}
    var_0006 = ""
    var_0007 = 0
    var_0008 = {"", " 買十塊", " 買一瓶", " 每個", " 買一片", " 買一盤", " 買一瓶", " 買一瓶"}
    var_0009 = {0, 10, 1, 1, 1, 1, 1, 1}
    while var_0001 do
        add_dialogue("「你想點些什麼？」")
        var_000A = utility_select_option_index_1036(var_0002)
        if var_000A == 1 then
            add_dialogue("「好的。」")
            var_0001 = false
        elseif var_000A == 6 and get_flag(299) then
            add_dialogue("「已經沒有存貨了。不知為何，再也沒人送銀葉過來，所以我也沒辦法用它做菜。」")
        else
            var_000B = utility_shop_1051(var_0008[var_000A], var_0005[var_000A], var_0007, var_0002[var_000A], var_0006)
            var_000C = 0
            add_dialogue("「" .. var_000B .. " 這樣可以嗎？」")
            var_000D = utility_ask_yes_no_1034()
            if var_000D then
                if var_0003[var_000A] == 616 then
                    var_000C = utility_shop_1016(true, 1, 0, var_0005[var_000A], var_0009[var_000A], var_0004[var_000A], var_0003[var_000A])
                else
                    var_000B = "你想要多少 "
                    if var_0009[var_000A] > 1 then
                        var_000B = var_000B .. "份 "
                    end
                    var_000B = var_000B .. "呢？"
                    add_dialogue("「" .. var_000B .. "@")
                    var_000C = utility_shop_1016(true, 1, 20, var_0005[var_000A], var_0009[var_000A], var_0004[var_000A], var_0003[var_000A])
                end
            end
            if var_000C == 1 then
                add_dialogue("「成交！」")
            elseif var_000C == 2 then
                add_dialogue("「可是， " .. var_0000 .. "，你根本不可能拿得了那麼多！」")
            elseif var_000C == 3 then
                add_dialogue("「我很抱歉， " .. var_0000 .. "，你身上的金幣不夠買那個。」")
            end
            add_dialogue("「還要點別的嗎？」")
            var_0001 = utility_ask_yes_no_1034()
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end