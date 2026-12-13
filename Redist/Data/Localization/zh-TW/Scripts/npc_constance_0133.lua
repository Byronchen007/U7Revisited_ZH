--- Best guess: Handles dialogue with Constance, the waterbearer of New Magincia, discussing her job, heartbreak over Henry, and her interactions with three strangers (Robin, Battles, Leavell) who mislead her about Buccaneer's Den.
function npc_constance_0133(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    start_conversation()
    if eventid == 1 then
        switch_talk_to(133)
        var_0000 = get_lord_or_lady()
        var_0001 = npc_id_in_party(3) --- Guess: Checks player status
        var_0002 = npc_id_in_party(1) --- Guess: Checks player status
        var_0003 = npc_id_in_party(4) --- Guess: Checks player status
        var_0004 = npc_id_in_party(2) --- Guess: Checks player status
        var_0005 = npc_id_in_party(132) --- Guess: Checks player status
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(384) then
            add_answer("陌生人")
        end
        if get_flag(388) then
            add_answer("惡棍")
        end
        if get_flag(461) then
            add_answer("找到墜飾")
        end
        if not get_flag(398) then
            add_dialogue("你看見一位宛若天使般的年輕女子，她正對你露出一抹純真無邪的微笑。")
            set_flag(398, true)
        else
            add_dialogue("\"" .. var_0000 .. "！」睜大雙眼的 Constance 說道：「請問我有什麼能為你效勞的嗎？」")
        end
        while true do
            var_0006 = get_answer()
            if var_0006 == "姓名" then
                add_dialogue("「我的名字， " .. var_0000 .. "，就是 Constance。」她害羞地垂下眼簾。")
                remove_answer("姓名")
            elseif var_0006 == "職業" then
                add_dialogue("「我負責將謙遜之井的井水送到 New Magincia 這裡的每一戶人家。」")
                add_answer({"New Magincia", "謙遜之井"})
            elseif var_0006 == "謙遜之井" then
                add_dialogue("「這口井的水質純淨又清涼。若你願意，我可以為你盛一些。」")
                var_0006 = select_option()
                if var_0006 then
                    add_dialogue("Constance 露出燦爛的笑容，拿起水杓浸入水桶清涼的水中，舀起一杓遞給你。你喝了一口，只覺井水甘甜可口，令人神清氣爽。")
                    if var_0002 then
                        second_speaker(1, 0, "「其實我也覺得口乾舌燥。能也給我來一杓嗎？」Constance 點點頭，遞給他一杓水。他大口大口地喝了起來，發出響亮的吞嚥聲。")
                    end
                    if var_0001 then
                        second_speaker(3, 0, "「我也覺得有些口渴。小姐，妳能分我一些水嗎？」Constance 為 Shamino 盛滿一杓水，他喝得水珠順著下巴滑落下來。")
                    end
                    if var_0003 and not var_0001 then
                        second_speaker(3, 0, "你看見 Shamino 用手肘輕推 Dupre。「你不喝一口嗎？」")
                        second_speaker(4, 0, "「我還是等找到比水更烈一點的飲品再來解渴吧。」")
                    end
                    if var_0004 then
                        second_speaker(2, 0, "Constance 遞給 Spark 滿滿一杓水。他一口氣咕嚕咕嚕喝個精光，喝完還打了個嗝。他把水杓還給 Constance 時，帶著尷尬的笑容向她鞠躬致歉。")
                    end
                else
                    add_dialogue("「若你哪天改變心意了，只管告訴我一聲便是。」")
                end
                remove_answer("謙遜之井")
            elseif var_0006 == "陌生人" then
                add_dialogue("「島上來了三個陌生人！他們是遭遇船難流落到這裡的！我見過他們了。他們領頭的人名叫 Robin。」")
                add_answer("Robin")
                remove_answer("陌生人")
                set_flag(384, true)
            elseif var_0006 == "New Magincia" then
                add_dialogue("「我生於 New Magincia，這輩子也一直住在這裡。但如今我的心已碎了，好想離開這個地方。」")
                remove_answer("New Magincia")
                add_answer("心碎")
            elseif var_0006 == "心碎" then
                if not get_flag(388) then
                    add_dialogue("「我曾經深愛著小販 Henry，後來才得知他其實是個騙子兼無賴。或許過不久，我的芳心便會另有所屬了。」")
                    add_answer("另一個人")
                else
                    add_dialogue("你將 Robin 對她的圖謀告訴了 Constance。她露出震驚的神情。「太感謝你了。我現在明白，我真正該待在 Henry 身邊。」")
                end
                remove_answer("心碎")
            elseif var_0006 == "找到墜飾" then
                add_dialogue("你告訴 Constance 你已經把從 Henry 那裡被偷走的墜飾歸還給他了。「天哪，我怎麼會懷疑我親愛的 Henry 呢？」她蹙起眉頭。「謝謝你告訴我真相。」")
                if var_0005 then
                    second_speaker(132, 0, "「Constance，很抱歉事情鬧成這樣，但若妳願意，我想把這只墜飾送給妳，作為我愛意的象徵。」")
                    add_dialogue("「我親愛的 Henry，我的心只屬於你一人。」")
                end
                remove_answer("找到墜飾")
            elseif var_0006 == "另一個人" then
                add_dialogue("「島上有一位迷人又神祕的陌生人，名叫 Robin。他說有朝一日會帶我見識外面的世界，還買許多精美的東西給我。」Constance 輕嘆一聲。「他甚至送了我一些美麗的花朵。」")
                remove_answer("另一個人")
                add_answer("Robin")
            elseif var_0006 == "Robin" then
                add_dialogue("「他是個富有的紳士，而他那兩位朋友個個高大強壯。他們一直向我描繪一個聽起來美妙無比的地方，名叫 Buccaneer's Den。」")
                remove_answer("Robin")
                add_answer({"Buccaneer's Den", "朋友"})
            elseif var_0006 == "朋友" then
                add_dialogue("「他們叫作 Battles 和 Leavell。兩個人待我都像是正派的紳士一樣有禮。」")
                remove_answer("朋友")
                add_answer({"Leavell", "Battles"})
            elseif var_0006 == "Buccaneer's Den" then
                add_dialogue("「Buccaneer's Den 簡直就像仙境一樣。那裡有個轉盤，只要轉動就會給你金幣！你能想像嗎！還有富麗堂皇、極盡奢華的浴場。」")
                remove_answer("Buccaneer's Den")
                add_answer({"浴場", "轉盤"})
            elseif var_0006 == "Battles" then
                add_dialogue("「Battles 一開始沉默寡言，我原以為他長得兇神惡煞，但熟了之後才發現他人挺好的。他告訴我他曾與各種怪物搏鬥，還有他在南海劫掠船隻的驚險故事。」")
                remove_answer("Battles")
            elseif var_0006 == "Leavell" then
                add_dialogue("「Leavell 既迷人又風趣，他總有辦法逗得我哈哈大笑。」")
                remove_answer("Leavell")
            elseif var_0006 == "轉盤" then
                add_dialogue("「畢竟在 New Magincia 可從來沒有過那種東西，我以前連聽都沒聽過呢！」")
                remove_answer("轉盤")
            elseif var_0006 == "浴場" then
                add_dialogue("「那聽起來是不是很棒呢？」")
                remove_answer("浴場")
            elseif var_0006 == "惡棍" then
                add_dialogue("你溫言向 Constance 解釋，Robin、Battles 和 Leavell 其實是圖謀對她不利的惡徒。她聞言大驚失色。接著你告訴她，那些人再也不會來打擾她了。她連忙向你道謝。")
                remove_answer("惡棍")
            elseif var_0006 == "告辭" then
                break
            end
        end
        add_dialogue("「很高興能與你交談， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(133) --- Guess: Triggers a game event
    end
end