--- Best guess: Manages an armor shop transaction, with single-item purchases for items like gauntlets and plate armor.
function utility_shoparmor_0857()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    start_conversation()
    save_answers() --- Guess: Saves current answers
    var_0000 = true
    var_0001 = {"再看看", "巨盔", "板甲", "板甲護腿", "護喉", "鱗甲", "護手"}
    var_0002 = {0, 541, 573, 576, 586, 570, 580}
    var_0003 = -359
    var_0004 = {0, 200, 325, 200, 40, 100, 25}
    var_0005 = {"", "a ", "", "", "a ", "", ""}
    var_0006 = {0, 0, 0, 1, 0, 0, 1}
    var_0007 = {"", "", "", " 每雙", "", "", " 每雙"}
    var_0008 = 1
    add_dialogue("「閣下想買些什麼？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001) --- Guess: Selects item
        if var_0009 == 1 then
            add_dialogue("「嘖嘖……真是令我心碎……」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0004[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005[var_0009]) --- Guess: Formats price
            var_000B = 0
            add_dialogue("\"" .. var_000A .. " 這價錢可還合意？」")
            var_000C = ask_yes_no() --- Guess: Gets player choice
            if var_000C then
                var_000B = process_purchase(false, 1, 0, var_0004[var_0009], var_0008, var_0003, var_0002[var_0009]) --- Guess: Processes single purchase
                if var_000B == 1 then
                    add_dialogue("「成交！」")
                elseif var_000B == 2 then
                    add_dialogue("「閣下絕不可能攜帶這麼多東西！」")
                elseif var_000B == 3 then
                    add_dialogue("「閣下身上的金幣不足以購買此物！」")
                end
                add_dialogue("「閣下還需要其他東西嗎？」")
                var_0000 = ask_yes_no() --- Guess: Continues transaction
            end
        end
    end
    restore_answers() --- Guess: Restores saved answers
end