--- Best guess: Manages armor purchases (e.g., crested helm, plate armor) with dialogue and inventory checks.
function utility_armor_purchase_1107()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    start_conversation()
    save_answers() --- Guess: Saves dialogue answers
    var_0000 = true
    var_0001 = {"再看看", "鎖甲頭巾", "鎖子甲", "鎖甲護腿", "護手", "大頭盔", "板甲", "板甲護腿", "羽飾頭盔"}
    var_0002 = {0, 539, 571, 575, 580, 541, 573, 576, 542}
    var_0003 = {0, 80, 100, 50, 20, 150, 300, 120, 60}
    var_0004 = -359
    var_0005 = {"", "a ", "", "", "", "a ", "", "", "a "}
    var_0006 = {0, 0, 0, 1, 1, 0, 0, 1, 0}
    var_0007 = {"", "", "", " 每副", " 每副", "", "", " 每副", ""}
    var_0008 = 1
    add_dialogue("「閣下想買些什麼？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001) --- Guess: Shows purchase options
        if var_0009 == 1 then
            add_dialogue("「好的。」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0003[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005[var_0009]) --- Guess: Formats price message
            var_000B = 0
            add_dialogue("「" .. var_000A .. " 這價錢你能接受嗎？」")
            var_000C = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
            if var_000C then
                var_000B = utility_shop_1016(false, 1, 0, var_0003[var_0009], var_0008, var_0004, var_0002[var_0009]) --- Guess: Purchases item
            end
            if var_000B == 1 then
                add_dialogue("「成交！」")
            elseif var_000B == 2 then
                add_dialogue("「你根本帶不動那麼多東西！」")
            elseif var_000B == 3 then
                add_dialogue("「你的金幣不足以購買此物！」")
            end
            add_dialogue("「還需要其他東西嗎？」")
            var_0000 = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end