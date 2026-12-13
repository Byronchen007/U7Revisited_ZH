--- Best guess: Manages a shop dialogue for purchasing tavern items (e.g., ale, mutton), handling item selection, pricing, and Silverleaf scarcity.
function utility_shopinn_0953()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013

    var_0000 = get_lord_or_lady()
    save_answers()
    var_0001 = true
    var_0002 = {"再看看", "羊肉", "麵包", "比目魚", "銀葉", "葡萄酒", "麥酒"}
    var_0003 = {0, 377, 377, 377, 377, 616, 616}
    var_0004 = {359, 8, 1, 13, 31, 5, 3}
    var_0005 = {0, 6, 5, 5, 50, 5, 5}
    var_0006 = ""
    var_0007 = 0
    var_0008 = {"", " 買一份", " 買一條", " 買一份", " 買一份", " 每瓶", " 每瓶"}
    var_0009 = 1
    add_dialogue("「有什麼合你胃口的嗎？」")
    while var_0001 do
        var_0010 = utility_select_option_index_1036(var_0002)
        if var_0010 == 1 then
            add_dialogue("「唔嗯。你一定會喜歡的。」")
            var_0001 = false
        elseif var_0010 == 5 then
            if not get_flag(299) then
                add_dialogue("「我這裡已經沒有存貨了， " .. var_0000 .. "。銀葉樹不再遭到砍伐，我的存貨也消耗殆盡了。」")
            end
        else
            var_0011 = utility_shop_1051(var_0008[var_0010], var_0005[var_0010], var_0007, var_0002[var_0010], var_0006)
            var_0012 = 0
            add_dialogue("^" .. var_0011 .. " 這價錢對你來說太貴了嗎？")
            var_0013 = ask_yes_no()
            if not var_0013 then
                if var_0003[var_0010] == 377 then
                    add_dialogue("「你想要多少？」")
                    var_0012 = utility_shop_1016(true, 1, 20, var_0005[var_0010], var_0009, var_0004[var_0010], var_0003[var_0010])
                else
                    var_0012 = utility_shop_1016(true, 1, 0, var_0005[var_0010], var_0009, var_0004[var_0010], var_0003[var_0010])
                end
            end
            if var_0012 == 1 then
                add_dialogue("「成交！」")
            elseif var_0012 == 2 then
                add_dialogue("「你根本拿不了那麼多！」")
            elseif var_0012 == 3 then
                add_dialogue("「你沒有足夠的金幣買那個！」")
            end
            add_dialogue("「還想買點別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
    return
end