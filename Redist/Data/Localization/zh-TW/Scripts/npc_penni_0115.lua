--- Best guess: Handles dialogue with Penni, a spear-wielding trainer in Yew, discussing her combat training, love for hunting, friendship with Bradman, and concern for her husband Addom's safety.
function npc_penni_0115(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    start_conversation()
    if eventid == 1 then
        switch_talk_to(115)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        var_0003 = false
        var_0004 = get_schedule_type(115) --- Guess: Gets object state
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(333) then
            add_dialogue("你眼前這位女子神情憂慮，彷彿心思飄到了遠方。")
            set_flag(333, true)
        else
            add_dialogue("「日安， " .. var_0000 .. "。有什麼我能效勞的嗎？」Penni 問道。")
        end
        if get_flag(478) then
            add_answer("Addom")
        end
        while true do
            var_0005 = get_answer()
            if var_0005 == "姓名" then
                add_dialogue("「我的名字是 Penni， " .. var_0001 .. ".\"")
                remove_answer("姓名")
                if not get_flag(478) and not var_0003 then
                    add_answer("Addom")
                end
            elseif var_0005 == "職業" then
                add_dialogue("「我沒有正職， " .. var_0001 .. "。至少沒有那種我會稱之為工作的差事。不過，我確實會傳授近身格鬥的技巧。」")
                add_dialogue("她思索了片刻。「我想，回答你問題更好的說法應該是『是的，我有工作』。我是個訓練師。不過，」她微笑著說，「我太享受這件事了，所以不願把它稱作工作。」")
                add_answer({"訓練", "享受"})
                if not get_flag(322) then
                    if not var_0002 then
                        add_answer("Bradman")
                        var_0002 = true
                    end
                end
            elseif var_0005 == "享受" then
                add_dialogue("「自從我大到能握住生平第一把長矛起，我就熱愛近身搏鬥。這就是我搬來 Yew 的原因。」")
                remove_answer("享受")
                add_answer({"Yew", "長矛"})
            elseif var_0005 == "長矛" then
                add_dialogue("「那是我最鍾愛的兵器。長矛兼顧了攻擊距離與威力兩者的優點，是再完美不過的狩獵武器。」")
                remove_answer("長矛")
            elseif var_0005 == "Yew" then
                add_dialogue("「我搬來這兒當然是為了打獵。這片森林裡滿是獵物，我可沒想過要住在別的地方！」")
                remove_answer("Yew")
            elseif var_0005 == "訓練" then
                if var_0004 == 7 then
                    add_dialogue("「你有興趣接受訓練嗎？每次訓練的收費是三十五枚金幣。」")
                    if select_option() then
                        utility_strength_training_penni_0968(35, {4, 0}) --- Guess: Trains player
                    else
                        add_dialogue("「或許下次吧。」")
                    end
                else
                    add_dialogue("「很抱歉， " .. var_0001 .. "，但我現在並未進行訓練。或許你若在上午 9 點到傍晚 6 點之間再來，我就能幫得上忙了。」")
                end
            elseif var_0005 == "Bradman" then
                add_dialogue("「是的，」她咧嘴一笑點了點頭，「我認識 Bradman。我們常一塊兒去打獵。當然啦，拿著他那把牙籤發射器，他幾乎很少能獵到什麼東西。」")
                var_0005 = npc_id_in_party(1) --- Guess: Checks player status
                if var_0005 then
                    second_speaker(1, 0, "「我可不敢苟同，我的朋友。長弓與弩只要運用得當，照樣能發揮致命的威力。」")
                    add_dialogue("她微笑著向 Iolo 點了點頭。「或許你說得沒錯，弓箭手朋友，但我更偏愛講究體魄的挑戰。」")
                else
                    add_dialogue("「雖然我視他為真正的朋友與值得敬重的夥伴，但我對他的體能本領還是有點存疑。」")
                end
                remove_answer("Bradman")
            elseif var_0005 == "Addom" then
                add_dialogue("「Addom 是我的丈夫。但你怎麼會……？」她顯得有些困惑，隨即突然將目光轉向你。「你見過他了嗎？」")
                var_0005 = select_option()
                if var_0005 then
                    add_dialogue("「他身體安好嗎？」")
                    var_0006 = select_option()
                    if var_0006 then
                        add_dialogue("「謝天謝地！」她鬆了一口氣。")
                    else
                        add_dialogue("「我就知道他這次不該出遠門的！我討厭他每次都這麼離開！」她強忍著淚水。")
                        abort()
                    end
                else
                    add_dialogue("「我實在很討厭他出門遠行這麼久。我只盼著他能早日回到我懷裡！」她望向遠方，彷彿正在搜尋 Addom 的身影。")
                end
                remove_answer("Addom")
                var_0003 = true
            elseif var_0005 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你旅途順遂， " .. var_0001 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(115) --- Guess: Triggers a game event
    end
end