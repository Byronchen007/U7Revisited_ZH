--- Best guess: Manages a weapons shop interaction, allowing the purchase of weapons (e.g., boomerang, throwing axe) with price validation.
function utility_shopweapons_0924()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    save_answers()
    var_0000 = true
    var_0001 = {"再看看", "飛斧", "雙手斧", "迴力鏢"}
    var_0002 = {0, 593, 601, 605}
    var_0003 = -359
    var_0004 = {0, 18, 50, 12}
    var_0005 = "a "
    var_0006 = 1
    var_0007 = ""
    var_0008 = 1
    add_dialogue("「欲購買何物？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001)
        if var_0009 == 1 then
            add_dialogue("「應允了。」")
            var_0000 = false
        else
            var_000A = utility_shop_1052(var_0007, var_0004[var_0009], var_0006, var_0001[var_0009], var_0005)
            var_000B = 0
            add_dialogue("\"^" .. var_000A .. " 可同意此價？」")
            var_000C = ask_yes_no()
            if var_000C then
                var_000B = utility_shop_1016(false, 1, 0, var_0004[var_0009], var_0008, var_0003, var_0002[var_0009])
            end
            if var_000B == 1 then
                add_dialogue("「成交了。」")
            elseif var_000B == 2 then
                add_dialogue("「無力攜帶如此重負！」")
            elseif var_000B == 3 then
                add_dialogue("「金幣不足以購買此物。」")
            end
            add_dialogue("「還欲購他物？」")
            var_0000 = ask_yes_no()
        end
    end
    restore_answers()
end