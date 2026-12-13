--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=25, Auto_Messenger)
function npc_auto_messenger_0025(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(25)
        start_conversation()
        add_dialogue("「我們又見面了，")
        add_dialogue("。我的女主人派我來看看，你是否已經讀過她送來的卷軸了？」")
        add_dialogue("「抱歉，")
        add_answer({"Rotoluncia", "綁架", "她在哪裡？", "卷軸", "僕人", "告辭", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "Rotoluncia" then
                add_dialogue("「我的女主人掌握著許多強大而奇特的魔法，而且是法師議會的成員。」")
                add_dialogue("「她對待敵人非常可怕，但對待幫助她的人卻很寬容。」")
                add_dialogue("「正如你現在所知，她對那些不屈服於她意志的人，是最為可怕的。」")
                remove_answer("Rotoluncia")
            elseif answer == "綁架" then
                add_dialogue("「我被禁止和你討論這個話題！」")
                remove_answer("綁架")
            elseif answer == "她在哪裡？" then
                add_dialogue("「我不能說！事實上，你應該立刻離開這裡。」")
                remove_answer("她在哪裡？")
            elseif answer == "卷軸" then
                add_dialogue("「這不是普通的卷軸，而是帶有魔法的那種。我向你保證，它完全沒有任何有害的魔法。」")
                remove_answer("卷軸")
            elseif answer == "僕人" then
                add_dialogue("「月影城( Moonshade )的法師們非常強大，並且找到了獲得像我這樣僕人的方法。」")
                add_dialogue("「我的女主人說魔導人偶更值得信賴，因為我們既不會被腐化，也不會被嚴刑拷打屈服。」")
                remove_answer("僕人")
            elseif answer == "告辭" then
                add_dialogue("「你用奇怪的眼神看著我…我想我說得太多了！」")
                add_dialogue("「現在我必須殺了你…」")
                add_dialogue("「如果你不快點離開，我必須呼叫遊俠！」")
                add_dialogue("「Rotoluncia 會為我的損失報仇…」")
                remove_answer("告辭")
            else
                break
            end
        end
        end_conversation()
    end
end
