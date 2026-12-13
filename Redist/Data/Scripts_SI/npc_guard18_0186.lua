--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=186, Guard18)
function npc_guard18_0186(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(186)
        start_conversation()
        add_dialogue("「這些門已經被秩序巨蛇封印，任何人不得進入。既然你已來到這裡，就證明了你是我的敵人。」")
        add_dialogue("「現在我必須殺了你，以免巨蛇認為我不配。祝福我的劍吧，主人！」")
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
