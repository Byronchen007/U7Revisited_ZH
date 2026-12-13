--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=26, Mortegro)
function npc_mortegro_0026(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(26)
        start_conversation()
        add_dialogue("「多謝你，")
        add_dialogue("。現在我將如約獎賞你！」")
        add_dialogue("「我會給你一個卷軸，裡面包含著召喚陰影(Summon Shade)的法術。你最好一有機會就把它抄寫到你的法術書裡。」")
        add_answer({"儀器", "拖鞋", "血手", "指控", "離隊", "死靈法師", "死物", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "儀器" then
                add_dialogue("「這是某個法師的實驗室儀器，")
                add_dialogue("。我很遺憾幫不上什麼忙。這不是我認得的設計。你得去問問別的法師。」")
                add_dialogue("「這聽起來像是某個法師的實驗室儀器，")
                remove_answer("儀器")
            elseif answer == "拖鞋" then
                add_dialogue("「這雙拖鞋看起來很舒服。它們一定來自某個舒適的地方。我知道最舒適的地方就是沉睡公牛旅館(Inn of the Sleeping Bull)。也許它們就是從那來的。」")
                add_dialogue("「也許如果我能親眼看看這雙拖鞋，我就能告訴你更多關於它們的事…」")
                remove_answer("拖鞋")
            elseif answer == "血手" then
                add_dialogue("「這顯然是一個強大法師的傑作。而且只有一個人會做出這種令人作嘔的東西。瘋狂法師！我不能再多說什麼了。」")
                add_dialogue("「你完全確定這東西是一隻活的斷手嗎？我懷疑不是。也許如果你能拿給我看看…」")
                remove_answer("血手")
            elseif answer == "指控" then
                add_dialogue("「所以！你懷疑我綁架了你的朋友！」")
                add_dialogue("「我的興趣在於死物，而不是活人。我沒有抓你的朋友，也不知道是誰抓了他。」")
                add_dialogue("「你的無禮真是令人難以置信！總是那些迷信和嫉妒的人在迫害死靈法師…」")
                remove_answer("指控")
            elseif answer == "離隊" then
                add_dialogue("「但你答應過要帶我回月影城的！說話算話，")
                remove_answer("離隊")
            elseif answer == "死靈法師" then
                add_dialogue("「是的，那是一種專門研究與死物以及死者靈魂打交道的特殊法師。」")
                remove_answer("死靈法師")
            elseif answer == "死物" then
                add_dialogue("「事實上，那是項相當令人不快的工作。在男女混雜的場合談論它有點失禮，如果你明白我的意思。」")
                remove_answer("死物")
            else
                break
            end
        end
        end_conversation()
    end
end
