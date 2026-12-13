--- Best guess: Handles Fellowship ambush dialogue, with NPCs (Hook, Forskis, Abraham, Elizabeth) sentencing the Avatar to death, initiating combat.
function utility_ship_0264(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if eventid == 3 then
        utility_npc_speech_check_1089(13) --- Guess: Triggers event
        var_0000 = is_player_female()
        switch_talk_to(26)
        add_dialogue("「聖者！給我站住！你摧毀黑月之門的企圖絕不可能得逞！你瘋了嗎！？守護者遠比你強大得多！他會像捏死蟲子一樣把你碾碎！不列顛尼亞的命運如今已屬於他與友誼會！守護者才是這片土地真正的統治者！向他屈膝吧，聖者，或許他還會在身旁給你留個位子。現在就向他跪下！」")
        hide_npc(26)
        switch_talk_to(273)
        if var_0000 then
            var_0001 = "她"
            var_0002 = "她"
            var_0003 = "她"
        else
            var_0001 = "他"
            var_0002 = "他的"
            var_0003 = "他"
        end
        add_dialogue("Hook 指著你。")
        add_dialogue("「我說——殺了聖者！ " .. var_0001 .. " 很危險！割斷 " .. var_0002 .. " 的喉嚨！我說我們現在就動手！」")
        hide_npc(273)
        switch_talk_to(274)
        add_dialogue("Forskis 大吼道：「殺！殺！」")
        hide_npc(274)
        switch_talk_to(275)
        add_dialogue("Abraham 咆哮道：「拿去當魚餌吧，就是 " .. var_0003 .. "!\"")
        hide_npc(275)
        switch_talk_to(276)
        add_dialogue("「聖者去死吧！守護者萬歲！」Elizabeth 尖叫道。")
        hide_npc(276)
        switch_talk_to(26)
        add_dialogue("「就這麼辦！友誼會在此判處聖者即刻處死！殺了 " .. var_0003 .. " 就是現在！」")
        hide_npc(26)
        var_0004 = {881, 882, 805, 506, 403}
        -- Guess: sloop iterates over NPCs to set location
        for i = 1, 5 do
            var_0007 = var_0004[i]
            var_0008 = find_nearby(0, 30, var_0007, objectref) --- Guess: Sets NPC location
        end
        -- Guess: sloop iterates over NPCs to set behavior
        for i = 1, 5 do
            var_000B = var_0004[i]
            set_schedule_type(0, var_000B) --- Guess: Sets object behavior
        end
        utility_set_party_quest_prop8_1041(10000) --- Guess: Triggers quest event
    end
end