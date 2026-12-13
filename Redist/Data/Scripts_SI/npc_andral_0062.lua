--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=62, Andral)
function npc_andral_0062(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(62)
        start_conversation()
        add_dialogue("「你好，陌生人。我是蒙利多城( Monitor )的 Andral 。你需要大師級藝術家的服務嗎？」")
        add_dialogue("「歡迎，")
        add_dialogue("。我能為你提供什麼服務？」")
        add_answer({"藝術家", "委託", "雕塑家", "騎士", "比武場", "被誤解的", "搶劫", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "藝術家" then
                add_dialogue("「我的職業是雕塑家。這座城市的生意很興隆，主要是為騎士( Knights )製作半身像和雕像。」")
                add_dialogue("「但如果你想委託我的才能，我可以為你騰出時間。」")
                remove_answer("藝術家")
            elseif answer == "委託" then
                add_dialogue("「只要付費，我就會創作藝術品，在騎士完成偉大任務時表彰他們——或者當他們只是想付錢給我，為他們的虛榮心立個紀念碑時。」")
                add_dialogue("「你想委託我創作一件作品嗎？」")
                add_dialogue("「很抱歉，我目前正在製作 Luther 的雕像。這可能需要一些時間才能完成。在那之前，我無法開始為你製作任何東西。」")
                add_dialogue("「我為你感到驕傲！只要一個人真的在生活中有所作為，你的生活和你的事蹟就是任何人真正需要的全部證明。」")
                remove_answer("委託")
            elseif answer == "雕塑家" then
                add_dialogue("「你可能已經注意到鎮上各種各樣的雕塑。其中很多都是我製作的。」")
                add_dialogue("「雕刻雕塑來紀念我們最優秀戰士的勇敢，是我們的習俗。既然你現在是一名騎士，你可以期待有一天我會為你雕刻一座紀念碑。」")
                remove_answer("雕塑家")
            elseif answer == "騎士" then
                add_dialogue("「如你現在所知，這是一座戰士之城。我自己十五歲時就通過了騎士考驗( Knight's Test )，但我真正的熱愛始終是藝術。」")
                add_dialogue("「其他的騎士有時會嘲笑我，因為我很少在比武場露面。你能想像刀刃會對我這雙有天賦的手指造成什麼傷害嗎！」")
                add_dialogue("「但是，唉，藝術家總是會被誤解的。」")
                remove_answer("騎士")
            elseif answer == "比武場" then
                add_dialogue("「人生苦短，對於像我這樣有藝術天賦的人來說，參與決鬥完全是一種浪費。」")
                add_dialogue("「我應該把時間花在毫無利益的戰鬥上，只為了取悅我的騎士同伴嗎？我不這麼認為。」")
                add_dialogue("「相反地，我可以製作另一件傑作，這樣我的名字就會被後代所知。這才是真正的榮耀。」")
                remove_answer("比武場")
            elseif answer == "被誤解的" then
                add_dialogue("「我沒有朋友。騎士們容忍我並看重我的服務，但他們不分享我的興趣。」")
                add_dialogue("「曾經有一個關心我的女人，但我們吵架了。她的靈魂中也有藝術，但她把她的秘密隱藏得很好。」")
                add_dialogue("「Lucilla 不願意付出像我一樣的代價，變得如此孤獨。別為我哭泣，我的朋友——我為自己是誰感到驕傲。」")
                remove_answer("被誤解的")
            elseif answer == "搶劫" then
                add_dialogue("「我不確定我是否想談論那次事件。那非常令人不快。」")
                add_dialogue("「蒙利多城裡有一個陌生人，他自稱來自另一個大陸。他非常高大，是個學者而不是戰士。」")
                add_dialogue("「他與許多同伴一起旅行，包括一個高大、披著斗篷的陌生人。」")
                add_dialogue("「在智者巴特林( Batlin the Sage )離開城鎮的那晚，有人從我家偷走了一件古物。我懷疑他就是那個小偷！」")
                remove_answer("搶劫")
            else
                break
            end
        end
        end_conversation()
    end
end
