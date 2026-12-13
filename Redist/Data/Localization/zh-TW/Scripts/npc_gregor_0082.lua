--- Best guess: Handles dialogue with Gregor, head of the Minoc Fellowship and Britannian Mining Company, discussing Minoc's trade, social changes, and the murders, with interruptions during Fellowship meetings or private moments with Elynor.
function npc_gregor_0082(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        switch_talk_to(82)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(82) --- Guess: Gets object state
        if var_0000 == 7 then
            if var_0001 ~= 16 then
                add_dialogue("Gregor 正專心參加友誼會的聚會，此刻無法交談。")
                abort()
            end
        end
        var_0002 = utility_distance_under_20_1020(81, 82) --- Guess: Checks NPC time interaction
        if var_0002 then
            add_dialogue("「沒時間閒聊！我得趕去友誼會聚會！我快遲到了！」")
            abort()
        end
        var_0003 = get_lord_or_lady()
        add_answer({"告辭", "職業", "姓名"})
        var_0004 = npc_id_in_party(81) --- Guess: Checks player status
        if var_0004 and var_0000 == 0 and var_0001 == 16 then
            add_answer("Elynor")
        end
        if not get_flag(269) then
            add_dialogue("你看見一位老人，他專橫的氣勢與那副歷經歲月卻依舊結實硬朗的體格相得益彰。")
            set_flag(269, true)
        else
            add_dialogue("「你是在對我說話嗎？」Gregor 皺眉怒視。")
        end
        while true do
            var_0005 = get_answer()
            if var_0005 == "姓名" then
                add_dialogue("「我叫 Gregor。」")
                remove_answer("姓名")
            elseif var_0005 == "職業" then
                if get_flag(287) then
                    add_dialogue("「我負責管理不列顛尼亞礦業公司的 Minoc 分部。」")
                    add_answer({"不列顛尼亞礦業公司", "Minoc"})
                else
                    add_dialogue("「你發燒糊塗了嗎， " .. var_0003 .. "？難道你不明白我們為何聚集於此嗎？面對如此慘劇卻毫無動容，你這副模樣真是可恥！」")
                    set_flag(287, true)
                    add_answer("謀殺案")
                end
            elseif var_0005 == "Minoc" then
                add_dialogue("「我們鎮是不列顛尼亞重要的貿易中心，也是社會變革之地。」")
                remove_answer("Minoc")
                add_answer({"社會變革", "貿易"})
            elseif var_0005 == "不列顛尼亞礦業公司" then
                add_dialogue("「不列顛尼亞礦業公司開採各種礦產，這些都是維繫不列顛尼亞持續進步的關鍵物資。」")
                remove_answer("不列顛尼亞礦業公司")
            elseif var_0005 == "貿易" then
                add_dialogue("「在 Minoc 這裡，我們擁有全不列顛尼亞數一數二的大型礦場、一座鋸木廠、一間旅店、藝術家公會，還有一位造船師。」")
                add_answer({"造船師", "藝術家公會", "旅店", "鋸木廠"})
                remove_answer("貿易")
            elseif var_0005 == "社會變革" then
                add_dialogue("「在 Minoc 這裡，我們正為優秀的造船師 Owen 豎立一座紀念碑，這位匠師的名號很快就會響徹全不列顛尼亞。此外，我們這兒也有一個非常活躍的友誼會分會。」")
                remove_answer("社會變革")
                add_answer({"友誼會", "紀念碑"})
            elseif var_0005 == "鋸木廠" then
                add_dialogue("「一間歷史悠久且利潤豐厚的商號。遺憾的是，它今後恐怕會因為那裡發生的謀殺案而臭名遠播，反而掩蓋了它所做的精緻木工。」")
                remove_answer("鋸木廠")
            elseif var_0005 == "旅店" then
                add_dialogue("「Checquered Cork 旅店以其質樸的格調與氛圍聞名。那是個好地方，別被它表面上的髒亂嚇到了。」")
                remove_answer("旅店")
            elseif var_0005 == "藝術家公會" then
                add_dialogue("「藝術家公會不過是一小撮工匠聚在一起兜售小玩意兒的組織。他們以反對鎮上的一切事務為榮。」")
                remove_answer("藝術家公會")
            elseif var_0005 == "造船師" then
                add_dialogue("「我方才或許已提過造船師 Owen。他造出了有史以來最精良的船隻。」")
                remove_answer("造船師")
            elseif var_0005 == "紀念碑" then
                add_dialogue("「我協助 Burnside 市長籌畫各項事宜，好讓這座紀念碑得以動工。」")
                if not get_flag(247) then
                    add_dialogue("「它將宏偉壯觀，並以我們礦場出產的最上等礦石打造而成。」")
                end
                remove_answer("紀念碑")
            elseif var_0005 == "友誼會" then
                add_dialogue("「他們為 Minoc 帶來了無可估量的益處，協助化解像我們這樣人人汲汲營營於金錢利益的城鎮所面臨的分裂問題。」")
                remove_answer("友誼會")
            elseif var_0005 == "謀殺案" then
                add_dialogue("「太可怕了！吉普賽人 Frederico 和 Tania 被發現慘死在 William 的鋸木廠裡！」")
                remove_answer("謀殺案")
            elseif var_0005 == "Elynor" then
                add_dialogue("「離我們遠點，該死的！Elynor 與我兩情相悅，我們只想單獨相處！到別處去找你的低俗樂子吧！」")
                remove_answer("Elynor")
            elseif var_0005 == "告辭" then
                break
            end
        end
        add_dialogue("「那就趕緊走吧。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(82) --- Guess: Triggers a game event
    end
end