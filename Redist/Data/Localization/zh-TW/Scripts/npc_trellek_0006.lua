--- Best guess: Handles dialogue with Trellek the Emp, discussing his role, family, and a whistle to talk to wisps, with conditions for joining.
function npc_trellek_0006(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F

    start_conversation()
    if eventid == 1 then
        var_0000 = get_player_name()
        var_0001 = "聖者"
        var_0002 = get_party_members()
        var_0003 = false
        var_0004 = get_npc_name(6) --- Guess: Retrieves object reference from ID
        var_0005 = get_npc_name(10) --- Guess: Retrieves object reference from ID
        var_0006 = check_inventory(359, 359, 772, 1, 357)
        switch_talk_to(6)
        -- Usecode Func0406. Flag 340: the Emps have had honey and will talk.
        -- 310 / 311: he calls you by your name / "Avatar". 312: Taylor told you
        -- about the wisps. 226: you know of Julius.
        if not get_flag(340) then
            if not var_0006 then
                add_dialogue("那生物對你不予理睬。")
                abort()
            else
                npc_ape_honey_request_1006()
            end
        end
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(310) then
            var_0007 = var_0000
        end
        if get_flag(311) then
            var_0007 = var_0001
        end
        if not get_flag(25) then
            if not get_flag(316) then
                add_dialogue("那隻似猿的生物專注地端詳了你好幾分鐘。隨後，牠聳了聳肩，謹慎地向你走來。「我是 Trellek。你的名字是？」")
                save_answers()
                var_0008 = ask_answer({var_0001, var_0000})
                if var_0008 == var_0000 then
                    set_flag(310, true)
                end
                if var_0008 == var_0001 then
                    set_flag(311, true)
                end
                set_flag(316, true)
                set_flag(25, true)
            else
                add_dialogue("這名森靈專注地端詳了你好幾分鐘。隨後，牠聳了聳肩，謹慎地向你走來。「我是 Trellek。你的名字是？」")
                save_answers()
                var_0008 = ask_answer({var_0001, var_0000})
                if var_0008 == var_0000 then
                    set_flag(310, true)
                    var_0007 = var_0000
                end
                if var_0008 == var_0001 then
                    set_flag(311, true)
                    var_0007 = var_0001
                end
                set_flag(25, true)
            end
            add_dialogue("「向你致以問候。」")
        else
            add_dialogue("「向你致以問候， " .. tostring(var_0007) .. ".\"")
        end
        if get_flag(312) and not get_flag(342) then
            if get_flag(344) then
                if get_flag(341) then
                    if not get_flag(342) then
                        add_answer("Saralek 的主意")
                    end
                else
                    add_answer("未獲准許")
                end
            elseif not get_flag(306) then
                add_answer("幽光")
            end
        end
        if get_flag(226) then
            add_answer("Julius")
        end
        if get_flag(337) and not get_flag(306) then
            add_answer("入隊")
        end
        while true do
            var_0009 = get_answer()
            if var_0009 == "姓名" then
                add_dialogue("「我的名字依然是 Trellek。」")
                remove_answer("姓名")
            elseif var_0009 == "職業" then
                add_dialogue("牠露出困惑的神情。~~「『職業』一詞的含義對我而言並不明確。你所指的詞莫非是『工作』？」")
                var_000A = select_option()
                if var_000A then
                    add_dialogue("「我是食物的採集者。」")
                    add_answer("採集者")
                else
                    add_dialogue("「並沒有職業為我所擁有。」")
                end
            elseif var_0009 == "採集者" then
                add_dialogue("「所有森靈皆是食物採集者。主要是果實為我們所尋覓。」")
                remove_answer("採集者")
                add_answer({"森靈", "果實"})
            elseif var_0009 == "果實" then
                add_dialogue("「果實滋味美妙，就像你送給我們的蜂蜜一樣！」")
                remove_answer("果實")
            elseif var_0009 == "森靈" then
                add_dialogue("「我是一名森靈。Saralek 是一名森靈。Salamon 是一名森靈。至於你，」牠微笑道，「則是一名人類。」")
                remove_answer("森靈")
                add_answer({"Salamon", "Saralek"})
            elseif var_0009 == "Saralek" then
                add_dialogue("「Saralek 是我的伴侶。『妻子』便是你們對她的稱呼。我的家便是她的家。」")
                add_answer("家")
                remove_answer("Saralek")
            elseif var_0009 == "家" then
                add_dialogue("「銀葉樹便是我們的家，」牠點點頭說。")
                remove_answer("家")
                add_answer("銀葉樹")
            elseif var_0009 == "銀葉樹" then
                add_dialogue("「銀葉樹無法被我以人類的詞彙來解釋。我很抱歉。另一名人類應當被你詢問？」牠聳了聳肩，把人類的動作模仿得惟妙惟肖。")
                remove_answer("銀葉樹")
            elseif var_0009 == "Salamon" then
                add_dialogue("「Salamon 是最有智慧的森靈。許多人類曾被她見過。『許多』事物曾被她看過。她非常經驗豐富且博學多聞。」")
                remove_answer("Salamon")
            elseif var_0009 == "幽光" then
                add_dialogue("「幽光為我所知曉，」牠點頭道。「幽光可在樹林裡被找到。請問你有何疑問？」")
                add_answer({"與幽光交談", "樹林"})
                remove_answer("幽光")
            elseif var_0009 == "未獲准許" then
                add_dialogue("「與幽光交談仍是你的願望？那麼幫助你便是我的目標。一支口哨可以被我製作出來。」")
                remove_answer("未獲准許")
                add_answer("口哨")
            elseif var_0009 == "Saralek 的主意" then
                add_dialogue("「我的伴侶所言甚是。一支口哨可以被我製作出來。」")
                add_answer("口哨")
                remove_answer("Saralek 的主意")
            elseif var_0009 == "樹林" then
                add_dialogue("「幽光的居所位於森林中央山中的一座石造建築內。」")
                remove_answer("樹林")
            elseif var_0009 == "口哨" then
                add_dialogue("「當交談由我們進行時，會有一種哨音被森靈發出。該聲音的模仿可以由一支特殊的口哨來製造，」牠興致勃勃地說。~~牠隨即開始迅速在四周尋找一根枯死、中空且掉落的樹枝。不久，牠找到了一根令牠滿意的樹枝。顯然有些不好意思，牠背對著你，做出類似從酒壺拔出木塞的動作。~~過了幾分鐘後，牠轉過身來，將那支口哨遞給了你。")
                var_000B = add_party_items(false, 1, 359, 693, 1) --- Guess: Adds item to inventory
                if var_000B then
                    add_dialogue("「這是你的口哨。」")
                    utility_set_party_quest_prop8_1041(50) --- Guess: Adds whistle item to inventory
                    set_flag(342, true)
                else
                    add_dialogue("「你必須攜帶較少的物品，才能收下這支口哨。」")
                end
                remove_answer("口哨")
            elseif var_0009 == "與幽光交談" then
                add_dialogue("「你的話語令人費解。由我來與幽光交談，是你所希望的嗎？」")
                var_000C = select_option()
                if var_000C then
                    add_dialogue("牠環顧四周，似乎在察看這片區域。~~ 「這裡並沒有幽光可以交談。」")
                    add_answer("前往那裡")
                else
                    add_dialogue("「你的意願並未傳達給我。」牠聳聳肩。")
                end
                remove_answer("與幽光交談")
            elseif var_0009 == "Julius" then
                play_music(0, 26)
                add_dialogue("「Julius 是個善良的人類。他的偉大事蹟是在多年以前的一場大火中拯救了森靈一家。」牠直視著你。~~「然而，他的故事卻十分悲傷，他因體內吸入過多濃煙而身亡。他的遺體安葬在修道院附近的墓園裡。他是森靈口中所稱『英雄』的人類。」")
                set_flag(297, true)
                remove_answer("Julius")
            elseif var_0009 == "前往那裡" or var_0009 == "入隊" then
                add_dialogue("「你的願望是讓我與你同行？」")
                var_000D = select_option()
                if var_000D then
                    add_dialogue("「那亦是我的願望。但那並非我的妻子 Saralek 的願望。必須先獲得她的准許才行。」")
                    set_flag(306, true)
                else
                    add_dialogue("「你真是古怪， " .. var_0007 .. ".\"")
                end
                var_000E = true
                remove_answer({"入隊", "前往那裡"})
            elseif var_0009 == "告辭" then
                break
            end
        end
        add_dialogue("「祝願好運降臨於你。」")
    elseif eventid == 0 then
        var_000F = get_schedule(6) --- Guess: Checks game state or timer
        var_000D = get_npc_name(6) --- Guess: Retrieves object reference from ID
        var_000E = get_schedule_type(6) --- Guess: Gets object state
        var_000F = random(1, 4)
        var_0006 = check_inventory(359, 359, 772, 1, 357)
        if var_000E == 11 and var_0006 then
            if var_000F == 1 then
                var_000F = "「向你致以問候。」"
            elseif var_000F == 2 then
                var_000F = "「向你道聲你好。」"
            elseif var_000F == 3 then
                var_000F = "「祝願你有個美好的一天。」"
            elseif var_000F == 4 then
                var_000F = "「今日天氣甚好。」"
            end
        end
        if var_000E == 14 then
            var_000F = "「Zzzzz……」"
        end
        bark(6, var_000F)
    end
end