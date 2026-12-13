--- Best guess: Handles dialogue with Amanda, a warrior seeking vengeance for her father's death by a cyclops, discussing her quest with her half-sister Eiko and their search for inner peace.
function npc_amanda_0048(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(48)
    var_0000 = get_lord_or_lady()
    var_0001 = npc_id_in_party(15) --- Guess: Checks player status
    if not get_flag(709) then
        add_dialogue("你看到一名身穿鎧甲、姿容出眾的女子，身上帶著猶如小型軍火庫般的各式武器。")
        set_flag(709, true)
    else
        add_dialogue("「我能為你效勞嗎？」Amanda 問道。")
    end
    if get_flag(732) and not get_flag(734) then
        add_answer("手下留情！")
    end
    add_answer({"告辭", "職業", "姓名"})
    while true do
        var_0002 = get_answer()
        if var_0002 == "姓名" then
            add_dialogue("「我名叫 Amanda。」")
            remove_answer("姓名")
        elseif var_0002 == "職業" then
            if get_flag(734) then
                add_dialogue("「我同父異母的姊妹與我目前並無差事。既然我們的任務已然中止，我們正四處旅行以尋求內心的平靜。」")
                add_answer("內心的平靜")
            else
                add_dialogue("「我同父異母的姊妹與我別無他業，唯獨投身於我們的使命。」")
                add_answer("使命")
            end
            add_answer("同父異母的姊妹")
        elseif var_0002 == "同父異母的姊妹" then
            if get_flag(734) then
                var_0002 = "原本將會"
            else
                var_0002 = "未來將會"
            end
            add_dialogue("「我同父異母的姊妹是 Eiko。她和我一樣，都是由 Karenna 調教出戰技的戰士。我們曾一起長期刻苦修習，只為精通那 " .. var_0002 .. " 用來實現復仇所需的技藝。」")
            if var_0001 then
                second_speaker(15, 0, "「在父親死前，我們倆甚至素未謀面。但在我們向來自 Minoc 的導師 Karenna 學習嚴苛武藝的過程中，我們建立起如同親姊妹般的情誼。」")
            end
            remove_answer("同父異母的姊妹")
        elseif var_0002 == "內心的平靜" then
            add_dialogue("「是的。我們的人生奉獻給復仇太久了，一旦失去了這個目標，便感到茫然失措、無所適從。我們必須找到新的生存意義。」")
            add_dialogue("「我們正考慮加入友誼會，因為他們能為迷惘的靈魂指引方向。但我們還需要再多加考慮，目前仍不確定。」")
        elseif var_0002 == "使命" then
            add_dialogue("「我們正在追蹤殺害我們父親的兇手。」")
            remove_answer("使命")
            add_answer("兇手")
        elseif var_0002 == "兇手" then
            add_dialogue("「我們的父親慘死於一頭兇殘可怖的獨眼巨人之手。他被長矛刺穿身軀，痛苦掙扎了數個小時才斷氣。」")
            add_dialogue("她抬起頭，雙眼閃爍著寒光。「你可曾親眼看著別人因腹部受創而死嗎， " .. var_0000 .. "？那種痛苦簡直難以想像。」")
            remove_answer("兇手")
            add_answer({"刺穿", "獨眼巨人"})
        elseif var_0002 == "獨眼巨人" then
            add_dialogue("「自從完成訓練以來，我們已經追蹤那頭怪物好幾年了。我們跟隨著他的蹤跡，從不列顛尼亞的一端追到另一端。有時他只領先我們一步之遙。但如今我們知道，自己比以往任何時候都更接近他了。」")
            if var_0001 then
                second_speaker(15, 0, "「一旦我們找到他，他絕無逃生之路。我們誓言復仇，而且說到做到！」")
            end
            remove_answer("獨眼巨人")
        elseif var_0002 == "刺穿" then
            add_dialogue("「我們的父親曾英勇地為求生而戰。他並非輕易倒下的，他死得像個英雄。儘管我們倆都可能為此喪命，但我們決心讓殺害他的兇手以惡徒應有的死法償命。」")
            if var_0001 then
                second_speaker(15, 0, "Eiko 露出邪惡的微笑。")
            end
            remove_answer("刺穿")
        elseif var_0002 == "手下留情！" then
            add_dialogue("你向 Amanda 解釋了你所得知的真相。Kalideth 在與 Iskander 交戰時早已陷入瘋狂，而造成魔法失常與法師心智紊亂的根源——也就是真正害死 Kalideth 的元兇——如今已經被摧毀了。")
            if var_0001 then
                add_dialogue("「你奪走了我理當享有的復仇！你好大的膽子！」")
                second_speaker(15, 0, "Eiko 嘆了口氣，雙肩垂了下來。「好了，姊妹。父親英年早逝的事既然已經水落石出，我們終於可以放下了。現在我們能為自己而活，而不必再受困於過去。這樣是最好的，你一定要相信我。」")
                add_dialogue("Amanda 茫然困惑地搖了搖頭。「或許你說得對，Eiko。我必須好好想想。」")
                set_flag(734, true)
            else
                add_dialogue("Amanda 轉過身，一拳重重捶在牆上，隨即伏在牆邊啜泣起來。過了片刻，她挺直身軀，但並未轉身面向你。")
                add_dialogue("「不用擔心我還會繼續找那獨眼巨人尋仇。我還不至於喪心病狂到去殺害一個出於自衛才動手的生靈。」")
                add_dialogue("「但我現在需要一點獨處的時間。請便吧，我必須靜一靜。」")
                set_flag(734, true)
            end
            abort()
            remove_answer("手下留情！")
        elseif var_0002 == "告辭" then
            break
        end
    end
    add_dialogue("「祝你旅途順遂， " .. var_0000 .. ".\"")
end