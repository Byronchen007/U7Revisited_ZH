--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=161, Jail_02)
function npc_jail_02_0161(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(161)
        start_conversation()
        add_dialogue("「問候，重罪犯！」")
        add_dialogue("「你需要食物還是治療？」")
        add_dialogue("「這些物品在這裡非常珍貴，重罪犯。你可能會覺得價格有點高…」")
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
