--- Best guess: Handles dialogue with Boris, the innkeeper of The Modest Damsel in New Magincia, managing Dupre's bar tab, serving food, drinks, and rooms, and reluctantly addressing a stolen locket.
function npc_boris_0130(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F

    start_conversation()
    if eventid == 1 then
        switch_talk_to(130)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(130) --- Guess: Gets object state
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(384) then
            add_answer("陌生人")
        end
        if get_flag(381) then
            add_answer("墜飾盒")
        end
        if get_flag(405) then
            add_dialogue("「你準備好結清帳單了嗎？」")
            if select_option() then
                var_0004 = get_party_gold() --- Guess: Counts items
                if var_0004 >= 74 then
                    var_0005 = remove_party_items(true, 359, 359, 644, 74) --- Guess: Deducts item and adds item
                    if var_0005 then
                        switch_talk_to(4)
                        add_dialogue("「多謝你，聖者。」")
                        add_dialogue("你將金幣交給 Boris。")
                        set_flag(405, false)
                        switch_talk_to(130)
                        add_dialogue("「能與你做生意真是榮幸，Dupre 爵士！歡迎光臨我的酒館！」")
                    else
                        add_dialogue("「嗯，我們的金幣去哪兒了？」")
                        set_flag(405, true)
                        abort()
                    end
                else
                    add_dialogue("「恐怕我們的口袋空空如也！」")
                    set_flag(405, true)
                    abort()
                end
            else
                add_dialogue("「那就再見了！」")
                abort()
            end
        else
            add_dialogue("你看到一個面帶奸笑、站姿歪斜的男子正獨自竊笑著。")
            set_flag(395, true)
            if var_0002 == 23 then
                var_0003 = npc_id_in_party(4) --- Guess: Checks player status
                if var_0003 then
                    add_dialogue("「喲，這不是 Dupre 嗎！現在得稱你為 Dupre『爵士』了，是嗎？」")
                    second_speaker(4, 0, "「正是如此，Boris。」")
                    add_dialogue("「嗯……我記得你在我這兒好像還有一筆賒帳沒結吧？是這樣沒錯吧？」")
                    second_speaker(4, 0, "「哦？我有嗎？」")
                    add_dialogue("「可不是嗎！讓我瞧瞧……我想你總共欠了 74 枚金幣。恐怕你得先還清這筆帳，我才能和你或你的任何同伴說話。」")
                    switch_talk_to(4)
                    add_dialogue("Dupre 顯得有些窘迫。他轉向你說道：「我的朋友，你願意幫我解圍嗎？」")
                    if select_option() then
                        var_0004 = get_party_gold() --- Guess: Counts items
                        if var_0004 >= 74 then
                            var_0005 = remove_party_items(true, 359, 359, 644, 74) --- Guess: Deducts item and adds item
                            if var_0005 then
                                switch_talk_to(4)
                                add_dialogue("「多謝你，聖者。」")
                                add_dialogue("你將金幣交給 Boris。")
                                set_flag(405, false)
                                switch_talk_to(130)
                                add_dialogue("「能與你做生意真是榮幸，Dupre 爵士！歡迎光臨我的酒館！」")
                            else
                                add_dialogue("「嗯，我們的金幣去哪兒了？」")
                                set_flag(405, true)
                                abort()
                            end
                        else
                            add_dialogue("「恐怕我們的口袋空空如也！」")
                            set_flag(405, true)
                            abort()
                        end
                    else
                        switch_talk_to(130)
                        add_dialogue("「哼，在你結清帳單之前，我是不會招待你，也不會和你說話的！」")
                        set_flag(405, true)
                        abort()
                    end
                end
            else
                add_dialogue("「又見面了，」Boris 說道。")
            end
        end
        while true do
            var_0006 = get_answer()
            if var_0006 == "姓名" then
                add_dialogue("「叫我 Boris 就行。」")
                remove_answer("姓名")
            elseif var_0006 == "職業" then
                add_dialogue("「我在這座 New Magincia 經營『溫婉淑女旅店』。」")
                add_answer({"New Magincia", "溫婉淑女旅店"})
            elseif var_0006 == "溫婉淑女旅店" then
                if var_0002 == 23 then
                    add_dialogue("「這是間小旅店兼酒館。我和我的妻子 Magenta 一起經營這裡。你想吃點或喝點什麼，還是想訂間房呢？」")
                    add_answer({"房間", "餐飲", "Magenta"})
                else
                    add_dialogue("「溫婉淑女旅店現在已經打烊了。請在營業時間再來吧。」")
                end
                remove_answer("溫婉淑女旅店")
            elseif var_0006 == "Magenta" then
                add_dialogue("「幾年前，擔任老鎮長的岳父過世後，她便接任了 New Magincia 的鎮長一職。她治理得非常出色，至今還沒有人反對過她連任呢。」")
                remove_answer("Magenta")
            elseif var_0006 == "餐飲" then
                add_dialogue("「我敢保證，你一定會喜歡我們的佳餚美酒。」")
                utility_tavern_food_drink_0853() --- Guess: Serves food or drink
            elseif var_0006 == "房間" then
                add_dialogue("「何不在這裡過夜呢？只要 3 枚金幣就能租一間房。你想住一晚嗎？」")
                if select_option() then
                    var_0007 = get_party_list2() --- Guess: Gets party members
                    var_0008 = 0
                    while true do
                        var_0008 = var_0008 + 1
                        if var_0008 >= var_0007 then break end
                    end
                    var_000B = var_0008 * 3
                    var_000C = get_party_gold() --- Guess: Counts items
                    if var_000C >= var_000B then
                        var_000D = add_party_items(true, 359, 255, 641, 1) --- Guess: Checks inventory space
                        if var_000D then
                            add_dialogue("「這是你的房間鑰匙。這把鑰匙只能開這間旅店的門。」")
                            var_000E = remove_party_items(true, 359, 359, 644, var_000B) --- Guess: Deducts item and adds item
                        else
                            add_dialogue("「抱歉， " .. var_0000 .. "，你得先卸下身上的一些重物，我才能把房間鑰匙給你。」")
                        end
                    else
                        add_dialogue("「你身上的金幣不夠付我的房錢。」")
                    end
                else
                    add_dialogue("「那改天晚上再說吧。」")
                end
                remove_answer("房間")
            elseif var_0006 == "New Magincia" then
                add_dialogue("「放眼整個不列顛尼亞，你再也找不到像這裡這樣幾乎一成不變的地方了。就連這裡的居民似乎也始終如一。」")
                add_answer("居民")
                remove_answer("New Magincia")
            elseif var_0006 == "居民" then
                add_dialogue("「這裡有商人和勞工，還有幾個新來的傢伙。」")
                add_answer({"新來的人", "勞工", "商人"})
                remove_answer("居民")
            elseif var_0006 == "商人" then
                add_dialogue("「那就是造船匠 Russell、小販 Henry，還有花匠 Sam。」")
                add_answer({"Sam", "Henry", "Russell"})
                remove_answer("商人")
            elseif var_0006 == "勞工" then
                add_dialogue("「那就是牧羊女 Katrina，還有挑水姑娘 Constance。」")
                add_answer({"Constance", "Katrina"})
                remove_answer("勞工")
            elseif var_0006 == "新來的人" then
                add_dialogue("「除了那三個陌生人之外，島上唯一算得上新面孔的，就是賢者 Alagner 了。」")
                add_answer({"陌生人", "Alagner"})
                remove_answer("新來的人")
            elseif var_0006 == "Alagner" then
                add_dialogue("「Alagner 當然不是 New Magincia 的本地人，他在遊歷世界、鑽研學問之後選擇定居於此，因為他深知我們這兒寧靜與清幽的可貴。」")
                remove_answer("Alagner")
            elseif var_0006 == "Russell" then
                add_dialogue("「Russell 是位才華洋溢的藝術家與工匠，對財富和名聲毫不在意。他只要能親手打造精良的船隻，看著它們揚帆遠航，就心滿意足了。」")
                remove_answer("Russell")
            elseif var_0006 == "Katrina" then
                add_dialogue("「Katrina 不只一次出手相助過鎮上的居民。每當提起你的名字時，她臉上總會浮現一抹耐人尋味的微笑。」")
                var_000F = npc_id_in_party(9) --- Guess: Checks player status
                if var_000F then
                    second_speaker(9, 0, "「那是因為聖者是我最摯愛的朋友之一。」")
                    add_dialogue("「難道我就不是你最摯愛的朋友之一嗎，Katrina？」")
                    second_speaker(9, 0, "「你這愛調情的傢伙，Boris！Magenta 知道你老想跟島上其他女人做『最摯愛的朋友』嗎？」")
                    add_dialogue("「你真是折磨死我了，Katrina！」他大笑了起來。")
                end
                remove_answer("Katrina")
            elseif var_0006 == "Henry" then
                add_dialogue("「Henry 的父母家境貧寒，他能沒餓死真是個奇蹟。我想是 Constance 支撐著他活下來的。他打從小時候起就一直愛慕著她。」")
                remove_answer("Henry")
            elseif var_0006 == "Constance" then
                add_dialogue("「Constance 是個孤兒，多半是由 Katrina 撫養長大的。她的純真無邪，唯有她的美貌能與之媲美。大家都非常疼愛她。」Boris 望著遠方發了幾秒鐘的呆，這才回過神來。")
                remove_answer("Constance")
            elseif var_0006 == "Sam" then
                add_dialogue("Boris 笑了起來。「你得親自去見見 Sam 才行。他是個了不起的人物，簡直把享受生活煉成了一門藝術。」")
                remove_answer("Sam")
            elseif var_0006 == "陌生人" then
                add_dialogue("「一場船難把三個陌生人帶到了我們島上。傳聞其中一個是來自 Buccaneer's Den 的闊綽紳士，另外兩個則是他雇來的打手。他們有天晚上曾來我這兒喝過酒。那種貨色可不是我店裡想招待的客人。」")
                set_flag(384, true)
                remove_answer("陌生人")
            elseif var_0006 == "墜飾盒" then
                if get_flag(383) then
                    add_dialogue("「我再也不想聽到那個墜飾盒的事了！別跟我提它！」")
                    abort()
                elseif not get_flag(389) then
                    add_dialogue("「我敢確定我從沒見過那樣的墜飾盒。不過我很樂意幫你留意一下。」")
                    set_flag(387, true)
                elseif not get_flag(382) then
                    add_dialogue("你把從海盜 Battles 那裡聽來的事告訴了 Boris。他頓時冒出一身冷汗。「你已經看穿了我的謊言。我這就把它交給你。」他打開吧檯後方的一塊暗門往裡頭看。當他轉回頭看你時，臉色已變得慘白。「墜飾盒不見了！我向你發誓，我真的不知道它去哪兒了！」")
                    set_flag(382, true)
                else
                    add_dialogue("「我還是沒能找到那個墜飾盒！」Boris 急得簡直快把自己的頭髮扯下來了，「但我會一直找，直到找到為止！」")
                end
                remove_answer("墜飾盒")
            elseif var_0006 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你旅途順遂！」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(130) --- Guess: Triggers a game event
    end
end