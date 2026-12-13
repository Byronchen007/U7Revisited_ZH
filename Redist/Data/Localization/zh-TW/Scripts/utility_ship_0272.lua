--- Best guess: Handles party member dialogue after the Avatar's recovery, discussing Fellowship members and celebrating survival.
function utility_ship_0272(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A

    start_conversation()
    fade_palette(1, 1, 36) --- Guess: Sets game state
    var_0000 = find_nearby(4, 35, 359, objectref) --- Guess: Sets NPC location
    -- Guess: sloop checks party members' state and schedule
    local npc_ids = {1, 2, 3, 0}
    for i = 1, 4 do
        var_0003 = npc_ids[i]
        if get_alignment(var_0003) == 0 and get_schedule_type(var_0003) == 0 then
            -- Placeholder for unknown opcode 2CH
        end
    end
    var_0004 = get_lord_or_lady()
    var_0005 = get_player_name() --- Guess: Gets player info
    var_0006 = npc_id_in_party(167)
    var_0007 = npc_id_in_party(168)
    var_0008 = npc_id_in_party(1)
    if get_item_flag(1, 1) then
        var_0008 = 0
    end
    var_0009 = npc_id_in_party(3)
    if get_item_flag(1, 3) then
        var_0009 = 0
    end
    var_000A = npc_id_in_party(4)
    if get_item_flag(1, 4) then
        var_000A = 0
    end
    if var_0006 then
        switch_talk_to(167)
        npc_healer_rescue_shelter_0981() --- Guess: Displays NPC dialogue
        hide_npc(167)
    elseif var_0007 then
        switch_talk_to(168)
        npc_healer_rescue_shelter_0981() --- Guess: Displays NPC dialogue
        hide_npc(168)
    end
    if var_0008 then
        switch_talk_to(1)
        add_dialogue("「摯友啊，見你依然安在令我欣喜萬分。先前以為你已然殞命，令我痛徹心扉。」")
        add_dialogue("「方才激戰正酣時我失去了你的蹤影。能見你平安無事真是太好了。」")
        add_dialogue("「倘若你覺得身體已無大礙，那我們便繼續踏上征途吧。」")
        hide_npc(1)
    end
    if var_0009 then
        switch_talk_to(3)
        add_dialogue("「你的康復簡直是個奇蹟！若是這個世界失去了聖者，那將會是一場沉重的打擊。」")
        add_dialogue("「當大家終於尋獲你時，你的身軀正被兩名身著兜帽的友誼會成員駕著馬車送往此處。」")
        add_dialogue("「你經歷了一場可怕的劫難，又長途跋涉至此。或許你該好好歇息……」")
        hide_npc(3)
    end
    if var_000A then
        switch_talk_to(4)
        add_dialogue("「一路將你載來此地的友誼會成員，整趟路程竟未曾說過半句話。」")
        add_dialogue("「不過把你帶到這裡看來確實是做對了，因為你已成功獲救甦醒！」")
        add_dialogue("「大夥兒一塊舉杯慶賀吧！只要你一聲令下，我們隨時都能啟程出發。」")
        hide_npc(4)
    end
    set_flag(26, true)
    set_flag(42, false)
    clear_item_flag(1, 356) --- Guess: Sets quest flag
    set_schedule_type(31, 356) --- Guess: Sets object behavior
end