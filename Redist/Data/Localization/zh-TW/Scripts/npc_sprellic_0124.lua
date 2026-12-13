--- Best guess: Manages Sprellic's dialogue, the timid innkeeper of The Bunk and Stool in Jhelom, discussing his predicament with stolen honor flag and impending duels, with flag-based resolutions and a detailed story.
function npc_sprellic_0124(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(124)
        end
        return
    end

    start_conversation()
    switch_talk_to(124)
    var_0000 = get_lord_or_lady()
    var_0001 = is_player_wearing_fellowship_medallion()
    var_0002 = false
    var_0003 = is_dead(get_npc_name(125))
    var_0004 = is_dead(get_npc_name(126))
    var_0005 = is_dead(get_npc_name(127))
    if var_0003 and var_0004 and var_0005 then
        var_0002 = true
    end
    if get_flag(360) and not get_flag(362) then
        add_answer("我有假旗幟")
    end
    if var_0002 or get_flag(362) then
        add_answer("你現在安全了")
        remove_answer("我有假旗幟")
    end
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(376) then
        add_dialogue("你看見一個瘦骨嶙峋、神情怯懦的男子，正戰戰兢兢地打量著你。")
        add_dialogue("「噢，天哪！」他驚呼道：「這次來的真的是聖者！請別傷害我，聖者！」")
        set_flag(376, true)
        add_answer("這次")
    else
        add_dialogue("「又見面了， " .. var_0000 .. "。」Sprellic 說道。")
    end
    if get_flag(390) and not get_flag(368) and not get_flag(362) then
        add_answer("代戰者")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我的名字是 Sprellic。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我在這 Jhelom 城裡經營床鋪與板凳旅店。」")
            add_answer({"Jhelom", "床鋪與板凳"})
        elseif answer == "床鋪與板凳" then
            add_dialogue("「那是鎮上的小酒館，傷痕圖書館的所有戰士都會來這裡買醉。要不是有 Ophelia 和 Daphne 看場子，他們每晚非把這裡拆了不可。」")
            if not get_flag(362) and not var_0002 then
                add_dialogue("「不過那也無所謂了，因為我很快就會沒命。」")
                add_answer("沒命？")
            end
            remove_answer("床鋪與板凳")
            add_answer({"Daphne", "Ophelia", "傷痕圖書館"})
        elseif answer == "Jhelom" then
            add_dialogue("「這是座戰士雲集的城鎮，人們整日靠彼此進行血腥決鬥來消磨時光。這裡根本不適合我，我當初真不該離開 Minoc！」")
            remove_answer("Jhelom")
        elseif answer == "傷痕圖書館" then
            add_dialogue("「那是 De Snel 大師所經營的戰士俱樂部！也是全不列顛尼亞最兇悍、最無情的戰士們的第二個家。」")
            remove_answer("傷痕圖書館")
        elseif answer == "Ophelia" then
            add_dialogue("「Ophelia 是我的女侍之一，長得美若天仙。要是客人在店裡鬧事連 Daphne 都壓不住，Ophelia 只要施展一點魅力就能擺平他們。」")
            remove_answer("Ophelia")
        elseif answer == "Daphne" then
            add_dialogue("「Daphne 也是我的女侍之一。她嘛，咳咳，體格頗為壯碩。要是 Ophelia 迷倒不了鬧事的客人，Daphne 就會直接把他們摔倒在地。」")
            remove_answer("Daphne")
        elseif (answer == "沒命？" or answer == "這次") then
            add_dialogue("「說來話長。我恐怕還沒講完就已經一命嗚呼了。」")
            remove_answer({"沒命？", "這次"})
            add_answer("故事")
        elseif answer == "故事" then
            add_dialogue("「我的遭遇十分離奇，或許會讓你感到困惑與不安。你確定真想聽嗎？」")
            var_0006 = ask_yes_no()
            if not var_0006 then
                add_dialogue("「那麼，希望我多少幫上了一點忙。永別了， " .. var_0000 .. ".\"")
                return
            end
            add_dialogue("「這一切都始於前天晚上。我剛好給 Ophelia 和 Daphne 放了晚假。那時有位陌生人來到我的旅店……一位非常古怪的陌生人。」")
            add_dialogue("「他……他自稱是『聖者』！」")
            add_dialogue("「……而我竟然信了，可見我這人有多容易上當！」")
            add_answer("陌生人")
            remove_answer("故事")
        elseif answer == "陌生人" then
            add_dialogue("「他古怪的程度，恐怕只有他的財富能與之相比。他包下了旅店裡的兩間房，只為了每張床都睡睡看，好親自決定哪一張最舒適。至於吃東西方面，他更是胃口大得驚人。」")
            if var_0001 then
                add_dialogue("「無意冒犯，但他同時也是友誼會的成員！」")
            else
                add_dialogue("「而且他還是友誼會的成員呢！」")
            end
            remove_answer("陌生人")
            add_answer({"食物", "古怪行徑"})
        elseif answer == "古怪行徑" then
            add_dialogue("「我只怕這名陌生人根本不是他所自稱的那號人物。我成了一場精心策劃、駭人聽聞的騙局下的受害者。」")
            remove_answer("古怪行徑")
        elseif answer == "食物" then
            add_dialogue("「那名陌生人把菜單上的每樣食物與酒水各點了一份，好讓他隨時想吃什麼，眼前就有什麼。我整整下廚忙了好幾個鐘頭。但更糟的還在後頭——他上床睡覺去了。」")
            remove_answer("食物")
            add_answer({"就寢", "下廚"})
        elseif answer == "下廚" then
            add_dialogue("「結果大部分的食物他根本一口都沒動！眼看菜都快放壞了，我只好全分送給別人！」")
            remove_answer("下廚")
        elseif answer == "就寢" then
            add_dialogue("「他上床之後，就一直抱怨太冷。我給他抱來一條又一條的毛毯，卻怎麼都不夠。最後，整間旅店所有的毛毯都蓋到他身上了，他竟然還嫌冷！」")
            remove_answer("就寢")
            add_answer("嫌冷")
        elseif answer == "嫌冷" then
            add_dialogue("「無計可施之下，我衝到大街上。當時已是三更半夜，所有店鋪都打烊了。我唯一能找到的，只有一面牆上掛著的某種舊掛毯。於是我就把它摘了下來。」")
            remove_answer("嫌冷")
            add_answer({"掛毯", "夜晚"})
        elseif answer == "夜晚" then
            add_dialogue("「說起來，現在回想當時走在夜風裡，其實那晚的氣溫還算宜人。唉，只怪當時我滿腦子只想著服侍那位陌生人能賺上一筆好酬勞，對別的事一概渾然不覺。我真是活該倒楣啊！」")
            remove_answer("夜晚")
        elseif answer == "掛毯" then
            add_dialogue("「回過神來，只見一個怒氣沖沖的女人正追在我後頭，不知為了什麼緣故竟想要殺了我！我好不容易甩掉她逃回旅店，替那名陌生人蓋上掛毯，他這才終於睡著。」")
            remove_answer("掛毯")
            add_answer({"睡著", "憤怒的女人"})
        elseif answer == "憤怒的女人" then
            add_dialogue("「其實我以前見過這個憤怒的女人，她偶爾會來我的小店光顧。只可惜，這卻是我們頭一回正式打照面。」")
            remove_answer("憤怒的女人")
        elseif answer == "睡著" then
            add_dialogue("「我也跟著睡了，只是睡過了頭。等我醒來時，那位客人早已不見蹤影。他非但沒付帳，還捲走了所有的毛毯，連那面掛毯也沒留下。我還沒來得及出去找他，就有一位訪客找上門來了。」")
            remove_answer("睡著")
            add_answer({"訪客", "不見蹤影"})
        elseif answer == "不見蹤影" then
            add_dialogue("「就如我說的，我被一名老練的騙子給耍了。他必定是個江洋大盜——而且至今仍逍遙法外！」")
            remove_answer("不見蹤影")
        elseif answer == "訪客" then
            add_dialogue("「來者正是前一晚追殺我的那個女人，她的名字叫 Syria。她說我從傷痕圖書館的牆上偷走了榮譽戰旗，還揚言除非我歸還戰旗，否則就要與我決一死戰。她的體型比我壯碩太多了！我試著向她解釋我還不出來，結果她直接揍了我一拳。痛死了，真的痛極了！」")
            remove_answer("訪客")
            add_answer({"決鬥", "挨打"})
        elseif answer == "挨打" then
            add_dialogue("「關於 Syria 小姐，我得說句公道話：她生氣的模樣其實挺動人的……至少，在她揍完我之後，我腦中浮現的她的幻影美得不得了。可悲的是，我還是醒過來了。」")
            remove_answer("挨打")
        elseif answer == "決鬥" then
            add_dialogue("「當天晚些時候，我碰見了一名叫 Vokes 的男子。他是傷痕圖書館的戰士。他要我交還榮譽戰旗，當我試著告訴他我辦不到時，他也揍了我。接著他向我下達死鬥戰帖，約在與 Syria 決鬥完之後緊接著開打。」")
            add_dialogue("「Vokes 離開後，我又撞見了一名叫 Timmons 的男子。他要求我把榮譽戰旗還給傷痕圖書館。我告訴他我辦不到，結果他也向我提出生死決鬥。我推說我沒空，他卻把決鬥時間硬生生排在與 Vokes 決鬥完之後。」")
            add_dialogue("「Timmons、Vokes 和 Syria 可是 Jhelom 最難纏的三大戰士。我連對付其中一個都毫無生還的指望，更別提一次面對三個了。那位神祕客人和榮譽戰旗早已下落不明。就連我的女侍們現在都在下注賭我會怎麼個死法！」")
            remove_answer("決鬥")
            add_answer({"死法", "Syria", "Vokes", "Timmons"})
        elseif answer == "Timmons" then
            add_dialogue("「Timmons 不久前才剛來到 Jhelom，關於他的事我一無所知。」")
            remove_answer("Timmons")
        elseif answer == "Vokes" then
            add_dialogue("「他是名無所畏懼的戰士，視每一場戰鬥為至樂。你可得小心他。」")
            remove_answer("Vokes")
        elseif answer == "Syria" then
            add_dialogue("「她其實並不像表面上看起來那麼兇惡。那女人脾氣暴躁是沒錯，但我敢說只要有機會深入認識她，她人肯定挺不錯的。若不是碰上這場倒楣事，我們說不定還有機會更了解彼此呢。」")
            remove_answer("Syria")
        elseif answer == "死法" then
            add_dialogue("「我活命的唯一希望，就是找一位能與 Jhelom 最兇悍的戰士們抗衡的代戰者。」")
            set_flag(390, true)
            remove_answer("死法")
            add_answer("代戰者")
        elseif answer == "代戰者" then
            add_dialogue("「聖者，你願意做我的代戰者嗎？」")
            var_0007 = ask_yes_no()
            if var_0007 then
                add_dialogue("Sprellic 感激涕零地跪倒在你面前。「聖者，你救了我一命！我真是感激不盡！」")
                set_flag(368, true)
            else
                add_dialogue("「喔，好吧。我也是走投無路才出此下策。」")
            end
            remove_answer("代戰者")
        elseif answer == "你現在安全了" then
            add_dialogue("你將事情已經解決的經過一五一十告訴了 Sprellic。")
            add_dialogue("Sprellic 簡直要五體投地親吻你的雙腳了。")
            add_dialogue("「我該如何報答你的大恩大德？你是我此生見過最高尚的人！我這輩子都欠你一份人情！萬分感謝！」")
            remove_answer("你現在安全了")
        elseif answer == "我有假旗幟" then
            add_dialogue("你告訴 Sprellic，Kliftin 替你製作了一面假戰旗。")
            add_dialogue("「真是太妙了！拜託！請你儘快將它交給 Syria！感謝你不辭辛勞相助！」")
            remove_answer("我有假旗幟")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「祝你安好，聖者。」")
    return
end