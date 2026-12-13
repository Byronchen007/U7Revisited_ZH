--- Best guess: Manages Patterson's dialogue, covering his role as Britain's Mayor, his involvement with The Fellowship, and his affair with Candice, with flag-based progression and interactions involving Iolo and Judith.
function npc_patterson_0043(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(43)
        end
        add_dialogue("Patterson 朝你點了點頭。")
        return
    end

    start_conversation()
    switch_talk_to(43)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    if var_0000 == 7 then
        var_0001 = utility_distance_under_20_1020(26, 43)
        if var_0001 then
            add_dialogue("Patterson 正全神貫注於友誼會的集會，無暇開口交談。")
            return
        elseif get_flag(218) then
            add_dialogue("「真好奇 Batlin 會去哪裡！錯過集會可不像他的作風。」")
        else
            add_dialogue("「我現在沒空停下來聊天。我參加友誼會的集會要遲到了！」")
            return
        end
    end
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(128) then
        add_answer("Candice")
    end
    if get_flag(209) then
        add_answer("屍體")
    end
    if not get_flag(172) then
        add_dialogue("你看見一位四十多歲的貴族，外表看起來既像政客，又像衣著體面的商人。")
        add_dialogue("「聖者！我才剛聽聞你來到我們這座美麗的城市！我一直在等候你的大駕光臨呢！」")
        set_flag(172, true)
    elseif var_0000 == 0 or var_0000 == 1 or var_0000 == 2 then
        var_0002 = npc_id_in_party(41)
        var_0003 = npc_id_in_party(1)
        if var_0002 then
            add_dialogue("「聖者！呃，嗯，近來可好？喔，你認識皇家博物館的館長 Candice 嗎？她是友誼會的『兄弟』。我、我剛才只是送她回家罷了！」")
            if var_0003 then
                second_speaker(1, 0, "「嗯哼。那你的妻子知道你送 Candice 回家嗎？」")
            else
                add_dialogue("你問起 Judith 是否知情。")
            end
            add_dialogue("「哎呀，她不需要知道！這無關緊要！真的沒什麼大不了的！」")
            add_dialogue("市長汗如雨下。他用那雙溜圓的小眼睛望著你，明白自己東窗事發了。他的身子垮了下來，顯得既羞愧又無地自容。")
            add_dialogue("「你發現了我的……我們的秘密。請別告訴 Judith。我……會結束這一切。我發誓。Candice——我們不能再見面了。我……我很抱歉。」")
            add_dialogue("你決定讓 Patterson 和 Candice 自己去處理眼前的局面，並希望這位市長從中體會到了什麼叫作誠實。")
            utility_set_party_quest_prop8_1041(20)
            return
        else
            add_dialogue("「我有什麼能效勞的嗎？」Patterson 問道。")
        end
    else
        add_dialogue("「我有什麼能效勞的嗎？」Patterson 問道。")
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我叫 Patterson，隨我父親的姓氏。」他伸出手握住你的手，用力搖了搖。「能見到聖者真是莫大的榮幸！」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「這還用說，我就是市長！就是 Britain 的市長！我得讓你知道，我在選舉中可是大獲全勝！我的對手毫無勝算！」")
            add_dialogue("「我同時也是不列顛尼亞稅務議會的主席。」")
            add_answer({"稅務議會", "對手", "選舉"})
        elseif answer == "選舉" then
            add_dialogue("「那是在兩年前舉行的。我拿下了百分之八十四的選票。不得不承認，那真是一場輝煌的勝利。」")
            add_dialogue("「當然了，當一個人的背後有像友誼會這樣的團體撐腰時……」")
            remove_answer("選舉")
            add_answer("友誼會")
        elseif answer == "對手" then
            add_dialogue("「他是個名叫 Brownie 的老農夫。拿不出什麼錢來搞競選。就連農民都不支持他。」")
            remove_answer("對手")
            add_answer("農民")
            set_flag(127, true)
        elseif answer == "友誼會" then
            add_dialogue("「自從加入之後，我的生活大幅改善。我發現自己的誠實無可挑剔，我的領導力無人能敵，而我對妻子的愛更是無懈可擊。」")
            if not get_flag(6) then
                add_dialogue("「你該考慮在晚上來參加一場我們的集會。」")
            else
                add_dialogue("「我敢打賭，你的生活一定也改善了不少！」")
            end
            remove_answer("友誼會")
            add_answer({"妻子", "誠實"})
        elseif answer == "農民" then
            add_dialogue("「我有這麼說嗎？我當然不是那個意思。Britain 早就沒有階級制度了，整個國家也都一樣！我的意思是說，所謂的『平民百姓』——也就是那些並非出身高貴血統的人，像 Brownie 那樣的人——連『他們』都不支持他。他們心裡明白誰才是最適任的領袖！」")
            remove_answer("農民")
            add_answer("高貴")
        elseif answer == "高貴" then
            add_dialogue("「我有這麼說嗎？我想我本意並不是聽起來那樣。我想說的是，有些人出身的門第確實比其他人體面些。而 Brownie 顯然不在其列！但別誤會我的意思——我依然堅信不列顛尼亞的階級制度已經徹底廢除了！」")
            remove_answer("高貴")
        elseif answer == "Nanna" then
            add_dialogue("「她說了什麼？哼，她大錯特錯！真不敢相信她也是『兄弟』，是友誼會的一份子！我非得跟 Batlin 好好談談她不可。」")
            add_dialogue("你注意到 Patterson 顯得有些坐立難安。")
            remove_answer("Nanna")
        elseif answer == "誠實" then
            add_dialogue("「我顯然是 Britain 最誠實的人了！也許我該搬去 Moonglow！哈！」")
            remove_answer("誠實")
        elseif answer == "Judith 的懷疑" then
            add_dialogue("「這話從何說起，我完全不知道她在胡思亂想什麼！我只是工作到很晚罷了！」")
            var_0003 = npc_id_in_party(1)
            if var_0003 then
                second_speaker(1, 0, "Iolo 低聲對你說：「這傢伙顯得太過急於辯解了，你不覺得嗎？我看我們應該盯緊他，瞧瞧他今晚參加完友誼會的集會後都去了哪裡。」")
            end
            remove_answer("Judith 的懷疑")
        elseif answer == "妻子" then
            add_dialogue("「她叫 Judith，是音樂廳的音樂教師。也許你已經見過她了。我們夫妻感情好得很。」")
            remove_answer("妻子")
        elseif answer == "稅務議會" then
            add_dialogue("「這片土地總得有辦法創造收入。徵稅是唯一的解決之道。每位商人和農夫都要納稅。凡是靠勞動維生的人都得納稅。」")
            add_dialogue("「不列顛尼亞稅務議會的總部就設在皇家鑄幣廠裡。」")
            remove_answer("稅務議會")
        elseif answer == "Candice" then
            add_dialogue("Patterson 雙眼圓睜，有那麼一瞬間顯得十分緊張。但他很快就恢復了鎮定。")
            add_dialogue("「Candice？哎呀，她只是個朋友！友誼會裡的『兄弟』！僅此而已！」")
            remove_answer("Candice")
        elseif answer == "屍體" then
            add_dialogue("你轉述了不列顛王談及幾年前 Britain 那樁謀殺案的說法。Patterson 點了點頭。")
            add_dialogue("「我記得清清楚楚。那案子真是毛骨悚然。當時有個叫 Finster 的男子正在競選公職。他發表言論一向直言不諱，我想這替他招來了禍端。」")
            remove_answer("屍體")
            add_answer("主張")
        elseif answer == "主張" then
            add_dialogue("「他當時試圖推動許多社會變革。他想為大議會和不列顛尼亞稅務議會爭取更多權力，還想解散友誼會。Finster 是個野心過大的貴族。總之，他的理念肯定替他樹立了不少敵人。」")
            remove_answer("主張")
            add_answer("敵人")
        elseif answer == "敵人" then
            add_dialogue("「我怎麼會知道？總之，他的屍體是在一棟已經拆除的廢棄建築裡被發現的。那以前似乎是座倉庫之類的建物，就在城堡附近，幾年前被拆掉了。那具屍體遭到了難以置信的殘害。彷彿有人用木樁把那可憐人釘在地上，再砍斷他所有的四肢。之後 Finster 還被斬了首。那簡直就像……該怎麼形容呢……儀式性的殺戮！」")
            add_dialogue("「我記得的就只有這些了。那樁罪行從未有人因此遭到逮捕。」")
            utility_set_party_quest_prop8_1041(20)
            remove_answer("敵人")
        elseif answer == "告辭" then
            break
        end
    end
    return
end