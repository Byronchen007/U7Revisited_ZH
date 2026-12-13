--- Best guess: Manages a tavern interaction, allowing the purchase of ale or wine with price validation, handling inventory and gold checks.
function utility_tavern_buy_drinks_0862()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    var_0000 = get_lord_or_lady()
    save_answers()
    var_0001 = true
    var_0002 = {"再看看", "葡萄酒", "麥酒"}
    var_0003 = {0, 616, 616}
    var_0004 = {-359, 5, 3}
    var_0005 = {0, 4, 3}
    var_0006 = ""
    var_0007 = 0
    var_0008 = " 每瓶"
    var_0009 = 1
    add_dialogue("「你想買些什麼？」")
    while var_0001 do
        var_000A = utility_select_option_index_1036(var_0002)
        if var_000A == 1 then
            add_dialogue("「很好， " .. var_0000 .. ".\"")
            var_0001 = false
        else
            var_000B = utility_shop_1051(var_0008, var_0005[var_000A], var_0007, var_0002[var_000A], var_0006)
            var_000C = 0
            add_dialogue("\"^" .. var_000B .. " 你接受我的價錢嗎？」")
            var_000D = ask_yes_no()
            if var_000D then
                var_000C = utility_shop_1016(true, 1, 0, var_0005[var_000A], var_0009, var_0004[var_000A], var_0003[var_000A])
            end
            if var_000C == 1 then
                add_dialogue("「成交。」")
            elseif var_000C == 2 then
                add_dialogue("「你帶不動那麼多東西！」")
            elseif var_000C == 3 then
                add_dialogue("「你沒有足夠的金幣買那個！」")
            end
            add_dialogue("「還想要點別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
end