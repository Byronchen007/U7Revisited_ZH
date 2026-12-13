--- Best guess: Manages a shop dialogue for purchasing alcoholic beverages (ale, wine), handling item selection, pricing, and inventory checks.
function utility_shop_0972()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013

    var_0000 = get_lord_or_lady()
    save_answers()
    var_0001 = true
    var_0002 = {"再看看", "葡萄酒", "麥酒"}
    var_0003 = {0, 616, 616}
    var_0004 = {359, 5, 3}
    var_0005 = {0, 4, 3}
    var_0006 = {"", "", ""}
    var_0007 = {0, 0, 0}
    var_0008 = {"", " 每瓶", " 每瓶"}
    var_0009 = {0, 1, 1}
    add_dialogue("「你想買些什麼？」")
    while var_0001 do
        var_0010 = utility_select_option_index_1036(var_0002)
        if var_0010 == 1 then
            add_dialogue("「很好， " .. var_0000 .. ".\"")
            var_0001 = false
        else
            var_0011 = 0
            var_0012 = utility_shop_1051(var_0008[var_0010], var_0005[var_0010], var_0007[var_0010], var_0002[var_0010], var_0006[var_0010])
            add_dialogue("^" .. var_0012 .. "。這價錢合意嗎？")
            var_0013 = ask_yes_no()
            if var_0013 then
                var_0011 = utility_shop_1016(true, 1, 0, var_0005[var_0010], var_0009[var_0010], var_0004[var_0010], var_0003[var_0010])
            end
            if var_0011 == 1 then
                add_dialogue("「成交。」")
            elseif var_0011 == 2 then
                add_dialogue("「你帶不動那麼多東西！」")
            elseif var_0011 == 3 then
                add_dialogue("「你沒有足夠的金幣買那個！」")
            end
            add_dialogue("「還想要點別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
    return
end