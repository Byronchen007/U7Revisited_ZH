--- Best guess: Handles dialogue with Markus, the Trinsic trainer, discussing his combat training services and the local murder, with training options during business hours.
function npc_markus_0020(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 1 then
        switch_talk_to(20)
        var_0001 = get_schedule(20)
        add_answer({"告辭", "謀殺案", "職業", "姓名"})
        if not get_flag(84) then
            add_dialogue("你看到一名體格結實、但看似百無聊賴的戰士。")
            set_flag(84, true)
        else
            add_dialogue("「什麼事？」Markus 問道。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「我是訓練師 Markus。」")
                remove_answer("姓名")
            elseif var_0000 == "職業" then
                add_dialogue("「我在 Trinsic 擔任訓練師，」他粗聲粗氣地說。「若你想提升戰鬥技巧，我可以幫你。」")
                add_answer({"訓練", "Trinsic"})
            elseif var_0000 == "謀殺案" then
                add_dialogue("「我聽說了這件事，但我向你保證，細節我一無所知。」Markus 打了個哈欠。")
                remove_answer("謀殺案")
            elseif var_0000 == "Trinsic" then
                add_dialogue("這名戰士聳了聳肩。「這座城鎮還過得去。」他吸了吸鼻子。")
                remove_answer("Trinsic")
            elseif var_0000 == "訓練" then
                if var_0001 == 7 then
                    if ask_yes_no("「跟我訓練的費用是 20 枚金幣。太貴了，對吧？」") == false then
                        utility_training_markus_0957(20, 4) -- 4 is the ID for combat skill
                    else
                        add_dialogue("Markus 打了個哈欠。「好吧。」")
                    end
                else
                    add_dialogue("「請在白天正常營業時間到我的訓練場來。」")
                    remove_answer("訓練")
                end
            elseif var_0000 == "告辭" then
                clear_answers()
                break
            end
        end
        add_dialogue("「再會了，」這名戰士行了一禮。")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(20) -- Random bark based on character type
    end
end