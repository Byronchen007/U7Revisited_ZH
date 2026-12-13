--- Best guess: Manages a tavern interaction, allowing the purchase of drinks (ale, wine, mead) with price and inventory validation.
function utility_tavern_buy_drinks_1102()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    save_answers()
    var_0000 = true
    var_0001 = {"再看看", "蜂蜜酒", "葡萄酒", "麥酒"}
    var_0002 = {0, 5, 1, 1}
    var_0003 = 616
    var_0004 = {-359, 0, 5, 3}
    var_0005 = ""
    var_0006 = 0
    var_0007 = " 每瓶"
    var_0008 = 1
    add_dialogue("「想點些什麼？」")
    while var_0000 do
        var_0009 = _SelectIndex(var_0001)
        if var_0009 == 1 then
            add_dialogue("「既然你這麼說。我也知道那個該死的不列顛尼亞稅務委員會還是什麼鬼玩意，把物價抬得太高了！下次再來吧！」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007, var_0002[var_0009], var_0006, var_0001[var_0009], var_0005)
            var_000B = 0
            add_dialogue("\"^" .. var_000A .. "。這價錢你覺得合意嗎？」")
            var_000C = select_option()
            if var_000C then
                var_000B = utility_shop_1016(true, 1, 0, var_0002[var_0009], var_0008, var_0004[var_0009], var_0003)
            end
            if var_000B == 1 then
                add_dialogue("「成交！」")
            elseif var_000B == 2 then
                add_dialogue("「你得先減輕身上的負重才行！」")
            elseif var_000B == 3 then
                add_dialogue("「你身上的金幣不夠。我可沒法這麼做生意！」")
            end
            add_dialogue("「還想要點別的嗎？」")
            var_0000 = select_option()
        end
    end
    restore_answers()
end