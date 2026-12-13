--- Best guess: Handles purchase of provisions (e.g., milk, mutton rations).
function utility_provisions_purchase_0886()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E

    start_conversation()
    var_0000 = utility_milord_milady_1033()
    save_answers() --- Guess: Saves dialogue answers
    var_0001 = true
    var_0002 = {"再看看", "羊肉乾糧", "麵包", "鱒魚", "火腿", "蛋糕", "葡萄", "起司", "蜂蜜酒", "葡萄酒", "麥酒", "牛奶"}
    var_0003 = {0, 377, 377, 377, 377, 377, 377, 377, 616, 616, 616, 616}
    var_0004 = {-359, 15, 0, 12, 11, 5, 19, 26, 0, 5, 3, 7}
    var_0005 = {0, 16, 6, 3, 15, 1, 3, 3, 10, 5, 2, 4}
    var_0006 = {0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0}
    var_0007 = {"", " 買 10 份", " 買一條", " 買一份", " 買一片", " 買一塊", " 買一串", " 買一大塊", " 買一瓶", " 買一瓶", " 買一瓶", " 買一瓶"}
    var_0008 = {0, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}
    while var_0001 do
        add_dialogue("「你想買些什麼呢， " .. var_0000 .. "?@")
        var_0009 = utility_select_option_index_1036(var_0002) --- Guess: Shows purchase options
        if var_0009 == 1 then
            add_dialogue("「好的， " .. var_0000 .. ".@")
            var_0001 = false
        else
            var_000A = ""
            var_000B = 0
            var_000C = utility_shop_1051(var_0007[var_0009], var_0005[var_0009], var_0006[var_0009], var_0002[var_0009], var_000A) --- Guess: Formats price message
            add_dialogue("「" .. var_000C .. "。這個價錢你能接受嗎？」")
            var_000D = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
            if var_000D then
                if var_0003[var_0009] == 616 then
                    var_000B = utility_shop_1016(true, 1, 0, var_0005[var_0009], var_0008[var_0009], var_0004[var_0009], var_0003[var_0009]) --- Guess: Purchases item
                else
                    add_dialogue("「你想買多少？」")
                    var_000B = utility_shop_1016(true, 1, 20, var_0005[var_0009], var_0008[var_0009], var_0004[var_0009], var_0003[var_0009]) --- Guess: Purchases item
                end
            end
            if var_000B == 1 then
                add_dialogue("「太好了， " .. var_0000 .. ".@")
            elseif var_000B == 2 then
                add_dialogue("「我想你拿不了那麼多東西， " .. var_0000 .. ".@")
            elseif var_000B == 3 then
                add_dialogue("「看來你身上的金幣不夠買那個！」")
            end
            add_dialogue("「還想買點別的嗎？」")
            var_0001 = utility_ask_yes_no_1034() --- Guess: Gets dialogue choice
        end
    end
    restore_answers() --- Guess: Restores dialogue answers
end