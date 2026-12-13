--- Best guess: Handles an interaction with an Emp requesting honey, with dialogue and inventory checks, tying into a quest or environmental interaction.
function npc_emp_honey_request_0892()
    local var_0000, var_0001

    start_conversation()
    switch_talk_to(283) --- Guess: Switches to Emp
    if not get_flag(340) then
        add_dialogue("「那隻猿猴般的生物緩慢而謹慎地走向你。牠嗅聞了片刻，隨即指向你身上帶著的蜂蜜。」")
    end
    add_answer({"走開！", "想要蜂蜜嗎？"}) --- Guess: Adds dialogue options
    while true do
        var_0000 = get_answer() --- Guess: Gets conversation answer
        if var_0000 == "想要蜂蜜嗎？" then
            add_dialogue("「蜂蜜將被你交給我嗎？」")
            var_0000 = get_dialogue_choice() --- Guess: Gets player choice
            if var_0000 then
                var_0001 = remove_object_from_inventory(-359, -359, 772, 1) --- Guess: Removes honey from inventory
                add_dialogue("「向你致上謝意。」")
                if not get_flag(340) then
                    set_quest_property(10) --- Guess: Sets quest property
                    set_flag(340, true)
                end
            else
                if not get_flag(340) then
                    add_dialogue("森靈顯得十分失望。」")
                else
                    add_dialogue("「『再見』已對你道出。」")
                    abort() --- Guess: Aborts script
                end
            end
        elseif var_0000 == "走開！" then
            add_dialogue("「確實如此。」")
            abort() --- Guess: Aborts script
        end
        remove_answer({"走開！", "想要蜂蜜嗎？"}) --- Guess: Removes dialogue options
        add_answer({"走開！", "想要蜂蜜嗎？"}) --- Guess: Re-adds dialogue options
    end
end