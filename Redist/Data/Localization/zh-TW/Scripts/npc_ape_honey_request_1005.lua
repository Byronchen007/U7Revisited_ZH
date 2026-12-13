--- Best guess: Manages a dialogue with an ape-like creature requesting honey, offering a reward and setting a flag if honey is given, identical to func_08DE, func_08DF, func_08E0, and func_08EE except for NPC ID.
function npc_ape_honey_request_1005()
    start_conversation()
    local var_0000, var_0001

    switch_talk_to(100)
    add_dialogue("這隻類猿生物緩慢而謹慎地向你走來。牠嗅聞了片刻，隨即指向你身上帶著的蜂蜜。")
    while true do
        add_answer({"走開！", "想要蜂蜜嗎？"})
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        local lower = string.lower(answer)
        if lower == "想要蜂蜜嗎？" then
            add_dialogue("「蜂蜜會由你交給我嗎？」")
            var_0000 = ask_yes_no()
            if var_0000 then
                var_0001 = remove_party_items(true, 359, 359, 772, 1)
                add_dialogue("「你受到了感謝。」")
                utility_set_party_quest_prop8_1041(10)
                set_flag(340, true)
            else
                add_dialogue("「『再見』被對你說了。」")
                return
            end
            remove_answer({"走開！", "想要蜂蜜嗎？"})
        elseif lower == "走開！" then
            add_dialogue("牠照做了。")
            return
        end
    end
    return
end