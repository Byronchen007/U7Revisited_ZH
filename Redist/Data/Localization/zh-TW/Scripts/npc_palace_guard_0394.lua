--- Best guess: Manages a palace guard's dialogue, providing minimal responses about name and job, with random movement commands when idle, emphasizing authority.
function npc_palace_guard_0394(eventid, objectref)
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003

    var_0000 = get_schedule_type(get_npc_name(394))
    if eventid == 1 then
        switch_talk_to(258)
        add_answer({"告辭", "職業", "姓名"})
        add_dialogue("你看見一位看似強悍、且對自己職責——極為——認真的王宮守衛。")
        while true do
            local answer = get_answer()
            if type(answer) ~= "string" then
                answer = get_answer()
            end
            if type(answer) ~= "string" then
                break
            end
            local response = string.lower(answer)
            if response == "姓名" then
                add_dialogue("「我是名守衛。」")
                remove_answer("姓名")
            elseif response == "職業" then
                add_dialogue("那男子像看無知之徒般瞪著你。「我是王宮守衛，蠢貨。你該去忙你自己的事了。」")
            elseif response == "告辭" then
                break
            end
        end
        add_dialogue("「再會。」")
    elseif eventid == 0 then
        var_0001 = get_schedule_type(get_npc_name(394))
        if var_0001 == 29 then
            var_0002 = math.random(1, 4)
            if var_0002 == 1 then
                var_0003 = "「快往前走！」"
            elseif var_0002 == 2 then
                var_0003 = "「退到一旁！」"
            elseif var_0002 == 3 then
                var_0003 = "「去忙你自己的事！」"
            elseif var_0002 == 4 then
                var_0003 = "「別停下來，繼續走！」"
            end
            item_say(var_0003, 394)
        end
    end
    return
end