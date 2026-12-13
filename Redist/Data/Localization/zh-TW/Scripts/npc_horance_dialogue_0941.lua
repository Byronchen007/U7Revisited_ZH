--- Best guess: Manages Horance's dialogue in Skara Brae, guiding the player through a quest to destroy the Well of Souls, with flag-based progression and NPC interactions.
function npc_horance_dialogue_0941()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003

    switch_talk_to(141, 1)
    var_0000 = get_lord_or_lady()
    var_0001 = get_player_name()
    if not get_flag(429) then
        set_flag(429, true)
        add_dialogue("「萬分感謝汝， " .. var_0000 .. "。那道邪惡幽魂壓制吾之意志已久，久到吾甚至不確定自己是否還保有自主之心。汝為 Skara Brae、為吾、乃至為整個不列顛尼亞立下了大功，但想來這對如汝這般人物而言，不過是份內之事罷了。請受吾深深一謝。」他向汝深深一鞠躬。")
        if not get_flag(3) then
            add_dialogue("「然而眼下，吾恐世間依然暗潮洶湧。此座黑暗高塔之外，乙太正劇烈動盪紊亂。若非高牆之內尚存某種庇護之力，吾之心智恐怕早已遭其狂暴之力所摧殘。」")
        end
    else
        if get_flag(465) then
            var_0002 = "汝可曾重新考量吾之請求？"
        else
            var_0002 = ""
        end
        add_dialogue("「能再次見到汝真好， " .. var_0001 .. "." .. var_0002 .. "\"")
    end
    if get_flag(465) then
        var_0003 = "啊，吾明白了。無妨"
        npc_horance_response_0942(var_0003)
    end
    if not get_flag(428) then
        if not get_flag(465) then
            add_dialogue("「現在， " .. var_0000 .. "。吾有一事相求。這座高塔底部的靈魂之井囚禁著無數備受折磨的亡魂，並將 Skara Brae 的靈體束縛於這座島嶼之上。它必須被摧毀。」Horance 目不轉睛地凝視著汝。~~「吾唯盼汝能設法解救他們。」")
            add_dialogue("「如何，汝可願意？」他滿懷期盼地望著汝。")
            var_0003 = "吾明白。切莫畏懼"
            npc_horance_response_0942(var_0003)
        end
    end
    if not get_flag(430) then
        add_dialogue("Horance 沉思片刻，隨後說道：「一旦靈魂之井毀滅，其中的亡魂便會獲得釋放，在乙太之中漫無目的地漂泊一陣。吾曾深負 Rowena 夫人與她夫君，如今吾願彌補此過。懇請汝領她離開這處幽暗之地，使她與 Trent 重逢團聚。如此一來，待眾魂獲釋之時，他們夫妻便能相伴永隨。待汝完成此託，吾自會知曉，屆時吾等便可繼續著手摧毀那口井。」")
        set_flag(430, true)
    elseif not get_flag(422) then
        add_dialogue("「但請務必， " .. var_0000 .. "，吾懇求汝切莫遲疑。快帶 Rowena 去見 Trent！時日無多！快去與她交談並帶她去見夫君！井中的亡魂無時無刻不在承受煎熬，其中已有部分靈魂耗竭殆盡，如燭火般徹底熄滅消散於世。」他神情悲慟，彷彿身受同樣的苦楚。")
    elseif get_flag(408) then
        npc_horance_well_of_souls_0943()
    else
        add_dialogue("「甚好，如今吾等便可著手解放其餘的 Skara Brae 亡魂了。欲摧毀靈魂之井，唯賴一位幽魂無私的犧牲方能成事。生靈並不可行，皆因生者之靈魂仍繫於肉身之上。」~~「去鎮上尋訪一位願為全體 Skara Brae 獻身犧牲的幽魂吧。吾建議汝先去詢問 Forsythe 市長，於理於情，他皆應享有優先受詢之權。」在汝轉身離去之際，他若有所思地輕撫下顎。")
        set_flag(408, true)
    end
    return
end