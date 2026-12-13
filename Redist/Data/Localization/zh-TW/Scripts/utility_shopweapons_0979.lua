--- Best guess: Manages a shop dialogue for purchasing weapons, handling item selection, pricing, and inventory checks, with a comment on taxes.
function utility_shopweapons_0979()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013

    var_0000 = get_lord_or_lady()
    save_answers()
    var_0001 = true
    var_0002 = {"再看看", "匕首", "長矛", "流星錘", "釘頭錘", "長劍", "雙手劍", "長戟"}
    var_0003 = {0, 594, 592, 596, 659, 599, 602, 603}
    var_0004 = {0, 12, 25, 25, 20, 65, 175, 200}
    var_0005 = "a "
    var_0006 = 0
    var_0007 = ""
    var_0008 = 1
    var_0009 = 359
    add_dialogue("「你想購買哪種武器？」")
    while var_0001 do
        var_0010 = utility_select_option_index_1036(var_0002)
        if var_0010 == 1 then
            add_dialogue("「我完全理解， " .. var_0000 .. "。自從不列顛尼亞稅務委員會徵收如此離譜的重稅以來，各地的物價都上漲了。」")
            var_0001 = false
        else
            var_0011 = utility_shop_1051(var_0007, var_0004[var_0010], var_0006, var_0002[var_0010], var_0005)
            var_0012 = 0
            add_dialogue("^" .. var_0011 .. "。」這價格你能接受嗎？")
            var_0013 = ask_yes_no()
            if var_0013 then
                var_0012 = utility_shop_1016(true, 1, 0, var_0004[var_0010], var_0008, var_0009, var_0003[var_0010])
            end
            if var_0012 == 1 then
                add_dialogue("「成交！」")
            elseif var_0012 == 2 then
                add_dialogue("「抱歉， " .. var_0000 .. "，連我也拿不動那麼多東西！」")
            elseif var_0012 == 3 then
                add_dialogue("「你的金幣不足以購買此物！」")
            end
            add_dialogue("「你還需要些別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
    return
end