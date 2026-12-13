--- Best guess: Manages Murray's (Papa's) dialogue in a cave, a seemingly wild man living with Mama, avoiding bees and revealing his true identity as a fugitive apothecary from Yew.
function npc_murray_0241(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 0 then
        return
    end
    switch_talk_to(241)
    if get_flag(723) then
        add_dialogue("「滾開，殺蜜蜂的兇手！」")
        return
    end
    var_0000 = false
    var_0001 = npc_id_in_party(10)
    var_0002 = npc_id_in_party(1)
    if not get_flag(724) then
        var_0000 = true
    end
    start_conversation()
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(703) then
        add_dialogue("你看到一個光著身子的男人，模樣有些野性。他對自己一絲不掛毫不在意。")
        set_flag(703, true)
    else
        add_dialogue("「嗯？」爸爸問道。")
    end
    while true do
        local answer = get_answer()
        if answer == "姓名" then
            if var_0000 then
                add_dialogue("「我叫 Murray。」")
            else
                add_dialogue("「俺叫爸爸！」那男人咧嘴笑著，露出幾顆缺牙，若無其事地抓了抓屁股。")
            end
            remove_answer("姓名")
            add_answer("你的衣服呢？")
        elseif answer == "職業" then
            if var_0000 then
                add_dialogue("「喂，什麼工作？俺在這兒過得快活得很，別煩俺！」")
            else
                add_dialogue("男人露出一臉困惑。「工作？俺沒工作。俺活著。俺跟媽媽住這兒。不需要工作。洞穴供給一切。」")
            end
            add_answer({"洞穴", "媽媽"})
        elseif answer == "你的衣服呢？" then
            if var_0000 then
                add_dialogue("「衣服穿了會讓俺發癢，所以俺不穿。」")
            else
                add_dialogue("「衣服？！」男人開懷大笑，拍了拍自己的肚皮。「沒衣服，沒衣服，」他一邊笑著，一邊向你保證。")
            end
            remove_answer("你的衣服呢？")
        elseif answer == "媽媽" then
            if var_0000 then
                add_dialogue("「真是位迷人的女士，對吧？」他用手肘輕碰你一下，眨了眨眼。")
            else
                add_dialogue("「嗯。媽媽！俺是爸爸。她是媽媽。俺們一起做快活事。也許哪天會生出男孩或女孩！」")
            end
            remove_answer("媽媽")
        elseif answer == "洞穴" then
            if var_0000 then
                add_dialogue("「俺們喜歡這座洞穴。蜜蜂不會打擾俺們。等牠們睡著了，俺們就去採蜂蜜。俺們在營火上烤老鼠吃。味道真不賴。你真該試試！」")
            else
                add_dialogue("「洞穴對俺們很好。俺們離蜜蜂遠遠的。牠們不傷俺們，俺們不傷牠們。牠們睡覺時俺們拿蜂蜜。俺們吃洞裡的老鼠。放在營火上烤熟。非常好吃！」")
                if var_0002 then
                    second_speaker(1, 0, "「我快吐了。」")
                end
            end
            remove_answer("洞穴")
            add_answer({"老鼠", "蜂蜜", "蜜蜂"})
        elseif answer == "蜜蜂" then
            if var_0000 then
                add_dialogue("「只要你不去招惹牠們，牠們就不會找你麻煩。」")
            else
                add_dialogue("「只要俺們不傷牠們，牠們就很友善。」")
                if var_0001 then
                    add_dialogue("男人看見了 Tseramed，皺起眉頭。他指著你質問道：「獵殺蜜蜂？」")
                    if not ask_yes_no() then
                        add_dialogue("「滾開！」男人朝你吐了口唾沫，轉過身去。")
                        set_flag(723, true)
                        return
                    else
                        add_dialogue("他指著 Tseramed。「他是捕蜂獵人！滾開！」男人朝你吐了口唾沫，轉過身去。")
                        second_speaker(10, 0, "「我跟你說，這全是演戲！這些人根本不是野蠻人！他們是不列顛尼亞人！」")
                        if var_0002 then
                            second_speaker(1, 0, "「在我看來他倒是野蠻得很！」")
                        end
                        switch_talk_to(241)
                        set_flag(723, true)
                        return
                    end
                end
            end
            remove_answer("蜜蜂")
            add_answer("友善")
        elseif answer == "蜂蜜" then
            add_dialogue("男人揉著肚子微笑，舔了舔嘴唇。")
            add_dialogue("「真美味呀呀呀呀呀！」")
            remove_answer("蜂蜜")
        elseif answer == "老鼠" then
            add_dialogue("男人揉著肚子，嘴裡發出嘖嘖的咀嚼聲。")
            add_dialogue("「嗯嗯嗯嗯嗯嗯嗯！」")
            remove_answer("老鼠")
        elseif answer == "友善" then
            if var_0000 then
                add_dialogue("「當然啦。牠們認識媽媽和俺。俺們是牠們的朋友。」")
            else
                add_dialogue("男人點點頭。「牠們認識媽媽和俺。俺們是蜜蜂的朋友。蜜蜂睡覺時會讓俺們拿蜂蜜。蜜蜂醒著時可不喜歡給蜂蜜。」")
            end
            remove_answer("友善")
            add_answer("媽媽和你")
        elseif answer == "媽媽和你" then
            if var_0000 then
                add_dialogue("「俺告訴過你了。俺們在這裡待了很久了。」")
            else
                add_dialogue("「媽媽和俺從小嬰兒時就住在洞穴裡了。」")
                if var_0002 then
                    second_speaker(1, 0, "「聖者！他們一定是被遺棄在這裡的！天哪，他們肯定是親兄妹！」")
                end
                add_answer("小嬰兒")
            end
            remove_answer("媽媽和你")
        elseif answer == "小嬰兒" then
            add_dialogue("男人點點頭。「俺們那時還是小嬰兒。」")
            remove_answer("小嬰兒")
            if get_flag(338) then
                add_answer("你來自 Yew 嗎？")
            end
        elseif answer == "你來自 Yew 嗎？" then
            add_dialogue("男人睜大雙眼，意識到你是認真的，隨即翻了個白眼垂下視線。")
            add_dialogue("「該死！好吧，被你識破了。你說得沒錯，媽媽與我確實來自 Yew，」男人用充滿智慧且字正腔圓的宏亮嗓音說道。接著他放聲大笑：「不過，我們剛才確實把你唬得一愣一愣的，不是嗎！」")
            set_flag(724, true)
            remove_answer("你來自 Yew 嗎？")
            add_answer("Yew")
        elseif answer == "Yew" then
            add_dialogue("「正是如此。我的真名是 Murray。媽媽的真名其實是 Myrtle。我原本是鎮上持有正式執照的藥劑師，直到不列顛尼亞稅務委員會找上門來。他們簡直想剝掉我身上的最後一件襯衫，所以我乾脆全給了他們！」")
            add_dialogue("「打那以後，Myrtle 和我就更喜歡住在這裡與蜜蜂為伴了。這底下的生活如此……無憂無慮。我們選擇了與大自然共存。現在，如果你不介意的話，我要暫時與你隔絕塵囂，在此向你道別了。」")
            return
        elseif answer == "告辭" then
            add_dialogue("爸爸微笑著揮了揮手。")
            break
        end
    end
    return
end