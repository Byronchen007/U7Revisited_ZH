--- Best guess: Manages a food shop interaction, allowing the purchase of items (e.g., flounder, bread) with quantity and price validation.
function utility_shopfood_1101()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    save_answers()
    var_0000 = true
    var_0001 = {"再看看", "羊肉乾糧", "麵包", "比目魚"}
    var_0002 = {0, 20, 4, 4}
    var_0003 = 377
    var_0004 = {-359, 15, 0, 13}
    var_0005 = ""
    var_0006 = {0, 1, 0, 0}
    var_0007 = {"", " 每 10 份", " 每一條", " 每一份"}
    var_0008 = {0, 10, 1, 1}
    add_dialogue("「你要買些什麼？」")
    while var_0000 do
        var_0009 = _SelectIndex(var_0001)
        if var_0009 == 1 then
            add_dialogue("「隨你便囉。我知道那該死的不列顛尼亞稅務委員會還是什麼鬼東西，把物價搞得太貴了！也許下次吧！」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0002[var_0009], var_0006[var_0009], var_0001[var_0009], var_0005)
            var_000B = 0
            add_dialogue("\"^" .. var_000A .. " 這價錢能接受嗎？」")
            var_000C = select_option()
            if var_000C then
                add_dialogue("「你要多少？」")
                var_000B = utility_shop_1016(true, 1, 20, var_0002[var_0009], var_0008[var_0009], var_0004[var_0009], var_0003)
            end
            if var_000B == 1 then
                add_dialogue("「成交！」")
            elseif var_000B == 2 then
                add_dialogue("「你得先減輕點負重才行！」")
            elseif var_000B == 3 then
                add_dialogue("「你的金幣不夠。我可沒辦法這樣做生意！」")
            end
            add_dialogue("「還想要點別的嗎？」")
            var_0000 = select_option()
        end
    end
    restore_answers()
end