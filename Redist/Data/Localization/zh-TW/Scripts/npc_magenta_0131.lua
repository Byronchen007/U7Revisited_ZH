--- Best guess: Handles dialogue with Magenta, the mayor of New Magincia, discussing her administrative duties, her husband Boris, and a locket she found, which may belong to someone else or be stolen.
function npc_magenta_0131(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        switch_talk_to(131)
        var_0000 = get_lord_or_lady()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(382) and not get_flag(383) then
            add_answer("墜飾")
        end
        if get_flag(384) then
            add_answer("陌生人")
        end
        if not get_flag(396) then
            add_dialogue("你看見一位神情謙和的年長婦人。她對你報以親切的微笑。")
            set_flag(396, true)
        else
            add_dialogue("Magenta 微笑著說：「日安， " .. var_0000 .. "。有什麼我能幫忙的嗎？」")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「我是 New Magincia 的 Magenta。」")
                remove_answer("姓名")
                add_answer("New Magincia")
            elseif var_0001 == "職業" then
                add_dialogue("「我是 New Magincia 的鎮長，也是 Boris 的妻子。」")
                add_answer({"Boris", "鎮長"})
            elseif var_0001 == "鎮長" then
                add_dialogue("「這差事其實不需要什麼真正的政務管理。我大多只是試著確保鎮上每個人都能和睦相處。除此之外，這座小鎮幾乎是自己運作的。」")
                remove_answer("鎮長")
                add_answer("政務")
            elseif var_0001 == "政務" then
                add_dialogue("「就連這裡的稅賦也比不列顛尼亞的任何地方都輕。不列顛尼亞稅務議會有時甚至會一連好幾年都忘了來這兒收稅呢。」")
                remove_answer("政務")
            elseif var_0001 == "Boris" then
                add_dialogue("「Boris 是鎮上的旅店老闆，說起來他是有點吊兒郎當的無賴脾氣。不過他倒的酒很醇，故事也講得極好。雖然我得時時盯緊他，但我還是很愛他。」")
                remove_answer("Boris")
            elseif var_0001 == "New Magincia" then
                add_dialogue("「哦，就像這裡流傳的笑話說的那樣，New Magincia 從來沒有什麼新鮮事。但我們就喜歡這樣，平常這裡很少有外地訪客。」")
                add_answer("訪客")
                remove_answer("New Magincia")
            elseif var_0001 == "訪客" or var_0001 == "陌生人" then
                add_dialogue("「我聽說另外還有三個新來的傢伙在附近一帶閒晃。我向來願意善意看待他人，但你還是得小心他們。」")
                add_answer("新來的傢伙")
                remove_answer({"訪客", "陌生人"})
            elseif var_0001 == "新來的傢伙" then
                add_dialogue("「鎮上的其他居民現在肯定有人見過他們了，或許他們那裡會有更多消息。」")
                remove_answer("新來的傢伙")
            elseif var_0001 == "墜飾" then
                add_dialogue("你看見 Henry 向你描述過的那只墜飾正掛在 Magenta 的脖子上。「這不是很美嗎？我在我丈夫吧台後面的秘密藏匿處找到的。」")
                add_answer("找到")
                remove_answer("墜飾")
            elseif var_0001 == "找到" then
                add_dialogue("「我真沒想到 Boris 竟會做出這麼浪漫的舉動。這只墜飾一定是準備給我的驚喜！」")
                add_answer({"驚喜", "浪漫"})
                remove_answer("找到")
            elseif var_0001 == "浪漫" then
                if not get_flag(383) then
                    add_dialogue("「之前好幾次被我抓到他花天酒地、拈花惹草，他一定是想藉此討好我、挽回我的心。」")
                else
                    add_dialogue("「嗯，我『確實』以為他打算送給我，好補償之前屢次被我抓到花天酒地、拈花惹草的過錯。」")
                end
                add_answer("花天酒地")
                remove_answer("浪漫")
            elseif var_0001 == "花天酒地" then
                add_dialogue("「對了，你覺得 Boris 該不會原本是想把這只墜飾送給別人的吧？」")
                var_0002 = select_option()
                if var_0002 then
                    add_dialogue("Magenta 震驚地睜大了雙眼。「是誰？」")
                    save_answers()
                    var_0003 = ask_answer({"不知道是誰", "Constance"})
                    if var_0003 == "Constance" then
                        add_dialogue("「我絕不可能戴著本該屬於別的女人的首飾。身為鎮長，聖者，我委託你把它歸還給她，或者更妥當地說，交還給原本打算送給她的人。至於 Boris……哼，我晚點再好好收拾他！」")
                        if not get_flag(383) then
                            var_0004 = add_party_items(false, 2, 359, 955, 1) --- Guess: Checks inventory space
                            if var_0004 then
                                add_dialogue("「墜飾在這兒，拿去吧。」")
                                set_flag(383, true)
                            else
                                add_dialogue("「我沒辦法把墜飾交給你，你身上的東西太重了。等你放下幾件物品後再回來拿吧。」")
                            end
                        end
                    elseif var_0003 == "不知道是誰" then
                        add_dialogue("Magenta 一臉困惑。「真好奇會是誰呢？」")
                        add_dialogue("接著，Magenta 眼中閃過一絲惡狠狠的光芒。「那好吧，我就直接從他嘴裡把實話揍出來！」")
                    end
                    restore_answers()
                else
                    add_dialogue("Magenta 鬆了一口氣。「聽到你這麼說我真高興。這樣一來，我留著它就不會有任何愧疚了。」")
                end
                remove_answer("花天酒地")
            elseif var_0001 == "驚喜" then
                if not get_flag(383) then
                    add_dialogue("「Boris 願意買這麼顯然價值不菲的禮物送我，真讓我受寵若驚。可是他哪來的錢買得起呢？」")
                    save_answers()
                    var_0004 = ask_answer({"不知道哪來的", "偷來的"})
                    if var_0004 == "偷來的" then
                        add_dialogue("儘管 Magenta 極力維持鎮定與體面，卻仍掩不住眼中的失望。「身為鎮長，我委託你找出這只墜飾真正的主人，並物歸原主。」")
                        if not get_flag(383) then
                            var_0003 = add_party_items(false, 2, 359, 955, 1) --- Guess: Checks inventory space
                            if var_0003 then
                                add_dialogue("「在這裡，拿去吧。」")
                                set_flag(383, true)
                            else
                                add_dialogue("「你身上竟然連這麼小的東西都裝不下了！只要你放下幾件物品，我就把墜飾給你。」")
                            end
                        end
                    elseif var_0004 == "不知道哪來的" then
                        add_dialogue("Magenta 露出困惑的神情，隨即又笑了起來。「哎呀，管他呢。這飾品確實很漂亮，不是嗎？如果他以為這能改善我們的夫妻關係，那他倒也沒完全猜錯！」")
                    end
                    restore_answers()
                else
                    add_dialogue("「哼，起初我還以為是 Boris 買這墜飾來給我驚喜的！等我逮到那個沒用的傢伙……」Magenta 的臉氣得跟她的紅髮一樣通紅。")
                end
                remove_answer("驚喜")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「期待下次再與你相見。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(131) --- Guess: Triggers a game event
    end
end