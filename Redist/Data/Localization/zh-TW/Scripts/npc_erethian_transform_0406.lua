--- fn_0696: Erethian's transformation dialogue. Each pose list ends in usecode 1687, so the new form waits until the gestures finish.
function npc_erethian_transform_0406(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D

    -- Dialogue passes the NPC id alone. The pose list calls this again as
    -- usecode (event 2, world object). Schedules want the NPC id; the body wants the object.
    -- from_array is that second entry: 0154 has already closed its conversation.
    local from_array = objectref ~= nil
    local blush = false
    local npc_id
    if objectref == nil then
        npc_id = eventid
        if npc_id == 356 or npc_id == -356 then
            npc_id = 0
        elseif npc_id and npc_id < 0 and npc_id > -256 then
            npc_id = -npc_id
        end
        objectref = get_npc_name(npc_id) or npc_id
    else
        npc_id = get_npc_number(objectref)
        if not npc_id or npc_id < 0 then
            npc_id = objectref
        end
    end

    var_0000 = false
    var_0001 = false
    var_0002 = false
    var_0003 = false
    var_0004 = false
    var_0005 = false
    var_0006 = get_object_position(objectref)
    set_schedule_type(npc_id, 15)
    -- Flag 3 selects the successful gargoyle/dragon sequence; otherwise the
    -- damaged ether turns the same attempts into the rodent/cow sequence.
    -- Flags 811 and 812 advance each sequence across repeated questions.
    -- U7R currently checks the target tile, not the replacement shape's full footprint; exact original clearance may require engine support.
    if get_flag(3) then
        if not get_flag(811) then
            var_0007 = set_last_created(objectref)
            if not is_not_blocked(-359, 504, var_0006) then
                var_0004 = true
                var_0007 = update_last_created(var_0006)
            else
                var_0007 = update_last_created(var_0006)
                -- 087D marks the Avatar and plants shape 854 beside them before this casting.
                utility_frame_by_gender_0893()
                switch_talk_to(286, 1)
                add_dialogue("Erethian 對你的問題顯得有些惱怒，「對於敏銳到能摸出書頁上墨跡凸起的人來說，這算不上什麼阻礙。」")
                add_dialogue("你莫非以為我是個殘廢之人？須知在我多年探索之中，所歷經的險境足以讓連你這般人物都嚇得渾身發抖。」")
                add_dialogue("法師的雙眼開始微微發光。「我的魔法足以撕裂現實的經緯，並隨我心意重塑。」")
                add_dialogue("為證實此事，我便化作一名有翼的石像鬼貴族吧……」")
                add_dialogue("他的雙手比劃出你認得出的施法手勢，隨即輕聲念出咒語：")
                add_dialogue("「Rel An-Quas Ailem In Garge。」*")
                var_0000 = true
            end
        elseif not get_flag(812) then
            switch_talk_to(286, 3)
            add_dialogue("「就連巨龍的形體也難不倒我的法力。」Erethian 開始輕聲詠唱，隨後聲音漸趨激昂，高聲念道：")
            add_dialogue("「Rel An-Quas Ailem In BAL-ZEN！」*")
            var_0001 = true
        else
            switch_talk_to(286, 2)
            add_dialogue("巨龍沿著長吻凶狠地向下瞪視，你猜它原本是想盯著你。即使化身為如此強大的形態，Erethian 似乎依舊目盲，不過你感覺得出，他完全有能力照顧自己。")
            add_dialogue("「這場愚蠢的把戲該結束了，我還有緊要的研究要忙呢。」他吟誦起咒語：")
            add_dialogue("\"An Ort Rel\"!*")
            var_0005 = true
        end
    else
        switch_talk_to(286, 1)
        if not get_flag(811) then
            var_0007 = set_last_created(objectref)
            if not is_not_blocked(0, 500, var_0006) then
                var_0004 = true
                var_0007 = update_last_created(var_0006)
            else
                var_0007 = update_last_created(var_0006)
                -- 087D marks the Avatar and plants shape 854 beside them before this casting.
                utility_frame_by_gender_0893()
                add_dialogue("Erethian 對你的問題顯得有些惱怒，「對於敏銳到能摸出書頁上墨跡凸起的人來說，這算不上什麼阻礙。」")
                add_dialogue("你莫非以為我是個殘廢之人？須知在我多年探索之中，所歷經的險境足以讓連你這般人物都嚇得渾身發抖。」")
                add_dialogue("法師的雙眼開始微微發光。「我的魔法足以撕裂現實的經緯，並隨我心意重塑。」")
                add_dialogue("為證實此事，我便化作一名有翼的石像鬼貴族吧……」")
                add_dialogue("他的雙手比劃出你認得出的施法手勢，隨即輕聲念出咒語：")
                add_dialogue("「Rel An-Quas Ailem In Bet-Zen。」*")
                var_0002 = true
            end
        elseif not get_flag(812) then
            add_dialogue("經歷了變成鼠輩的體驗後，老法師看起來有些困惑。「那道法術以前向來靈驗，可偏偏遇上這該死的以太波動，我竟記不起正確的咒文了嗎？」")
            add_dialogue("無妨，我就化作巨龍之形來證明我的實力……」他開始輕聲詠唱，隨後聲音漸趨激昂，高聲念道：")
            add_dialogue("「Rel An-Quas Ailem In MOO！」*")
            var_0003 = true
        else
            add_dialogue("老法師顯得窘迫萬分，「這場愚蠢的把戲該結束了，我還有緊要的研究要忙呢。」他轉過身去，整張臉漲得通紅。*")
            blush = true
        end
    end
    if from_array then
        -- The original say blocks. Yield so these lines finish before the next list starts.
        start_conversation()
        end_conversation()
    end
    if blush then
        set_schedule_type(npc_id, 29)
        local avatar = get_npc_name(356)
        if avatar then
            clear_item_flag(avatar, 16)
        end
        var_0008 = get_conversation_target()
        var_0009 = add_containerobject_s(var_0008, {14, 17453, 7724})
        var_000A = add_containerobject_s(356, {1693, 8021, 12, 7719})
    end
    -- 1687 is fn_0697. It is first in the table so it runs after the poses and the 7719 pause.
    if var_0000 then
        var_000B = add_containerobject_s(objectref, {1687, 8021, 3, 17447, 8045, 1, 17447, 8044, 1, 17447, 8033, 1, 17447, 8047, 1, 17447, 8048, 1, 7975, 4, 7769})
    end
    if var_0001 then
        var_0000 = find_nearest(objectref, 274, 1)
        if var_0000 then
            var_000C = add_containerobject_s(var_0000, {1687, 8021, 2, 17447, 8045, 3, 17447, 8044, 6, 7719})
        end
    end
    if var_0002 then
        var_000B = add_containerobject_s(objectref, {1687, 8021, 3, 17447, 8045, 1, 17447, 8044, 1, 17447, 8048, 1, 17447, 8047, 1, 7975, 4, 7769})
    end
    if var_0003 then
        var_000B = add_containerobject_s(objectref, {1687, 8021, 1, 17447, 8047, 1, 17447, 8048, 1, 17447, 8044, 3, 17447, 8045, 1, 17447, 8044, 1, 7975, 4, 7769})
    end
    if var_0005 then
        var_0001 = find_nearest(objectref, 504, 1)
        if var_0001 then
            var_000D = add_containerobject_s(var_0001, {1687, 8021, 1, 17447, 8042, 2, 17447, 8041, 1, 17447, 8040, 1, 17447, 8042, 2, 17447, 8040, 3, 7719})
        end
    end
    if var_0004 then
        -- A blocked replacement footprint produces the confined-quarters
        -- response instead of creating any temporary transformation object.
        switch_talk_to(286, 1)
        if not get_flag(810) then
            add_dialogue("老法師似乎欲言又止，停頓了一下才說：「若非此處空間過於狹窄，我定要讓你瞧瞧，雙目失明絕不妨礙我的本事。」這樁殘疾對這位法師而言似乎是個忌諱的話題。*")
        else
            add_dialogue("「難道你沒有更正經的事可做，非要來煩一個老人家嗎？！」他似乎對這番對話相當不悅。*")
        end
        -- Local 5 is still false. The original passes that value, so this hits NPC 0.
        set_schedule_type(var_0005, 29)
        set_flag(810, true)
    end
end
