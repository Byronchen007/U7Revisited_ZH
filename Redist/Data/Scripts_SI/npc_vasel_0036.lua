--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=36, Vasel)
function npc_vasel_0036(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(36)
        start_conversation()
        add_dialogue("「如果你不想打我，你想要什麼？」")
        add_dialogue("「你又來打我了，我知道的！」")
        add_answer({"姓名", "改變話題", "孤兒", "你被叫作什麼？", "怪胎", "怪物", "主人", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「我是個孤兒。我沒有名字。我的父母太窮了，給不起我一個名字！」")
                remove_answer("姓名")
            elseif answer == "改變話題" then
                add_dialogue("「是的，主人…呃，我是說，")
                remove_answer("改變話題")
            elseif answer == "孤兒" then
                add_dialogue("「我的父母服侍一位邪惡的女巫，她把我偷走並把他們流放。她把我當作她的狗來養——呃，我是說兒子。但她最終被抓住了，因為她所有令人髮指的罪行而被絞死。我仍然非常想念我的繼母。」")
                remove_answer("孤兒")
            elseif answer == "你被叫作什麼？" then
                add_dialogue("「小時候，我被稱為怪胎，因為我收集蟲子！但當我去處理我的收藏品時，我被稱為怪物！我太難過了，連飯都吃不下去！但現在我被冠以一位尊敬的紳士的名字，那是主人賜予我的。」")
                remove_answer("你被叫作什麼？")
            elseif answer == "怪胎" then
                add_dialogue("「僅僅因為我曾有過一段短暫的雜耍生涯，每個人就把我標記了一輩子！不過，這教會了我一些東西，對我在這裡的工作很有幫助。它給了我一個強健的胃。」")
                remove_answer("怪胎")
            elseif answer == "怪物" then
                add_dialogue("「他們在我年輕的時候這麼叫我。但現在回想起來，我覺得他們是帶有讚美之意的。」")
                remove_answer("怪物")
            elseif answer == "主人" then
                add_dialogue("「是我的主人叫我 Vasel 。你也可以用那個名字稱呼我。」")
                add_dialogue("「如果你不回去工作，他們就會把那個名字刻在你的墓碑上！」")
                remove_answer("主人")
            else
                break
            end
        end
        end_conversation()
    end
end
