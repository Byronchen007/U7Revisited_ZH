--- Best guess: Handles dialogue with Xanthia, a candelabra maker in Minoc's Artist's Guild, discussing her work for the Fellowship, the murders of Frederico and Tania, and the Guild's challenges, with a focus on the candelabra found at the murder site.
function npc_xanthia_0086(eventid, objectref)
    local var_0000, var_0001

    start_conversation()
    if eventid == 1 then
        switch_talk_to(86)
        var_0000 = get_lord_or_lady()
        if not get_flag(273) then
            add_dialogue("你看到一位眼神明亮、金髮披肩、神情開朗的女子。")
            set_flag(273, true)
        else
            add_dialogue("「又見面了， " .. var_0000 .. "。」 Xanthia 說道。")
        end
        add_answer({"告辭", "職業", "姓名"})
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「你好，我名叫 Xanthia。」")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                if get_flag(287) then
                    add_dialogue("「我是 Minoc 藝術家公會的成員，負責製作與販售燭台。」")
                    add_answer({"燭台", "Minoc", "藝術家公會"})
                else
                    add_dialogue("「若你不介意的話，我們或許該找個更適合社交的場合再彼此認識！最近才剛有兩個人在 William 的鋸木廠遭人謀殺！現在實在不是結交新朋友的時候！」")
                    set_flag(287, true)
                    add_answer("謀殺案")
                end
            elseif var_0001 == "藝術家公會" then
                add_dialogue("「我們是一個由藝術家與工匠組成的公會，為共同的福祉而團結一致，致力於推動藝術的發展，並向其他藝術家證明，人們完全可以憑藉自身努力維生，而不必犧牲自己的創造力。」")
                remove_answer("藝術家公會")
            elseif var_0001 == "燭台" then
                add_dialogue("「我平時製作簡單的燭台，但有時也會接受委託，打造更為精緻特製的款式。之前友誼會曾雇用我，為他們所有的友誼會會堂製作燭台。」")
                remove_answer("燭台")
                add_answer("友誼會")
            elseif var_0001 == "友誼會" then
                add_dialogue("「當地友誼會分會的會長 Elynor 曾拿了一張友誼會徽記的圖樣給我看，我便是以此為藍本設計那些燭台的。」")
                remove_answer("友誼會")
                add_answer("Elynor")
                if get_flag(290) then
                    add_answer("命案現場的燭台")
                end
            elseif var_0001 == "Elynor" then
                add_dialogue("「沒錯，她很擅長招攬會員。你看，她連我們的鎮長 Burnside、不列顛尼亞礦業公司的當地負責人 Gregor，還有我們的造船匠 Owen 都拉進去了。很遺憾地說，他很快就會聲名大噪了。謝天謝地，她從未邀我入會。」")
                remove_answer("Elynor")
                add_answer("Owen")
            elseif var_0001 == "命案現場的燭台" then
                add_dialogue("你向 Xanthia 描述在謀殺案現場發現的燭台。她認了出來，驚訝地睜大雙眼。「沒錯，那正是我做的燭台之一。它當時就在謀殺案現場的鋸木廠裡嗎？」")
                var_0001 = select_option()
                if var_0001 then
                    add_dialogue("Xanthia 看起來十分震驚。「太可怕了！我發誓我完全不知道那東西怎麼會出現在那裡！你務必去問問 Elynor 這件事！」")
                else
                    add_dialogue("她略帶慍色地看了你一眼。「哼，我希望你不是從 Elynor 那裡偷來的。」")
                end
                set_flag(293, true)
                remove_answer("命案現場的燭台")
            elseif var_0001 == "Minoc" then
                add_dialogue("「拜礦場興盛所賜，Minoc 是座繁榮的城市，人們向來不習慣這裡發生謀殺案。這裡本是個讓我們的藝術家公會大展身手的好地方。但我們在這兒的日子向來不易，如今我只怕情況會變得更糟。」")
                remove_answer("Minoc")
                add_answer({"謀殺案", "更糟"})
            elseif var_0001 == "更糟" then
                add_dialogue("「這是 Gladstone 說的。這件事你最好親自去問他。」")
                remove_answer("更糟")
            elseif var_0001 == "謀殺案" then
                add_dialogue("「真是太慘了！我私下並不認識 Frederico 或 Tania，但我曾見過他們的兒子 Sasha 一面。他是個好孩子，只是有些誤入歧途。他曾作為 Seara 的客人，在我們藝術家公會過過一夜。」")
                set_flag(254, true)
                remove_answer("謀殺案")
            elseif var_0001 == "Owen" then
                add_dialogue("「不知為何，他們打算為 Owen 修建一座紀念碑。Owen 和 Elynor 卻拒絕讓公會裡的任何人參與建造！你不覺得他們這樣相當無禮嗎？」")
                remove_answer("Owen")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「珍重了， " .. var_0000 .. "。希望我對你有所助益。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(86) --- Guess: Triggers a game event
    end
end