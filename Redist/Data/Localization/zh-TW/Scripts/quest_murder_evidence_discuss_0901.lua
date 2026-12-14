--- Best guess: Handles evidence discussion in the murder investigation, setting flags for progress.
function quest_murder_evidence_discuss_0901()
    local var_0000, var_0001, var_0002

    start_conversation()
    if get_dialogue_choice() then --- Guess: Gets dialogue choice
        add_dialogue("「你發現了什麼？」")
        clear_answers() --- Guess: Clears conversation answers
        var_0000 = {"一具屍體", "一個水桶", "什麼都沒有"}
        if not get_flag(60) then
            table.insert(var_0000, "一把鑰匙")
        end
        var_0001 = show_dialogue_options(var_0000) --- Guess: Shows dialogue options
        if var_0001 == "一把鑰匙" or var_0001 == "a key" then
            add_dialogue("「嗯，一把鑰匙。或許你可以拿去問問 Christopher 的兒子……」")
            set_flag(72, true)
        elseif var_0001 == "一具屍體" then
            add_dialogue("「那我當然知道！我是問你『還』發現了什麼？……」")
            set_flag(90, true)
            return
        elseif var_0001 == "一個水桶" then
            add_dialogue("「沒錯，那裡面顯然裝滿了可憐的 Christopher 自己的鮮血……」")
            set_flag(90, true)
            return
        elseif var_0001 == "什麼都沒有" or var_0001 == "再看看" then
            add_dialogue("「你該再去仔細瞧瞧，『聖者』！」")
            set_flag(90, true)
            return
        end
    else
        add_dialogue("「那我建議你去裡面仔細搜查一番，再來找我談。」")
        set_flag(90, true)
        return
    end
end