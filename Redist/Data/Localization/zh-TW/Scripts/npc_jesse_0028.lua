--- Best guess: Manages Jesse's dialogue, discussing his role as the Avatar in the Royal Theatre's play, his experimental works, and stage persona, with gender-based dialogue variations.
function npc_jesse_0028(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid ~= 1 then
        if eventid == 0 then
            var_0002 = get_schedule_time() -- part of the day (0-7)
            var_0003 = get_schedule_type(get_npc_name(28))
            var_0004 = random2(4, 1)
            if var_0003 == 29 then
                if var_0004 == 1 then
                    var_0005 = "「姓名！」"
                elseif var_0004 == 2 then
                    var_0005 = "「職業！」"
                elseif var_0004 == 3 then
                    var_0005 = "「是！呃，我的意思是，否！」"
                elseif var_0004 == 4 then
                    var_0005 = "「告辭！」"
                end
                bark(-28, var_0005)
            else
                utility_npc_random_bark_1070(28)
            end
        end
        add_dialogue("「再會了。開演時務必來看這場大戲啊！」")
        return
    end

    start_conversation()
    var_0000 = is_player_female()
    if var_0000 then
        switch_talk_to(1, -28)
    else
        switch_talk_to(28)
    end
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(157) then
        add_dialogue("這是一名高挑瘦削、膝蓋關節凸出的演員。")
        if var_0000 then
            add_dialogue("他戴著女用假髮，並穿著女裝。")
        end
        set_flag(157, true)
    else
        if var_0000 then
            var_0001 = " 他捏著假音說道。"
        else
            var_0001 = ""
        end
        add_dialogue("Jesse 清了清喉嚨。「又見面了！」" .. var_0001)
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            if var_0000 then
                add_dialogue("這名演員用假音開口說話。")
            end
            add_dialogue("「我是 Jesse，而且我是個大明星。」")
            remove_answer("姓名")
            if var_0000 then
                add_dialogue("他拍了一下自己的臉，用正常嗓音說道：「哎呀，抱歉！我太入戲了，有時候會忘記自己並不是女人！」")
            end
        elseif answer == "職業" then
            add_dialogue("「我在皇家劇院擔任演員。我的演藝生涯演遍了——所有——偉大的角色。而現在我有機會飾演畢生難求的角色——聖者！」")
            add_answer({"聖者", "皇家劇院"})
        elseif answer == "皇家劇院" then
            add_dialogue("「因為必須迎合大眾口味，我們從來沒有機會演出實驗性作品——只能演些平庸俗套的傳統劇碼。不過那確實是個極棒的場地，音響效果好得不得了。」")
            add_answer({"實驗性作品", "大眾"})
            remove_answer("皇家劇院")
        elseif answer == "大眾" then
            add_dialogue("「人們愛看英雄冒險、披甲騎士、美麗公主、睿智國王、巫師、邪惡怪物的故事。全都是些老掉牙的俗套玩意。」")
            remove_answer("大眾")
        elseif answer == "聖者" then
            add_dialogue("「這個角色極具挑戰性。我有海量般的台詞，還得跟訓練師苦練好幾週，才能應付劇中龐大的動作戲份。這個角色一定會讓『Jesse』變得家喻戶曉！」")
            add_answer({"台詞", "挑戰性"})
            remove_answer("聖者")
        elseif answer == "挑戰性" then
            add_dialogue("「這毫無疑問是有史以來最具野心的戲劇製作。光演出時長就超過一百個小時。對觀眾來說可真是段漫長的時間呢。」")
            remove_answer("挑戰性")
        elseif answer == "台詞" then
            add_dialogue("「我最重要的台詞是：")
            add_dialogue("「姓名！」")
            add_dialogue("「職業！」")
            add_dialogue("「告辭！」")
            remove_answer("台詞")
        elseif answer == "實驗性作品" then
            add_dialogue("「我最喜歡的作品是 Raymundo 為我寫的《護襠上的三人行》。我站在舞台上邀請觀眾與我一起把一件內衣撕成碎片，再把碎片放進骨灰罈裡與麵糊攪拌均勻。我指的是碎布片，不是觀眾本人。接著觀眾可以把這些碎布片黏在我身上的任何部位。」")
            remove_answer("實驗性作品")
        elseif answer == "告辭" then
            break
        end
    end
    return
end