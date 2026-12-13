--- Best guess: Manages Sarpling's dialogue in Terfin, a Fellowship-supporting shopkeeper fearful of Runeb's altar destruction and assassination plot.
function npc_sarpling_0188(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid == 1 then
        switch_talk_to(188)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = get_schedule_type(get_npc_name(188))
        if var_0000 == 7 then
            var_0002 = utility_distance_under_20_1020(185, 188)
            if var_0002 then
                add_dialogue("這名石像鬼正全神貫注於友誼會的集會，此刻無暇與你交談。")
            else
                add_dialogue("「此刻不便言語。待友誼會集會結束後再尋我。」他繼續往前走去。")
            end
            return
        end
        start_conversation()
        add_answer({"告辭", "友誼會", "職業", "姓名"})
        if not get_flag(589) then
            add_dialogue("你看見一名神色極為惶恐不安的石像鬼。")
            set_flag(589, true)
        else
            add_dialogue("「謹向你問候，人類。」")
        end
        if get_flag(592) then
            var_0003 = true
            if get_flag(577) and not get_flag(576) then
                add_answer("祭壇爭端")
            end
            if get_flag(575) then
                add_answer("發現字條")
                remove_answer("祭壇爭端")
            end
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「可稱呼我為 Sarpling。」")
                set_flag(592, true)
                remove_answer("姓名")
                if var_0003 then
                    if get_flag(577) and not get_flag(576) then
                        add_answer("祭壇爭端")
                    end
                    if get_flag(575) then
                        add_answer("發現字條")
                        remove_answer("祭壇爭端")
                    end
                end
            elseif answer == "職業" then
                add_dialogue("「於 Terfin 供應各式魔法與器物。」")
                add_answer({"Terfin", "買賣"})
            elseif answer == "Terfin" then
                add_dialogue("「正是你身處之城。乃石像鬼之都。」")
                add_answer("石像鬼")
                remove_answer("Terfin")
            elseif answer == "石像鬼" then
                add_dialogue("「知曉 Quan 為友誼會之首領。深信其指引良善。」他顯得若有所思。")
                add_dialogue("「曾向 Draxinusom 談過話？」")
                var_0004 = ask_yes_no()
                if var_0004 then
                    add_dialogue("「那麼去見 Forbrak 或 Quaeven 吧。知其二人常與全城居民往來。」")
                else
                    add_dialogue("「宜先見 Draxinusom。其乃本城領袖，熟識諸多居民。」")
                end
                remove_answer("石像鬼")
            elseif answer == "友誼會" then
                add_dialogue("「乃吾生命中至關重要之一環。全力擁護友誼會。」")
                remove_answer("友誼會")
            elseif answer == "祭壇爭端" then
                add_dialogue("「對祭壇之事一無所知。不知你所指為何？」")
                remove_answer("祭壇爭端")
            elseif answer == "發現字條" then
                add_dialogue("驚愕夾雜著恐懼的神情籠罩了他的臉龐。")
                add_dialogue("「全皆 Runeb 之決斷！全皆 Runeb 所為！毀壞祭壇之事，抑或刺殺陰謀，皆與我無涉！」")
                remove_answer("發現字條")
                add_answer("刺殺陰謀！")
            elseif answer == "刺殺陰謀！" then
                add_dialogue("「竟還未知曉此陰謀？」他哀嚎道。")
                add_dialogue("「這回惹下大禍了，Sarpling，」他自言自語道。「招來無窮麻煩！」")
                add_dialogue("「實情乃 Runeb 欲將毀壞祭壇之罪嫁禍於 Quan。若計策敗露便殺害 Quan，進而掌控 Terfin 之友誼會。此即 Runeb 之圖謀。」")
                add_dialogue("「你我皆危在旦夕！」")
                set_flag(576, true)
                return
            elseif answer == "買賣" then
                remove_answer("買賣")
                if var_0001 == 7 then
                    add_dialogue("「欲購藥材，抑或珠寶與藥水？」")
                    add_answer({"珠寶與藥水", "藥材"})
                else
                    add_dialogue("「待吾店鋪開張之時方售予貨物。」")
                end
            elseif answer == "藥材" then
                utility_shopreagents_0994()
                remove_answer("藥材")
            elseif answer == "珠寶與藥水" then
                utility_shop_0993()
                remove_answer("珠寶與藥水")
            elseif answer == "告辭" then
                add_dialogue("「謹向你道別，人類。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(188)
    end
    return
end