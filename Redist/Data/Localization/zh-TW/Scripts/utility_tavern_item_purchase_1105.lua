--- Best guess: Handles tavern item purchases (e.g., ale, wine, Silverleaf), with a flag-based unavailability message for Silverleaf.
function utility_tavern_item_purchase_1105()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    start_conversation()
    var_0000 = utility_milord_milady_1033() --- External call to get lord or lady title
    save_answers() --- Guess: Saves dialogue answers
    var_0001 = true
    var_0002 = {"再看看", "羊肉", "麵包", "蜂蜜酒", "鱒魚", "銀葉", "蛋糕", "葡萄酒", "麥酒"}
    var_0003 = {0, 377, 377, 616, 377, 377, 377, 616, 616}
    var_0004 = {-359, 8, 1, 0, 12, 31, 5, 5, 3}
    var_0005 = {0, 3, 2, 7, 3, 30, 2, 3, 2}
    var_0006 = ""
    var_0007 = 0
    var_0008 = {"", " （一份）", " （一條）", " （一瓶）", " （一份）", " （一份）", " （一塊）", " （一瓶）", " （一瓶）"}
    var_0009 = 1
    add_dialogue("「你想點些什麼？」")
    while var_0001 do
        var_000A = utility_select_option_index_1036(var_0002) --- Guess: Shows purchase options
        if var_000A == 1 then
            add_dialogue("「好吧。」")
            var_0001 = false
        elseif var_000A == 6 and get_flag(299) then
            add_dialogue("「我很遺憾地告訴你，本小店今後再也無法向尊貴的顧客們供應銀葉了。為我供貨這道珍饈的夥伴再也取得不了原料。實在萬分抱歉， " .. var_0000 .. ".@")
        else
            var_000B = utility_shop_1051(var_0008[var_000A], var_0005[var_000A], var_0007, var_0002[var_000A], var_0006) --- Guess: Formats price message
            var_000C = 0
            add_dialogue("「" .. var_000B .. " 這價格很公道，不是嗎？」")
            var_000D = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
            if var_000D then
                if var_0003[var_000A] == 377 then
                    add_dialogue("「你想要幾份？」")
                    var_000C = utility_shop_1016(true, 1, 20, var_0005[var_000A], var_0009, var_0004[var_000A], var_0003[var_000A]) --- Guess: Purchases item
                else
                    var_000C = utility_shop_1016(true, 1, 0, var_0005[var_000A], var_0009, var_0004[var_000A], var_0003[var_000A]) --- Guess: Purchases item
                end
            end
            if var_000C == 1 then
                add_dialogue("「成交！」")
            elseif var_000C == 2 then
                add_dialogue("「你不可能帶得動那麼多東西！」")
            elseif var_000C == 3 then
                add_dialogue("「你身上的金幣不夠買那個！」")
            end
            add_dialogue("「還想要點些別的嗎？」")
            var_0001 = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end