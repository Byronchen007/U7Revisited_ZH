--- Best guess: Manages Brion's dialogue in Moonglow's observatory, discussing the telescope, orrery, and Astronomical Alignment, offering an orrery viewer if a crystal is provided.
function npc_brion_0248(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_0010, var_0011

    if eventid == 1 then
        switch_talk_to(248)
        var_0000 = get_player_name()
        var_0001 = get_lord_or_lady()
        var_0002 = false
        var_0003 = false
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(503) then
            add_dialogue("你看見一位神情友善、帶有學者氣息的男子。")
            set_flag(503, true)
            set_flag(505, true)
        else
            add_dialogue("「向你致意， " .. var_0001 .. "。」Brion 微笑道。")
            if get_flag(8) then
                add_answer("Caddellite")
            end
            if get_flag(494) then
                add_answer("水晶")
            end
            if get_flag(493) and not get_flag(496) then
                add_answer("已有水晶")
            end
            if not get_flag(521) and not get_flag(474) and not var_0002 then
                add_answer("Zelda 的心意")
            end
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「喔，你可以叫我 Brion。」")
                if not get_flag(474) and not var_0002 then
                    add_answer("Zelda 的心意")
                end
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我就是 Moonglow 這座天文台的台長，」他驕傲地說。「這裡正是放置望遠鏡的地方。」")
                add_answer({"Moonglow", "望遠鏡"})
                if get_flag(256) then
                    add_answer("事件")
                end
            elseif answer == "Moonglow" then
                add_dialogue("「哎呀，我最喜歡住在 Moonglow 了。我非常喜歡這裡的居民。」")
                add_answer("居民")
                remove_answer("Moonglow")
            elseif answer == "居民" then
                add_dialogue("「你與我的雙胞胎兄弟 Nelson 談過了嗎？他掌管著 Lycaeum。或是 Elad？而且你肯定聽說過法師 Penumbra 吧。」")
                add_answer({"Penumbra", "Elad", "Nelson"})
                remove_answer("居民")
            elseif answer == "Zelda 的心意" then
                var_0002 = true
                set_flag(475, true)
                add_dialogue("「喔，我明白了，」他聳了聳肩。「我從未那樣想過我兄弟的助手。那真是遺憾，因為我的時間只允許我專注於觀測。唉，好吧，還有什麼我能幫你的嗎？」")
                remove_answer("Zelda 的心意")
            elseif answer == "Nelson" then
                add_dialogue("「因為我們各自全心投入於工作，我無法像自己希望的那樣經常見到他。若是你遇見他，應該很容易認出來，因為人們總說我們長得一模一樣。當然，我並不這麼覺得，畢竟他不僅天生聰慧過人，還生了一副俊俏的面孔呢。」")
                remove_answer("Nelson")
            elseif answer == "Elad" then
                add_dialogue("「可憐的 Elad。他有時會在夜晚與我一同仰望星空。多年來他一直想離開 Moonglow。他喜歡這座島嶼，但內心卻充滿了四處闖蕩的渴望。」他微笑道。")
                remove_answer("Elad")
            elseif answer == "Penumbra" then
                add_dialogue("「你還沒聽說嗎？唉呀，兩百年前她便讓自己沉睡了。」")
                remove_answer("Penumbra")
            elseif answer == "望遠鏡" then
                add_dialogue("「它當然就放在樓上。隨時歡迎你隨心所欲地使用。事實上，若你也有興趣看看，我那裡還有一座太陽系儀。」")
                add_answer("太陽系儀")
                remove_answer("望遠鏡")
            elseif answer == "Caddellite" then
                add_dialogue("他古怪地看了你一眼，聳聳肩說道：「哎呀，Caddellite 是一種不屬於不列顛尼亞本土的礦物。事實上，它只產自隕石之中。」")
                add_dialogue("「而已知最後一顆撞擊這顆星球的隕石，正是落在東北方海域的某處。你為何想打聽此事？」")
                add_answer("頭盔")
                remove_answer("Caddellite")
            elseif answer == "頭盔" then
                add_dialogue("「你想打造一頂以 Caddellite 製成的頭盔？」他仔細思索著。「或許 Minoc 的 Zorn 具備這般手藝，能打造出你想要的頭盔。如果你找到了 Caddellite，就拿去交給他吧。」")
                add_dialogue("「我曾聽聞東北方海域昔日有一座島嶼的傳言。或許我在 Lycaeum 的兄弟能對此幫上忙。」")
                remove_answer("頭盔")
                set_flag(502, true)
            elseif answer == "太陽系儀" then
                add_dialogue("太陽系儀嗎？哎呀，那是我們太陽系中所有行星的模型，還包含了不列顛尼亞的兩顆月亮。這座太陽系儀會隨之運轉，與我們真實星系目前的實際軌道完全一致。")
                if not var_0003 then
                    add_dialogue("「我非常興奮，因為不久後將有一件極為罕見的大事發生！」")
                    add_answer("事件")
                end
                remove_answer("太陽系儀")
            elseif answer == "事件" then
                add_dialogue("「你指的正是我們這一行所謂的『天文連珠』。屆時各大行星與雙月將完美地排成一線，這可是每八百年才會發生一次的奇觀！」")
                var_0003 = true
                remove_answer("事件")
            elseif answer == "告辭" then
                if not get_flag(488) and not get_flag(489) and not get_flag(490) and not get_flag(477) then
                    add_dialogue("「日安， " .. var_0001 .. "。你隨時都可以自由使用我的天文台。」")
                    return
                else
                    add_dialogue("「在你動身之前，讓我給你看幾樣我的小玩意兒。這是我那……」")
                    save_answers()
                    add_answer({"再看看", "水晶", "風箏", "六分儀", "月亮"})
                end
            elseif answer == "再看看" then
                restore_answers()
            elseif answer == "月亮" then
                var_0004 = false
                for i = 1, 5 do
                    var_0005 = find_nearby(0, 20, 377, objectref)
                    var_0008 = get_object_frame(var_0005)
                    if var_0008 == 28 then
                        var_0004 = true
                        break
                    end
                end
                if var_0004 then
                    add_dialogue("「這代表著繞行不列顛尼亞的其中一顆月亮。」他將模型遞給你。接過來時，你很快察覺到它竟然完全是用綠乳酪製成的。")
                    add_dialogue("「這是我親手雕刻的，」當你將它還給他時，他說道。")
                else
                    add_dialogue("「奇怪，那東西跑到哪裡去了？」他搔著頭說。「好吧，應該就在這附近某處。我改天再拿給你看。」他看起來比嘴上說的還要心煩意亂。")
                end
                remove_answer("月亮")
                set_flag(488, true)
            elseif answer == "六分儀" then
                var_0009 = false
                for i = 1, 5 do
                    var_000A = find_nearby(0, 40, 650, 356)
                    var_0008 = get_object_frame(var_000A)
                    if var_0008 == 1 then
                        var_0009 = true
                        break
                    end
                end
                if var_0009 then
                    add_dialogue("他遞給你一具純金六分儀。「這件器物代代相傳給每位曾在 Moonglow 天文台任職的人。它已有超過兩百年的歷史了。」當你將它歸還給他時，他笑得合不攏嘴。")
                else
                    add_dialogue("「該死！不見了！這東西已經在這裡保存超過兩百年了啊。」他看起來很不高興。")
                end
                remove_answer("六分儀")
                set_flag(489, true)
            elseif answer == "風箏" then
                var_000D = find_nearest(1, 329, 356)
                if var_000D then
                    add_dialogue("他向你展示一隻風箏。「這是我讀了我兄弟圖書館裡的書後親手製作的。」")
                else
                    add_dialogue("「它究竟消失到哪兒去了？」他摸著下巴，顯然一頭霧水。「我真希望它沒有不見。我可是照著我兄弟圖書館裡的一本書做出來的。」")
                end
                remove_answer("風箏")
                set_flag(490, true)
            elseif answer == "水晶" then
                if not get_flag(494) then
                    add_dialogue("「這個嘛，」他說著，拿出一組以某種難以辨識的方式連接起來的水晶，「是太陽系儀觀測器。它能讓人從不列顛尼亞的任何角落看到我這裡的太陽系儀。」")
                end
                add_dialogue("他似乎若有所思。")
                add_dialogue("「我知道你無法留在這裡觀看天文連珠。")
                add_dialogue("你願意拿著它來觀測我的太陽系儀，以更準確地預測行星的位置嗎？」")
                set_flag(477, true)
                var_000E = ask_yes_no()
                if var_000E then
                    add_dialogue("他自豪地微笑著。「我就知道你會想要。不過，還有一個難題。我還需要多一顆水晶才能徹底完成這具觀測器。如果你願意去酒館一趟，或許能找到偶爾會提供我水晶的商人或旅人。如果你能找到另一顆水晶，我就能將完成的觀測器交給你。」")
                else
                    add_dialogue("「好吧， " .. var_0001 .. "。我希望你日後不會為此感到後悔。」")
                    set_flag(494, true)
                end
                remove_answer("水晶")
            elseif answer == "已有水晶" then
                var_000F = utility_party_has_items_1073(359, 359, 746, 1, 357)
                if var_000F then
                    add_dialogue("「你拿到水晶了？太棒了。」他接過你從冒險者那裡得來的水晶，開始將它裝配到太陽系儀觀測器上。沒過多久，他便大功告成了。")
                    set_flag(493, false)
                    remove_npc(164)
                    remove_answer("已有水晶")
                    add_answer("想要水晶")
                    var_0010 = add_party_items(false, 359, 359, 746, 1)
                else
                    add_dialogue("「很抱歉， " .. var_0001 .. "，但我必須要有這顆水晶才能完成觀測器。」")
                end
            elseif answer == "想要水晶" then
                var_0011 = add_party_items(false, 0, 1, 359, 770, 1)
                if var_0011 then
                    add_dialogue("「善加使用吧， " .. var_0001 .. "。」他將那件裝置遞給了你。")
                    set_flag(496, true)
                else
                    add_dialogue("他搖了搖頭。「你身上沒有足夠的空間放置它。或許等你待會兒回來時再拿吧。」")
                end
                remove_answer("想要水晶")
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(248)
    end
    return
end