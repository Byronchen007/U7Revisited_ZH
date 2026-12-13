--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=184, Murder7)
function npc_murder7_0184(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(184)
        start_conversation()
        add_dialogue("「發生…什麼事了？我…在哪裡？我是誰？」")
        add_dialogue("「我想起來了！我是 7 號！」")
        add_dialogue("「喔，卑鄙的背叛！4 號謀殺了我，並拿走了鑰匙！」")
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
