--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=190, Guard17)
function npc_guard17_0190(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(190)
        start_conversation()
        add_dialogue("「你無權進入這裡！只有我和我的同類能在這些隧道中巡邏。我們在這裡是為了維持秩序( Order )。」")
        add_dialogue("「除非你能向我出示你的秩序護身符( Medallion of Order )，否則我必須殺了你。你有嗎？」")
        add_dialogue("「啊哈！那就去死吧，混沌的子嗣( Spawn of Chaos )！」")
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
