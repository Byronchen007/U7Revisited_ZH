-- tavern buy
function utility_shopinn_0842()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F

    debug_print("Started 0842")
    var_0000 = get_player_name()
    var_0001 = is_player_female()
    var_0002 = true
    var_0004 = {616, 616, 377, 377, 377, 616, 377, 377, 0}
    var_0005 = {3, 5, 4, 31, 13, 0, 0, 8, 359}
    var_0006 = {2, 3, 2, 30, 3, 7, 2, 3, 0}
    while var_0002 do
        debug_print("0842 loop started")
        var_000B = get_purchase_option({"「你想點些什麼？」", "麥酒，每瓶 2 金幣", "葡萄酒，每瓶 3 金幣", "蛋糕，每份 2 金幣", "銀葉，每份 30 金幣", "比目魚，每份 3 金幣", "蜂蜜酒，每瓶 7 金幣", "麵包，每個 2 金幣", "羊肉，每份 3 金幣", "再看看" })
        debug_print("Get_purchase_option returned" .. var_000B)
        if var_000B == 0 then
            add_dialogue("「什麼都不要嗎？好吧，那就算了。」")
            if not var_0001 then
                add_dialogue("她朝你眨了眨眼，露出一抹微笑。")
            end
            var_0002 = false
        else
        if var_000B == 5 and not get_flag(299) then
            add_dialogue("「我已經沒有這道菜可以賣給你了， " .. var_0000 .. "，因為伐木工不再供應它了。」")
        else
            var_000B = 9 - var_000B -- All the arrays are backwards, for some reason.
            local amount = ask_number("「你想要幾份？」", 0, 20, 1)
            var_000D = purchase_object(var_0004[var_000B], var_0005[var_000B], var_0006[var_000B], amount)
        end
        if var_000D == 0 then
            add_dialogue("「什麼都不要嗎？好吧，那就算了。」")
        elseif var_000D == 1 then
             add_dialogue("「這歸你了！」")
        elseif var_000D == 2 then
             add_dialogue("「你根本拿不了那麼多， " .. var_0000 .. "!\"")
        elseif var_000D == 3 then
             add_dialogue("「嗯……你身上的金幣不夠啊！」")
        end
        var_0002 = ask_yes_no("「還要再點些別的嗎？」")
        end
    end
end