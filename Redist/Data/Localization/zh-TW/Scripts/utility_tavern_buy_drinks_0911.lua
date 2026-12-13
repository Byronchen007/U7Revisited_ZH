--- Best guess: Manages a tavern interaction, allowing the purchase of ale or wine with price validation, handling inventory and gold checks.
function utility_tavern_buy_drinks_0911()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    save_answers()
    var_0000 = true
    var_0001 = {"再看看", "葡萄酒", "麥酒"}
    var_0002 = {0, 616, 616}
    var_0003 = {-359, 5, 3}
    var_0004 = {0, 5, 5}
    var_0005 = ""
    var_0006 = 0
    var_0007 = {"", " 一瓶", " 一大杯"}
    var_0008 = 1
    add_dialogue("「想喝點什麼潤潤喉呢？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001)
        if var_0009 == 1 then
            add_dialogue("「好選擇。」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0004[var_0009], var_0006, var_0001[var_0009], var_0005)
            var_000B = 0
            add_dialogue("\"^" .. var_000A .. " 你覺得物有所值嗎？」")
            var_000C = ask_yes_no()
            if var_000C then
                var_000B = utility_shop_1016(true, 1, 0, var_0004[var_0009], var_0008, var_0003[var_0009], var_0002[var_0009])
            end
            if var_000B == 1 then
                add_dialogue("「你說得沒錯！」")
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