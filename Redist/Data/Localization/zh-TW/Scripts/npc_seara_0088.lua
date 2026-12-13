--- Best guess: Handles dialogue with Seara, a clockmaker in Minoc's Artist's Guild, discussing the Guild, the murders of Frederico and Tania, Sasha's involvement with the Fellowship, and the controversy over Owen's monument.
function npc_seara_0088(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 1 then
        switch_talk_to(88)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        var_0002 = get_schedule_time() -- part of the day (0-7)
        if not get_flag(275) then
            add_dialogue("你看見一名相貌俊秀、看起來極具藝術氣息的年輕男子。")
            set_flag(275, true)
        else
            add_dialogue("「你好， " .. var_0000 .. "，」Seara 說道。")
        end
        add_answer({"告辭", "職業", "姓名"})
        while true do
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「我名叫 Seara， " .. var_0000 .. "。很高興認識你。」")
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                if get_flag(287) then
                    add_dialogue("「我是我們 Minoc 當地藝術家公會的成員。」")
                    add_answer({"Minoc", "藝術家公會"})
                else
                    add_dialogue("「拜託， " .. var_0000 .. "，現在可不是這樣輕鬆閒聊的時候！要知道，就在離這兒不遠的地方，才剛發生了不是一起，而是兩起謀殺案！」")
                    set_flag(287, true)
                    add_answer("謀殺案")
                end
            elseif var_0003 == "藝術家公會" then
                add_dialogue("「是的，我們在 Minoc 設有藝術家公會。我正是其中一員。其他成員還有 Xanthia 和 Gladstone。你在那裡可以買到全不列顛尼亞最精良的工藝品。譬如我，就負責製作鐘錶。」")
                add_answer({"鐘錶", "Gladstone", "Xanthia"})
                remove_answer("藝術家公會")
            elseif var_0003 == "Xanthia" then
                add_dialogue("「Xanthia 是位才華洋溢的年輕女子。她製作的燭台極為精巧且獨樹一幟。」")
                remove_answer("Xanthia")
            elseif var_0003 == "Gladstone" then
                add_dialogue("「Gladstone 是名雕塑家兼玻璃吹製師。他同時也負責處理公會的大部分商業事務。」")
                remove_answer("Gladstone")
            elseif var_0003 == "鐘錶" then
                add_dialogue("「我製作各式各樣能精準報時到秒的鐘與懷錶。我很樂意賣給你一只，只不過我手頭上的訂單已經排到兩年之後了。」")
                remove_answer("鐘錶")
            elseif var_0003 == "Minoc" then
                add_dialogue("「在決定要建造那座紀念雕像之前——再加上如今這場謀殺案——我一直以為這座城鎮是個安居樂業的好地方。」")
                remove_answer("Minoc")
                add_answer({"謀殺案", "紀念雕像"})
            elseif var_0003 == "謀殺案" then
                add_dialogue("「真是太慘絕人寰了。Frederico 和 Tania 本來一直在尋找他們的兒子 Sasha。他離家出走去加入友誼會了。他們怎麼會遭逢這種橫禍？」Seara 緩緩地搖了搖頭。")
                remove_answer("謀殺案")
                add_answer("Sasha")
            elseif var_0003 == "Sasha" then
                if not get_flag(255) then
                    add_dialogue("「幾週前他進城打聽當地友誼會分會的下落時，我曾讓他在公會大廳借宿過一晚。他說要是父親知道他動了加入友誼會的念頭，肯定會打他，而我相信了他的話。Sasha 的父親確實可能是個嚴酷的人。這孩子本性其實不壞，只是跟我們許多人一樣在追尋真理罷了。可惜的是，他找錯了地方。」")
                    remove_answer("Sasha")
                    add_answer({"友誼會", "吉普賽人"})
                    set_flag(255, true)
                else
                    add_dialogue("「自從我們上次談過之後，我就再也沒見過 Sasha，也沒聽過他的消息了。我不知道他最後究竟有沒有加入友誼會。」")
                    remove_answer("Sasha")
                    add_answer("友誼會")
                end
            elseif var_0003 == "吉普賽人" then
                add_dialogue("「他們的營地就在城外。他們如今所剩的人數已經不多了。據我所知，Sasha 的阿姨 Margareta 是位非常了不起的占卜師。只要給她幾枚金幣，她就能告訴你許多對你大有用處的事情。」")
                remove_answer("吉普賽人")
            elseif var_0003 == "友誼會" then
                if var_0001 then
                    add_dialogue("「無意冒犯你，但我並不認同你的信仰。事實上，我認為你們友誼會口口聲聲談論什麼團結、信任與配得感，成員裡真正出自肺腑的恐怕寥寥無幾。不過 Sasha 也到了能自己做決定的年紀了，儘管我至今仍後悔那天晚上沒有送他回家。」")
                else
                    utility_ship_1049() --- Guess: Explains Fellowship philosophy
                    add_dialogue("「不，我並不是成員之類的，不過那套基本說詞我聽 Sasha 講過太多次了，都快背起來了。儘管我對友誼會毫無信仰，當時卻從沒試圖勸阻他加入。我想著 Sasha 已經長大，該開始為自己做決定了。如今我真是後悔莫及，早知如此，我一見到他就該立刻送他回家的。」")
                    remove_answer("理念")
                end
                remove_answer("友誼會")
            elseif var_0003 == "紀念雕像" then
                add_dialogue("「那個造船匠 Owen 真是個自以為是的蠢貨。他的雕像只不過是一座紀念碑，銘刻著他在這座城鎮裡挑起的所有傷害與惡意。我真不敢相信，如此毫無意義又拙劣顯眼的鬧劇，竟然會危及我們公會的未來。」")
                remove_answer("紀念雕像")
                add_answer("未來")
            elseif var_0003 == "未來" then
                add_dialogue("「這事你最好還是去問問 Gladstone。」")
                remove_answer("未來")
            elseif var_0003 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你有個愉快的一天， " .. var_0000 .. "。務必再來看我們啊。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(88) --- Guess: Triggers a game event
    end
end