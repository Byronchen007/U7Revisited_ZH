--- Best guess: Manages purchase of tools (e.g., bucket, shovel).
function utility_tools_purchase_0921()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    start_conversation()
    save_answers() --- Guess: Saves dialogue answers
    var_0000 = true
    var_0001 = {"再看看", "火把", "油瓶", "背包", "布袋", "鏟子", "火藥桶", "開鎖器", "鋤頭", "水桶"}
    var_0002 = {0, 595, 782, 801, 802, 625, 704, 627, 626, 810}
    var_0003 = -359
    var_0004 = {0, 5, 72, 15, 8, 20, 35, 10, 20, 8}
    var_0005 = {"", "a ", "", "a ", "a ", "a ", "a ", "a ", "a ", "a "}
    var_0006 = {0, 0, 1, 0, 0, 0, 0, 0, 0, 0}
    var_0007 = {"", "", " 一打", "", "", "", "", "", "", ""}
    var_0008 = {0, 1, 12, 1, 1, 1, 1, 1, 1, 1}
    while var_0000 do
        add_dialogue("「閣下想買些什麼？」")
        var_0009 = utility_select_option_index_1036(var_0001) --- Guess: Shows purchase options
        if var_0009 == 1 then
            add_dialogue("「好。」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0004[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005[var_0009]) --- Guess: Formats price message
            var_000B = 0
            add_dialogue("「" .. var_000A .. " 這價錢很公道，不是嗎？」")
            var_000C = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
            if var_000C then
                if var_0002[var_0009] == 782 or var_0002[var_0009] == 595 or var_0002[var_0009] == 627 then
                    if var_0002[var_0009] == 782 then
                        add_dialogue("「請問想要幾打？」")
                    else
                        add_dialogue("「請問想要多少？」")
                    end
                    var_000B = utility_shop_1016(true, 1, 20, var_0004[var_0009], var_0008[var_0009], var_0003, var_0002[var_0009]) --- Guess: Purchases item
                else
                    var_000B = utility_shop_1016(false, 1, 0, var_0004[var_0009], var_0008[var_0009], var_0003, var_0002[var_0009]) --- Guess: Purchases item
                end
            end
            if var_000B == 1 then
                add_dialogue("「成交！」")
            elseif var_000B == 2 then
                add_dialogue("「你不可能拿得動這麼多！」")
            elseif var_000B == 3 then
                add_dialogue("「你沒有足夠的金幣買這個！」")
            end
            add_dialogue("「還想要點別的嗎？」")
            var_0000 = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end