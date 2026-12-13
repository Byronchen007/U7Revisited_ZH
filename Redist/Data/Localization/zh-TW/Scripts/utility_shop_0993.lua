--- Best guess: Manages a shop dialogue with a gargoyle vendor for purchasing potions and jewelry, handling item selection, pricing, and inventory checks.
function utility_shop_0993()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012

    save_answers()
    var_0000 = true
    var_0001 = {"再看看", "黃金角飾", "金鍊", "金耳環", "金爪戒", "黑色藥水", "白色藥水"}
    var_0002 = {0, 937, 937, 937, 937, 340, 340}
    var_0003 = {359, 2, 4, 5, 6, 7, 6}
    var_0004 = {0, 30, 20, 5, 10, 60, 110}
    var_0005 = {"", "", "a ", "a ", "a ", "a ", "a "}
    var_0006 = {0, 1, 0, 0, 0, 0, 0}
    var_0007 = {"", " 每一對", "", "", "", "", ""}
    var_0008 = 1
    add_dialogue("「欲購何種物品？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001)
        if var_0009 == 1 then
            add_dialogue("「可也。」")
            var_0000 = false
        else
            var_0010 = utility_shop_1052(var_0007[var_0009], var_0004[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005[var_0009])
            var_0011 = 0
            add_dialogue("^" .. var_0010 .. "。此價可否接受？")
            var_0012 = ask_yes_no()
            if var_0012 then
                var_0011 = utility_shop_1016(false, 1, 0, var_0004[var_0009], var_0008, var_0003[var_0009], var_0002[var_0009])
            end
            if var_0011 == 1 then
                add_dialogue("「一言為定！」")
            elseif var_0011 == 2 then
                add_dialogue("「實無力攜帶如此之多！」他搖了搖頭。")
            elseif var_0011 == 3 then
                add_dialogue("「實無足夠金幣購此物！」")
            end
            add_dialogue("「欲再尋他物？」")
            var_0000 = ask_yes_no()
        end
    end
    restore_answers()
    return
end