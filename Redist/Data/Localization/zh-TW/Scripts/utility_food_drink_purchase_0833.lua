--- Best guess: Handles a purchase interaction for food/drink items (e.g., ale, wine, ham), with price and quantity prompts.
function utility_food_drink_purchase_0833()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    save_answers() --- Guess: Saves dialogue answers
    var_0000 = true
    var_0001 = {"再看看", "羊肉乾", "蛋糕", "火腿", "葡萄酒", "麥酒"}
    var_0002 = {0, 377, 377, 377, 616, 616}
    var_0003 = {-359, 15, 5, 11, 5, 3}
    var_0004 = {0, 14, 5, 10, 9, 2, 1}
    var_0005 = ""
    var_0006 = {0, 1, 0, 0, 0, 0}
    var_0007 = {"", " 每十份", " 每一份", " 每一塊", " 每一瓶", " 每一瓶"}
    var_0008 = {0, 10, 1, 1, 1, 1}
    add_dialogue("「欲購何物？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001) --- Guess: Shows purchase options
        if var_0009 == 1 then
            add_dialogue("「可也。」")
            var_0000 = false
        else
            var_000A = utility_shop_1052(var_0007[var_0009], var_0004[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005) --- Guess: Formats price message
            var_000B = 0
            add_dialogue("^" .. var_000A .. " 此價可否接受？") --- Guess: Concatenates price message
            var_000C = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
            if var_000C then
                if var_0002[var_0009] == 616 then
                    var_000B = utility_shop_1016(true, 1, 0, var_0004[var_0009], var_0008[var_0009], var_0003[var_0009], var_0002[var_0009]) --- Guess: Purchases item
                else
                    add_dialogue("「欲購幾份？」")
                    var_000B = utility_shop_1016(true, 1, 20, var_0004[var_0009], var_0008[var_0009], var_0003[var_0009], var_0002[var_0009]) --- Guess: Purchases item
                end
            end
            if var_000B == 1 then
                add_dialogue("「一言為定！」")
            elseif var_000B == 2 then
                add_dialogue("「實無力攜帶如此之多！」")
            elseif var_000B == 3 then
                add_dialogue("「實無足夠金幣！」")
            end
            add_dialogue("「欲再添購他物？」")
            var_0000 = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end