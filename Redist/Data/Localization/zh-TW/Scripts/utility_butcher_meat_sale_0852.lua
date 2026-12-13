--- Best guess: Manages a meat-selling transaction with a butcher, checking inventory and gold, part of the game's economy system.
function utility_butcher_meat_sale_0852()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    start_conversation()
    var_0000 = get_lord_or_lady() --- Guess: Gets lord/lady title
    add_dialogue("「你想出售幾份？」")
    var_0001 = ask_number(0, 1, 10, 0) --- Guess: Prompts for number of portions
    if var_0001 == 0 then
        add_dialogue("「哎呀，我們確實很需要肉類。好吧，也許下次再說。」")
    else
        var_0002 = check_object_ownership(8, -359, 377, -357) --- Guess: Checks meat in inventory
        if var_0002 < var_0001 then
            add_dialogue("「你身上根本沒有這東西，怎麼賣給我！真是的……！」")
            -- TODO goto start --- Guess: Restarts transaction
        end
        add_dialogue("「太好了！這筆交易我收下了， " .. var_0000 .. "。這是給你的金幣。」")
        var_0003 = var_0001 * 5 --- Guess: Calculates gold (5 per portion)
        var_0004 = add_object_to_inventory(-359, -359, 644, var_0003) --- Guess: Adds gold to inventory
        if not var_0004 then
            add_dialogue("「哎呀，你實在拿不動這麼多金幣！或許你可以先放下些別的東西再回來。」")
        else
            var_0005 = remove_object_from_inventory(8, -359, 377, var_0001) --- Guess: Removes meat from inventory
        end
    end
end