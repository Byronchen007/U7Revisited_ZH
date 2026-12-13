--- Best guess: Handles a shop transaction for eclectic items, with quantity prompts for bulk items like oil flasks.
function utility_shop_0851()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    start_conversation()
    save_answers() --- Guess: Saves current answers
    var_0000 = true
    var_0001 = {"再看看", "火把", "油瓶", "布袋", "鏟子", "火藥桶", "水桶", "罐子", "陶壺", "抓翼器", "磨甲銼", "磨角膏"}
    var_0002 = {0, 595, 782, 802, 625, 704, 810, 681, 6, 937, 937, 937}
    var_0003 = {0, 4, 72, 6, 14, 35, 3, 3, 2, 5, 5, 2}
    var_0004 = {"", "a ", "", "a ", "a ", "a ", "a ", "a ", "a ", "a ", "a ", ""}
    var_0005 = 1
    var_0006 = {"", "", " 每打", "", "", "", "", "", "", "", "", " 每份用量"}
    var_0007 = {0, -359, -359, -359, -359, -359, -359, -359, -359, 0, 1, 3}
    var_0008 = {0, 1, 12, 1, 1, 1, 1, 1, 1, 1, 1, 1}
    add_dialogue("「欲購買何物？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001) --- Guess: Selects item
        if var_0009 == 1 then
            add_dialogue("「尚可接受。」")
            var_0000 = false
        else
            var_000A = utility_shop_1052(var_0006[var_0009], var_0003[var_0009], var_0005, var_0001[var_0009], var_0004[var_0009]) --- Guess: Formats price with unit
            var_000B = 0
            add_dialogue("\"" .. var_000A .. "。此價格可願接受？」")
            var_000C = ask_yes_no() --- Guess: Gets player choice
            if var_000C then
                if var_0002[var_0009] == 595 or var_0002[var_0009] == 782 then
                    add_dialogue(var_0002[var_0009] == 782 and "「欲購幾打？」" or "「欲購幾個？」")
                    var_000B = process_purchase(false, 1, 20, var_0003[var_0009], var_0008[var_0009], var_0007[var_0009], var_0002[var_0009]) --- Guess: Processes bulk purchase
                else
                    var_000B = process_purchase(false, 1, 0, var_0003[var_0009], var_0008[var_0009], var_0007[var_0009], var_0002[var_0009]) --- Guess: Processes single purchase
                end
                if var_000B == 1 then
                    add_dialogue("「成交！」")
                elseif var_000B == 2 then
                    add_dialogue("「負重過甚，難以同行！」")
                elseif var_000B == 3 then
                    add_dialogue("「囊中金錢不足！」")
                end
                add_dialogue("「欲再購買他物否？」")
                var_0000 = ask_yes_no() --- Guess: Continues transaction
            end
        end
    end
    restore_answers() --- Guess: Restores saved answers
end