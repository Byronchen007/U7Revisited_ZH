--- Best guess: Manages a food shop interaction, allowing the purchase of various meats (e.g., dried meat, trout) with quantity and price validation.
function utility_shopfood_0908()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    save_answers()
    var_0000 = true
    var_0001 = {"再看看", "羊肉", "牛肉", "禽肉", "火腿", "鱒魚", "比目魚", "串燒肉", "肉乾"}
    var_0002 = 377
    var_0003 = {-359, 8, 9, 10, 11, 12, 13, 14, 15}
    var_0004 = {0, 3, 20, 3, 20, 5, 7, 3, 2}
    var_0005 = ""
    var_0006 = 0
    var_0007 = {"", " 每一份", " 每一份", " 每一條", " 每一片", " 每一條", " 每一條", " 每一份", " 每十份"}
    var_0008 = {0, 1, 1, 1, 1, 1, 1, 1, 10}
    add_dialogue("「你想買些什麼？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001)
        if var_0009 == 1 then
            add_dialogue("「好吧。」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0007[var_0009], var_0004[var_0009], var_0006, var_0001[var_0009], var_0005)
            var_000B = 0
            add_dialogue("\"^" .. var_000A .. " 這價錢公道嗎？」")
            var_000C = ask_yes_no()
            if var_000C then
                var_000A = "你想要幾 "
                if var_0008[var_0009] > 1 then
                    var_000A = var_000A .. "份 "
                end
                var_000A = var_000A .. "呢？"
                add_dialogue("\"" .. var_000A .. "\"")
                var_000B = utility_shop_1016(true, 1, 20, var_0004[var_0009], var_0008[var_0009], var_0003[var_0009], var_0002)
            end
            if var_000B == 1 then
                add_dialogue("「成交！」")
            elseif var_000B == 2 then
                add_dialogue("「你絕不可能拿得動那麼多東西！」")
            elseif var_000B == 3 then
                add_dialogue("「你的金幣不夠買下這些！」")
            end
            add_dialogue("「還需要其他東西嗎？」")
            var_0000 = ask_yes_no()
        end
    end
    restore_answers()
end