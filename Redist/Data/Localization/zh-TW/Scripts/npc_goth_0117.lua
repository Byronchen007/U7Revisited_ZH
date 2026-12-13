--- Best guess: Handles dialogue with Goth, the untrustworthy jailer at Yew's Empath Abbey prison, offering information about prisoners (D'Rel and a troll) and selling cell keys for gold, with a sneering demeanor.
function npc_goth_0117(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009, var_000A, var_000B, var_000C

    start_conversation()
    if eventid == 1 then
        switch_talk_to(117)
        var_0000 = get_lord_or_lady()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(335) then
            add_dialogue("這名生著一雙小眼睛的男子朝你冷笑了一聲。")
            set_flag(335, true)
        else
            add_dialogue("「你現在又想怎樣？」Goth 啐了一口。")
        end
        if get_flag(300) then
            add_answer("買鑰匙")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「Goth。不過這也不關你的事！」")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                add_dialogue("「你看我像是在做什麼的？」他舉起一串鑰匙說道。「園藝嗎？」")
                add_answer({"園藝", "鑰匙"})
            elseif var_0001 == "園藝" then
                add_dialogue("「什麼？你是傻了嗎？」他搖了搖頭。「算了，至少你來對適合搞園藝的地方了。」")
                add_answer("地區")
                remove_answer("園藝")
            elseif var_0001 == "地區" then
                add_dialogue("「共情修道院，笨蛋！」")
                add_answer("共情修道院")
                remove_answer("地區")
            elseif var_0001 == "共情修道院" then
                add_dialogue("「說起來，我對住在這兒的人可清楚得很。說不定我還會告訴你呢。這情報對你來說值幾枚金幣啊？」")
                save_answers()
                add_answer({"5", "4", "3", "2", "再看看"})
                remove_answer("共情修道院")
            elseif var_0001 == "再看看" then
                restore_answers()
                add_dialogue("「隨你的便！」")
            elseif var_0001 == "4" or var_0001 == "3" or var_0001 == "2" then
                add_dialogue("他怒目瞪著你。「出價可得再高點，蠢貨！」")
            elseif var_0001 == "5" then
                restore_answers()
                var_0002 = get_party_gold() --- Guess: Counts items
                if var_0002 > 4 then
                    var_0003 = remove_party_items(true, 359, 359, 644, 5) --- Guess: Deducts item and adds item
                    add_dialogue("「我告訴你我知道的事：Jeff 爵士掌管著高等法院。他是個貨真價實的狠毒雜種，我勸你最好離他遠點。附近的修士釀得一手好酒，而 Aimi 總能溫暖男人的……心。不管怎樣，別浪費時間跟那個殯葬業者說話——他腦子有問題。」")
                else
                    add_dialogue("「你的金幣不夠，癩蛤蟆。」")
                end
                remove_answer({"5", "4", "3", "2"})
            elseif var_0001 == "鑰匙" then
                add_dialogue("「這些？是囚犯牢房的鑰匙，沒腦子的無賴！」")
                add_answer({"買鑰匙", "囚犯"})
                remove_answer("鑰匙")
            elseif var_0001 == "囚犯" then
                add_dialogue("「給我 5 枚金幣我就告訴你。有興趣嗎？」")
                var_0004 = select_option()
                if var_0004 then
                    var_0005 = get_party_gold() --- Guess: Counts items
                    if var_0005 > 4 then
                        var_0006 = remove_party_items(true, 359, 359, 644, 5) --- Guess: Deducts item and adds item
                        add_dialogue("「其中一個叫 D'Rel。他是個從 Buccaneer's Den 來的海盜。」")
                        add_answer("另一名囚犯")
                    else
                        add_dialogue("「你的錢不夠，石頭腦袋。」")
                    end
                else
                    add_dialogue("「小氣鬼！」")
                    abort()
                end
                remove_answer("囚犯")
            elseif var_0001 == "另一名囚犯" then
                add_dialogue("「另一個，是吧。你還有 5 枚金幣給我嗎？」")
                var_0007 = select_option()
                if var_0007 then
                    var_0008 = get_party_gold() --- Guess: Counts items
                    if var_0008 > 4 then
                        add_dialogue("「另一個是隻巨魔。他不太愛說話，但這是我見過的第一個巨魔囚犯。」")
                        var_0009 = remove_party_items(true, 359, 359, 644, 5) --- Guess: Deducts item and adds item
                        remove_answer("另一名囚犯")
                    else
                        add_dialogue("「別想唬我，沒腦子的傻瓜。你的金幣根本不夠！」")
                    end
                else
                    add_dialogue("「隨便你，軟腳蝦！」")
                    abort()
                end
                remove_answer("另一名囚犯")
            elseif var_0001 == "買鑰匙" then
                add_dialogue("「你想要這些鑰匙，嗯？」他舉起鑰匙問道。「這得花你……20 枚金幣。還想要嗎？」")
                var_000A = select_option()
                if var_000A then
                    var_000B = get_party_gold() --- Guess: Counts items
                    if var_000B > 19 then
                        add_dialogue("「成交！」")
                        var_000C = remove_party_items(false, 359, 359, 644, 20) --- Guess: Deducts item and adds item
                        var_000C = add_party_items(false, 359, 248, 641, 1) --- Guess: Checks inventory space
                        remove_answer("買鑰匙")
                    else
                        add_dialogue("他露出一抹殘酷的笑容。「恐怕你的金幣不夠呢。」")
                    end
                else
                    add_dialogue("「隨便。你去爛掉我也不在乎！」")
                    abort()
                end
                remove_answer("買鑰匙")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「沒錯，無賴。快給我滾！」")
    elseif eventid == 0 then
        abort()
    end
end