--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=125, Butler)
function npc_butler_0125(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(125)
        start_conversation()
        add_dialogue("「你已經拿到了權杖。我的任務完成了。我必須休息。我已經等你等太久了…」")
        add_dialogue("「教父！你回來了！」")
        add_dialogue("「但，你不是教父。抱歉，我的能量很低。」")
        add_answer({"這裡是什麼地方", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "這裡是什麼地方" then
                add_dialogue("「你現在正身處巨蛇之島上，旅途務必小心。」")
                remove_answer("這裡是什麼地方")
            else
                break
            end
        end
        end_conversation()
    end
end
