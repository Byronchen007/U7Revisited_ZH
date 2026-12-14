--- Best guess: Manages dialogue with a Trinsic guard, requiring a password (Blackbird) to pass, with quest-related flag checks.
function npc_bob_0257(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid == 0 then
        abort()
    end
    var_0000 = get_schedule_type(get_npc_name(objectref))
    debug_print("This is Bob.")
    if eventid == 1 then
        start_conversation()
        switch_talk_to(259)
        add_answer({ "告辭", "職業", "姓名" })
        if get_flag(61) then
            add_answer("口令")
        end
        add_dialogue("你看見一名神情嚴肅的守衛，他對待職責「非常」認真。")
        while true do
            coroutine.yield()
            var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("「我的名字並不重要。」")
                remove_answer("姓名")
            elseif var_0002 == "職業" then
                add_dialogue(
                    "「我負責將惡徒與無賴阻絕於 Trinsic 之外，並登記所有離城之人。若要出城，你必須說出口令。」")
                add_answer("口令")
            elseif var_0002 == "口令" then
                var_0001 = { "「口令是什麼？」", "行個方便吧", "國王萬歲", "呃，我不知道" }
                if get_flag(61) then
                    table.insert(var_0001, "Blackbird")
                end
                var_0002 = ask_multiple_choice(var_0001)
                if var_0002 == "Blackbird" or var_0002 == "黑鳥" then
                    debug_print("Attempting to raise portcullis")
                    set_flag(61, true)
                    var_0003 = true
                    break
                else
                    add_dialogue(
                        "「你並不知道口令。抱歉，市長那裡可以告訴你正確的口令。」")
                    set_flag(66, true)
                end
            elseif var_0002 == "告辭" then
                break
            end
        end
        if var_0003 then
            add_dialogue("「很好，你可以過去了。」")
            clear_answers()
            door_portcullis_password_raise_0820()
        else
            add_dialogue("「再會。」")
            clear_answers()
        end
    end
end