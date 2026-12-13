--- Best guess: Handles dialogue with Sam, the Flower Man of New Magincia, discussing his flower-selling business, greenhouse studies, and observations about Henry's locket and the three strangers (Robin, Battles, Leavell). Includes a flower purchase transaction.
function npc_sam_0137(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F

    start_conversation()
    if eventid == 1 then
        switch_talk_to(137)
        var_0000 = get_player_name() --- Guess: Gets player info
        var_0001 = get_lord_or_lady()
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_npc_name(137) --- Guess: Gets object ref
        get_schedule(137) --- Guess: Gets schedule
        var_0004 = "聖者"
        -- why called twice?? var_0002 = get_schedule(137) --- Guess: Checks game state
        var_0005 = is_player_female()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(384) then
            add_answer("陌生人")
        end
        if get_flag(381) then
            add_answer("墜飾盒")
        end
        if get_flag(399) then
            add_answer("Robin")
        end
        if get_flag(400) then
            add_answer("Battles")
        end
        if get_flag(401) then
            add_answer("Leavell")
        end
        if not get_flag(391) then
            var_0006 = var_0000
        end
        if not get_flag(392) then
            var_0006 = var_0004
        end
        if not get_flag(402) then
            add_dialogue("你看到一名留著鬍鬚、神情滿足的男子，臉上刻著深深的笑紋，眼神十分溫和。")
            set_flag(402, true)
        else
            add_dialogue("「嘿，近來可好？」Sam 說道。")
        end
        while true do
            var_0007 = get_answer()
            if var_0007 == "姓名" then
                add_dialogue("「我叫 Sam，是個賣花人。請問你叫什麼名字？」")
                save_answers()
                var_0008 = ask_answer({var_0004, var_0000})
                if var_0008 == var_0000 then
                    add_dialogue("「很高興認識你。」")
                    set_flag(391, true)
                else
                    add_dialogue("「好吧。既然你自稱是聖者，我也不會爭辯。你愛當聖者就當聖者吧。」")
                    var_0009 = true
                end
                restore_answers()
                remove_answer("姓名")
            elseif var_0007 == "職業" then
                add_dialogue("「照我看來，我其實算不上有一份『職業』。我只是把花賣給 New Magincia 的居民罷了。雖然能賺點錢，但這本來就是我非常樂在其中的事。我常在想，這樣還能算是一種工作嗎？」他若有所思地搔了搔下巴。")
                add_answer({"New Magincia", "花朵"})
            elseif var_0007 == "花朵" then
                add_dialogue("「我賣的所有花都是在我的溫室裡栽種的，那裡也是我的家。我賣很多紅玫瑰，不過也有其他各式各樣的品種。如果你想買些花，儘管開口！」")
                add_answer({"買賣", "溫室"})
                remove_answer("花朵")
            elseif var_0007 == "溫室" then
                add_dialogue("「我的溫室是我親手蓋起來的。不賣花的時候，我就在那裡進行各種植物與自然的研究。我覺得這非常有意思。你可能也注意到了，我特別喜歡把植物種得又大又壯！」")
                remove_answer("溫室")
                add_answer({"種得很大", "研究"})
            elseif var_0007 == "研究" then
                add_dialogue("「目前我正在研究小麥草的各種用途與應用方式。再過不久，我就會開始整理筆記，但這將是一項漫長的工程，因為我學到的知識實在太多了。我推著賣花車做生意，主要也是為了支撐這項研究。」")
                add_answer("賣花車")
                remove_answer("研究")
            elseif var_0007 == "種得很大" then
                add_dialogue("「正是靠著我在研究中所學到的知識，我才能把花種得這麼碩大又健康。」")
                remove_answer("種得很大")
            elseif var_0007 == "賣花車" then
                add_dialogue("「其實我的生意挺不錯的，我也很喜歡看我的花把整個地方點綴得生氣勃勃。不過誰在乎生意好不好呢，你問這做什麼？只能說，生活真是甜美啊！」")
                remove_answer("賣花車")
                add_answer("生活")
            elseif var_0007 == "生活" then
                add_dialogue("「只要有地方住、買得起食物，錢就夠用了，所以我覺得自己是個富足的人。每晚我都在溫婉淑女旅店小酌幾杯、高歌一曲。我有興隆的生意和有趣的工作，島上的每位居民都是我的好朋友。我對任何人不懷怨恨，也不再奢求更多。我從沒有理由感到孤單、憂慮或無聊。夫復何求呢？生活真是美好！」")
                remove_answer("生活")
            elseif var_0007 == "買賣" then
                if var_0003 == 7 then
                    if not var_0005 then
                        add_dialogue("「這座島上有許多美麗的姑娘，而且她們習慣收到來訪紳士送的花。要是你手上連一束花都沒有，那可就太失禮了！」")
                    else
                        add_dialogue("「這島上的紳士對女人的品味有個怪癖。只要女子身上佩帶著花，他們對她便有求必應。要是你身上沒戴花，他們可是會對你視若無睹的！」")
                    end
                    add_dialogue("「你肯定想買一些吧？」")
                    var_000A = select_option()
                    if var_000A then
                        add_dialogue("「一束花要 12 枚金幣。你還有興趣嗎？」")
                        var_000B = select_option()
                        if var_000B then
                            var_000C = get_party_gold() --- Guess: Checks inventory item
                            if var_000C >= 12 then
                                var_000D = add_party_items(true, 4, 359, 999, 1) --- Guess: Deducts item and checks inventory
                                if var_000D then
                                    add_dialogue("「這束花歸你了！」")
                                    remove_party_items(true, 359, 359, 644, 12) --- Guess: Deducts item and adds item
                                else
                                    add_dialogue("「你的雙手拿滿了東西，騰不出手拿花束！」")
                                end
                            else
                                add_dialogue("「你的錢不夠買花。但別灰心，等你手頭寬裕的時候，我一樣還在這裡賣花。」")
                            end
                        else
                            add_dialogue("「也許下次吧， " .. var_0001 .. "，」他微笑著回應道。")
                        end
                    else
                        add_dialogue("「那就改天吧。」")
                    end
                else
                    add_dialogue("「恐怕我的花店現在已經打烊了，但如果你在營業時間再來，我定能解決你這燃眉之急的用花需求。」")
                end
                remove_answer("買賣")
            elseif var_0007 == "陌生人" then
                add_dialogue("「島上有三個在船難中漂流上岸的陌生人。也許你會遇見他們。」")
                remove_answer("陌生人")
                set_flag(384, true)
            elseif var_0007 == "墜飾盒" then
                add_dialogue("「沒錯，我看到 Henry 拿著那個墜飾盒經過我的店門口，四處尋找 Constance。那一定是在他剛從 Katrina 手中拿到墜飾盒後不久的事。我會記得，是因為我當時還送了他一朵花，讓他轉交給 Constance。可憐的傢伙，等他終於找到她時，手上卻只剩那朵花能送她了。」")
                remove_answer("墜飾盒")
            elseif var_0007 == "Robin" then
                add_dialogue("「哎呀，他聽起來就像是那三個陌生人之一！我見過他。他講話的樣子像是想買花，結果卻徑直走掉了。後來我發現車上少了一束花。那無賴一定是順手牽羊偷走了！」")
                remove_answer("Robin")
            elseif var_0007 == "Battles" then
                add_dialogue("「他一定是島上那些遭遇船難的訪客之一。沒錯，當他們三個人走到我的賣花車旁時，他瞪了我一眼，看得我血液都涼了。我盡量不去理會他。我向來痛恨暴力。」")
                remove_answer("Battles")
            elseif var_0007 == "Leavell" then
                add_dialogue("「原來那就是其中一位不速之客的名字！稍早他們三人來到我的花車旁時，他跟我說話態度非常友善，但我一眼就看穿了他的虛偽。他嘴裡提到自己留意到了 Constance，但另外兩人立刻朝他打手勢要他閉嘴。」")
                remove_answer("Leavell")
            elseif var_0007 == "New Magincia" then
                add_dialogue("「我不是在這裡出生的。我年輕時才來到這裡。我父親是位貴族，比起讓我專心做研究，他更希望我整天數著金幣過日子。我曾周遊世界一陣子，直到最後落腳於此。這是一個非常特別的地方，跟全不列顛尼亞的任何地方都不一樣。所以你在這裡的時候，請幫我們好好愛護這片土地。」")
                remove_answer("New Magincia")
            elseif var_0007 == "告辭" then
                break
            end
        end
        add_dialogue("「好好享受人生吧，朋友。」")
    elseif eventid == 0 then
        var_0002 = get_schedule_time() -- part of the day (0-7)
        var_0003 = get_npc_name(137) --- Guess: Gets object ref
        get_schedule(137) --- Guess: Gets schedule
        if var_0003 == 7 then
            var_000E = random(1, 4) --- Guess: Generates random number between min and max
            if var_000E == 1 then
                var_000F = "「美麗的花朵啊！」"
            elseif var_000E == 2 then
                var_000F = "「我這兒有漂亮的花喔！」"
            elseif var_000E == 3 then
                var_000F = "「誰來買這些可愛的花兒呢？」"
            elseif var_000E == 4 then
                var_000F = "「你需要美麗的花朵！」"
            end
            bark(137, var_000F)
        else
            utility_npc_random_bark_1070(137) --- Guess: Triggers a game event
        end
    end
end