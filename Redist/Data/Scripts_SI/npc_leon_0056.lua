--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=56, Leon)
function npc_leon_0056(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(56)
        start_conversation()
        add_dialogue("「終於，友誼會的價值觀傳到了長槍兵( Pikemen )的行列中！我很榮幸。」")
        add_dialogue("「我是 Leon，友誼會的傳教士，以前是個農夫。」")
        add_dialogue("「我總是有時間接待那些前來尋求知識的人。歡迎。」")
        add_answer({"友誼會", "內在力量三法則", "團結", "信任", "價值", "內在之聲", "哥布林", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "友誼會" then
                add_dialogue("「雖然不列顛王闡述的美德都很好，但普通人幾乎不可能做到。」")
                add_dialogue("「普通人需要簡單的哲學。」")
                add_dialogue("「內在力量三法則( Triad of Inner Strength )就是答案。」")
                remove_answer("友誼會")
            elseif answer == "內在力量三法則" then
                add_dialogue("「內在力量三法則( Triad of Inner Strength )基於所有人都能掌握的三個基本原則。首先是團結( Unity )。其次是信任( Trust )，最後是價值( Worthiness )。」")
                remove_answer("內在力量三法則")
            elseif answer == "團結" then
                add_dialogue("「你一定知道學習合作與齊心協力的重要性。」")
                add_dialogue("「如果我們尋求與彼此和諧相處，就沒有什麼是我們做不到的。一塊石頭築不成牆，但很多石頭——為了同一個目標——就可以。」")
                remove_answer("團結")
            elseif answer == "信任" then
                add_dialogue("「通往團結( Unity )的主要絆腳石在於缺乏信任( Trust )。」")
                add_dialogue("「如果你信任你的兄弟，你就不會生活在恐懼中。沒有恐懼，我們的生活會更快樂，團結就能夠成長茁壯。」")
                remove_answer("信任")
            elseif answer == "價值" then
                add_dialogue("「如果所有你努力爭取的東西，都被給了一個完全不配得到它的人，你會有什麼感覺？」")
                add_dialogue("「我敢打賭你會覺得這很不公平。」")
                add_dialogue("「如果每個人都努力讓自己配得上他們所追求的事物，這樣的不公平就會少很多。」")
                add_dialogue("「讓每個人都根據他們的功績獲得回報，信任( Trust )與團結( Unity )自然會隨之而來。」")
                remove_answer("價值")
            elseif answer == "內在之聲" then
                add_dialogue("「內在之聲( Inner Voice )存在於所有生物體內。它源自純粹的本能，包含了任何人在平靜幸福的生活中所需要的所有智慧與無可挑剔的邏輯。」")
                add_dialogue("「如果每個人都學會傾聽他們的內在之聲( Inner Voice )，我就可以回到不列顛尼亞( Britannia )，心滿意足地種一輩子田。」")
                remove_answer("內在之聲")
            elseif answer == "哥布林" then
                add_dialogue("「現在 Yelinda 夫人允許我的人民進入城牆內，我們就不怕哥布林了。」")
                add_dialogue("「如果沒有你和你的蒙利多( Monitorian )同志的美好幫助，這些可憐的水手和我早就迷失了。」")
                add_dialogue("「Kylista 拒絕讓我們在城牆內避難，甚至在塔樓落入野蠻的哥布林手中時也是如此。」")
                add_dialogue("「我從沒想過我會後悔另一個有智慧的生物學到了友誼會的真理的那一天。」")
                remove_answer("哥布林")
            else
                break
            end
        end
        end_conversation()
    end
end
