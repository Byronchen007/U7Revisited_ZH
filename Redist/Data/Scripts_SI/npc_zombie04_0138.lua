--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=138, Zombie04)
function npc_zombie04_0138(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(138)
        start_conversation()
        add_dialogue("「你好，旅者。我是 Zombie04。」")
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
