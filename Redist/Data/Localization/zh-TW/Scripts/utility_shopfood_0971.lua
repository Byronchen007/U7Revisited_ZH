--- Best guess: Manages a shop dialogue for purchasing food items, handling item selection, pricing, and Silverleaf scarcity based on a flag.
function utility_shopfood_0971()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013, var_0014

    var_0000 = get_lord_or_lady()
    save_answers()
    var_0001 = true
    var_0002 = {"再看看", "羊肉乾糧", "鱒魚", "銀葉", "蛋糕", "火腿"}
    var_0003 = {0, 377, 377, 377, 377, 377}
    var_0004 = {359, 15, 12, 31, 5, 11}
    var_0005 = {0, 12, 2, 25, 2, 10}
    var_0006 = {"", "", "", "", "", ""}
    var_0007 = {0, 1, 0, 0, 0, 0}
    var_0008 = {"", " 買十份", " 買一份", " 買一份", " 每塊", " 買一片"}
    var_0009 = {0, 10, 1, 1, 1, 1}
    add_dialogue("「你想買些什麼？」")
    while var_0001 do
        var_0010 = utility_select_option_index_1036(var_0002)
        if var_0010 == 1 then
            add_dialogue("「好的， " .. var_0000 .. ".\"")
            var_0001 = false
        elseif var_0010 == 4 and not get_flag(299) then
            add_dialogue("「真是抱歉， " .. var_0000 .. "，但我已經好一陣子沒進到那種貨了。原本負責砍伐銀葉樹的那個人似乎停工了。」")
        else
            var_0011 = utility_shop_1051(var_0008[var_0010], var_0005[var_0010], var_0007[var_0010], var_0002[var_0010], var_0006[var_0010])
            var_0012 = 0
            add_dialogue("^" .. var_0011 .. "。這價錢你滿意嗎？")
            var_0013 = ask_yes_no()
            if var_0013 then
                add_dialogue("「你想要多少？」")
                var_0012 = utility_shop_1016(true, 1, 20, var_0005[var_0010], var_0009[var_0010], var_0004[var_0010], var_0003[var_0010])
            end
            if var_0012 == 1 then
                add_dialogue("「成交。」")
            elseif var_0012 == 2 then
                add_dialogue("「你拿不了那麼多！」")
            elseif var_0012 == 3 then
                add_dialogue("「你身上的金幣不夠買那個！」")
            end
            add_dialogue("「還想買點別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
    return
end