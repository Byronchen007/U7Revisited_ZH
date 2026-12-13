--- Best guess: Handles purchase of bakery items (e.g., pastry, bread), with dialogue and inventory checks.
function utility_bakery_purchase_1094()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    start_conversation()
    save_answers() --- Guess: Saves dialogue answers
    var_0000 = true
    var_0001 = {"再看看", "麵包", "蛋糕", "小圓麵包", "糕點"}
    var_0002 = {0, 377, 377, 377, 377}
    var_0003 = {-359, 1, 5, 2, 6}
    var_0004 = {0, 4, 3, 4, 3}
    var_0005 = ""
    var_0006 = {0, 0, 0, 1, 0}
    var_0007 = {"", " 每一條", " 每一塊", " 每一份", " 每個"}
    var_0008 = 1
    while var_0000 do
        add_dialogue("「閣下想買些什麼？」")
        var_0009 = utility_select_option_index_1036(var_0001) --- Guess: Shows purchase options
        if var_0009 == 1 then
            add_dialogue("「好。」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0004[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005) --- Guess: Formats price message
            var_000B = 0
            add_dialogue("「" .. var_000A .. " 價格公道，閣下不這麼認為嗎？」")
            var_000C = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
            if var_000C then
                add_dialogue("「閣下想要多少？」")
                var_000B = utility_shop_1016(true, 1, 20, var_0004[var_0009], var_0008, var_0003[var_0009], var_0002[var_0009]) --- Guess: Purchases item
            end
            if var_000B == 1 then
                add_dialogue("「成交！」")
            elseif var_000B == 2 then
                add_dialogue("「閣下絕不可能攜帶這麼多東西！」")
            elseif var_000B == 3 then
                add_dialogue("「閣下身上的金幣不足以購買此物！」")
            end
            add_dialogue("「閣下還需要其他東西嗎？」")
            var_0000 = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end