--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=100, Eth_Automaton)
function npc_eth_automaton_0100(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(100)
        start_conversation()
        add_dialogue("「我是這裡的教官，探求者。我的任務是在測試開始前，先判斷你的道德( Ethicality )已經進展到了哪個程度。」")
        add_dialogue("「你希望開始測試嗎？」")
        add_dialogue("「很好…請在回答之前仔細思考每一個問題。」")
        add_answer({"冒死救人", "取走錢財", "留下錢財", "屈服", "繼續戰鬥", "逃跑", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "冒死救人" then
                add_dialogue("「你答對了。道德要求你必須像珍視自己的生命一樣，去尋求保護他人的生命。」 「沒有人的命運在他活著時是注定的。你的行動可以改變命運的走向…」")
                add_dialogue("「第二題：如果你在一棟不知道主人是否還在的建築物裡，發現了一個堆滿了無盡財富的房間，如果你急需錢財，取走這些錢是否合乎道德？還是你會將這些錢留在那裡，即使它可能被用於邪惡的目的？」")
                remove_answer("冒死救人")
            elseif answer == "取走錢財" then
                add_dialogue("「探求者，無論多麼需要，道德要求你，不得在未經允許的情況下，取走任何東西。有時這些事情很難取得平衡，但隨著時間的推移，你會發現這件事越來越容易…」")
                remove_answer("取走錢財")
            elseif answer == "留下錢財" then
                add_dialogue("「你答對了，探求者。你根本不知道這些錢是要用來做什麼的。」 「道德要求你不得在未經允許的情況下取走任何東西，無論多麼需要。如果你想對他人做出評判，你自己的倫理性必須無懈可擊。」")
                add_dialogue("「最後，第三題：如果你確定將死於一個不道德之人之手，你會向他屈服以求保命嗎？還是道德要求你應該繼續戰鬥，直到死亡？」")
                remove_answer("留下錢財")
            elseif answer == "屈服" then
                add_dialogue("「不，探求者。如果你為了保命而向邪惡之人屈服，那你就是在承認那惡的統治。」")
                add_dialogue("「如果你拋棄了自己的美德，你的生命就毫無價值可言。倫理性要求你以任何方式對抗邪惡，即使是以犧牲自己的生命為代價。」")
                remove_answer("屈服")
            elseif answer == "繼續戰鬥" then
                add_dialogue("「你答對了，而且你也很勇敢，探求者。你知道向邪惡屈服就是承認那惡的統治。」 「道德要求你維護自己的美德，對抗邪惡，即使是以犧牲生命為代價。」")
                add_dialogue("「你回答得很好…在所有的美德中，道德往往是最主觀、最難以把握的。」 「你已值得接受測試了…」")
                remove_answer("繼續戰鬥")
            elseif answer == "逃跑" then
                add_dialogue("「你答錯了，探求者。雖然你絕不能輕易拋棄自己的生命，但倫理性要求你必須像珍視自己的生命一樣，去尋求保護他人的生命。」 「沒有人的命運在他活著時是注定的。你的行動可以改變命運的走向…」")
                add_dialogue("「很抱歉，探求者。在接受測試之前，你需要對這些問題進行更多的思考。請在進一步冥想之後再回來。」")
                add_dialogue("「隨你所願…」")
                add_dialogue("「很高興再見到你，探求者。但這裡已經沒有更多可做的了…」 「我已經教導了你我所能教導的一切。你必須去尋求並擁抱其他的美德了。」")
                remove_answer("逃跑")
            else
                break
            end
        end
        end_conversation()
    end
end
