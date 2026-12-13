--- Best guess: Manages purchase of adventuring gear (e.g., bedroll, torch).
function utility_gear_purchase_0884()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    start_conversation()
    save_answers() --- Guess: Saves dialogue answers
    var_0000 = true
    var_0001 = {"再看看", "火把", "背包", "開鎖器", "水桶", "沼澤靴", "睡袋"}
    var_0002 = {0, 595, 801, 627, 810, 588, 583}
    var_0003 = -359
    var_0004 = {0, 4, 12, 8, 2, 40, 15}
    var_0005 = {"a ", "a ", "a ", "一些 ", "a ", "一雙 ", "a "}
    var_0006 = {0, 0, 0, 1, 0, 1, 0}
    var_0007 = ""
    var_0008 = 1
    while var_0000 do
        add_dialogue("「想買點什麼？」")
        var_0009 = utility_select_option_index_1036(var_0001) --- Guess: Shows purchase options
        if var_0009 == 1 then
            add_dialogue("「行吧。」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007, var_0004[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005[var_0009]) --- Guess: Formats price message
            var_000B = 0
            add_dialogue("「" .. var_000A .. " 這價錢可還滿意？」")
            if var_0002[var_0009] == 627 or var_0002[var_0009] == 595 then
                var_000C = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
                if var_000C then
                    add_dialogue("「想要多少？」")
                    var_000B = utility_shop_1016(true, 1, 5, var_0004[var_0009], var_0008, var_0003, var_0002[var_0009]) --- Guess: Purchases item
                end
            else
                var_000D = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
                if var_000D then
                    var_000B = utility_shop_1016(false, 1, 0, var_0004[var_0009], var_0008, var_0003, var_0002[var_0009]) --- Guess: Purchases item
                end
            end
            if var_000B == 1 then
                add_dialogue("「很好，總算談成一筆了！」")
            elseif var_000B == 2 then
                add_dialogue("「你雙手都拿滿了，蠢貨！」")
            elseif var_000B == 3 then
                add_dialogue("「身上金幣不夠也敢來我店裡買東西，好大的膽子！」")
            end
            add_dialogue("「今天還需要別的嗎？」")
            var_0000 = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end