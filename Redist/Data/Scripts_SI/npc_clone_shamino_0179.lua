--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=179, Clone_Shamino)
function npc_clone_shamino_0179(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(179)
        start_conversation()
        add_dialogue("「當你在那些石柱之間消失時，我們都為你感到擔憂。在尋找你的過程中，我被困在了這裡。我似乎找不到出路。不過我懷疑牆上那些按鈕可能是解開謎題的關鍵。」")
        add_answer({"消失", "欺騙", "人們", "獎勵", "困住", "其他東西", "私人房間", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "消失" then
                add_dialogue("「你如同 Zhelkas 指示的那樣檢查了火柱…然後你就消失了！」")
                add_dialogue("「我想那石像鬼欺騙了我們，聖者。永遠別相信他們那種人…」")
                remove_answer("消失")
            elseif answer == "欺騙" then
                add_dialogue("「當我們想找他詢問關於你消失的事時，他已經不見蹤影了。所以我們分頭尋找你…」")
                add_dialogue("「當我試圖回到石柱時，我迷失了方向。然後我就來到了這裡…和這些可愛的人們在一起。」")
                remove_answer("欺騙")
            elseif answer == "人們" then
                add_dialogue("「他們似乎也被困在這裡了。」")
                add_dialogue("「他們一直試圖勸阻我不要按左邊的按鈕…但按下那個按鈕會有很棒的獎勵！」")
                remove_answer("人們")
            elseif answer == "獎勵" then
                add_dialogue("「嗯，這些人似乎已經在這裡待了很久。他們…很寂寞…需要陪伴。」")
                add_dialogue("「我們可以做很多事讓他們覺得不那麼寂寞，聖者，如果你懂我的意思的話…」")
                remove_answer("獎勵")
            elseif answer == "困住" then
                add_dialogue("「你自己看看…這裡沒有出路。我找不到任何隱藏的門。」")
                add_dialogue("「按理說，這些按鈕應該就是出路所在。雖然它們也帶來了更多的東西…」")
                remove_answer("困住")
            elseif answer == "其他東西" then
                add_dialogue("「顯然，這些按鈕也控制著通往私人房間的門。」")
                add_dialogue("「還有這些人們私密的熱情！這真是太有趣了，聖者。」")
                remove_answer("其他東西")
            elseif answer == "私人房間" then
                add_dialogue("「如果你想看，我可以展示給你…或者你可以自己按左邊柱子上的按鈕看看。」")
                add_dialogue("「你想讓我來按嗎？」")
                add_dialogue("「或許等晚點，當你比較放鬆的時候再說，嗯？」")
                remove_answer("私人房間")
            else
                break
            end
        end
        end_conversation()
    end
end
