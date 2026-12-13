--- Best guess: Handles dialogue with Penumbra, a mage in Moonglow, discussing the disturbed ether, the need for blackrock to protect her, and the Ethereal Ring to destroy the Tetrahedron generator in Dungeon Deceit.
function npc_penumbra_0150(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(150)
    set_flag(482, mech_blackrock_pieces_check_0969()) --- Guess: Checks ether status
    var_0000 = get_player_name() --- Guess: Gets player info
    var_0001 = utility_party_has_items_1073(359, 359, 759, 1, 357) --- Guess: Checks inventory items
    var_0002 = get_lord_or_lady()
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(479) then
        add_answer("黑石")
    end
    if get_flag(480) then
        add_answer("戒指")
    end
    if not get_flag(504) then
        add_dialogue("這位法師沉睡了兩百年，容貌與你上次造訪不列顛尼亞時毫無二致。")
        add_dialogue("「聖者！真不敢相信是你！你真的來喚醒我了！我就知道你會來的！」")
        add_dialogue("突然間，Penumbra 痛苦地抱住頭。「喔！」她喊道。「我的頭！好痛！發生了什麼事？你對我做了什麼？」她閉上眼睛專注凝神。「乙太出現了紊亂！我感覺到我的魔力正在消逝！救救我， " .. var_0000 .. "！救救我啊！！」")
        set_schedule_type(150, 11) --- Guess: Sets object behavior
        add_answer("乙太")
        set_flag(504, true)
        utility_set_party_quest_prop8_1041(800) --- Guess: Triggers quest event
    else
        if not get_flag(3) then
            if not get_flag(482) then
                add_dialogue("Penumbra 痛苦得幾乎說不出話來。「是的， " .. var_0000 .. "?\"")
            else
                add_dialogue("「喔！我感覺好多了！疼痛正在消退。現在我們可以輕鬆地交談了。」")
            end
        else
            add_dialogue("「是的， " .. var_0000 .. "?\"")
        end
        add_answer("乙太")
    end
    while true do
        var_0003 = get_answer()
        if var_0003 == "姓名" then
            add_dialogue("「我是 Penumbra。你一定還記得我吧？」")
            remove_answer("姓名")
        elseif var_0003 == "職業" then
            if not get_flag(482) then
                add_dialogue("Penumbra 正忍受著劇痛。「當乙太紊亂時，我無法清晰思考。在它恢復順暢流動之前，我什麼也做不了！」")
            else
                add_dialogue("「我是一名執業法師。等我重新打理好行當，應該就能販售法術與藥材了。畢竟，我可是沉睡了兩百年啊！」")
            end
        elseif var_0003 == "乙太" then
            if not get_flag(3) then
                if not get_flag(482) then
                    add_dialogue("「乙太掌管著世間所有的魔法。一旦乙太出現紊亂，沒有任何法師能成功施法。長此以往，法師甚至可能會喪失理智！你必須想辦法保護我，阻隔這些扭曲的乙太波動！」")
                    add_answer("保護")
                else
                    add_dialogue("「我感覺好多了。受損的乙太波動不再衝擊我的心智。但現在我們必須摧毀造成這場禍端的根源！」")
                    if not get_flag(0) then
                        add_dialogue("Penumbra 思索了片刻。「我感覺受損的乙太波動來自離此地不遠的源頭。我懷疑這些島嶼上的某座地城裡有東西正在作祟。去 Dungeon Deceit 試試吧。我有強烈的預感，你的目標就在那裡。」")
                        add_dialogue("她閉上眼睛靜思片刻。")
                        add_dialogue("「在我的心眼中，我見到一個巨大且呈四面體狀的物體。我開始明白這是怎麼回事了。」")
                    else
                        add_dialogue("「在我的心眼中，我見到北方的一座地城裡有個龐然大物。你明白我說的是什麼，對吧？」")
                    end
                    add_answer("四面體")
                end
            else
                add_dialogue("「乙太如今運行順暢。我感謝你， " .. var_0000 .. "。你拯救了世上所有的法師！」")
            end
            remove_answer("乙太")
        elseif var_0003 == "Draxinusom" then
            add_dialogue("「你會在 Terfin 島上找到他。向他打聽戒指的事吧。」")
            remove_answer("Draxinusom")
        elseif var_0003 == "四面體" then
            if not get_flag(3) then
                if not get_flag(482) then
                    add_dialogue("「拜託！在保護我免受受損乙太侵害之前，我幫不了你！」")
                else
                    add_dialogue("「沒錯，那就是我在心眼中見到之物的形狀。它似乎是某種會破壞乙太流動的魔法產生器。」")
                    add_dialogue("Penumbra 思索了片刻。「這座產生器正釋放出危險的乙太波動。你必須找到乙太之戒並戴上它，才能突破產生器的防禦。那麼，那枚戒指究竟在哪裡呢……？」")
                    if not var_0001 then
                        add_dialogue("Penumbra 翻閱了幾本書籍並與地圖相互對照。「我相信乙太之戒最後是在石像鬼之王 Draxinusom 手中。一旦你找到戒指，務必將它帶回來給我。我必須對它施展附魔，好讓它能為你所用。」")
                        add_answer("Draxinusom")
                        set_flag(480, true)
                    else
                        if get_flag(481) then
                            add_dialogue("「乙太之戒必須經過附魔。」")
                            add_answer("戒指")
                        else
                            add_dialogue("「經過附魔的戒指將會保護你。」")
                        end
                    end
                end
            else
                add_dialogue("「你摧毀它了！所有的法師都感激你！」")
            end
            remove_answer("四面體")
        elseif var_0003 == "保護" then
            add_dialogue("「我需要某種屏障來阻擋乙太波動。一定有某種材料可以派上用場！」")
            add_dialogue("Penumbra 緊緊按住太陽穴。她顯然承受著巨大的痛苦。")
            add_dialogue("「你知道有什麼材料是無法穿透的嗎？」")
            var_0004 = select_option()
            if var_0004 then
                add_dialogue("「那是什麼？」")
                save_answers()
                var_0005 = ask_answer({"鉛", "黑石", "金", "鐵礦石"})
                if var_0005 == "黑石" then
                    add_dialogue("「對！那就是我們需要的東西！」")
                else
                    add_dialogue("「不，我不覺得那會有效果。喔，我無法思考，頭實在太痛了！」")
                end
                restore_answers()
            else
                add_dialogue("「一定有什麼辦法的！喔，我無法思考，頭實在太痛了！」")
            end
            add_dialogue("「拜託——你能幫我找幾塊黑石擺在我的房間裡嗎？我需要四塊！但動作要快！我恐怕撐不了多久了！快去吧！」")
            set_flag(479, true)
            remove_answer("保護")
        elseif var_0003 == "黑石" then
            if not get_flag(3) then
                if not get_flag(482) then
                    var_0006 = utility_party_has_items_1073(359, 359, 914, 4, 357) --- Guess: Checks inventory items
                    if var_0006 then
                        add_dialogue("「你把黑石帶來了！我還以為自己撐不到這時候了！快！把黑石放到房間東、南、西、北四個角落的基座上！我在這裡等著！」")
                        abort()
                    else
                        add_dialogue("「但你身上並沒有黑石！你必須找齊四塊來幫我！你得把它們放到房間東、南、西、北四個角落的基座上！快！」")
                        abort()
                    end
                else
                    add_dialogue("「黑石起作用了！我再也感覺不到那痛苦的乙太了！」")
                    remove_answer("黑石")
                end
            else
                add_dialogue("「這真是種奇特的材料，不是嗎？我想它能被用來製作許多魔法物品。」")
                remove_answer("黑石")
            end
        elseif var_0003 == "戒指" then
            if not get_flag(3) then
                if not get_flag(481) then
                    var_0001 = utility_party_has_items_1073(359, 359, 759, 1, 357) --- Guess: Checks inventory items
                    if var_0001 then
                        add_dialogue("「你拿到乙太之戒了？太好了！我必須替它附魔！快給我！」")
                        add_dialogue("Penumbra 從你手中接過戒指，對著它吟誦了幾句魔咒。片刻之後，她將戒指交還給你。")
                        remove_party_items(false, 0, 359, 759, 1) --- Guess: Deducts item and adds item
                        add_party_items(false, 1, 359, 759, 1) --- Guess: Deducts item and checks inventory
                        set_flag(481, true)
                        utility_set_party_quest_prop8_1041(200) --- Guess: Triggers quest event
                        add_dialogue("「現在你必須前往產生器那裡。務必確保你戴著戒指！它現在應該能保護你免受乙太攻擊了。記住，它只有在靠近四面體時才會發揮效用。還有，叫你的同伴在範圍外等候。你必須獨自一人進入產生器！」")
                        add_dialogue("Penumbra 思索了片刻。「對了，你當初是怎麼知道要來找我解決這件事的？」")
                        var_0005 = ask_answer({"時間領主", "Nicodemus"})
                        if var_0005 == "Nicodemus" or var_0005 == "時間領主" then
                            add_dialogue("你向 Penumbra 講述了你需要為沙漏附魔的來龍去脈。")
                            add_dialogue("「我明白了。那麼，你最好趕緊上路，好讓你的沙漏能夠順利附魔！」")
                        end
                    else
                        add_dialogue("「戒指呢？你沒有帶在身上嗎？沒有戒指我們什麼也做不了！快去找出來！拜託！」")
                        abort()
                    end
                else
                    add_dialogue("「你還想要什麼？我已經幫戒指附魔過了！」")
                end
            else
                add_dialogue("「你還想要什麼？我已經幫戒指附魔過了。它無法再為你做更多事了！」")
            end
            remove_answer("戒指")
        elseif var_0003 == "告辭" then
            break
        end
    end
    if not get_flag(482) then
        add_dialogue("Penumbra 向你揮了揮手，隨後痛苦地閉上雙眼。")
    else
        add_dialogue("「再會了， " .. var_0000 .. "！祝你好運！」")
    end
end