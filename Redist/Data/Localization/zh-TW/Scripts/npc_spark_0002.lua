--- Best guess: Handles dialogue with Spark in Trinsic, discussing his father's murder, clues, and his desire to join the party to seek justice.
function npc_spark_0002(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012

    start_conversation()
    if eventid == 1 then
        var_0000 = get_player_name()
        var_0001 = "聖者"
        var_0002 = get_party_members()
        var_0003 = is_player_female()
        var_0004 = get_npc_name(2) --- Guess: Retrieves object reference from ID
        var_0005 = false
        var_0006 = false
        var_0007 = false
        if not get_flag(21) then
            switch_talk_to(2, 1)
        elseif npc_id_in_party(2) then
            switch_talk_to(2)
        else
            switch_talk_to(2, 1)
        end
        if get_flag(70) then
            var_0008 = var_0000
        end
        if get_flag(71) then
            var_0008 = var_0001
        end
        var_0009 = get_lord_or_lady()
        if not get_flag(21) then
            add_dialogue("你看到一個看似十來歲的男孩，渾身髒污、蓬頭垢面。")
            add_dialogue("他看起來剛哭過，但一見到你便立刻挺直腰桿，神情戒備。")
            add_dialogue("「你是誰，想幹什麼？」你這才發現男孩手裡正握著一把投石索。")
            var_000A = ask_multiple_choice({"你面對著男孩，告訴他你的身分。", var_0001, var_0000})
            if var_000A == var_0000 then
                add_dialogue("「那又怎樣？你有什麼了不起的？」")
                var_0008 = var_0000
                set_flag(70, true)
            else
                add_dialogue("「我上次聽到『這套說詞』的時候，差點沒從 Eodon 的史前巨獸背上摔下來！」")
                var_0008 = var_0001
                set_flag(71, true)
            end
            var_000B = npc_id_in_party(1)
            if var_000B then
                second_speaker(1, 0, "「孩子，這位可是聖者！ ")
                second_speaker(1, 0, var_0003 and "我敢用名譽保證！她是來幫你的！」" or "我敢用名譽保證！他是來幫你的！」")
            end
            add_dialogue("男孩隨即瞇起雙眼打量著你。他緩緩放下武器，卻仍隨時準備應對可能的陷阱。他對付陌生人顯然頗有經驗，這點令你暗自佩服。")
            add_dialogue("你與 Spark 四目相對。他一時不知所措，最後終於點了點頭。「好吧，我相信你了。你長得確實跟我看過的畫像一樣。很抱歉， " .. var_0009 .. ".\"")
            set_flag(21, true)
        else
            add_dialogue("「什麼事， " .. var_0008 .. "？」Spark 問道。「你有何事？」")
        end
        add_answer({"告辭", "謀殺案", "職業", "姓名"})
        if get_flag(72) then
            add_answer("鑰匙")
        end
        if get_flag(62) then
            remove_answer("鑰匙")
        end
        if npc_id_in_party(2) then
            add_answer("離隊")
        end
        if get_flag(73) and not npc_id_in_party(2) then
            add_answer("入隊")
        end
        if get_flag(62) and not get_flag(100) then
            add_answer({"卷軸", "徽章", "金幣"})
        end
        while true do
            coroutine.yield()
            var_000C = get_answer()
            if var_000C == "姓名" then
                add_dialogue("「大家一直都叫我 Spark。」")
                remove_answer("姓名")
            elseif var_000C == "職業" then
                add_dialogue("「我還沒有正式工作。我才十四歲，正在學怎麼在鐵匠鋪裡好好幫爸爸的忙。」他驕傲地說道。")
                add_dialogue("但隨即他突然意識到一件令他恐懼的事。「可現在爸爸死了，我變成孤兒了！」")
                add_answer({"孤兒", "父親", "鐵匠鋪"})
            elseif var_000C == "鐵匠鋪" then
                add_dialogue("「爸爸是全不列顛尼亞最棒的鐵匠。各地的人總是專程跑來請他打造這打造那的。」")
                remove_answer("鐵匠鋪")
            elseif var_000C == "孤兒" then
                add_dialogue("「我媽媽很久以前就過世了，我對她幾乎沒什麼印象。」")
                remove_answer("孤兒")
            elseif var_000C == "謀殺案" then
                if not get_flag(67) then
                    add_dialogue("「我真不敢相信爸爸死了。還有可憐的 Inamo 也是。這太奇怪了，我竟『夢到』了這件事的發生……嗯，某種程度上算吧。")
                    add_dialogue("「昨晚我做了一場關於爸爸的噩夢。我夢見他發出慘叫，把我給驚醒了。")
                    add_dialogue("我在屋裡四處找了找，但他不在床上。我當時睡意全無，便出門去找他。」")
                    add_answer({"尋找", "噩夢", "Inamo"})
                else
                    add_dialogue("「我相信你一定能抓到殺害爸爸的兇手！」")
                    add_dialogue("「你想讓我把知道的關於這起謀殺案的一切再說一遍嗎？」")
                    if ask_yes_no() then
                        add_dialogue("「你想了解什麼？」")
                        add_answer({"箱子", "鑰匙", "我的經歷"})
                    else
                        add_dialogue("「好吧。」")
                    end
                end
                remove_answer("謀殺案")
            elseif var_000C == "箱子" then
                if get_flag(62) then
                    add_dialogue("「我不確定是不是同一份，但一兩天前我好像見過爸爸拿著一卷跟箱子裡一模一樣的卷軸。我知道他當時正替某人打造一件特別的東西，而且我相當確定那東西就在他的店裡。至於那枚徽章，他平常都戴在身上，我不知道為什麼會鎖在箱子裡。還有那些金幣——我這輩子從沒見過那麼多金幣，真想不通爸爸怎麼會有這麼多錢。」")
                else
                    add_dialogue("「你應該試著打開那個箱子看看。」")
                end
                remove_answer("箱子")
            elseif var_000C == "我的經歷" then
                add_dialogue("「這太奇怪了，我竟『夢到』了這件事的發生……嗯，某種程度上算吧。")
                add_dialogue("「昨晚我做了一場關於爸爸的噩夢。我夢見他發出慘叫，把我給驚醒了。我在屋裡四處找了找，但他不在床上。我當時睡意全無，便出門去找他。」")
                remove_answer("我的經歷")
                add_answer({"噩夢", "尋找"})
            elseif var_000C == "噩夢" then
                add_dialogue("「我知道這聽起來很傻，可是……我夢見一個紅臉的巨漢正從高處俯視這一切……他低頭望了下來……然後注意到了爸爸……我只記得這麼多了。」")
                remove_answer("噩夢")
            elseif var_000C == "尋找" then
                add_dialogue("「沒有，我沒找到他——至少沒能馬上找到。不過，我確實看到了一些東西。」")
                add_answer("看到的東西")
                remove_answer("尋找")
            elseif var_000C == "看到的東西" then
                add_dialogue("「當時我在馬廄前面，看見一個男人和一隻沒有翅膀的石像鬼從屋後跑出來。他們朝碼頭的方向逃去了。")
                add_dialogue("接著我走進屋裡，就發現了……爸爸。」")
                add_dialogue("Spark 的聲音哽咽起來，忍不住輕聲啜泣。")
                add_answer({"石像鬼", "男人"})
                remove_answer("看到的東西")
            elseif var_000C == "男人" then
                add_dialogue("「我只看清那男人的右手裝著一個鐵鉤。」")
                add_answer("鐵鉤")
                remove_answer("男人")
            elseif var_000C == "石像鬼" then
                add_dialogue("「我分不太出來石像鬼誰是誰，認不出他的長相，只知道他沒有翅膀。」")
                remove_answer("石像鬼")
            elseif var_000C == "鐵鉤" then
                if not get_flag(67) then
                    if not npc_id_in_party(2) then
                        add_dialogue("「你要去追查那個鐵鉤男嗎？讓我幫你吧！」男孩懇求道。他止住淚水，臉上浮現出堅定而果決的神情。")
                        set_flag(67, true)
                        add_dialogue("「帶我一起走吧！求求你！我一定要為爸爸報仇！就算你不帶我走，我也會自己跟上去的！」")
                        add_dialogue("男孩此刻情緒高昂。「我可是彈弓高手！打下水道的老鼠幾乎百發百中！而且我個子小——吃得不多！求你帶上我吧！快邀我入隊吧！」")
                        var_000B = npc_id_in_party(1)
                        if var_000B then
                            second_speaker(1, 0, "Iolo 湊過來低聲對你說：「帶個小孩子跟我們一起上路，這恐怕不太妥吧， " .. var_0009 .. ".\"")
                            add_dialogue("突然間，Spark 揮動投石索出手了。一隻盤旋在 Iolo 頭頂的小蒼蠅應聲被從空中擊落。")
                            add_dialogue("看到 Iolo 嚇得尖叫跳開、嘴裡咒罵著並伸手撥弄頭髮，你忍不住笑了出來。")
                            --play_sound_effect(1) -- Plays a sound effect
                        else
                            add_dialogue("突然間，Spark 揮動投石索出手了。一隻盤旋在你頭頂的小蒼蠅應聲被從空中擊落。")
                        end
                        var_000C = ask_yes_no("「我就說我很厲害吧！我可以入隊嗎？」")
                        if var_000C then
                            switch_talk_to(2)
                            add_dialogue("「太棒了！」男孩高興得跳了起來。")
                            add_answer("離隊")
                            add_to_party(2)
                        else
                            add_dialogue("「好啊。」男孩看起來很生氣。「不過我還是會跟著你的。」")
                            add_to_party(2)
                            add_answer("離隊")
                        end
                        set_flag(73, true)
                    else
                        add_dialogue("「我知道你一定能找到那個傢伙。」")
                    end
                else
                    add_dialogue("「我知道你一定能找到那個傢伙。」")
                end
                remove_answer("鐵鉤")
            elseif var_000C == "入隊" then
                add_dialogue("「你總算又開口邀我了！」")
                local party = get_party_members()
                local party_size = (type(party) == "table") and #party or 0
                if party_size < 8 then
                    hide_npc(2)
                    add_dialogue("「太棒了！」")
                    remove_answer("入隊")
                    add_answer("離隊")
                    add_to_party(2) --- Guess: Removes object from game
                else
                    add_dialogue("「唔，仔細想想，你們這隊人馬也太多了吧。我不喜歡人擠人。」")
                end
            elseif var_000C == "離隊" then
                var_0011 = ask_yes_no("「別趕我走！」Spark 喊道。「你真的要我離開嗎？」他用可憐巴巴的眼神望著你。")
                if var_0011 then
                    hide_npc(2)
                    switch_talk_to(2, 1)
                    add_dialogue("「那好吧，我是該在這裡等，還是要我回 Trinsic 的家裡去？」")
                    save_answers()
                    var_000A = ask_answer({"回家", "在這裡等"})
                    if var_000A == "在這裡等" then
                        add_dialogue("「好吧，我就待在這裡，直到你回來再次邀我歸隊。」")
                        remove_from_party(2) --- Guess: Sets object state (e.g., active/inactive)
                        set_schedule_type(2, 15) --- Guess: Sets a generic object property
                        abort()
                    else
                        add_dialogue("Spark 低下頭，喃喃說道：「那就再見了。」")
                        remove_from_party(2) --- Guess: Sets object state (e.g., active/inactive)
                        set_schedule_type(2, 11) --- Guess: Sets a generic object property
                        abort()
                    end
                else
                    add_dialogue("「你絕對不會後悔的！」")
                end
            elseif var_000C == "父親" then
                add_dialogue("「爸爸是這兒的鐵匠。我真不敢相信他竟然遭到謀殺！據我所知他根本沒有仇家——除非是友誼會幹的。」")
                add_answer("友誼會")
                remove_answer("父親")
            elseif var_000C == "友誼會" then
                add_dialogue("「這個嘛，他們當初上門招攬入會時，確實沒少煩過我和爸爸。我想他們應該有做些好事吧，畢竟挺多人喜歡他們的。爸爸後來去了趟 Britain，參加了他們的測驗，最後還是加入了。」")
                add_answer("測驗")
                set_flag(63, true)
                remove_answer("友誼會")
            elseif var_000C == "測驗" then
                add_dialogue("「關於那些測驗我一無所知，我也沒參加過。也許你該去問問友誼會分會裡的那個人，叫 Klog。」")
                add_answer({"Klog", "分會"})
                remove_answer("測驗")
            elseif var_000C == "分會" then
                add_dialogue("「友誼會在不列顛尼亞各地都設有分會。」")
                remove_answer("分會")
            elseif var_000C == "Klog" then
                add_dialogue("「他是這裡 Trinsic 友誼會分會的負責人。一週前 Klog 帶著兩個朋友來找爸爸談話時，他和爸爸大吵了一架。」")
                add_answer({"朋友", "爭吵"})
                remove_answer("Klog")
            elseif var_000C == "爭吵" then
                add_dialogue("「我不知道他們在吵什麼，或許你該去問問 Klog。」")
                remove_answer("爭吵")
            elseif var_000C == "朋友" then
                add_dialogue("「我不記得他們長什麼樣子，也沒見過他們。多半是友誼會的其他成員吧。」")
                remove_answer("朋友")
            elseif var_000C == "鑰匙" then
                if get_flag(62) then
                    add_dialogue("「那把鑰匙能打開我爸爸的箱子，對吧？」")
                else
                    var_0012 = is_object_in_npc_inventory(0, 641, 0, 253)
                    if var_0012 then
                        add_dialogue("「那看起來就像是爸爸箱子的鑰匙！我還一直納悶它跑哪去了呢！」")
                    else
                        add_dialogue("「什麼鑰匙？你拿到爸爸箱子的鑰匙了嗎？在哪裡？」")
                    end
                end
                remove_answer("鑰匙")
            elseif var_000C == "金幣" then
                add_dialogue("男孩睜大了雙眼。「我完全不知道爸爸竟然藏了這麼多錢！」")
                add_dialogue("「如果你真要去追查殺害我爸爸的兇手，我想我可以把它交給你！」")
                remove_answer("金幣")
                var_0006 = true
            elseif var_000C == "徽章" then
                add_dialogue("「爸爸是友誼會的成員。我不知道為什麼那枚徽章會在箱子裡——他平常都戴著的。」")
                remove_answer("徽章")
                var_0007 = true
            elseif var_000C == "卷軸" then
                add_dialogue("「我不確定是不是同一份，但一兩天前我好像見過爸爸拿著一卷跟這個一模一樣的卷軸。我知道他當時正替某人打造一件特別的東西，而且我相當確定那東西就在他的店裡。」")
                add_answer("店鋪")
                remove_answer("卷軸")
                var_0005 = true
            elseif var_000C == "店鋪" then
                add_dialogue("「就在鎮上的西南角。」")
                remove_answer("店鋪")
            elseif var_000C == "Inamo" then
                add_dialogue("「他是個非常善良的石像鬼，幫了爸爸很多忙，還負責打理馬廄的雜務。我實在想不通怎麼會有人想殺他！」")
                remove_answer("Inamo")
            elseif var_000C == "告辭" then
                clear_answers()
                break
            end
        end
        add_dialogue("「好吧，我們回頭再聊。」")
        if var_0005 and var_0006 and var_0007 then
            set_flag(100, true)
        end
    elseif eventid == 0 then
        abort()
    end
end