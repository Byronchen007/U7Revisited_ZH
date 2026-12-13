--- Best guess: Manages Sir Pendaran's dialogue in Serpent's Hold, a knight who defaced Lord British's statue due to disillusionment with Britannia's government.
function npc_sir_pendaran_0193(eventid, objectref)
    local var_0000, var_0001

    if eventid == 1 then
        switch_talk_to(193)
        var_0000 = get_lord_or_lady()
        var_0001 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(606) and not get_flag(630) then
            add_answer("雕像")
        end
        if not get_flag(618) then
            add_dialogue("迎接你的，是這名男子臉上嚴肅冷峻的神情。")
            set_flag(618, true)
        else
            add_dialogue("「^\" .. var_0000 .. \"。」他向你點了點頭。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「你可以稱呼我為 Pendaran 爵士。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是駐守在 Serpent's Hold 的一名騎士。保衛不列顛尼亞的百姓正是我的職責。」")
                add_answer({"Serpent's Hold", "保衛"})
            elseif answer == "保衛" then
                add_dialogue("「沒錯，\" .. var_0000 .. \"。城鎮之外的不列顛尼亞可說是危機四伏。尤其是現在當權派變得如此軟弱！」")
                remove_answer("保衛")
                add_answer({"軟弱", "當權派"})
            elseif answer == "當權派" then
                add_dialogue("「嗯，我說的就是不列顛王和他的幕僚們。」")
                remove_answer("當權派")
            elseif answer == "軟弱" or answer == "一無是處" then
                add_dialogue("「儘管我願為了這片土地的理想追隨至天涯海角，但實在難以接受如今不列顛尼亞這般淒涼的處境。盜匪橫行四野，瘟疫肆虐城鎮，議會更充滿貪腐。若非有友誼會支撐，我恐怕早已難忍而自刎於劍下，縱使那看似是何等不名譽的舉動。」")
                var_0001 = true
                remove_answer({"一無是處", "軟弱"})
                add_answer("友誼會")
            elseif answer == "友誼會" then
                add_dialogue("「這是一群高尚的人士，致力於在整個不列顛尼亞播撒更深層的心靈知識。這只是時間的問題，\" .. var_0000 .. \"，總有一天所有人都會領悟其中的智慧。」")
                remove_answer("友誼會")
            elseif answer == "Serpent's Hold" then
                add_dialogue("「我與我的伴侶同住在要塞裡。」")
                add_answer("伴侶")
                remove_answer("Serpent's Hold")
            elseif answer == "伴侶" then
                add_dialogue("「她名叫 Jehanne，\" .. var_0000 .. \"，」他語帶猜疑地說道。「她是這裡的補給官。」")
                remove_answer("伴侶")
            elseif answer == "雕像" then
                add_dialogue("「真是令人遺憾，\" .. var_0000 .. \"。」他冷冷地注視著你。")
                if get_flag(605) then
                    add_answer("就是你幹的")
                end
                remove_answer("雕像")
            elseif answer == "就是你幹的" then
                add_dialogue("「什麼！你竟敢指控我！荒謬至極。這件事跟我毫無關係！」")
                remove_answer("就是你幹的")
                add_answer("Jehanne 夫人")
            elseif answer == "Jehanne 夫人" then
                set_flag(630, true)
                add_dialogue("他搖了搖頭。")
                add_dialogue("「你寧願相信一個女人的話，也不願相信要塞騎士的話？你簡直比蠕蟲還要卑劣！」他怒視了你片刻，隨後神情突然轉變。")
                add_dialogue("「好吧，」他說道，「毀損雕像的人確實是我，但那全是因為政府已經變得如此一無是處又軟弱無能！」他隨即愧疚地轉過身去。")
                add_dialogue("「既然你認為這樣最好，」他嘆了口氣，「明日我便向騎士同袍們請罪。」")
                save_answers()
                add_answer({"不必如此", "這樣最好"})
            elseif answer == "這樣最好" then
                add_dialogue("他點頭表示同意，再度嘆了口氣，隨即轉身離去。")
                return
            elseif answer == "不必如此" then
                add_dialogue("「不，不，\" .. var_0000 .. \"。你為我指明了道路。我必須懺悔。」他轉身離去，沉思著自己的決定。")
                return
            elseif answer == "告辭" then
                add_dialogue("「祝你日安，\" .. var_0000 .. \"。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(193)
    end
    return
end