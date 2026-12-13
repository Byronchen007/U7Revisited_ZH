--- Best guess: Manages The Fellowship induction ceremony, including speeches, member testimonials, and a final test, with opportunities for the player to abort.
function utility_ship_0847()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013

    switch_talk_to(26)
    var_0000 = get_player_name()
    var_0001 = get_lord_or_lady()
    add_dialogue("儀式隨即展開，Batlin 站在齊聚於 Britain 的友誼會眾成員面前，開始了他的佈道。「諸位朋友，我當初創立友誼會，是為了協助不列顛尼亞與其子民為未來做好準備。今日，象徵著這片土地過去最偉大的存在之一來到此地，即將加入我們的友誼會。這是個偉大的日子，因為當我們的過去與現在交織在一起時，我們將向全不列顛尼亞傳遞一道響徹四方的訊息。不久之後，所有子民都將為了團結而共同奮鬥。」在場眾人爆發出一陣熱烈的歡呼。「當人們聽聞聖者已成為友誼會的一員時，那些起初對我們心存疑慮之人，終將看清我們所堅守的真理。屆時，我們便能迎來全不列顛尼亞都配得上豐厚回報的那一天。」")
    var_0002 = utility_npc_in_party_no_status_1015(1)
    if var_0002 then
        switch_talk_to(1)
        add_dialogue("Iolo 低聲對你說道：「你真的確定， " .. var_0000 .. "，你要加入這群人嗎？」")
        var_0003 = ask_yes_no()
        if var_0003 then
            add_dialogue("「我真不確定你究竟是勇氣可嘉，還是單純愚蠢。」")
        else
            add_dialogue("「聽你說並不確定，真是令我鬆了一口氣！容我提醒你，現在拒絕他們的邀約還為時未晚！我們快點離開這裡吧！」")
            abort()
        end
    end
    switch_talk_to(26)
    add_dialogue("「現在正是我們的成員分享見證的時刻，談談他們如何將內在力量三原則運用於日常生活之中。誰要第一個發言？」")
    var_0004 = utility_npc_in_party_no_status_1015(53)
    if var_0004 then
        switch_talk_to(53)
        add_dialogue("「友誼會教會了我如何包容他人的缺點。」Gaye 說道。")
    end
    var_0005 = utility_npc_in_party_no_status_1015(41)
    if var_0005 then
        switch_talk_to(41)
        add_dialogue("「在加入友誼會之前，我對生活早已失去了一切熱情。」Candice 說道。")
        switch_talk_to(26)
        add_dialogue("「感謝妳的分享，Candice。」")
    end
    var_0006 = utility_npc_in_party_no_status_1015(43)
    if var_0006 then
        switch_talk_to(43)
        add_dialogue("「友誼會幫助我對待他人更加坦誠。」Patterson 說道。")
    end
    var_0007 = utility_npc_in_party_no_status_1015(45)
    if var_0007 then
        switch_talk_to(45)
        add_dialogue("「友誼會教會了我別讓別人對自己頤指氣使。」Figg 說道。")
    end
    var_0008 = utility_npc_in_party_no_status_1015(55)
    if var_0008 then
        switch_talk_to(55)
        add_dialogue("「內在力量三原則幫助我精進技藝，打造出更精良的武器。」Grayson 說道。")
    end
    var_0009 = utility_npc_in_party_no_status_1015(58)
    if var_0009 then
        switch_talk_to(58)
        add_dialogue("「友誼會讓我重回富足興盛的正軌。」Gordon 說道。")
        switch_talk_to(26)
        add_dialogue("「正是如此！感謝你的分享，兄弟！」")
    end
    var_000A = utility_npc_in_party_no_status_1015(59)
    if var_000A then
        switch_talk_to(59)
        add_dialogue("「友誼會教會了我不再畏懼成功。」Sean 說道。")
    end
    var_000B = utility_npc_in_party_no_status_1015(63)
    if var_000B then
        switch_talk_to(63)
        add_dialogue("「友誼會賦予了我生命全新的意義。光是在今天，我就又招募了兩位準成員！」Millie 說道。")
    end
    var_000C = utility_npc_in_party_no_status_1015(34)
    if var_000C then
        switch_talk_to(34)
        add_dialogue("「友誼會讓我認清了階級制度的罪惡。」Nanna 說道。")
    end
    var_0002 = utility_npc_in_party_no_status_1015(1)
    var_000D = utility_npc_in_party_no_status_1015(3)
    if var_000D and var_0002 then
        switch_talk_to(1)
        add_dialogue("你注意到 Iolo 正在對 Shamino 低聲說道：「我不認為 " .. var_0000 .. " 真的明白這件事的嚴重性。 " .. var_0001 .. " 根本勸不動。或許該換你去試試看了。」")
        switch_talk_to(3)
        add_dialogue("「好吧，我來試試。」他輕輕推了你一下，低聲說道：「或許我們該趁早離開這裡， " .. var_0001 .. "，免得我們之中有人做出日後追悔莫及的事？我們趕緊離開這地方，好嗎？」")
        var_000E = ask_yes_no()
        if var_000E then
            add_dialogue("「很高興你贊同我的看法。只要你準備好了，我們隨時都可以離開。」")
            abort()
        else
            add_dialogue("「那我猜已經太遲了，因為我早就後悔來到這裡了。」")
        end
    end
    switch_talk_to(26)
    add_dialogue("「現在，正是歡迎友誼會最新成員入席的時刻。」Batlin 向你招手，示意你走上講台與他並肩。")
    add_dialogue("他將美酒倒入一只水晶高腳杯中，淺啜了一口。")
    add_dialogue("水晶杯在廳堂中依序傳遞，每位成員都各自啜飲了一口。最後，杯子傳到了你的手中。你感受到屋內所有人的目光都聚焦在自己身上，不禁沉思地凝視著杯中之酒。")
    if var_000D then
        var_000F = utility_npc_in_party_no_status_1015(4)
        var_0010 = is_player_female()
        var_0011 = var_0010 and "她" or "他"
        if var_000F then
            switch_talk_to(3)
            add_dialogue("你聽見站在你身後的 Shamino 焦急地對 Dupre 低聲說道：「Dupre，我們始終沒能讓聖者看清 " .. var_0011 .. " 此舉必定是個大錯。你是我們最後的希望了。」")
            switch_talk_to(4)
            add_dialogue("你感覺到有人輕拍你的肩膀，轉頭一看，只見 Dupre 湊在你耳邊低語：「我知道有個比這裡好上百倍的喝酒去處。不知你願不願意跟同伴們一起去那兒喝一杯？」")
            var_0012 = ask_yes_no()
            if var_0012 then
                add_dialogue("「那我們走吧。立刻動身！」")
                abort()
            else
                add_dialogue("「那但願這場遊戲能讓你感到愉快，因為它可是讓你的同伴們憂心忡忡啊。」")
            end
        end
    end
    switch_talk_to(26)
    add_dialogue("「如今只剩下最後一項對友誼會忠誠度的考驗了。我想你現在應該已經讀過《友誼會之書》了吧。我必須問你兩個問題，答案皆可於書中尋得。」Batlin 謙遜地微笑道。「我正是該書的作者，你知道嗎？算了，無妨。我們開始吧。」")
    mech_britannian_lore_quiz_0850()
    if not get_flag(56) then
        add_dialogue("「好極了，聖者！」")
        add_dialogue("你強壓下內心那一絲猶豫的顫動，端起高腳杯深飲了一大口。Batlin 邁步上前對你說道：「願這則消息傳遍四海八方——我們最新加入的成員，正是大名鼎鼎的聖者！」")
        add_dialogue("在場其他的友誼會成員歡欣鼓舞地齊聲喝采。")
        var_0013 = add_party_items(false, 1, -359, 955, 1)
        set_flag(145, true)
        set_flag(6, true)
        utility_set_party_quest_prop8_1041(500)
        if var_0013 then
            add_dialogue("「請容我為你獻上友誼會徽章。」Batlin 將徽章交給了你。「請務必——時刻佩戴這枚徽章，因為它將向所有看見的人宣示，你正與友誼會同行。現在就將它佩掛在頸間吧！對了，還有……歡迎加入友誼會，聖者。」")
            set_flag(144, true)
        else
            add_dialogue("「你的負重過重，無法收下友誼會徽章。你必須先減輕身上的負荷。」")
        end
        abort()
    else
        add_dialogue("「我親愛的聖者。你必須明白，在我正式引薦你入會之前，你必須對友誼會的一切瞭若指掌。請仔細研讀你的《友誼會之書》，然後再來找我吧。」")
        add_dialogue("你的思緒似乎混亂不清。就算你聽不懂任何人所說的話，我也不會感到意外。")
        abort()
    end
end