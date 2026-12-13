--- Best guess: Manages Lady Tory's dialogue in Serpent's Hold, a counselor sensing residents' emotions and seeking her missing child, Riky.
function npc_lady_tory_0200(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid == 1 then
        switch_talk_to(200)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(606) and not get_flag(609) then
            add_answer("雕像")
        end
        if get_flag(631) and not get_flag(632) then
            add_answer("Riky")
        end
        if not get_flag(625) then
            add_dialogue("這位女子滿懷憐憫地對你微笑。")
            set_flag(625, true)
        else
            add_dialogue("Tory 微笑著向你伸出手。「你好，\" .. var_0000 .. \"。我感覺得出你似乎心事重重。」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我是 Tory 夫人，\" .. var_0001 .. \"。」")
                if not get_flag(631) then
                    add_dialogue("「我是 Riky 的母親，」她抽泣著說。")
                    add_answer("Riky")
                end
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我的職責是為 John-Paul 領主以及堡壘中任何需要指引的人提供建言。」")
                add_answer({"堡壘", "John-Paul 領主"})
            elseif answer == "Riky" then
                if get_flag(631) then
                    add_dialogue("「你找到我的孩子了嗎？」")
                    var_0003 = ask_yes_no()
                    if var_0003 then
                        var_0004 = utility_party_has_items_1073(2, 359, 730, 1, 357)
                        if var_0004 then
                            utility_set_party_quest_prop8_1041(100)
                            add_dialogue("「我的感激之情難以言表，\" .. var_0001 .. \"。真是太感謝你了！」")
                            add_dialogue("她喜極而泣。「請、請輕輕把他放回搖籃裡。」")
                            set_flag(632, true)
                        else
                            var_0005 = utility_party_has_items_1073(359, 359, 730, 1, 357)
                            if var_0005 then
                                add_dialogue("「咦，這不是我的小 Riky 啊，\" .. var_0001 .. \"。你抱著的是別人的孩子。噢，我的孩子究竟被帶到哪裡去了？」她哭著說道。")
                            else
                                add_dialogue("「可是，我並未看見你身上帶著孩子。你這玩笑未免太殘忍了。請等你抱著我的寶貝兒子回來時再告訴我！」")
                                return
                            end
                        end
                    else
                        add_dialogue("「求求你，我懇求你，繼續尋找他的下落吧！」")
                    end
                else
                    set_flag(631, true)
                    add_dialogue("「我可憐的寶貝兒子。他……他在某個夜晚被殘忍的鷹身女妖擄走了，牠們一直想佔有一個屬於自己的孩子。我……我不知道牠們把他帶去哪裡了，但我曾聽幾位騎士提起，有一群邪惡的鳥身女妖聚集在榮譽神殿周圍。然而，騎士們至今仍未能擊敗牠們。」她抽了抽鼻子。「可是你，\" .. var_0001 .. \"，你會幫我找回孩子的，對吧？噢，拜託你，你願意嗎？」")
                    var_0006 = ask_yes_no()
                    if var_0006 then
                        add_dialogue("「真是太感謝你願意幫我了！」她的神情看起來振作了許多。")
                    else
                        add_dialogue("「你不過是個懦夫罷了。滾開，膽小鬼！」")
                        set_flag(632, true)
                    end
                end
                remove_answer("Riky")
            elseif answer == "雕像" then
                add_dialogue("「嗯，」她露出一副若有所思的神情，「當這件事在堡壘裡向大家提起時，我記得 Jordan 爵士顯得有些緊張。或許你應該去跟他談談。」")
                remove_answer("雕像")
            elseif answer == "堡壘" then
                add_dialogue("「我感覺得出你想了解 Serpent's Hold 這裡的居民。我沒說錯吧？」")
                var_0007 = ask_yes_no()
                if not var_0007 then
                    add_dialogue("「好吧。若你改變主意了，隨時可以來找我。」")
                else
                    add_dialogue("「身為這座堡壘的顧問，我可以為你介紹許多這裡的人。你見過治療師或補給官了嗎？此外，你自身也是位戰士，或許還會想去拜訪訓練師與護甲匠。」")
                    if not var_0002 then
                        add_answer("John-Paul 領主")
                    end
                    add_answer({"補給官", "訓練師", "護甲匠", "治療師"})
                end
                remove_answer("堡壘")
            elseif answer == "John-Paul 領主" then
                add_dialogue("「他是位卓越的領袖，人人都敬仰他。你只要去問問他的隊長就知道了。」")
                remove_answer("John-Paul 領主")
                add_answer("隊長")
                var_0002 = true
            elseif answer == "治療師" then
                add_dialogue("「Leigh 夫人是位醫術高超的治療師，我至今從未見過她失手救不回的病人。」")
                remove_answer("治療師")
            elseif answer == "護甲匠" then
                add_dialogue("「嗯……這個嘛，Richter 爵士最近變了很多——自從他加入友誼會之後，他似乎變得沒那麼有同情心了。」")
                add_answer("友誼會")
                remove_answer("護甲匠")
            elseif answer == "酒館老闆" then
                add_dialogue("「Denton 爵士是我見過最機敏的人。他是唯一一個我無法感知內心的人，而且我也從未見過他卸下鎧甲……」她聳了聳肩。")
                remove_answer("酒館老闆")
            elseif answer == "訓練師" then
                add_dialogue("「在眾人之中我對 Menion 最不了解。他非常沉默寡言，多半的空閒時間都在鍛造武器。酒館老闆或許更了解他。」")
                add_answer("酒館老闆")
                remove_answer("訓練師")
            elseif answer == "補給官" then
                add_dialogue("「她名叫 Jehanne 夫人，是 Pendaran 爵士的紅粉知己，」她眼中閃爍著光芒說道。")
                add_answer("Pendaran 爵士")
                remove_answer("補給官")
            elseif answer == "隊長" then
                add_dialogue("「衛隊隊長 Horffe 爵士是一位石像鬼。他被兩名人類發現並撫養長大，成為了一名英勇的騎士。他是位極為忠誠的戰士，很少離開 John-Paul 領主的身邊。」")
                if get_flag(622) then
                    add_answer("石像鬼口音")
                end
                remove_answer("隊長")
            elseif answer == "石像鬼口音" then
                add_dialogue("「儘管是由人類撫養長大，Horffe 一直努力維繫著自己身為石像鬼的認同。透過模仿同胞說話的方式，他覺得這樣能更牢記自己的出身。」")
                remove_answer("石像鬼口音")
            elseif answer == "Pendaran 爵士" then
                add_dialogue("「他是位勇敢又豪爽的戰士，而且，」她微笑著說，「他長得也頗有幾分魅力呢。」")
                remove_answer("Pendaran 爵士")
            elseif answer == "友誼會" then
                add_dialogue("「友誼會在這裡並未設有分會，但我們有兩位騎士是其成員：Richter 爵士與 Pendaran 爵士。我知道他們也有意拉攏 Jordan 爵士入會。」")
                remove_answer("友誼會")
                add_answer("Jordan 爵士")
            elseif answer == "Jordan 爵士" then
                add_dialogue("「他簡直是個奇人。儘管雙目失明，他戰鬥起來卻依然身手矯健、精準無比。事實上，他還很喜歡擺弄機械物件，而失明似乎對此也毫無影響。」")
                add_dialogue("「然而，我察覺到他最近出現了某種轉變，與 Richter 爵士的變化極為相似。去跟他談談應該會很有收穫。你可以在 Iolo's South 找到他。」")
                var_0008 = npc_id_in_party(1)
                if var_0008 then
                    second_speaker(1, 0, "Iolo 驕傲地笑了笑。")
                    second_speaker(1, 0, "「自從你上次來過之後，我的店鋪……呃，稍微擴大了些，\" .. var_0000 .. \"。」")
                end
                remove_answer("Jordan 爵士")
            elseif answer == "告辭" then
                add_dialogue("「我感覺得出你在別處還有要事在身。就此別過吧。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(200)
    end
    return
end