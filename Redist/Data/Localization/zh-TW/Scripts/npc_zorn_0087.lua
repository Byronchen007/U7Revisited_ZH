--- Best guess: Handles dialogue with Zorn, Minoc's blacksmith, discussing his weapons and armour, the murders, Owen's monument, and crafting helmets from Caddellite to block the cube generator's sound.
function npc_zorn_0087(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    start_conversation()
    if eventid == 1 then
        switch_talk_to(87)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = get_schedule_type(87) --- Guess: Gets object state
        var_0003 = utility_party_has_items_1073(359, 359, 728, 1, 357) --- Guess: Checks item in inventory
        if var_0003 then
            add_answer("卡德萊特礦")
        end
        if not get_flag(274) then
            add_dialogue("你看到一名男子，長年累月在爐火邊從事艱辛的鍛造工作，使他的面容僵硬冷峻，雙眼則如炙熱的炭火般閃耀。")
            set_flag(274, true)
        else
            add_dialogue("「有什麼能為你效勞的嗎？」Zorn 說道。")
        end
        add_answer({"告辭", "職業", "姓名"})
        while true do
            var_0004 = get_answer()
            if var_0004 == "姓名" then
                add_dialogue("「我是 Zorn。」")
                remove_answer("姓名")
            elseif var_0004 == "職業" then
                if get_flag(287) then
                    add_dialogue("「我是 Minoc 的鐵匠。」")
                    add_answer({"Minoc", "鐵匠"})
                else
                    add_dialogue("「你對死者毫無敬意嗎？竟然在這種慘事發生的時候來兜售做買賣！William 的鋸木廠那邊才剛發現有人遭到謀殺呢！」")
                    set_flag(287, true)
                    add_answer("謀殺案")
                end
            elseif var_0004 == "鐵匠" then
                add_dialogue("「我打造武器和盔甲。」")
                remove_answer("鐵匠")
                add_answer("武器和盔甲")
            elseif var_0004 == "Minoc" then
                add_dialogue("「Minoc 真是座特別的城市。這裡金錢流動頻繁，卻沒能讓人們感到快樂。大家總能找到事情爭吵不休。而現在這幾起可怕的謀殺案更是搞得人心惶惶。」")
                remove_answer("Minoc")
                add_answer({"謀殺案", "爭吵"})
            elseif var_0004 == "武器和盔甲" then
                if var_0002 == 13 then
                    add_dialogue("「我賣的所有武器和盔甲全都是我親手鍛造的。它們一定能好好護你周全。」")
                    add_answer({"購買盔甲", "購買武器"})
                else
                    add_dialogue("「也許我們可以改天再談這些事。比方說，在我鐵匠鋪營業的時間再來如何？」")
                end
                remove_answer("武器和盔甲")
            elseif var_0004 == "購買武器" then
                if var_0002 ~= 13 then
                    add_dialogue("「鐵匠鋪目前暫不對外營業。你得改天再來了。」")
                else
                    add_dialogue("「我有一批極為致命的各式武器可以展示給你看看。」")
                    utility_weapon_purchase_1106() --- Guess: Purchases weapons
                end
            elseif var_0004 == "購買盔甲" then
                if var_0002 ~= 13 then
                    add_dialogue("「鐵匠鋪目前暫不對外營業。你得改天再來了。」")
                else
                    add_dialogue("「你可以在我這裡買到精良的盔甲。」")
                    utility_armor_purchase_1107() --- Guess: Purchases armour
                end
            elseif var_0004 == "爭吵" then
                add_dialogue("「就拿為 Owen 的紀念碑吵得不可開交這件事來說吧。人們真該管好自己的事，別人的事無論愚蠢與否，就讓他們自己去處理吧。」")
                add_answer({"紀念碑", "Owen"})
                remove_answer("爭吵")
            elseif var_0004 == "Owen" then
                add_dialogue("「他是我們鎮上的造船匠。那傢伙對自己的評價高得離譜。」")
                remove_answer("Owen")
            elseif var_0004 == "紀念碑" then
                add_dialogue("「Owen 正在為自己建造一座紀念碑。足足有四十英尺高，雕出他高舉一卷設計圖的模樣。從此以後，鴿子倒是有個好地方可以歇腳了。何必為了那種無關緊要的小事爭吵呢？」")
                remove_answer("紀念碑")
            elseif var_0004 == "謀殺案" then
                add_dialogue("「這鎮上從來沒有誰真正討厭過那些吉普賽人，至少就我所知是如此。到底是誰能做出這種事？」")
                remove_answer("謀殺案")
            elseif var_0004 == "卡德萊特礦" then
                add_dialogue("你將卡德萊特礦遞給 Zorn。「這真是太驚人了！我原以為只有失落之島 Ambrosia 才找得到卡德萊特礦。我該用這些礦石打造什麼？」")
                remove_answer("卡德萊特礦")
                add_answer("頭盔")
            elseif var_0004 == "頭盔" then
                add_dialogue("你向他描述你所需要的頭盔樣式——一種能阻隔立方體產生器所發出危險聲響的頭盔。Zorn 點點頭。「沒問題，我可以為你打造幾頂。我這就立刻動工。」")
                var_0004 = get_party_members()
                var_0004 = #var_0004
                var_0005 = count_objects(359, 359, 728, 357) --- Guess: Counts items
                if var_0005 == 0 then
                    add_dialogue("「但你身上根本沒有卡德萊特礦塊可以拿來打造成頭盔啊！」")
                elseif var_0004 > var_0005 then
                    add_dialogue("「你身上有 " .. var_0004 .. " 名成員。恐怕你身上的卡德萊特礦不夠我打造那麼多頂頭盔。」")
                else
                    var_0006 = remove_party_items(false, 359, 359, 728, var_0005) --- Guess: Deducts item and adds item
                    if var_0005 == 1 then
                        add_dialogue("Zorn 從你手中接過卡德萊特礦，隨即開始動工。")
                    else
                        add_dialogue("「你身上有 " .. var_0005 .. " 塊卡德萊特礦。這就是我能為你打造的頭盔數量。」")
                    end
                    add_dialogue("Zorn 從你手中接過卡德萊特礦，隨即開始動工。你著迷地看著這位鍛造大師將礦石放入爐火中軟化，再鍛打塑形。Zorn 迅速量好所需尺寸，對灼熱的金屬進行細部調整。終於，大功告成了。")
                    if var_0005 == 1 then
                        add_dialogue("Zorn 將頭盔浸入水中冷卻。")
                    else
                        add_dialogue("Zorn 將這批頭盔浸入水中冷卻。")
                    end
                    var_0007 = add_party_items(false, 359, 359, 638, var_0005) --- Guess: Checks inventory space
                    if var_0007 then
                        set_flag(262, true)
                        utility_set_party_quest_prop8_1041(200) --- Guess: Submits item or advances quest
                        add_dialogue("「拿去吧，我已嚴格按照你的要求打造完成了。」")
                        if var_0005 == 1 then
                            add_dialogue("他將頭盔遞給你。")
                        else
                            add_dialogue("他將這批頭盔遞給你。")
                        end
                    else
                        add_dialogue("「你身上的負重太重了！」")
                    end
                end
                remove_answer("頭盔")
            elseif var_0004 == "告辭" then
                break
            end
        end
        add_dialogue("「再會了， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        var_0002 = get_schedule_type(87) --- Guess: Gets object state
        if var_0002 == 13 then
            var_0008 = random(1, 4)
            if var_0008 == 1 then
                var_0009 = "「要看看武器嗎？」"
            elseif var_0008 == 2 then
                var_0009 = "「需要盔甲嗎？」"
            elseif var_0008 == 3 then
                var_0009 = "「頭盔？盾牌？」"
            elseif var_0008 == 4 then
                var_0009 = "「需要盔甲或武器嗎？」"
            end
            bark(87, var_0009)
        else
            utility_npc_random_bark_1070(87) --- Guess: Triggers a game event
        end
    end
end