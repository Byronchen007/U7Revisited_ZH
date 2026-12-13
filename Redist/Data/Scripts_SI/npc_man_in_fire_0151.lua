--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=151, Man_in_Fire)
function npc_man_in_fire_0151(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(151)
        start_conversation()
        add_dialogue("「你好，旅者。我是 Man_in_Fire。」")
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
