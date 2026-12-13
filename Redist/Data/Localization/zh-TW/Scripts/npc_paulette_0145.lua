--- Best guess: Handles dialogue with Paulette, a ghostly barmaid in the Keg O' Spirits tavern on Skara Brae, discussing her past job, the fire that killed her, and her flirtatious interactions. Includes refusal to be a sacrifice for the Well of Souls.
function npc_paulette_0145(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    start_conversation()
    if eventid == 1 then
        switch_talk_to(145)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_female()
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_schedule_type(145) --- Guess: Gets schedule
        var_0004 = false
        var_0005 = false
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(380) then
            add_answer("受苦之人")
        end
        if not get_flag(441) then
            add_dialogue("這位動人的幽靈自顧自地做著手中的活計，沒有給予任何回應。")
            abort()
        end
        if not get_flag(426) then
            if var_0002 == 0 or var_0002 == 1 then
                if var_0003 == 14 then
                    add_dialogue("這位迷人的酒館女侍呆望著虛空，完全沒有意識到自己身在何處、處境為何。")
                    abort()
                elseif var_0003 ~= 11 then
                    add_dialogue("這位清麗的酒館女侍有那麼一瞬間看似要跌倒，隨即又迅速站穩了身子。「噢，我覺得有點……頭暈。」她心神不寧地轉過身去。")
                    abort()
                end
            end
        end
        if get_flag(420) then
            add_dialogue("「走開！你真是既殘忍又心腸歹毒。」她轉過身去，但你在此之前早已看見她眼眶裡打轉的淚水。")
            abort()
        end
        var_0006 = npc_id_in_party(144) --- Guess: Checks player status
        if var_0006 then
            if not get_flag(446) then
                add_dialogue("Paulette 一看見 Rowena 便立刻精神振奮起來。")
                add_dialogue("「您好，夫人。真高興能再次見到您。您近來可好？」")
                second_speaker(144, 0, "「我很好，Paulette。謝謝妳的關心。」")
                add_dialogue("「這真是太好的消息了，夫人。」")
                set_flag(446, true)
            end
        end
        var_0007 = npc_id_in_party(147) --- Guess: Checks player status
        if var_0007 then
            if not get_flag(445) then
                add_dialogue("「您好啊，市長大人。我們好久沒在酒館裡見到您了。我記得以前您可是天天往這兒跑呢。」")
                second_speaker(147, 0, "市長頓時尷尬不已，連忙試圖讓過於熱絡的 Paulette 安靜下來。")
                second_speaker(147, 0, "「我、呃，以前算是個品酒行家吧，」他向你解釋道。")
                add_dialogue("「您品鑑的可不只美酒呢，」Paulette 雙眼閃閃發亮地補充道。「我似乎還記得您對紅髮美人情有獨鍾呢。」")
                set_flag(445, true)
            end
        end
        if get_flag(408) then
            add_answer("獻祭")
        end
        if not get_flag(458) then
            if var_0001 then
                add_dialogue("你看見一位留著一頭烏黑長髮、容貌俏麗的幽靈少女。「你好， " .. var_0000 .. "。我叫做 Paulette。有什麼我可以為你效勞的嗎？」")
            else
                add_dialogue("站在你面前的是一位單手叉腰、留著烏黑長髮的俏麗年輕女子。「噢……你可真是個高大威猛的漢子呀， " .. var_0000 .. "。」她沿著你二頭肌的線條輕輕描摹著。")
                add_dialogue("「我敢打賭你一定能把我高高舉過頭頂。」她露出誘人的微笑。不過，以她現在這副幽靈之軀，你懷疑自己是否連碰都碰不到她。")
                add_dialogue("「你可以叫我 Paulette，大帥哥。我能為你做些什麼呢？」她對你眨了眨眼。")
            end
            set_flag(458, true)
        else
            if var_0001 then
                add_dialogue("「有什麼事嗎， " .. var_0000 .. "？」她甜美地問道。")
            else
                add_dialogue("Paulette 轉身面向你，嬌媚地一笑：「我就猜到你可能會再回來。」她抬起眼眸，帶著一絲俏皮的神采望著你。")
            end
        end
        while true do
            var_0008 = get_answer()
            if var_0008 == "姓名" then
                add_dialogue("「哎呀， " .. var_0000 .. "，你這麼快就忘了嗎？我是 Paulette 呀。」")
                remove_answer("姓名")
            elseif var_0008 == "職業" then
                if var_0001 then
                    add_dialogue("「這個嘛， " .. var_0000 .. "，在那場大火發生之前，」她打了個寒顫，「我以前是這裡的酒館女侍。」")
                else
                    add_dialogue("「這個嘛， " .. var_0000 .. "。我以前都在這兒擦拭桌子……」說著，她彎下腰來假裝擦桌子。你忍不住注意到她馬甲的領口開得有多低。")
                    add_dialogue("「……並且侍候像你這樣的客人。當然了，從沒見過像你這麼俊俏的。」她那幽靈般的臉龐泛起一抹動人的紅暈。")
                    add_dialogue("「但那都是以前的事了——」她打了個寒顫，「在那場大火發生之前。」")
                end
                add_answer("買賣")
                if not var_0005 then
                    add_answer("這兒")
                end
                if not var_0004 then
                    add_answer("大火")
                end
            elseif var_0008 == "買賣" then
                add_dialogue("「你想買些什麼嗎？」")
                var_0009 = select_option()
                if var_0009 then
                    add_dialogue("「真是抱歉， " .. var_0000 .. "，」她咯咯地笑著，「但我們這裡只供應……『靈』酒啊！」")
                    var_000A = npc_id_in_party(140) --- Guess: Checks player status
                    if var_000A and get_flag(436) then
                        second_speaker(140, 0, "「說得好啊，小丫頭，」那位身材發福的幽靈哈哈大笑。")
                    end
                else
                    add_dialogue("「好吧， " .. var_0000 .. ".\"")
                end
                remove_answer("買賣")
            elseif var_0008 == "受苦之人" then
                add_dialogue("她頓時露出一絲困惑的表情，但隨即點了點頭。")
                add_dialogue("「噢，你指的一定是 Caine 吧。他就是釀成那場大火的煉金術士。」")
                remove_answer("受苦之人")
                if not var_0004 then
                    add_answer("大火")
                end
            elseif var_0008 == "大火" then
                add_dialogue("「噢，是的。那真是太可怕了！整座酒館都燒了起來。我跑回自己的房間，希望能躲過火海。可是接著我就開始劇烈咳嗽，完全喘不過氣來。」她的胸口急促地起伏著，彷彿正重歷那場噩夢。")
                add_dialogue("「最後，我再也撐不住了。」她戲劇性地將手背貼在額頭上。「我昏了過去。等醒來時，我就又回到這兒了，就像你現在看到的這樣。」她的笑容宛如孩童般天真。")
                var_0004 = true
                remove_answer("大火")
                add_answer("又回到這兒")
                if not var_0005 then
                    add_answer("酒館")
                end
            elseif var_0008 == "又回到這兒" then
                add_dialogue("「是啊，真的很奇怪。當我醒來時，就好像從大火燒起的那一刻起我便從未離開過一樣。事實上，要不是到處都還留著焦黑的痕跡，我真會懷疑那場大火到底有沒有發生過呢。」")
                remove_answer("又回到這兒")
            elseif var_0008 == {"這兒", "酒館"} then
                if var_0001 then
                    var_000B = " ，顯得有些嬌羞"
                else
                    var_000B = ""
                end
                add_dialogue("「這兒叫做『靈酒桶』呀。以一間酒館來說，這名字很不錯吧，你說是不是？」她微笑著 " .. var_000B .. ".")
                remove_answer({"酒館", "這兒"})
                var_0005 = true
            elseif var_0008 == "獻祭" then
                if not get_flag(411) then
                    add_dialogue("「你想叫我……叫我跳進井裡？」她驚愕地睜大了雙眼。")
                    var_000B = select_option()
                    if var_000B then
                        add_dialogue("「哼，你自己去跳湖吧！」她雙臂抱在豐滿的胸前，氣呼呼地背過身去不理你。")
                        set_flag(411, true)
                        abort()
                    else
                        add_dialogue("她恢復了鎮定：「噢。剛剛那一瞬間，我還以為你要拿我當你的……祭品呢。」")
                    end
                else
                    add_dialogue("「拜託你，別再煩我了！」她看起來簡直快哭出來了。")
                    set_flag(420, true)
                    abort()
                end
                remove_answer("獻祭")
            elseif var_0008 == "告辭" then
                break
            end
        end
        if var_0001 then
            add_dialogue("「再見了， " .. var_0000 .. "。」這位美麗的幽靈轉過身去。")
        else
            add_dialogue("當你道別時，Paulette 輕快地迎上前來，在你的臉頰上輕吻了一下。她緩緩退開身子：「再會了，大帥哥。」")
        end
    elseif eventid == 0 then
        abort()
    end
end