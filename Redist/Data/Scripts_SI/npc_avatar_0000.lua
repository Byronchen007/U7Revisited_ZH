--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=0, Avatar)
function npc_avatar_0000(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(0)
        start_conversation()
        add_dialogue("「你快死了，聖者！」")
        add_dialogue("「向我屈服，也許我會饒你一命！你投降嗎？」")
        add_dialogue("「我早就知道你是個懦夫！」")
        add_answer({"再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            else
                break
            end
        end
        end_conversation()
    end
end
