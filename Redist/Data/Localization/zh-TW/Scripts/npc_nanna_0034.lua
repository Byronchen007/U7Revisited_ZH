--- Best guess: Handles dialogue with Nanna, the Royal Nursery caretaker, discussing her role, the children, and social issues like taxes and class structure, with Fellowship ties.
function npc_nanna_0034(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    start_conversation()
    if eventid == 1 then
        switch_talk_to(34)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(34) --- Guess: Gets object state
        var_0002 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        if var_0000 == 7 then
            var_0003 = utility_distance_under_20_1020(26, 34) --- Guess: Checks time for Fellowship meeting
            if var_0003 then
                add_dialogue("因為你在友誼會集會期間打擾她，Nanna 嚴厲地瞪了你一眼，活像你以前遇過的小學老師。")
            else
                if get_flag(218) then
                    add_dialogue("「真不知道 Batlin 跑哪兒去了。他從來沒缺席過友誼會的集會！」")
                else
                    add_dialogue("「喔！你好！我現在不能停下來聊天，我正趕著去參加友誼會的集會呢！」")
                end
            end
            abort()
        end
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(163) then
            add_dialogue("你看見一位散發著慈祥和藹氣息的勞動階層老婦人。")
            set_flag(163, true)
        else
            add_dialogue("「是，請問有什麼我能幫你的嗎？」Nanna 問道。")
        end
        while true do
            coroutine.yield()
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("「喔，大家都直接叫我『Nanna』。」")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                add_dialogue("「我負責照看皇家育兒室。我是這群可愛孩子的保母。」")
                add_answer({"孩子們", "保母", "皇家育兒室"})
            elseif var_0004 == "皇家育兒室" then
                add_dialogue("「近年來不列顛尼亞出生了許多嬰兒，於是英明的不列顛王設立了這間育兒室。貴族男女們能享有這等優渥的待遇，好專心處理日常公務，真是再好不過了。」")
                remove_answer("皇家育兒室")
                add_answer("優渥待遇")
                if var_0001 == 7 then
                    if npc_id_in_party(2) then
                        second_speaker(2, 0, "「呼！聖者，你聞到我聞到的氣味了嗎？」")
                    end
                    var_0005 = npc_id_in_party(1) --- Guess: Checks player status
                    if var_0005 then
                        second_speaker(1, 0, "「我想那是尿布的味道，孩子。等將來有一天你當了父親，就會對這股味道再熟悉不過了。」")
                    end
                end
                remove_answer("皇家育兒室")
            elseif var_0004 == "保母" then
                add_dialogue("「嗯，我負責餵他們吃東西、換尿布，還會朗讀你看見散落在四周的那些書。幸好有 Sherry 幫我的忙。」")
                remove_answer("保母")
                add_answer({"Sherry", "書籍"})
            elseif var_0004 == "書籍" then
                add_dialogue("「那些是不列顛王從他的故鄉帶來的。對我們不列顛尼亞人來說十分新奇陌生，但孩子們照樣聽得津津有味。」")
                remove_answer("書籍")
            elseif var_0004 == "Sherry" then
                add_dialogue("「Sherry 是隻很特別的老鼠，在城堡裡住了非常、非常多年了。她會背誦故事給孩子們聽。」")
                remove_answer("Sherry")
            elseif var_0004 == "孩子們" then
                add_dialogue("「他們很可愛，不是嗎？每天似乎都在學到越來越多東西。大多數時候他們都讓人好開心。」Nanna 像說悄悄話般對你低語：「但有時候我真恨不得連同洗澡水一起把他們給倒出去！」")
                var_0006 = get_schedule_type(32) --- Guess: Gets object state
                if var_0006 == 25 then
                    add_dialogue("「孩子們這會兒一定在外面和 Sherry 一起玩呢。」")
                    add_answer("Sherry")
                end
                remove_answer("孩子們")
            elseif var_0004 == "優渥待遇" then
                add_dialogue("「是啊，這的確算是一種特權吧。不列顛尼亞的窮苦人家肯定沒有這種照料孩子的服務。有錢人確實佔盡優勢。」你察覺到她的語氣中帶著一絲苦澀。")
                remove_answer("優渥待遇")
                add_answer("優勢")
            elseif var_0004 == "優勢" then
                add_dialogue("「我絕無意抱怨。我很熱愛我的工作。但與許多貴族老爺夫人的想法相反，不列顛尼亞的階級分化比以往任何時候都更嚴重。賦稅重得令人喘不過氣。正如俗話所說，富者愈富，貧者愈貧。」")
                remove_answer("優勢")
                add_answer({"賦稅", "階級制度"})
            elseif var_0004 == "賦稅" then
                add_dialogue("「不列顛尼亞稅務議會把我們榨得一乾二淨。尤其是中下階層。」")
                remove_answer("賦稅")
            elseif var_0004 == "階級制度" then
                add_dialogue("「你瞧瞧四周吧！有富人住在富麗堂皇的城堡裡，而就在牆外，窮人卻只能棲身破屋陋巷。你知道石像鬼分有翼與無翼吧？我看人類也變得一樣四分五裂了。這片土地上再也沒有團結可言。這正是我加入友誼會的原因。」")
                remove_answer("階級制度")
                add_answer({"理念", "友誼會"})
                set_flag(130, true)
            elseif var_0004 == "友誼會" then
                utility_ship_1049() --- Guess: Explains Fellowship philosophy
                remove_answer("友誼會")
            elseif var_0004 == "理念" then
                if var_0002 then
                    add_dialogue("她注意到了你的徽章。「不過這些道理你早就明白了！」")
                else
                    add_dialogue("「你真的應該來參加一次集會，一定會獲益良多！」")
                    utility_ship_1050() --- Guess: Provides detailed Fellowship information
                end
                remove_answer("理念")
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你順心！有空記得常回來看看！」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(34) --- Guess: Triggers a game event
    end
end