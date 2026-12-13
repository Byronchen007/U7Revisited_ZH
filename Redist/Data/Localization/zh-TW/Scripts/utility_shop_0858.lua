--- Best guess: Manages a shop interaction for lockpicks and torches, with price and quantity validation, handling inventory and gold checks, with flag-based dialogue variations.
function utility_shop_0858()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    save_answers()
    var_0000 = true
    if not get_flag(694) then
        var_0001 = {"再看看", "火把", "開鎖器"}
        var_0002 = {0, 595, 627}
        var_0003 = {-359, -359, -359}
        var_0004 = {0, 5, 1}
        var_0005 = {"", "a ", "a "}
        var_0006 = 0
        var_0007 = ""
        var_0008 = 1
    else
        var_0001 = {"再看看", "火把", "開鎖器"}
        var_0002 = {0, 595, 627}
        var_0003 = {-359, -359, -359}
        var_0004 = {0, 5, 10}
        var_0005 = {"", "a ", "a "}
        var_0006 = 0
        var_0007 = ""
        var_0008 = 1
    end
    add_dialogue("「你想買些什麼？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001)
        if var_0009 == 1 then
            add_dialogue("「嘖嘖……真是令我心碎啊……」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007, var_0004[var_0009], var_0006, var_0001[var_0009], var_0005[var_0009])
            var_000B = 0
            add_dialogue("\"^" .. var_000A .. " 你還有興趣嗎？」")
            var_000C = ask_yes_no()
            if var_000C then
                if var_0002[var_0009] == 627 or var_0002[var_0009] == 595 then
                    add_dialogue("「你想要幾個？」")
                    var_000B = utility_shop_1016(true, 1, 5, var_0004[var_0009], var_0008, var_0003[var_0009], var_0002[var_0009])
                else
                    var_000B = utility_shop_1016(false, 1, 0, var_0004[var_0009], var_0008, var_0003[var_0009], var_0002[var_0009])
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
            var_0000 = ask_yes_no()
        end
    end
    restore_answers()
end