--- Best guess: Handles a weapon shop transaction, with bulk purchase options for items like bolts and arrows.
function utility_shopweapons_0856()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    start_conversation()
    save_answers() --- Guess: Saves current answers
    var_0000 = true
    var_0001 = {"再看看", "木棒", "匕首", "弓", "長劍", "戟", "箭矢", "弩箭"}
    var_0002 = {0, 590, 594, 597, 599, 603, 722, 723}
    var_0003 = -359
    var_0004 = {0, 20, 20, 40, 100, 250, 25, 30}
    var_0005 = {"", "a ", "a ", "a ", "a ", "a ", "", ""}
    var_0006 = {0, 0, 0, 0, 0, 0, 1, 1}
    var_0007 = {"", "", "", "", "", "", " 每打", " 每打"}
    var_0008 = {0, 1, 1, 1, 1, 1, 12, 12}
    add_dialogue("「閣下想買些什麼？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001) --- Guess: Selects item
        if var_0009 == 1 then
            add_dialogue("「嘖嘖……真是讓我傷透了心……」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0004[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005[var_0009]) --- Guess: Formats price
            var_000B = 0
            add_dialogue("\"" .. var_000A .. " 你還有興趣嗎？」")
            var_000C = ask_yes_no() --- Guess: Gets player choice
            if var_000C then
                if var_0002[var_0009] == 722 or var_0002[var_0009] == 723 then
                    add_dialogue("「你想買幾打？」")
                    var_000B = process_purchase(true, 1, 5, var_0004[var_0009], var_0008[var_0009], var_0003, var_0002[var_0009]) --- Guess: Processes bulk purchase
                else
                    var_000B = process_purchase(false, 1, 0, var_0004[var_0009], var_0008[var_0009], var_0003, var_0002[var_0009]) --- Guess: Processes single purchase
                end
                if var_000B == 1 then
                    add_dialogue("「成交！」")
                elseif var_000B == 2 then
                    add_dialogue("「你根本帶不動那麼多東西！」")
                elseif var_000B == 3 then
                    add_dialogue("「你的金幣不足以購買此物！」")
                end
                add_dialogue("「還想買點別的嗎？」")
                var_0000 = ask_yes_no() --- Guess: Continues transaction
            end
        end
    end
    restore_answers() --- Guess: Restores saved answers
end