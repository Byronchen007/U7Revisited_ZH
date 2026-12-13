--- Best guess: Manages a tavern transaction for food and drink, with quantity prompts for bulk items like jerky.
function utility_tavern_food_drink_0853()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    start_conversation()
    var_0000 = get_lord_or_lady() --- Guess: Gets lord/lady title
    save_answers() --- Guess: Saves current answers
    var_0001 = true
    var_0002 = {"再看看", "肉乾", "蜂蜜酒", "鮮魚", "麥酒", "葡萄酒"}
    var_0003 = {0, 377, 616, 377, 616, 616}
    var_0004 = {-359, 15, 0, 12, 3, 5}
    var_0005 = {0, 12, 5, 5, 2, 1}
    var_0006 = ""
    var_0007 = 0
    var_0008 = {"", " 每十份", " 每瓶", " 每一份", " 每瓶", " 每瓶"}
    var_0009 = {0, 10, 1, 1, 1, 1}
    add_dialogue("「想來點什麼吃喝解乏？」")
    while var_0001 do
        var_000A = utility_select_option_index_1036(var_0002) --- Guess: Selects item
        if var_000A == 1 then
            add_dialogue("「好的。」")
            var_0001 = false
        else
            var_000B = utility_shop_1051(var_0008[var_000A], var_0005[var_000A], var_0007, var_0002[var_000A], var_0006) --- Guess: Formats price
            var_000C = 0
            add_dialogue("\"" .. var_000B .. " 你還有興趣買嗎？」")
            var_000D = ask_yes_no() --- Guess: Gets player choice
            if var_000D then
                if var_0003[var_000A] == 377 then
                    var_000B = "你想要幾 "
                    if var_0009[var_000A] > 1 then
                        var_000B = var_000B .. "包 "
                    end
                    var_000B = var_000B .. "呢？"
                    add_dialogue("\"" .. var_000B .. "\"")
                    var_000C = utility_shop_1016(true, 1, 20, var_0005[var_000A], var_0009[var_000A], var_0004[var_000A], var_0003[var_000A]) --- Guess: Processes bulk purchase
                else
                    var_000C = utility_shop_1016(true, 1, 0, var_0005[var_000A], var_0009[var_000A], var_0004[var_000A], var_0003[var_000A]) --- Guess: Processes single purchase
                end
                if var_000C == 1 then
                    add_dialogue("「它歸你了！」")
                elseif var_000C == 2 then
                    add_dialogue("「你根本拿不動那麼多東西！」")
                elseif var_000C == 3 then
                    add_dialogue("「你的金幣不夠， " .. var_0000 .. ".\"")
                end
                add_dialogue("「還想要點別的嗎？」")
                var_0001 = ask_yes_no() --- Guess: Continues transaction
            end
        end
    end
    restore_answers() --- Guess: Restores saved answers
end