--- Best guess: Manages Meryl's brief actress dialogue, displaying random promotional messages for the Passion Play when examined (event 0) or a focused actress message when spoken to (event 1).
function npc_meryl_0234(eventid, objectref)
    local local0, local1, local2, local3

    if eventid == 1 then
        start_conversation()
        switch_talk_to(234)
        add_dialogue("你看見一位神情十分嚴肅的中年女演員。她正專注於她在受難劇中的角色，因此無法與你交談。或許你該去問問 Paul。")
        return
    elseif eventid == 0 then
        local0 = get_schedule(234)
        local1 = get_schedule_type(get_npc_name(234))
        local2 = random2(4, 1)
        if local1 == 29 then
            if local2 == 1 then
                local3 = "「快來看受難劇！」"
            elseif local2 == 2 then
                local3 = "「友誼會隆重呈獻……」"
            elseif local2 == 3 then
                local3 = "「快來欣賞受難劇！」"
            elseif local2 == 4 then
                local3 = "「我們定會讓你大飽眼福！」"
            end
            bark(234, local3)
        else
            utility_npc_random_bark_1070(234)
        end
    end
end
