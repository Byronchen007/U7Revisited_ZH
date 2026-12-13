--- Best guess: Manages a scripted Fellowship sermon by a winged gargoyle, promoting their philosophy, with NPC interactions and party member reactions.
function utility_ship_0974()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    var_0000 = npc_id_in_party(184)
    var_0001 = npc_id_in_party(188)
    var_0002 = npc_id_in_party(186)
    var_0003 = npc_id_in_party(2)
    var_0004 = get_player_name()
    add_dialogue("那名有翼石像鬼開始了他的佈道。")
    if not var_0000 then
        add_dialogue("你看見那名石像鬼書記正躲在角落裡做筆記。")
    end
    add_dialogue("「今晚要談論為何友誼會對各位的生命如此重要。應當明白我們每個人都是為了尋求圓滿而加入友誼會，因為我們曾懷抱夢想與渴望。」")
    if not var_0002 then
        switch_talk_to(186)
        add_dialogue("「所言甚是。」")
        hide_npc(186)
        switch_talk_to(185)
    end
    add_dialogue("「應當明白那些未加入的人早已放棄了夢想。只見他們向平庸的生活妥協，只為換取安穩。」")
    if not var_0003 then
        switch_talk_to(2)
        add_dialogue("「這真是無聊透頂。我們去找點吃的吧——我餓了！」")
        hide_npc(2)
        switch_talk_to(185)
    end
    add_dialogue("「只見他們開始產生不切實際的念頭，漸漸偏離正軌，背離了追尋真理的道路，與現實脫節。」他嘆了口氣。「終究在所作所為中迎來失敗，而非成功。」")
    if not var_0001 then
        switch_talk_to(188)
        add_dialogue("「實乃悲哀。」")
        hide_npc(188)
        switch_talk_to(185)
    end
    add_dialogue("「應當明白，」他微笑道，「在座的每一位成員都已經歷了這場面向真實世界的覺醒，並在會中尋得了通往目標的明確道路！」~~在座的成員們全都起身齊聲高呼。")
    var_0005 = npc_id_in_party(1)
    if not var_0005 then
        switch_talk_to(1)
        add_dialogue("「我們該動身離開了， " .. var_0004 .. ".\"")
        hide_npc(1)
    end
    return
end