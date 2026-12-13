--- Best guess: Handles dialogue with Dupre in Jhelom, discussing his knighthood, local duelling, and party dynamics, with options to join or leave.
function npc_dupre_0004(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C, var_000D, var_000E, var_000F, var_0010, var_0011, var_0012, var_0013

    start_conversation()
    if eventid == 1 then
        switch_talk_to(4)
        -- Flag 747: Dupre left the party after catching the Avatar stealing.
        -- (Inverted `not get_flag` made this fire on every normal greeting.)
        if get_flag(747) then
            if get_timer(11) < 1 then
                add_dialogue("「抱歉，我不與竊賊為伍。」")
                abort()
            else
                add_dialogue("「好吧，想來你也已經記取教訓了。我會重新加入。」")
                add_to_party(4)
                set_flag(747, false)
                set_flag(365, true)
                abort()
            end
        end
        var_0000 = get_lord_or_lady()
        var_0001 = get_party_members()
        var_0002 = get_npc_name(4)
        var_0003 = get_player_name()
        var_0004 = npc_id_in_party(1) -- Iolo
        var_0005 = npc_id_in_party(3) -- Shamino
        var_0006 = npc_id_in_party(2) -- Spark
        var_0007 = is_dead(get_npc_name(1))
        var_0008 = is_dead(get_npc_name(3))
        var_0009 = is_dead(get_npc_name(2))
        var_000A = is_dead(get_npc_name(124)) -- Sprellic
        var_000B = is_dead(get_npc_name(125)) -- fighters
        var_000C = is_dead(get_npc_name(126))
        var_000D = is_dead(get_npc_name(127))
        var_000E = is_player_wearing_fellowship_medallion()
        add_answer({"告辭", "職業", "姓名"})
        if npc_id_in_party(4) then
            add_answer("離隊")
        end
        -- Berate joining The Fellowship only if the Avatar actually joined / wears the medallion.
        if get_flag(6) or var_000E then
            add_answer("友誼會")
        end
        if var_0006 then
            add_answer("Spark")
        end
        if not get_flag(23) then
            add_dialogue("你看見摯友 Dupre 那張熟悉的面孔。儘管年長了幾歲，他看起來依然一如往常地灑脫幽默。")
            set_flag(23, true)
        else
            add_dialogue("「我能為你效什麼勞呢， " .. var_0003 .. "？」Dupre 爵士問道。")
        end
        while true do
            var_000F = get_answer()
            if var_000F == "姓名" then
                add_dialogue("「怎麼，你認不出我了嗎？是我，不列顛王啊！」他大笑著說。「你見到老友 Dupre，難道還認不出來嗎， " .. var_0003 .. "?\"")
                if var_0005 then
                    second_speaker(3, 0, "「別這麼謙虛了，Dupre 爵士。你該告訴聖者，自上次一別後你已受封為爵士了。」")
                    add_dialogue("Dupre 爵士顯得有些不好意思。「嗯，沒錯，我正打算說到這件事呢。」")
                elseif var_0004 then
                    second_speaker(1, 0, "「別這麼謙虛了，Dupre 爵士。你該告訴聖者，自上次一別後你已受封為爵士了。」")
                    add_dialogue("Dupre 爵士顯得有些不好意思。「嗯，沒錯，我正打算說到這件事呢。」")
                end
                remove_answer("姓名")
            elseif var_000F == "職業" then
                if not get_flag(365) and not npc_id_in_party(4) then
                    add_dialogue("「我有好一陣子沒見到咱們的老朋友了。目前我正在對不列顛尼亞各地的酒館進行一番考察，眼下大約進行到一半。不過這些都攔不住我再次與你一同冒險， " .. var_0003 .. ".\"")
                    add_answer({"入隊", "Jhelom", "老朋友"})
                else
                    add_dialogue("「我眼下的職責，就是盡可能讓你和你的夥伴們少惹麻煩！」他眨了眨眼，對你露出爽朗的微笑。")
                    add_answer("老朋友")
                end
            elseif var_000F == "老朋友" then
                add_dialogue("「咱們的老朋友——Iolo 和 Shamino 呀。」")
                remove_answer("老朋友")
                add_answer({"Shamino", "Iolo"})
            elseif var_000F == "入隊" then
                var_0001 = get_party_members()
                var_0010 = 0
                if type(var_0001) == "table" then
                    var_0010 = #var_0001
                end
                if var_0010 < 8 then
                    add_dialogue("「能再次與你同行冒險，是我的榮幸，也是莫大的樂事。」")
                    set_flag(365, true)
                    add_to_party(4)
                    add_answer("離隊")
                else
                    add_dialogue("「嗯，人太多了，我可不喜歡這麼擠。等你的隊伍少一兩個人再來找我吧。」")
                end
                remove_answer("入隊")
            elseif var_000F == "離隊" then
                add_dialogue("「你是想讓我在這裡等候，還是真的要我離隊回家？」")
                save_answers()
                var_0013 = ask_answer({"回家", "在此等候"})
                if var_0013 == "在此等候" then
                    add_dialogue("「好吧，我就在此靜候你的歸來。」")
                    remove_from_party(4)
                    set_flag(365, false)
                    set_schedule_type(4, 15)
                    abort()
                else
                    add_dialogue("「既然你執意如此，我便就此告辭。若日後還用得著我，儘管開口便是。」他轉過身去，顯然相當失望。")
                    remove_from_party(4)
                    set_flag(365, false)
                    set_schedule_type(4, 11)
                    abort()
                end
            elseif var_000F == "Jhelom" then
                add_dialogue("「這裡有點像你上回來訪時不列顛尼亞的往日風貌，只是更加嗜血罷了。Jhelom 這裡的流行消遣就是決鬥。」")
                remove_answer("Jhelom")
                add_answer({"決鬥", "往日"})
            elseif var_000F == "往日" then
                add_dialogue("「這兒的人至今仍相信，任何問題都能靠揮拳頭或捅人一刀來解決。他們讓我想起那段更原始卻也更單純的歲月。或許人們住在這兒，正是為了逃避現世的煩擾吧。」")
                remove_answer("往日")
            elseif var_000F == "決鬥" then
                if not get_flag(362) then
                    if not var_000B and not var_000C and not var_000D then
                        add_dialogue("「眼下全城都在議論三名本地鬥士，他們全都向另一個人發出了決鬥戰書。被挑戰的那位名叫 Sprellic。」")
                        add_answer({"Sprellic", "鬥士"})
                    else
                        add_dialogue("「如今 Jhelom 那幾個本地惡霸遭到痛懲之後，城裡的風波或許會平息一陣子。不過我看也撐不了多久就是了。」")
                    end
                else
                    add_dialogue("「既然你向全城證明了爭端不必流血也能化解，Jhelom 或許能暫時安寧一陣子。不過我對此深表懷疑。」")
                end
                remove_answer("決鬥")
            elseif var_000F == "Sprellic" then
                if var_000A then
                    add_dialogue("「我們始終沒能替那位名叫 Sprellic 的旅店老闆出面調解，我心裡總覺得有些過意不去。當時他真的很需要我們的幫助。」Dupre 的眼神顯得有些黯然。")
                elseif not get_flag(362) then
                    if not var_000B and not var_000C and not var_000D then
                        add_dialogue("「我懷疑他這輩子根本沒拿過劍。我下注向來喜歡押冷門，但就算是我，也不會拿自己的銀子開玩笑去押他贏。那傢伙根本不是什麼鬥士，他只是個旅店老闆啊！」")
                        add_answer({"旅店老闆", "有勇無謀"})
                    else
                        add_dialogue("「你救了 Sprellic 那個可憐的小人物一命。他還真是給自己惹了天大的麻煩。」Dupre 忍不住咧嘴一笑。「不過，結果圓滿就好。」")
                    end
                end
                remove_answer("Sprellic")
            elseif var_000F == "有勇無謀" then
                add_dialogue("「對這位 Sprellic 老兄來說，說他有勇無謀都算是抬舉他了！他看起來這輩子從沒跟人打過架。我真搞不懂他為何會去挑釁別人決鬥，實在令人費解。」")
                remove_answer("有勇無謀")
                -- Flag 390: Avatar has heard Sprellic's side (needed to tell Dupre).
                if get_flag(390) then
                    add_answer("誤會")
                end
            elseif var_000F == "誤會" then
                add_dialogue("你把 Sprellic 告訴你的事轉述給 Dupre 聽。「唔……看來我先前對那個人太苛刻了。我想你——呃，我們——應該替他做點什麼！」")
                remove_answer("誤會")
            elseif var_000F == "旅店老闆" then
                if not get_flag(390) then
                    add_dialogue("「我不清楚他這件事的來龍去脈，但你可以親自去問他。他大約一個小時前回到家裡就沒再出來過。他肯定是在找什麼東西，而且找得十分焦頭爛額。」")
                else
                    add_dialogue("「那可憐人一直躲在家裡不肯出來。」")
                end
                remove_answer("旅店老闆")
            elseif var_000F == "Iolo" then
                if var_0007 then
                    add_dialogue("「我們可憐的朋友 Iolo 竟遭此橫禍，真是太慘了。趁著還有機會讓他起死回生，我們得趕緊把他的遺體送到治療師那裡。我真的好想念他。」")
                elseif var_0004 then
                    add_dialogue("\"" .. var_0003 .. "，有個奇怪的老頭一直跟著你，而且他長得還有點像 Iolo！這真是太古怪了。」")
                    second_speaker(1, 0, "「肯定是酒喝多了讓你眼花，Dupre 爵士。」")
                    add_dialogue("「那你待會兒可得陪我喝一杯才行，好讓你跟上我的進度。」")
                else
                    add_dialogue("「我們應該去找找 Iolo 那老頑童，請他也加入我們才對。」")
                end
                remove_answer("Iolo")
            elseif var_000F == "鬥士" then
                add_dialogue("「兩男一女。他們的名字分別叫做 Timmons、Vokes 和 Syria。」")
                remove_answer("鬥士")
            elseif var_000F == "Shamino" then
                if var_0008 then
                    add_dialogue("「咱們的好戰友 Shamino 竟落得如此下場，真是令人哀痛。我們會深切懷念他的。我們必須設法將他的遺體送到治療師那裡，或許還有機會令他復生。」")
                elseif var_0005 then
                    add_dialogue("Dupre 爵士嗤之以鼻：「據我所聞，Shamino 幾乎已經安頓下來，從冒險生涯中金盆洗手了呢。」")
                    second_speaker(3, 0, "「我還有幾分年少輕狂還沒揮霍完呢，多謝你的關心。」")
                    add_dialogue("「那可真是太好了，又見到我們這群老浪子的一員重出江湖！」")
                else
                    add_dialogue("「走吧，咱們去找 Shamino，好好來場像樣的重聚！」")
                end
                remove_answer("Shamino")
            elseif var_000F == "友誼會" then
                if var_000E then
                    add_dialogue("Dupre 爵士盯著你脖子上的友誼會徽章看了許久。「你一定是在開玩笑吧，」他冷哼一聲。")
                end
                add_dialogue("「我還是難以相信你竟然加入了友誼會。如果你想證明為了完成使命，再荒唐的事你都做得出來，那你確實辦到了。」")
                remove_answer("友誼會")
            elseif var_000F == "Spark" then
                if var_0009 then
                    add_dialogue("「Spark 這可憐又勇敢的孩子已經不在人世了。我們得想辦法把他的遺體送到治療師那裡，好讓他復活。」")
                else
                    add_dialogue("Dupre 用拇指指了指 Spark。「他也要跟我們同行嗎？」他對著你咕噥道：「你這是想讓我顯得自己老了嗎， " .. var_0003 .. "?\"")
                end
                remove_answer("Spark")
            elseif var_000F == "告辭" then
                break
            end
        end
        add_dialogue("「那我們待會兒再聊吧。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(4)
    end
end