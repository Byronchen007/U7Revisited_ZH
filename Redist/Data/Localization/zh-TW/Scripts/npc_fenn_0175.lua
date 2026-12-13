--- Best guess: Manages Fenn's dialogue in Paws, a beggar defending Tobias, criticizing The Fellowship, and discussing his past with Komor and Merrick.
function npc_fenn_0175(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_FENN)
        var_0000 = get_lord_or_lady()
        add_answer({"告辭", "職業", "姓名"})
        -- usecode: thief if already heard of theft (530)
        if get_flag(FLAG_STOLEN_VENOM) then
            add_answer("竊賊")
        end
        if not get_flag(FLAG_MET_FENN) then
            add_dialogue("你看見一名乞丐。從他臉上的神情，你分辨不出他究竟是要笑還是要哭。")
            set_flag(FLAG_MET_FENN, true)
        else
            add_dialogue("「失禮了， " .. var_0000 .. "，」Fenn 說道。")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Fenn， " .. var_0000 .. ".\"")
                remove_answer("姓名")
            elseif answer == "竊賊" then
                if get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("你告訴他找到毒液小瓶的事後，他說道：「你揭發了 Garritt 那個沒教養的小鬼就是竊賊，真是替我們鎮上除了一害！或許現在有些人會開始看清友誼會的偽善了！」")
                elseif get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) then
                    add_dialogue("「我知道 Tobias 那孩子是清白的，沒做過半點虧心事，不管 Feridwyn 和他那幫友誼會的人怎麼說都一樣。」")
                else
                    add_dialogue("「當心點，這鎮上有個竊賊！經營屠宰場的商人 Morfin 被人偷走了一些銀蛇毒液。」")
                    set_flag(FLAG_STOLEN_VENOM, true)
                end
                remove_answer("竊賊")
            elseif answer == "職業" then
                add_dialogue("他羞愧地別開視線。「我現在沒有職業， " .. var_0000 .. ".\"")
                add_answer("再看看")
            elseif answer == "再看看" then
                add_dialogue("「在景氣好些的時候，我曾是個農夫。那時我常和 Komor、Merrick 一塊兒幹活。」")
                add_answer({"施捨", "Merrick", "Komor"})
                remove_answer("再看看")
            elseif answer == "Komor" then
                add_dialogue("「他是我最好的朋友，也是我所認識最勇敢的人。」")
                var_0001 = npc_id_in_party(NPC_KOMOR)
                if var_0001 then
                    add_dialogue("*")
                    second_speaker(174, 0, "「噢，拜託別這樣！你都要把我給弄哭了！」")
                end
                remove_answer("Komor")
            elseif answer == "Merrick" then
                add_dialogue("「Merrick 為了住進友誼會的收容所而加入了他們，真是個可憐蟲。」")
                add_answer({"友誼會", "收容所"})
                remove_answer("Merrick")
            elseif answer == "友誼會" then
                add_dialogue("「要是友誼會真想助人，為什麼只因為我們不願入會，就任憑我們挨餓？這問題他們可答不上來！」")
                add_answer("挨餓")
                remove_answer("友誼會")
            elseif answer == "收容所" then
                add_dialogue("「哼！要是你落魄到想住進那種地方，還不如跟 Komor 和我一起待在街角來得強呢。」")
                remove_answer("收容所")
                add_answer("街角")
            elseif answer == "街角" then
                add_dialogue("「就算荷包扁扁，這世上總還留有一絲仁慈。乞討雖不是什麼體面的行當，但世上還有更不堪的勾當呢。」")
                add_answer("更不堪")
                remove_answer("街角")
            elseif answer == "更不堪" then
                add_dialogue("「至少我們不用去做 Merrick 幹的那種事。他在替友誼會四處拉人入會呢。」")
                remove_answer("更不堪")
            elseif answer == "挨餓" then
                add_dialogue("「別擔心，我們餓不死的。Camille 時不時就會差遣她兒子 Tobias 送些吃穿來給我們。」")
                add_answer({"Tobias", "Camille"})
                remove_answer("挨餓")
            elseif answer == "Camille" then
                add_dialogue("「Camille 是個好女人。她就住在緊鄰乳牛場的農莊裡。」")
                remove_answer("Camille")
            elseif answer == "Tobias" then
                add_dialogue("「他是個好孩子，總是樂意對我們伸出援手。不像那個沒禮貌的野小子 Garritt。」")
                if get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) then
                    add_answer("毒液")
                end
                add_answer("Garritt")
                remove_answer("Tobias")
            elseif answer == "毒液" then
                add_dialogue("「Tobias 絕不會牽涉那種勾當。我敢打包票他絕不是竊賊。」")
                remove_answer("毒液")
                add_answer("牽涉")
            elseif answer == "牽涉" then
                add_dialogue("「如果你想追查這個偷毒液的竊賊，不妨去問問 Andrew。」")
                add_answer("Andrew")
                remove_answer("牽涉")
            elseif answer == "Andrew" then
                add_dialogue("「Andrew 是乳牛場的主人，就住在 Camille 的農莊和屠宰場對面。他興許見過什麼。」")
                remove_answer("Andrew")
            elseif answer == "Garritt" then
                add_dialogue("「他是管理收容所的 Feridwyn 和 Brita 的兒子。Garritt 每次見了我們都會繞到馬路對面去。」")
                var_0001 = npc_id_in_party(NPC_KOMOR)
                if var_0001 then
                    add_dialogue("*")
                    second_speaker(174, 0, "「不過我們也根本不想讓那種傢伙走在我們這側的路上！」")
                end
                remove_answer("Garritt")
            elseif answer == "施捨" then
                add_dialogue("「你願意施捨我一點錢嗎？」")
                if ask_yes_no() then
                    add_dialogue("要給多少？")
                    save_answers()
                    var_0002 = ask_multiple_choice({"要給多少？", "5", "4", "3", "2", "1", "0"})
                    var_0002 = tonumber(var_0002) or 0
                    var_0003 = count_objects(-357, 644, -359, -359)
                    if var_0003 >= var_0002 and var_0002 ~= 0 then
                        var_0004 = remove_party_items(true, 359, 644, 359, var_0002)
                        add_dialogue("「謝謝你， " .. var_0000 .. ".\"")
                    else
                        add_dialogue("「看來你身上也是身無分文啊！」")
                    end
                    if var_0003 == 0 then
                        add_dialogue("「若是我打擾了你，真是萬分抱歉， " .. var_0000 .. ".\"")
                    end
                    restore_answers()
                else
                    add_dialogue("Fenn 低垂著頭。")
                end
                remove_answer("施捨")
            elseif answer == "告辭" then
                add_dialogue("「祝你好運， " .. var_0000 .. ".\"")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        var_0005 = get_schedule_time() -- part of the day (0-7)
        var_0006 = get_schedule_type(get_npc_name(NPC_FENN))
        var_0007 = random2(4, 1)
        if var_0006 == 11 then
            if var_0007 == 1 then
                var_0008 = "「賞枚硬幣買點吃的吧？」"
            elseif var_0007 == 2 then
                var_0008 = "「請幫幫可憐的乞丐吧！」"
            elseif var_0007 == 3 then
                var_0008 = "「大發慈悲施捨點吧！」"
            elseif var_0007 == 4 then
                var_0008 = "「救濟一下苦命人吧！」"
            end
            bark(NPC_FENN, var_0008)
        else
            utility_npc_random_bark_1070(NPC_FENN)
        end
    end
end
