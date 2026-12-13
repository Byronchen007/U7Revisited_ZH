--- Best guess: Manages a shop dialogue for purchasing ranged weapons (bows, crossbows), handling pricing and inventory checks.
function utility_shopweapons_0932()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013

    var_0000 = get_lord_or_lady()
    save_answers()
    var_0001 = true
    var_0002 = {"再看看", "弓", "弩", "三連弩", "魔法弓"}
    var_0003 = {0, 597, 598, 647, 606}
    var_0004 = 359
    var_0005 = {0, 35, 110, 350, 400}
    var_0006 = "a "
    var_0007 = 0
    var_0008 = ""
    var_0009 = 1
    add_dialogue("「你想買什麼？」")
    while var_0001 do
        var_0010 = utility_select_option_index_1036(var_0002)
        if var_0010 == 1 then
            add_dialogue("「好的。」")
            var_0001 = false
        else
            var_0011 = utility_shop_1051(var_0008, var_0005[var_0010], var_0007, var_0002[var_0010], var_0006)
            var_0012 = 0
            add_dialogue("^" .. var_0011 .. " 這價錢合意嗎？")
            var_0013 = ask_yes_no()
            if var_0013 then
                var_0012 = utility_shop_1016(false, 1, 0, var_0005[var_0010], var_0009, var_0004, var_0003[var_0010])
            end
            if var_0012 == 1 then
                add_dialogue("「很好， " .. var_0000 .. ".\"")
            elseif var_0012 == 2 then
                add_dialogue("「你帶著這麼多東西可走不動！」")
            elseif var_0012 == 3 then
                add_dialogue("「你沒有足夠的金幣買那個！」")
            end
            add_dialogue("「還想買點別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
    restore_answers()
    return
end