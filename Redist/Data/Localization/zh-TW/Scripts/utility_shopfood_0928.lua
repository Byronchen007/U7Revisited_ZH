--- Best guess: Manages a shop dialogue for purchasing food and drink items, handling item selection, pricing, and inventory checks.
function utility_shopfood_0928()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011, var_0012, var_0013

    var_0000 = get_lord_or_lady()
    save_answers()
    var_0001 = true
    var_0002 = {"再看看", "羊肉", "牛肉", "蜂蜜酒", "鱒魚", "火腿", "銀葉", "麵包", "蛋糕", "麥酒", "葡萄酒"}
    var_0003 = {0, 377, 377, 616, 377, 377, 377, 377, 377, 616, 616}
    var_0004 = {359, 8, 9, 0, 12, 11, 31, 0, 4, 3, 5}
    var_0005 = {0, 5, 18, 12, 4, 18, 45, 3, 2, 4, 4}
    var_0006 = ""
    var_0007 = 0
    var_0008 = {"", " 每一份", " 每一排", " 每一瓶", " 每一份", " 每一片", " 每一份", " 每一條", " 每一塊", " 每一瓶", " 每一瓶"}
    var_0009 = 1
    add_dialogue("「請問想買些什麼呢？」")
    while var_0001 do
        var_0010 = utility_select_option_index_1036(var_0002)
        if var_0010 == 1 then
            add_dialogue("「好的。」")
            var_0001 = false
        elseif var_0010 == 7 then
            if not get_flag(299) then
                add_dialogue("「已經全部賣光了， " .. var_0000 .. "。而且伐木工再也不肯砍伐銀葉樹了。我想以後若還有機會進到貨來賣，這道菜只會變得更加珍稀、更加昂貴吧。」")
            end
        else
            var_0011 = utility_shop_1051(var_0008[var_0010], var_0005[var_0010], var_0007, var_0002[var_0010], var_0006)
            var_0012 = 0
            add_dialogue("^" .. var_0011 .. " 這個價錢還算公道嗎？")
            var_0013 = ask_yes_no()
            if var_0013 then
                if var_0003[var_0010] == 377 then
                    add_dialogue("「請問想要幾份？」")
                    var_0012 = utility_shop_1016(true, 1, 20, var_0005[var_0010], var_0009, var_0004[var_0010], var_0003[var_0010])
                else
                    var_0012 = utility_shop_1016(true, 1, 0, var_0005[var_0010], var_0009, var_0004[var_0010], var_0003[var_0010])
                end
            end
            if var_0012 == 1 then
                add_dialogue("「成交！」")
            elseif var_0012 == 2 then
                add_dialogue("「你根本拿不了這麼多東西！」")
            elseif var_0012 == 3 then
                add_dialogue("「你的金幣不夠買這些！」")
            end
            add_dialogue("「還要再看看別的嗎？」")
            var_0001 = ask_yes_no()
        end
    end
    restore_answers()
    return
end