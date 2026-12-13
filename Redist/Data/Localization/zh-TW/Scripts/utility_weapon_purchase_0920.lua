--- Best guess: Manages purchase of weapons (e.g., 2-handed sword, dagger).
function utility_weapon_purchase_0920()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    start_conversation()
    save_answers() --- Guess: Saves dialogue answers
    var_0000 = true
    var_0001 = {"再看看", "投石索", "匕首", "長矛", "釘頭錘", "長劍", "飛斧", "雙手斧", "雙手劍"}
    var_0002 = {0, 474, 594, 592, 659, 599, 593, 601, 602}
    var_0003 = -359
    var_0004 = {0, 20, 20, 25, 20, 100, 25, 100, 250}
    var_0005 = {"", "a ", "a ", "a ", "a ", "a ", "a ", "a ", "a "}
    var_0006 = {0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1}
    var_0007 = {"", "", "", "", "", "", "", "", ""}
    var_0008 = {0, 1, 1, 1, 1, 1, 1, 1, 1, 1}
    while var_0000 do
        add_dialogue("「你想買些什麼？」")
        var_0009 = utility_select_option_index_1036(var_0001) --- Guess: Shows purchase options
        if var_0009 == 1 then
            add_dialogue("「好吧。」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0004[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005[var_0009]) --- Guess: Formats price message
            var_000B = 0
            add_dialogue("「" .. var_000A .. " 價格很公道，對吧？」")
            var_000C = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
            if var_000C then
                if var_0002[var_0009] == 722 or var_0002[var_0009] == 723 then
                    add_dialogue("「你想要幾打？」")
                    var_000B = utility_shop_1016(true, 1, 5, var_0004[var_0009], var_0008[var_0009], var_0003, var_0002[var_0009]) --- Guess: Purchases item
                else
                    var_000B = utility_shop_1016(false, 1, 0, var_0004[var_0009], var_0008[var_0009], var_0003, var_0002[var_0009]) --- Guess: Purchases item
                end
            end
            if var_000B == 1 then
                add_dialogue("「成交！」")
            elseif var_000B == 2 then
                add_dialogue("「你不可能拿得動那麼多東西！」")
            elseif var_000B == 3 then
                add_dialogue("「你的金幣不夠買那個！」")
            end
            add_dialogue("「還需要別的東西嗎？」")
            var_0000 = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end