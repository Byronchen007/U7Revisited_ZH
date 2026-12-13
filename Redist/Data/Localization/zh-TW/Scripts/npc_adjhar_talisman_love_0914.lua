--- Best guess: Manages post-quest dialogue with Adjhar, offering the Talisman of Love.
function npc_adjhar_talisman_love_0914(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    switch_talk_to(288) --- Guess: Initiates dialogue
    add_dialogue("「Adjhar 似乎已恢復成傳統魔像護衛的戒備姿態⋯⋯」")
    add_answer({"告辭", "職業", "姓名"}) --- Guess: Adds dialogue options
    var_0000 = false
    while true do
        if compare_answer("name", 1) then
            add_dialogue("「想必你如今已經知道，我的創造者為我取名為 Adjhar。」")
            remove_answer("姓名") --- Guess: Removes dialogue option
        elseif compare_answer("job", 1) then
            add_dialogue("「我是受造來守護三大原則神殿的眾多護衛之一⋯⋯」")
            remove_answer("職業") --- Guess: Removes dialogue option
            add_answer("護符") --- Guess: Adds dialogue option
        elseif compare_answer("Talisman", 1) then
            add_dialogue("「你想要這枚仁愛護符嗎？」")
            remove_answer("護符") --- Guess: Removes dialogue option
            if get_dialogue_choice() then --- Guess: Gets dialogue choice
                add_dialogue("「我被安置在此守護神殿，防止任何人輕易取得這枚護符⋯⋯」")
                var_0000 = set_object_shape(955, objectref) --- Guess: Sets item type
                set_object_frame(10, var_0000) --- Guess: Sets item frame
                var_0001 = add_object_to_party(get_object_owner(356)) --- Guess: Adds item to party
                if var_0001 then
                    add_dialogue("「他將護符置於你的掌心之中⋯⋯」")
                    set_flag(808, true)
                    break
                else
                    add_dialogue("「抱歉，但你必須減輕身上的負重，方能領受這三大至高祝福之一。」")
                end
            else
                add_dialogue("「你確實配得上如此聖物⋯⋯」")
            end
        elseif compare_answer("bye", 1) then
            add_dialogue("「就此別過。」")
            if not get_flag(808) then
                add_dialogue("「聖者，請銘記仁愛神殿的智慧。」")
            end
            return
        end
    end
    if get_flag(808) and not get_flag(807) then
        utility_event_0505(7, var_0000) --- External call to unknown function
        return
    end
end