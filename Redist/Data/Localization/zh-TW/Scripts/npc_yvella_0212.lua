--- Best guess: Manages Yvella's dialogue in Vesper, a concerned mother and Fellowship member worried about her daughter Catherine and distrustful of gargoyles.
function npc_yvella_0212(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    if eventid == 1 then
        switch_talk_to(212)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        var_0003 = is_dead(get_npc_name(203))
        var_0004 = "聖者"
        start_conversation()
        add_answer({"告辭", "友誼會", "職業", "姓名"})
        if get_flag(638) and not get_flag(645) then
            add_answer("正午的 Catherine")
        end
        if get_flag(646) then
            var_0005 = var_0000
        elseif get_flag(647) then
            var_0005 = var_0001
        else
            var_0005 = var_0001
        end
        if not get_flag(657) then
            add_dialogue("眼前這位端莊的婦人面帶憂色。")
            add_dialogue("「日安， \" .. var_0001 .. \"。我名叫 Yvella。」她行了個屈膝禮。「請問閣下尊姓大名？」")
            var_0006 = utility_select_option_string_1035({var_0004, var_0000})
            if var_0006 == var_0000 then
                add_dialogue("「幸會， \" .. var_0000 .. \"。」")
                set_flag(646, true)
                var_0005 = var_0000
            elseif var_0006 == var_0004 then
                add_dialogue("「哎呀， \" .. var_0001 .. \"，你不該這樣撒謊呀。」")
                set_flag(647, true)
                var_0005 = var_0001
            end
            set_flag(657, true)
        else
            add_dialogue("「日安， \" .. var_0005 .. \"。」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我名叫 Yvella， \" .. var_0001 .. \"。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「當 Cador 去工作時，我就在家照顧女兒 Catherine。」")
                if not var_0002 then
                    add_answer("Cador")
                end
                add_answer("Catherine")
            elseif answer == "友誼會" then
                add_dialogue("「你沒聽說過友誼會嗎？那是個非常棒的組織。他們舉辦遊行與慶典，甚至在整個不列顛尼亞為無家可歸的人建造收容所。我丈夫不久前認識了這個組織，從那之後我們一直是快樂的會員。」")
                if not var_0002 then
                    add_answer("丈夫")
                end
                remove_answer("友誼會")
            elseif answer == "丈夫" or answer == "Cador" then
                if var_0003 then
                    add_dialogue("「Cador 曾是我的丈夫。他是這兒 Vesper 不列顛尼亞採礦公司的監工。我簡直不敢相信他已經走了，」她啜泣道。")
                    add_dialogue("「我一次又一次告訴過他，酒館不是適合消磨夜晚的地方。如今他死了，留下我失去丈夫，Catherine 失去父親！」")
                else
                    add_dialogue("「Cador 是我的丈夫。他是這兒 Vesper 不列顛尼亞採礦公司的監工。」")
                    var_0007 = get_schedule_time() -- part of the day (0-7)
                    if var_0007 == 6 or var_0007 == 7 then
                        add_dialogue("「這個時候他常常待在酒館裡。我真希望他別每晚都跟那個……那個……女人混在一起！」")
                        add_answer("女人")
                    end
                end
                remove_answer({"丈夫", "Cador"})
                add_answer("Vesper")
                var_0002 = true
            elseif answer == "女人" then
                add_dialogue("「她叫 Mara，是名礦工同僚。她人很好，但長得也非常漂亮。我不喜歡我丈夫老是跟她待在一塊兒。」")
                remove_answer("女人")
            elseif answer == "Vesper" then
                add_dialogue("「哎，如果不是因為那些……那些……石像鬼，這本會是個可愛的小鎮。他們真是令人作嘔的生物。我認為 Auston 應該把他們趕出鎮外。」")
                add_answer({"石像鬼", "Auston"})
                remove_answer("Vesper")
            elseif answer == "Auston" then
                add_dialogue("「他是我們的鎮長。Eldroth 推薦我們選他，所以我們當然照辦了。不過私底下說一句，要是 Auston 再不趕快有所作為，我看我們得換個新人選。說起來，你才該出來競選鎮長， \" .. var_0001 .. \"。你覺得如何？你有興趣競選鎮長嗎？」")
                var_0008 = ask_yes_no()
                if var_0008 then
                    add_dialogue("「我同意，你真的應該考慮看看。」")
                else
                    add_dialogue("「那真是太可惜了。我相信你會是這個職位的最佳人選。」")
                end
                add_answer("Eldroth")
                remove_answer("Auston")
            elseif answer == "Eldroth" then
                add_dialogue("「他是我們鎮上的顧問。Eldroth 是個很有智慧的人，他也兼賣補給品。」")
                remove_answer("Eldroth")
            elseif answer == "石像鬼" then
                add_dialogue("「簡直是群卑劣的野獸。謝天謝地，他們大多待在綠洲另一頭。我真不知道 Cador 怎麼受得了跟他們共事。好吧，對他來說還行，畢竟那裡只剩一個還在做工了。」")
                var_0009 = add_party_items(true, 359, 2, 797, 1)
                if var_0009 then
                    add_dialogue("「給，」她一邊說著，一邊在長袍裡摸索。最後她找出一張羊皮紙遞給了你。")
                end
                remove_answer("石像鬼")
            elseif answer == "Catherine" then
                add_dialogue("「我很擔心她。每天一到正午，她似乎就會消失好幾個小時。她腦子裡總有些愚蠢的念頭，覺得石像鬼既友善又重榮譽。我真怕她跑去綠洲的另一邊了。喔，但願不是如此。」")
                set_flag(638, true)
                remove_answer("Catherine")
            elseif answer == "正午的 Catherine" then
                add_dialogue("「你知道我女兒正午時都去哪裡嗎？」")
                var_000A = ask_yes_no()
                if var_000A then
                    add_dialogue("「你願意告訴我嗎？」")
                    var_000B = ask_yes_no()
                    if var_000B then
                        if get_flag(637) then
                            add_dialogue("你告訴她之後，她回應道：「我就知道！那丫頭非得好好教訓一頓不可。居然跟那群卑賤的怪物來往，真敢想！」她搖了搖頭。")
                            if var_0003 then
                                add_dialogue("「要是她父親今天還在世，一定會讓那隻可憎的怪物知道自己的斤兩！」")
                            else
                                add_dialogue("「等著瞧吧，我這就去告訴她父親！他和 Mara 一定會妥善處理這件事的！」")
                                remove_npc(214)
                            end
                            add_dialogue("「謝謝你， \" .. var_0005 .. \"。我這就立刻去阻止這件事！」")
                            set_flag(645, true)
                            return
                        else
                            add_dialogue("你告訴她之後，她回應道：「我看這未必是真的， \" .. var_0001 .. \"，但我會查清楚這件事。感謝你的關心。」")
                        end
                    else
                        add_dialogue("「給我滾開，別再戲弄我了！你真是太殘忍了， \" .. var_0005 .. \"！」")
                        return
                    end
                else
                    add_dialogue("「喔，好吧。還是感謝你的關心。」")
                end
                remove_answer("正午的 Catherine")
            elseif answer == "告辭" then
                add_dialogue("「祝你旅途愉快， \" .. var_0001 .. \"。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(212)
    end
    return
end