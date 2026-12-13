--- Best guess: Manages an NPC (ID -2, likely Spark) commenting on needing a blacksmith, possibly for a quest-related item.
function object_caddellite_0728(eventid, objectref)
    if eventid == 1 then
        if not npc_id_in_party(2) then
            switch_talk_to(2)
            start_conversation()
            add_dialogue("「這件事得找個鐵匠才辦得到。我敢打賭我爸爸一定做得來……我是說，他以前一定行……如果他還活著的話……」")
            hide_npc(2)
        end
    end
    return
end