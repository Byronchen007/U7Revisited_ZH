--- Best guess: Manages a merchant transaction, allowing the player to buy items with quantity and weight checks, using dialogue for negotiation.
function utility_merchant_transaction_0890()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    start_conversation()
    save_answers() --- Guess: Saves current answers
    var_0000 = true
    var_0001 = {"再看看", "火把", "油瓶", "背包", "布袋", "鏟子", "鋤頭", "火藥桶", "十字鎬", "睡袋"}
    var_0002 = {0, 595, 782, 801, 802, 625, 626, 704, 624, 583}
    var_0003 = {0, 3, 48, 10, 3, 10, 10, 30, 12, 16}
    var_0004 = {"", "a ", "", "a ", "a ", "a ", "a ", "a ", "a ", "a "}
    var_0005 = 0
    var_0006 = {"", "", " 買一打", "", "", "", "", "", "", ""}
    var_0007 = -359
    var_0008 = {0, 1, 12, 1, 1, 1, 1, 1, 1, 1}
    add_dialogue("「有什麼能賣給你的嗎？」")
    while var_0000 do
        var_0009 = utility_select_option_index_1036(var_0001) --- External call to select item
        if var_0009 == 1 then
            add_dialogue("「很好。」")
            var_0000 = false
        else
            var_000A = utility_shop_1051(var_0006[var_0009], var_0003[var_0009], var_0005, var_0001[var_0009], var_0004[var_0009]) --- External call to format price
            var_000B = 0
            add_dialogue("「" .. var_000A .. "。這價錢可以接受嗎？」")
            var_000C = ask_yes_no()
            if var_000C then
                if var_0002[var_0009] == 595 or var_0002[var_0009] == 782 then
                    add_dialogue(var_0002[var_0009] == 782 and "「你想要幾打呢？」" or "「你想要多少？」")
                    var_000B = utility_shop_1016(true, 1, 20, var_0003[var_0009], var_0008[var_0009], var_0007, var_0002[var_0009]) --- External call to process purchase
                else
                    var_000B = utility_shop_1016(false, 1, 0, var_0003[var_0009], var_0008[var_0009], var_0007, var_0002[var_0009]) --- External call to process purchase
                end
            end
            if var_000B == 1 then
                add_dialogue("「很好！」")
            elseif var_000B == 2 then
                add_dialogue("「抱歉，你根本背不動那麼重的東西！」")
            elseif var_000B == 3 then
                add_dialogue("你沒有足夠的金幣買那個。」他搖搖頭說道。~~「手頭抓太多鳥，反而不如一叢灌木值錢啊。」")
            end
            add_dialogue("「還想買點別的東西嗎？」")
            var_0000 = ask_yes_no()
        end
    end
    restore_answers() --- Guess: Restores saved answers
end