--- Best guess: Handles dialogue with Candice, the Royal Museum curator, discussing exhibits, Avatar artifacts, and her involvement with The Fellowship, hinting at a secret affair with the Mayor.
function npc_candice_0041(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    start_conversation()
    if eventid == 1 then
        switch_talk_to(41)
        var_0000 = get_schedule_type(41) --- Guess: Gets object state
        var_0001 = is_player_wearing_fellowship_medallion() --- Guess: Checks Fellowship membership
        var_0002 = get_schedule_time() -- part of the day (0-7)
        if var_0002 == 7 then
            var_0003 = utility_distance_under_20_1020(26, 41) --- Guess: Checks time for Fellowship meeting
            if var_0003 then
                add_dialogue("Candice 正全神貫注地聆聽友誼會的集會。")
                abort()
            else
                if get_flag(218) then
                    add_dialogue("「你見到 Batlin 了嗎？他還沒有出席這場友誼會集會！」")
                else
                    add_dialogue("「喔！我不能停下來跟你說話！我參加友誼會集會要遲到了！」")
                end
                abort()
            end
        end
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(170) then
            add_dialogue("眼前是一位聰慧的女子，看起來比實際年齡年輕許多。")
            add_dialogue("「哇！真是聞名不如見面！竟是聖者本人！你來到 Britain 的消息早已傳開了！」")
            set_flag(170, true)
        else
            if var_0002 == 0 then
                var_0004 = npc_id_in_party(43) --- Guess: Checks player status
                if var_0004 then
                    add_dialogue("Candice 看起來似乎心中有鬼。她朝你輕輕揮了揮手，卻一言不發，轉頭看向 Patterson，希望由他來開口應對。")
                    abort()
                else
                    add_dialogue("「有何貴幹，聖者？」Candice 說道。")
                end
            else
                add_dialogue("「有何貴幹，聖者？」Candice 說道。")
            end
        end
        while true do
            coroutine.yield()
            var_0005 = get_answer()
            if var_0005 == "姓名" then
                add_dialogue("「我叫 Candice，」她開朗地說道：「能見到聖者真是我的榮幸！」她行了個屈膝禮。")
                remove_answer("姓名")
            elseif var_0005 == "職業" then
                add_dialogue("「我是皇家博物館的館長。」")
                if var_0000 == 7 then
                    add_dialogue("「關於任何館內展品，請儘管發問。」")
                else
                    add_dialogue("「希望博物館開館時能在那裡見到你。」")
                end
                add_dialogue("「其餘的時間我都用來協助友誼會的事務。」")
                add_answer({"友誼會", "館內展品", "皇家博物館"})
            elseif var_0005 == "皇家博物館" then
                add_dialogue("「這座博物館佇立在 Britain 已有許多年了，裡頭收藏了許多歷史文物與藝術作品。」")
                remove_answer("皇家博物館")
                add_answer({"藝術作品", "歷史文物"})
            elseif var_0005 == "館內展品" then
                if var_0000 == 7 then
                    add_dialogue("「我們剛開放了一個你可能會感興趣的特展區——『聖者文物』展覽！」")
                    add_answer("聖者文物")
                else
                    add_dialogue("「等博物館開館時過來看看吧！」")
                end
                remove_answer("館內展品")
            elseif var_0005 == "歷史文物" then
                add_dialogue("「館內藏有早期不列顛尼亞的遺物，甚至還有來自三大黑暗時代的珍藏——那時不列顛尼亞還被稱為索沙利亞呢。」")
                remove_answer("歷史文物")
            elseif var_0005 == "聖者文物" then
                add_dialogue("「這個嘛，你肯定認得它們，這些可都是貨真價實的真品！像是白銀號角還有八顆符石。我聽說這些石頭以前是用來傳送的，要是現在的法師們沒有神智錯亂，他們就能對石頭施展『Recall』法術來傳送到不列顛尼亞的特定地點。我也聽說只要對其中一顆施展『Mark』法術，就能重新設定傳送的位置！不過我想那些法術現在大概全都失靈了吧。」")
                var_0005 = npc_id_in_party(1) --- Guess: Checks player status
                if var_0005 then
                    second_speaker(1, 0, "Iolo 湊近你低聲說道：「呃，聖者，你知道我向來不贊同偷竊。不過，呃，我倒覺得這些石頭對我們或許大有用處。等博物館閉館後我們再回來一趟如何，你懂我的意思吧？說到底，這些東西嚴格來說本來就屬於你啊！」")
                end
                remove_answer("聖者文物")
            elseif var_0005 == "藝術作品" then
                add_dialogue("「不列顛尼亞以這些將作品捐贈給博物館的藝術家為榮。你在全國各地都能看到不列顛尼亞藝術家 Watson、Richard Fox、Randi Frank、Glen Johnson 與 Denis Loubet 的創作。」")
                remove_answer("藝術作品")
            elseif var_0005 == "友誼會" then
                if not var_0001 then
                    add_dialogue("「我們每天傍晚都會在會館聚會，你一定要來看看！」")
                else
                    add_dialogue("「事到如今你肯定對友誼會瞭若指掌了！希望能在晚間聚會上見到你！」")
                end
                add_dialogue("「友誼會賦予了我崇高的人生目標。我結交了新朋友，甚至還找到了真愛！」她咯咯笑了起來。「哎呀！我把自己的祕密說漏嘴了！我不能談這件事的。請忘掉我剛剛說的話，好嗎？」")
                remove_answer("友誼會")
                add_answer({"祕密", "人生目標"})
            elseif var_0005 == "人生目標" then
                add_dialogue("「我想在友誼會中獲得更高層次的接納，我想聽見那『聲音』。那是我唯一真正的目標。」")
                remove_answer("人生目標")
                add_answer("聲音")
            elseif var_0005 == "聲音" then
                add_dialogue("「難道你不知道嗎？加入友誼會的時間越長，就越有機會聽見那『聲音』。據說那是個男人的聲音——也許是在夢裡，也許是在你專心致志的時候——那聲音會告訴你一些事情，給你一些建議。其實我也不是很清楚，我還沒聽見過呢，所以我也只是轉述其他比我幸運的人告訴我的話。」")
                remove_answer("聲音")
                set_flag(140, true)
            elseif var_0005 == "祕密" then
                add_dialogue("「什麼祕密？我才『沒有』什麼祕密呢！剛才只是口誤。我真的不能跟任何人說起這件事。天啊，要是傳出去市長和我……我是說，嗯，『能不能』……呃，請你忘掉我說過任何話好嗎？」")
                add_dialogue("Candice 臉漲得通紅，轉過頭去。")
                set_flag(128, true)
                abort()
            elseif var_0005 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你順心，聖者。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(41) --- Guess: Triggers a game event
    end
end