--- Best guess: Manages Perrin's dialogue in Empath Abbey, a scholar offering training in knowledge and magic, studying undertakers like Tiery, and discussing local landmarks.
function npc_perrin_0238(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid == 1 then
        switch_talk_to(238)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(325) then
            add_dialogue("你面前的男子伸了個懶腰，深深吸了一口氣。")
        else
            add_dialogue("「真是美好的一天， " .. var_0000 .. "。」Perrin 咧嘴一笑。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「請， " .. var_0001 .. "，叫我 Perrin 就好。我就住在共情修道院這裡。」")
                remove_answer("姓名")
                add_answer("共情修道院")
            elseif answer == "職業" then
                add_dialogue("「我是一名學者， " .. var_0001 .. "。你想接受書本學識方面的訓練嗎？」")
                var_0002 = ask_yes_no()
                if var_0002 then
                    add_dialogue("「每次指導收費 45 枚金幣，我也會順便教你一點我所知的魔法淺學。這價格能接受嗎？」")
                    var_0003 = ask_yes_no()
                    if var_0003 then
                        utility_int_magic_training_0970(45, {6, 2})
                    else
                        add_dialogue("「很好， " .. var_0001 .. ".\"")
                    end
                else
                    add_dialogue("「請見諒，我招收學生時總是有些過於熱切。希望你日後還會再來。」")
                end
            elseif answer == "共情修道院" then
                add_dialogue("「這是個很宜人的地方。我喜歡這裡的清幽，讓我在需要時能專心研讀。馬路對面就是修士會，附近還住著一位治療師。此外，我最近展開了一項研究，探討處理亡者事務對殯葬業者的影響，正以 Tiery 作為研究案例。」")
                add_answer({"Tiery", "治療師", "修士會"})
                remove_answer("共情修道院")
            elseif answer == "修士會" then
                add_dialogue("「那就是修道院。住在那裡的修士以釀造絕佳美酒聞名遐邇。附近還有高等法院和一座監獄。」")
                remove_answer("修士會")
                add_answer({"監獄", "高等法院", "美酒"})
            elseif answer == "美酒" then
                add_dialogue("「你真該嚐嚐看。那些修士釀造這酒已經超過三百年了！」")
                remove_answer("美酒")
            elseif answer == "高等法院" then
                add_dialogue("「那裡的長官名叫 Jeff 爵士。據我所聞，他治下極其嚴謹。我可不羨慕與他共事的獄卒，整天待在這麼嚴厲的紀律主義者身邊，想必十分難熬。」")
                remove_answer("高等法院")
            elseif answer == "監獄" then
                add_dialogue("「監獄就在法院正後方。而且，」他咧嘴一笑：「我可以自豪地說，至少關於那裡的事，我可是一無所知。」")
                remove_answer("監獄")
            elseif answer == "Tiery" then
                add_dialogue("「他就是住在修士會正北方的殯葬業者。」")
                remove_answer("Tiery")
            elseif answer == "治療師" then
                add_dialogue("「我還沒見過她，但我知道她非常喜愛動物。我看過她在和棲息於這帶的鹿群與松鼠嬉戲。」")
                remove_answer("治療師")
                set_flag(315, true)
            elseif answer == "告辭" then
                add_dialogue("「再會了， " .. var_0000 .. "。祝你旅途順利。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(238)
    end
    return
end