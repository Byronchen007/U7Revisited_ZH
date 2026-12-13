--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=160, Jail_01)
function npc_jail_01_0160(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(160)
        start_conversation()
        add_dialogue("「什麼事，重罪犯？」")
        add_dialogue("「很高興看到我還不用去收你的頭骨。這種體力在這裡對你肯定很有用。」")
        add_dialogue("「但你應該盡快向山脈更深處前進，重罪犯。唯一的食物和水來源就在自由山地牢更深處…如果你付得起錢的話。」")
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
