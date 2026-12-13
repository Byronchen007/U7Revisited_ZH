--- Best guess: Handles dialogue with Judith, a music teacher and member of The Avatars, discussing her teaching, performances, and strained marriage to Patterson, the mayor.
function npc_judith_0040(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 1 then
        switch_talk_to(40)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        if var_0000 == 7 then
            var_0001 = npc_id_in_party(54) --- Guess: Checks player status
            if var_0001 then
                add_dialogue("Judith 正忙著與聖者樂團一同演出，此刻無法與你交談。")
            else
                add_dialogue("「我得趕緊走了！聖者樂團的演出快來不及了！我們回頭再聊！」")
            end
            abort()
        end
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(169) then
            add_dialogue("你看見一位氣質動人的中年婦人，雙眸中流露著對音樂的熱愛。")
            set_flag(169, true)
        else
            add_dialogue("「你好！」Judith 說道。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「我叫 Judith。而且我早就知道你是誰了！」")
                remove_answer("姓名")
            elseif var_0000 == "職業" then
                add_dialogue("「我在音樂廳教授音樂。偶爾也會跟著聖者樂團一起演奏，賺點外快貼補錢包！」")
                add_answer({"聖者樂團", "音樂廳", "音樂"})
            elseif var_0000 == "音樂" then
                add_dialogue("「音樂就是我的生命。我知道自己永遠無法成為名聞遐邇的吟遊詩人，但演奏與登台帶給我莫大的喜悅，我也同樣熱愛教學。」")
                remove_answer("音樂")
                add_answer("教學")
            elseif var_0000 == "音樂廳" then
                add_dialogue("「幾年前，不列顛王親自任命我擔任音樂教師。這真是份美妙的工作！」")
                remove_answer("音樂廳")
            elseif var_0000 == "聖者樂團" then
                add_dialogue("「我們是一個歌唱樂團，每晚都在藍野豬酒館演出。請務必來聽聽！我的學生 Neno 也在團裡。如果能籌到足夠的經費，我們希望明年能展開全國巡迴演出。」")
                remove_answer("聖者樂團")
            elseif var_0000 == "教學" then
                add_dialogue("「教導他人讓我實現了人生的志向，同時也能讓我暫時離開家裡喘口氣。」")
                remove_answer("教學")
                add_answer("家庭")
            elseif var_0000 == "家庭" then
                add_dialogue("「喔，我不想談論家裡的事。我丈夫和我……唉，我們相處得並不是那麼……快樂。」")
                add_dialogue("「真不知道我為什麼要跟你說這些！」")
                remove_answer("家庭")
                add_answer("丈夫")
            elseif var_0000 == "丈夫" then
                add_dialogue("「你或許認識他。他就是鎮長 Patterson。他是個聰明又誠實的人，只是我們之間有些歧見。」")
                remove_answer("丈夫")
                add_answer("歧見")
            elseif var_0000 == "歧見" then
                add_dialogue("「嗯，首先，他加入了那個叫友誼會的組織。再來，他很少待在家裡。我簡直不敢相信他的工作有那麼忙碌。」")
                set_flag(129, true)
                remove_answer("歧見")
                add_answer({"工作", "友誼會"})
            elseif var_0000 == "友誼會" then
                add_dialogue("「他們彷彿徹底占據了我們的生活，甚至彷彿占據了整個國家！」")
                remove_answer("友誼會")
            elseif var_0000 == "工作" then
                add_dialogue("「他總是說自己得工作到很晚。有些夜晚他快天亮才回家，有些夜晚甚至徹夜未歸。」")
                add_dialogue("「好了，我不能再想這些事了，只會讓自己難過而已。我得專注在我的音樂上。」")
                remove_answer("工作")
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("Judith 微笑著揮了揮手，便轉回她的樂器旁繼續演奏。")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(40) --- Guess: Triggers a game event
    end
end