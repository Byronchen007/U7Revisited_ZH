--- Best guess: Manages Syria's dialogue, a fighter at the Library of Scars in Jhelom, discussing her role, the stolen honor flag, and duels with Sprellic, with flag-based flag return and combat triggers.
function npc_syria_0126(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(126)
        end
        return
    end

    start_conversation()
    switch_talk_to(126)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_npc_name(126)
    var_0003 = get_npc_name(125)
    var_0004 = get_npc_name(127)
    var_0005 = npc_id_in_party(125)
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(360) and var_0001 ~= 4 then
        if not get_flag(362) then
            add_answer("歸還旗幟")
        end
    end
    if var_0001 == 4 then
        if get_flag(360) and not get_flag(362) then
            add_dialogue("「看來 Sprellic 那個懦夫已經把旗幟交給你，好讓你還給我們了。你最好乖乖交出來。」")
            var_0006 = remove_party_items(359, 359, 359, 286, 1)
            if var_0006 then
                add_dialogue("她從你手中接過旗幟。")
                add_dialogue("「這件事就此了結。但替我告訴 Sprellic 那隻蛆蟲，以後最好別再對別人的東西伸出賊手。」")
                set_flag(362, true)
                set_flag(356, true)
                utility_set_party_quest_prop8_1041(100)
                return
            else
                add_dialogue("「我們已經聽說我們的榮譽旗幟落到了你手上。顯然是 Sprellic 交給你，要你歸還給我們的。如果你打算私自留下它，那麼現在我們的恩怨就轉到你頭上了。」")
                utility_set_party_quest_prop8_1041(100)
                set_alignment(3, var_0002)
                set_alignment(3, var_0004)
                set_alignment(3, var_0003)
                set_schedule_type(0, var_0002)
                set_schedule_type(0, var_0004)
                set_schedule_type(0, var_0003)
                return
            end
        end
        if get_flag(368) and not get_flag(360) then
            add_dialogue("「你或許是為 Sprellic 而戰，但我可是為榮譽而戰！」")
            utility_set_party_quest_prop8_1041(100)
            set_alignment(3, var_0002)
            set_alignment(3, var_0004)
            set_alignment(3, var_0003)
            set_schedule_type(0, var_0002)
            set_schedule_type(0, var_0004)
            set_schedule_type(0, var_0003)
            return
        end
    else
        if get_flag(368) and not get_flag(360) then
            add_dialogue("「明天正午在決鬥場見！」")
            return
        end
        if not get_flag(360) then
            add_dialogue("「我們已經聽說我們的榮譽旗幟落到了你手上。顯然是 Sprellic 交給你，要你歸還給我們的。如果你打算私自留下它，那麼現在我們的恩怨就轉到你頭上了。」")
            add_dialogue("「準備受死吧！」")
            utility_set_party_quest_prop8_1041(100)
            set_alignment(3, var_0002)
            set_alignment(3, var_0004)
            set_alignment(3, var_0003)
            set_schedule_type(0, var_0002)
            set_schedule_type(0, var_0004)
            set_schedule_type(0, var_0003)
            return
        end
    end
    if not get_flag(376) then
        add_dialogue("站在你面前的是一位體格修長健美的女戰士，她的雙眼流露出對危險習以為常的神情。")
        set_flag(376, true)
    else
        add_dialogue("「看來我們又見面了，」Syria 說道。")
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
            add_dialogue("「我是 Syria，來自南方的戰士。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我剛結束上一次的傭兵遠行，目前正在休息。我在 Jhelom 的傷痕圖書館裡，向格鬥導師 De Snel 習藝。」")
            add_answer({"傷痕圖書館", "De Snel", "Jhelom"})
        elseif answer == "Jhelom" then
            add_dialogue("「這是一座屬於戰士與決鬥的城市。如果你不喜歡這裡的風氣，那就離開。人們為了各式各樣的理由在這裡決鬥。我也有我自己的理由。」")
            add_answer("決鬥")
            remove_answer("Jhelom")
        elseif answer == "決鬥" then
            if not get_flag(356) then
                add_dialogue("「毫無疑問，就是 Sprellic 拿走了我們武館的榮譽旗幟。如果他不想進行決鬥，只要把旗幟還來就行了。」")
                add_answer({"歸還", "Sprellic"})
            else
                add_dialogue("「真可惜沒能給那個小傻瓜一點教訓。不過，我們已經挽回了榮譽，這樣就夠了。至少目前是這樣。」")
                add_answer("Sprellic")
            end
            remove_answer("決鬥")
        elseif answer == "歸還" then
            add_dialogue("「既然 Sprellic 沒有這麼做，這就證明他是誠心要對我們做出如此嚴重的侮辱。」")
            if var_0005 then
                switch_talk_to(125)
                add_dialogue("「而我也會好好『回敬』他一番——一劍貫穿他的心臟！」")
                _hide_npc(125)
                switch_talk_to(126)
            end
            remove_answer("歸還")
        elseif answer == "Sprellic" then
            if not get_flag(356) then
                add_dialogue("「Sprellic 偷走我們武館的榮譽旗幟時，正好是我在站崗。我親眼看見他拿走了旗幟，卻在夜色陰影中跟丟了他。因為放跑了竊賊，我受了十記鞭刑。這筆帳我一定要跟他算清楚。」")
            else
                add_dialogue("「真可惜沒能給那個小傻瓜一點教訓。或許我們也算給過他教訓了。為了他自己好，他最好給我牢牢記住。」")
            end
            remove_answer("Sprellic")
        elseif answer == "傷痕圖書館" then
            add_dialogue("「傷痕圖書館是全不列顛尼亞最偉大的戰士公會。」")
            if var_0005 then
                switch_talk_to(125)
                add_dialogue("「說得好！說得好！」")
                _hide_npc(125)
                switch_talk_to(126)
            end
            remove_answer("傷痕圖書館")
        elseif answer == "De Snel" then
            add_dialogue("「De Snel 大師傳授的是一種純粹的格鬥流派，能帶領你超越過往所學的一切武藝。他是個偉大的人。」")
            remove_answer("De Snel")
        elseif answer == "歸還旗幟" then
            add_dialogue("「我聽說 Sprellic 那個懦夫已經把旗幟交給你，好讓你還給我們了。你最好乖乖交出來。」")
            var_0006 = remove_party_items(359, 359, 359, 286, 1)
            if var_0006 then
                add_dialogue("她從你手中接過旗幟。")
                add_dialogue("「這件事就此了結。但替我告訴 Sprellic 那隻蛆蟲，以後最好別再對別人的東西伸出賊手。」")
                set_flag(362, true)
                set_flag(356, true)
                utility_set_party_quest_prop8_1041(100)
            else
                add_dialogue("「我們已經聽說我們的榮譽旗幟落到了你手上。顯然是 Sprellic 交給你，要你歸還給我們的。如果你打算私自留下它，那麼現在我們的恩怨就轉到你頭上了。」")
                if var_0001 ~= 4 then
                    add_dialogue("「明天正午在決鬥場見！」")
                else
                    add_dialogue("「準備受死吧！」")
                    utility_set_party_quest_prop8_1041(100)
                    set_alignment(3, var_0002)
                    set_alignment(3, var_0004)
                    set_alignment(3, var_0003)
                    set_schedule_type(0, var_0002)
                    set_schedule_type(0, var_0004)
                    set_schedule_type(0, var_0003)
                end
            end
            remove_answer("歸還旗幟")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「我們不歡迎插手我們私事的人。我們會盯著你的。」")
    return
end