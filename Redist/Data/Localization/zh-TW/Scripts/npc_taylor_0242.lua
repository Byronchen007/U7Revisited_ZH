--- Best guess: Manages Taylor's dialogue at the Brotherhood of the Rose monastery, studying local flora, fauna, and geography, discussing a lost monk and offering a smoke bomb for Bee Cave.
function npc_taylor_0242(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        switch_talk_to(242)
        var_0000 = get_lord_or_lady()
        var_0001 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(327) then
            add_dialogue("你看到一位相貌俊秀、看起來書卷氣十足的男子。")
            set_flag(327, true)
        else
            add_dialogue("「沒錯， " .. var_0000 .. "，」Taylor 問道。「有什麼我可以效勞的嗎？」")
        end
        if get_flag(312) then
            var_0001 = true
            add_answer({"森靈", "光靈"})
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我名叫 Taylor， " .. var_0000 .. ".\"")
                remove_answer("姓名")
                if get_flag(226) then
                    add_answer("Julius")
                end
            elseif answer == "職業" then
                add_dialogue("「我在這座修道院裡研究當地的植物、動物與地理環境。」")
                add_answer({"修道院", "地理", "動物", "植物"})
            elseif answer == "植物" then
                add_dialogue("「這一帶有許多美麗的植物，我正致力於認識它們每一種。」")
                remove_answer("植物")
            elseif answer == "動物" then
                add_dialogue("「這片森林棲息著許多不同種類的動物。我在研究過程中曾遇見過不少奇特的物種。」")
                if not get_flag(256) and not var_0001 then
                    add_answer("光靈")
                end
                remove_answer("動物")
            elseif answer == "修道院" then
                add_dialogue("「我們的教團名為玫瑰兄弟會。」")
                add_answer("教團")
                remove_answer("修道院")
            elseif answer == "教團" then
                add_dialogue("「沒錯， " .. var_0000 .. "。還有一位名叫 Aimi 的修士也住在這座修道院裡。她既是畫家，也是園丁。」")
                add_answer({"園丁", "畫家"})
                if get_flag(328) then
                    add_answer("Kreg")
                end
                remove_answer("教團")
            elseif answer == "畫家" then
                add_dialogue("他微笑道：「私底下說，她做園丁可是高明多了。」")
                remove_answer("畫家")
            elseif answer == "園丁" then
                add_dialogue("「她種出了我這輩子見過最嬌豔的花朵！你真該親眼去看看，才會相信世上竟有如此美豔的花。」")
                remove_answer("園丁")
            elseif answer == "地理" then
                add_dialogue("「我運用對當地地形的了解來協助研究。對周遭環境越熟悉，我就能離玫瑰兄弟會修道院走得越遠，而且依然能確保找得到路回來——不像我的一位同門師兄弟那樣。」")
                remove_answer("地理")
                add_answer("同門")
            elseif answer == "同門" then
                add_dialogue("「不久前他在這帶調查鳥類時迷了路——我想他當時在找的是金頰林鶯。遺憾的是，他走得太遠，從此便音訊全無。」")
                add_dialogue("「我可不希望落得同樣的下場。」")
                remove_answer("同門")
            elseif answer == "Kreg" then
                add_dialogue("「這名字聽起來很陌生， " .. var_0000 .. "。或許他不是這一帶的人。」")
                remove_answer("Kreg")
            elseif answer == "Julius" then
                add_dialogue("「Julius？我不敢確定，但他很可能是現在長眠於……墓園裡的那位。我曾聽人提過這個名字，說是有人將他送到修道院安葬，但我不知道是誰送來的，也記不清是聽誰說的了。但願他不是你的朋友，」他帶著歉意說道。")
                remove_answer("Julius")
            elseif answer == "光靈" then
                add_dialogue("「光靈嗎？」他笑道。「我懷疑那東西是否真的存在。我知道似乎很多人都相信牠們，但我從沒見過半隻。」")
                add_dialogue("「若你非要知道不可，民間傳說牠們棲息在森林裡靠近森靈的區域。據說森靈還能和牠們交談。」他聳了聳肩。「如果你願意，大可以去找找看，但我自己是不會為此浪費寶貴時間的。」")
                add_answer({"森靈", "寶貴時間"})
                set_flag(312, true)
                remove_answer("光靈")
            elseif answer == "寶貴時間" then
                add_dialogue("「有太多令人興奮的事物值得研究……好比說樹花， " .. var_0000 .. ".\"")
                remove_answer("寶貴時間")
            elseif answer == "森靈" then
                add_dialogue("「啊，森靈。關於牠們，我至今還沒能蒐集到太多情報。」")
                add_dialogue("「牠們住在深林的東緣，離這裡並不是太遠。」")
                add_dialogue("「牠們的外貌和猿猴有幾分相似，但僅有一點而已。牠們極度害羞，幾乎不會放心接近人類。」")
                add_dialogue("「我唯一一次能近距離觀察森靈，是因為當時我背包裡剛好裝著剛從 Bee Cave 採來的蜂蜜。那生物現身後盯著我看了幾分鐘，然後開口——我是說真的開口向我討要蜂蜜。我相信牠們具有感應他人心靈的能力，這正是 Emp（森靈）這個名字的由來。」")
                add_dialogue("「真是相當有趣的物種，你不覺得嗎？」")
                add_answer({"Bee Cave", "蜂蜜"})
                var_0002 = true
                remove_answer("森靈")
            elseif answer == "蜂蜜" then
                add_dialogue("「洞窟裡的蜂蜜非常美味，但通常得經歷一番苦戰才能到手。Bee Cave 一帶可是個相當危險的地方。」")
                remove_answer("蜂蜜")
            elseif answer == "Bee Cave" then
                add_dialogue("「Bee Cave 位於修道院的西南方。但若你打算去那裡一趟，務必小心住在洞窟裡的巨蜂，牠們的毒液劇毒無比。」")
                var_0003 = utility_party_has_items_1073(359, 359, 769, 1, 357)
                if not var_0003 then
                    add_dialogue("「如果你需要的話，我可以給你一顆煙霧彈，能暫時驅離那些蜜蜂。你要嗎？」")
                    var_0004 = ask_yes_no()
                    if var_0004 then
                        var_0005 = add_party_items(true, 359, 359, 769, 1)
                        if not var_0005 then
                            add_dialogue("「拿去吧。」")
                        else
                            add_dialogue("「拿這顆煙霧彈之前，或許你該先減輕一下身上的負重。」")
                        end
                    else
                        add_dialogue("「好吧。不過要是你經過那些洞窟，千萬要小心！」")
                    end
                end
                remove_answer("Bee Cave")
            elseif answer == "告辭" then
                add_dialogue("「願你在與大自然的邂逅中增廣見聞， " .. var_0000 .. ".\"")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end