--- Best guess: Manages Elad's dialogue in Moonglow, discussing his role as a healer, the community, and his desire to leave.
function npc_elad_0162(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(162)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(516) then
            add_dialogue("這名男子眼神帶著笑意看著你。")
        else
            add_dialogue("Elad 朝你的方向欠身行禮。「很榮幸再次見到你。」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我名叫 Elad， " .. var_0001 .. ".\"")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我是這座城鎮居民的治療師。」")
                add_answer({"城鎮", "治療", "居民"})
            elseif answer == "城鎮" then
                add_dialogue("「Moonglow 是我的家鄉。我這輩子都住在這座城鎮裡。但我已經厭倦了這裡的生活。我想，是時候該離開去闖蕩了。要不是我在這裡有這麼多牽掛就好了。」他憂傷地嘆了口氣。")
                if not get_flag(493) then
                    add_dialogue("「有位來自 Yew 的旅人正在此地拜訪。他在不列顛尼亞見識過許多精彩的事物。我很喜歡聽他講述那些冒險故事。」")
                    add_answer("旅人")
                end
                add_answer("牽掛")
                remove_answer("城鎮")
            elseif answer == "旅人" then
                add_dialogue("「他名叫 Addom。他在鎮上逗留期間，我讓他借宿在我家的一張床位。」")
                remove_answer("旅人")
            elseif answer == "治療" then
                add_dialogue("「是的，我為需要的人提供治療服務。」")
                add_answer("服務")
                remove_answer("治療")
            elseif answer == "服務" then
                var_0002 = get_schedule_time() -- part of the day (0-7)
                if var_0002 == 2 or var_0002 == 3 or var_0002 == 4 or var_0002 == 6 then
                    utility_healer_services_0889(425, 10, 25)
                else
                    add_dialogue("「等我在店裡看診時，你或許可以來接受治療。」")
                end
                remove_answer("服務")
            elseif answer == "牽掛" then
                add_dialogue("「我在 Moonglow 的病患們。要是我不留下，還有誰能幫助他們呢？」")
                remove_answer("牽掛")
            elseif answer == "居民" then
                add_dialogue("「Moonglow 裡住了很多人。家父曾告訴我，在他那個年代，這座城鎮規模小得多。事實上，他說過去 Moonglow 和 Lycaeum 之間還是分開的呢！」「不過，我離題了。你剛才問起這裡的人們。我認識這裡大多數的居民。你想打聽 Lycaeum、天文台、友誼會、農夫、訓練師，還是酒館的消息？」")
                add_answer({"酒館", "訓練師", "農夫", "友誼會", "天文台", "Lycaeum"})
                remove_answer("居民")
            elseif answer == "Lycaeum" then
                add_dialogue("「Lycaeum 由一位名叫 Nelson 的仁慈男子管理。他的顧問是 Zelda。千萬別在她面前違反任何規定，否則你肯定會遭到一頓嚴厲斥責！」「Jillian 也在那裡鑽研學問，她能教導你許多知識。至於 Mariah，不用擔心她，只要別去打擾她，她是無害的。」")
                remove_answer("Lycaeum")
            elseif answer == "天文台" then
                add_dialogue("「那裡的負責人叫做 Brion。他是 Lycaeum 院長的雙胞胎兄弟。我很喜歡他，雖然他和他的兄弟都有點古怪。」")
                remove_answer("天文台")
            elseif answer == "友誼會" then
                add_dialogue("「我對這群人最不熟悉。這座分會大約五年前在一位名叫 Rankin 的男子主持下設立。幾個月前，有位書記官加入了他的行列，她名叫 Balayna。」")
                remove_answer("友誼會")
            elseif answer == "農夫" then
                add_dialogue("「那座農場歸 Cubolt 所有。他與弟弟 Tolemac 以及他們的朋友 Morz 一起經營。我不太確定，但我記得 Tolemac 最近加入了友誼會。」")
                remove_answer("農夫")
            elseif answer == "酒館" then
                add_dialogue("「Phearcy 在那裡看管吧檯。如果想打聽鎮民的事，他也是個很適合交談的人選。不過他這人挺喜歡說長道短，而且想法可能有點固執。」")
                remove_answer("酒館")
            elseif answer == "訓練師" then
                add_dialogue("「那位訓練師名叫 Chad。據我所知，他擅長敏捷且講求技巧的戰鬥，像是匕首和劍術之類的。如果你想精進技藝，可以去找他。」")
                remove_answer("訓練師")
            elseif answer == "告辭" then
                add_dialogue("「這麼快就要走了嗎， " .. var_0001 .. "？好吧，願你的旅途一路順遂。」他嘆了口氣。突然間，他的臉龐亮了起來。「等等！或許我可以加入你的行列？」他微笑著迅速站起身來。然而，那抹微笑又驟然消逝。「不，我不能這麼做。我還有太多事情要處理，太多人需要我照顧。也許將來有機會吧？」他強顏歡笑地說道。「我希望下次我們見面時， " .. var_0001 .. "，我能有機會與你同行。祝你旅途愉快，我的朋友。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(162)
    end
    return
end