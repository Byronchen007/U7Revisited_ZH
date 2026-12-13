--- Best guess: Manages weapon purchases (e.g., 2-handed axe, dagger) with dialogue and inventory checks.
function utility_weapon_purchase_1106()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    start_conversation()
    save_answers() --- Guess: Saves dialogue answers
    var_0000 = true
    var_0001 = {"再看看", "飛斧", "匕首", "釘頭錘", "長劍", "雙手劍", "雙手斧"}
    var_0002 = {0, 593, 594, 659, 599, 602, 601}
    var_0003 = {0, 20, 12, 15, 70, 125, 70}
    add_dialogue("「閣下想買些什麼？」")
    while var_0000 do
        var_0004 = utility_select_option_index_1036(var_0001) --- Guess: Shows purchase options
        if var_0004 == 1 then
            add_dialogue("「好吧。」")
            var_0000 = false
        else
            var_0005 = "a "
            var_0006 = -359
            var_0007 = 0
            var_0008 = ""
            var_0009 = 1
            var_000A = utility_shop_1051(var_0008, var_0003[var_0004], var_0007, var_0001[var_0004], var_0005)
            var_000B = 0
            add_dialogue("「" .. var_000A .. " 這個價格閣下可願意買下？」")
            var_000C = utility_ask_yes_no_1034()
            if var_000C then
                var_000B = utility_shop_1016(true, 1, 0, var_0003[var_0004], var_0009, var_0006, var_0002[var_0004])
            end
            if var_000B == 1 then
                add_dialogue("「成交！」")
            elseif var_000B == 2 then
                add_dialogue("「閣下絕不可能帶得動這麼多東西！」")
            elseif var_000B == 3 then
                add_dialogue("「閣下的金幣不夠買這個！」")
            end
            add_dialogue("「還需要別的東西嗎？」")
            var_0000 = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end