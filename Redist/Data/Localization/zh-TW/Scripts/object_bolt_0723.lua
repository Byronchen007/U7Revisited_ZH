--- Best guess: Manages an NPC (ID -1) advertising Iolo's crossbow bolts, hiding after dialogue, likely a promotional easter egg.
function object_bolt_0723(eventid, objectref)
    local var_0000

    if eventid == 1 then
        -- call [0000] (0908H, unmapped)
        var_0000 = get_player_name()
        if not npc_id_in_party(1) then
            switch_talk_to(1)
            start_conversation()
            add_dialogue("\"" .. var_0000 .. " 你有注意到這些弩箭上獨特的 Iolo 商標嗎？它們是專為正宗 IOLO 十字弓發揮最大威力而設計的，在 Yew 附近就能買到。」")
            hide_npc(1)
        end
    end
    return
end