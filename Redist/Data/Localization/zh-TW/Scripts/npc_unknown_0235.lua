--- Dustin (NPC 235) — actor in the Trinsic Passion Play; redirects talk to Paul.
function npc_unknown_0235(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid == 1 then
        start_conversation()
        switch_talk_to(235)
        add_dialogue("你看見一位身材矮壯、年約四十中後段的男演員。他正專心背誦受難劇的台詞，此刻無法與你交談。或許你該去問問 Paul。")
        return
    elseif eventid == 0 then
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(get_npc_name(235))
        if var_0001 == 29 then
            var_0002 = random2(4, 1)
            if var_0002 == 1 then
                var_0003 = "「快來看受難劇！」"
            elseif var_0002 == 2 then
                var_0003 = "「友誼會隆重呈獻……」"
            elseif var_0002 == 3 then
                var_0003 = "「快來欣賞受難劇！」"
            elseif var_0002 == 4 then
                var_0003 = "「我們定會讓你大飽眼福！」"
            end
            bark(235, var_0003)
        else
            utility_npc_random_bark_1070(235)
        end
    end
end
