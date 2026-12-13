--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=128, Deadeye)
function npc_deadeye_0128(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(128)
        start_conversation()
        add_dialogue("「是時候讓你嚐嚐我的鋼刃了！」 「來跟我對決，聖者，如果你有膽量的話！」 「若你膽敢與我的劍為敵，我就把你切成魚餌，餵給那些小魚苗！」")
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
