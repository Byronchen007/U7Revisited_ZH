--- Best guess: Manages Blacktooth's dialogue in Buccaneer's Den, a pirate distrustful of Avatars and Fellowship members, with emotional ties to his former friend Mole.
function npc_blacktooth_0226(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B

    if eventid == 1 then
        switch_talk_to(226)
        var_0000 = get_player_name()
        var_0001 = is_player_wearing_fellowship_medallion()
        var_0002 = "聖者"
        var_0003 = get_npc_name(226)
        if not get_flag(675) then
            var_0004 = var_0000
        elseif not get_flag(676) then
            var_0004 = var_0002
        end
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        -- Offer Mole's message only after Mole has confessed (679) and before reconciliation (678).
        if get_flag(679) and not get_flag(678) then
            add_answer("Mole 說……")
        end
        if not get_flag(687) then
            add_dialogue("這名身材高大的中年海盜滿懷猜疑地打量著你。")
            add_dialogue("「在我正眼瞧你之前，我得先知道你是誰。」他的語氣充滿威脅。")
            var_0005 = utility_select_option_string_1035({var_0002, var_0000})
            if var_0005 == var_0000 then
                add_dialogue("這名海盜嘴裡嚼著某種東西，過了一會兒才回應。「嗨，」他終於開口說道。")
                set_flag(675, true)
                var_0004 = var_0000
            elseif var_0005 == var_0002 then
                add_dialogue("這名海盜的表情彷彿你剛侮辱了他的母親一般。")
                add_dialogue("「我……最……討……厭……聖者了！！」")
                add_dialogue("海盜朝地上吐了一口唾沫。「不過你看起來倒不像我上次碰到的那個聖者那麼像塊魚餌。好吧，我就跟你聊聊。」")
                set_flag(676, true)
                var_0004 = var_0002
            end
            set_flag(687, true)
        elseif get_flag(678) or not get_flag(677) then
            add_dialogue("「你想幹嘛？」Blacktooth 用充滿威脅的嗓音問道。「喔，原來是你， " .. var_0004 .. ".\"")
        else
            add_dialogue("「我還以為你不想當我的朋友呢！」Blacktooth 咕噥道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我就是 Blacktooth。瞧見沒？」海盜咧嘴一笑，露出了他的牙齒。")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「把聖者剁成魚餌！」他放聲大笑。「我受夠了那些四處亂竄、自稱是聖者的弱雞！我正在找一個上週來過這裡的特定聖者。一個身為友誼會成員的特定聖者！」")
                add_answer({"友誼會", "聖者"})
            elseif answer == "聖者" then
                add_dialogue("「他一週前來過這兒。竟敢想從我這兒順手牽羊摸走金幣！你想想！那混蛋好大的膽子！等我察覺他幹了什麼好事時，他早就溜之大吉了。」")
                remove_answer("聖者")
                add_answer("順手牽羊")
            elseif answer == "順手牽羊" then
                add_dialogue("「當時我們正在酒館裡打牌。該死的，他竟然從牌堆底下偷發牌。平時這類把戲我一眼就能看穿，但那傢伙手法真高明！」")
                if var_0001 then
                    add_dialogue("海盜注意到了你身上的友誼會徽章。「看來你也是他們的一員啊！」")
                end
                remove_answer("順手牽羊")
            elseif answer == "友誼會" then
                if var_0001 then
                    var_0006 = "「無意冒犯，不過 "
                else
                    var_0006 = "「天知地知你知我知， "
                end
                add_dialogue(var_0006 .. "我信不過他們。我覺得他們都在隱瞞些什麼。我覺得他們全都是騙子。就拿我的老朋友 Mole 來說吧。嗯，該說是我以前的老朋友 Mole。自從加入他們之後，他簡直判若兩人。」")
                remove_answer("友誼會")
                add_answer({"改變", "Mole"})
            elseif answer == "Mole" then
                add_dialogue("「他是另一個退休後住在島上的老海盜。我們做了好幾年的好哥們，但後來他加入了那個該死的友誼會。現在他覺得自己拉的屎都不臭了，你懂我的意思吧。」")
                remove_answer("Mole")
            elseif answer == "改變" then
                add_dialogue("「他拋棄了所有海盜的習氣！他現在成了個該死的聖人，每次見到我都要勸我加入友誼會。我現在避他唯恐不及。我受不了看到他這副德性，簡直氣得我熱血沸騰！」")
                add_dialogue("接著，在一瞬間的脆弱中，這名硬漢海盜低聲說道：「我也想念他。我們曾經是最好的搭檔。」你敢發誓他的眼眶裡閃著淚光。")
                var_0007 = npc_id_in_party(2)
                if var_0007 then
                    second_speaker(2, 0, "Spark 低聲嘟噥：「噢，拜託，像個男人點！」")
                    var_0008 = npc_id_in_party(4)
                    if var_0008 then
                        second_speaker(4, 0, "Dupre 轉過頭去，強忍著偷笑。")
                    end
                    switch_talk_to(226)
                end
                add_dialogue("你看得出這名海盜心情煩亂，於是決定讓他一個人靜靜。")
                if not get_flag(676) then
                    add_dialogue("「聖者果然都是這副德性，就這樣丟下我不管！」")
                end
                if var_0001 then
                    add_dialogue("「典型的友誼會成員！沒錯！別管我！滾開！」")
                end
                add_dialogue("「我就孤苦伶仃、一無所有地待在這裡算了！我的匕首呢？我要抹脖子自盡！！」")
                remove_answer("改變")
                set_flag(677, true)
                if get_flag(679) and not get_flag(678) then
                    add_answer("Mole 說……")
                end
            elseif answer == "Mole 說……" then
                add_dialogue("「他真的這麼說？真的嗎？」Blacktooth 看起來又快要哭出來了。")
                add_dialogue("「我得去找找他才行。謝謝你， " .. var_0004 .. "，謝謝你體諒我對此事的感受。」Blacktooth 給了你一個大大的擁抱，隨即轉身去尋找 Mole。")
                remove_answer("Mole 說……")
                set_flag(678, true)
                utility_set_party_quest_prop8_1041(20)
                set_schedule_type(226, 12)
                return
            elseif answer == "告辭" then
                if get_flag(678) or not get_flag(677) then
                    add_dialogue("「那就改天再聊吧。」")
                else
                    add_dialogue("「好啊，再見！走吧！到頭來大家都會丟下我一個人的！」")
                end
                break
            end
        end
    elseif eventid == 0 then
        var_0009 = get_schedule_type(get_npc_name(226))
        if var_0009 == 11 then
            var_000A = random2(4, 1)
            if var_000A == 1 then
                var_000B = "「哈！」"
            elseif var_000A == 2 then
                var_000B = "「停手！」"
            elseif var_000A == 3 then
                var_000B = "「該死！」"
            elseif var_000A == 4 then
                var_000B = "「該死的鸚鵡屎……」"
            end
            bark(226, var_000B)
        else
            utility_npc_random_bark_1070(226)
        end
    end
    return
end