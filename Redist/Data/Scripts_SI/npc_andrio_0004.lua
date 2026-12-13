--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=4, Andrio)
function npc_andrio_0004(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(4)
        start_conversation()
        add_dialogue("「喔，見到你真高興！我一直好害怕。」")
        add_dialogue("「哈囉，我是 Andrio 。我從沒見過外地人。你能告訴我所有關於你旅行和冒險的故事嗎？」")
        add_dialogue("「你最近有做什麼刺激的事嗎？」")
        add_answer({"害怕", "Fedabiblio", "恢復", "魔杖", "綁架", "冒險", "魔法", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "害怕" then
                add_dialogue("「發光人來了，並殺了鎮上幾乎所有人。Fedabiblio 試圖阻止他，但連他也無法抵擋發光人的攻擊。」")
                remove_answer("害怕")
            elseif answer == "Fedabiblio" then
                add_dialogue("「Fedabiblio 進行了一場可怕的戰鬥，但當發光人對付完他時，他已經被變成了一座雕像。要讓他恢復過來已經超出我的能力範圍了。」")
                add_dialogue("「謝天謝地，你能夠讓他恢復生命。不然我永遠也完成不了我的法師訓練！」")
                remove_answer("Fedabiblio")
            elseif answer == "恢復" then
                add_dialogue("「我不能確定是否有什麼能讓 Fedabiblio 起死回生。我曾經無意中聽到 Columna 談論 Torrissio 擁有的一根特殊魔杖。」")
                remove_answer("恢復")
            elseif answer == "魔杖" then
                add_dialogue("「它被稱為『風流鬼的朋友』。它能讓使用者指揮物體移動——我想，這在偷竊時相當有用。或許要讓 Fedabiblio 重新動起來，就需要類似這種魔法吧。」")
                remove_answer("魔杖")
            elseif answer == "綁架" then
                add_dialogue("「我就知道你過著有趣的生活，")
                add_dialogue("！我確定我能幫上你的忙。」")
                add_dialogue("「你懷疑是鎮上的人，還是陌生人？」")
                add_dialogue("「或許吧。然而對我來說，這充滿了月影城( Moonshade )陰謀的惡臭。」")
                remove_answer("綁架")
            elseif answer == "冒險" then
                add_dialogue("「是的，是的。我非常想聽聽你刺激的冒險經歷。在學習魔法的同時，我幾乎沒有時間計畫任何屬於我自己的探險。」")
                remove_answer("冒險")
            elseif answer == "魔法" then
                add_dialogue("「我正在努力成為一名偉大的大師。總有一天我希望能像 Filbercio 大師一樣偉大。」")
                add_dialogue("「當然，我知道要達到那種專業水準需要一些時間。但我有紀律！你去問 Freli ，他會告訴你我有的。」")
                remove_answer("魔法")
            else
                break
            end
        end
        end_conversation()
    end
end
