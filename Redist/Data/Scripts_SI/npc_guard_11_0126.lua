--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=126, Guard_11)
function npc_guard_11_0126(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(126)
        start_conversation()
        add_dialogue("「聖者，你注定要失敗！」")
        add_dialogue("「你聽得到我說話嗎，聖者？你太遲了！等你找到秩序神殿時，我將會變得和守護者( Guardian )一樣強大！」")
        add_dialogue("「來吧！來見證我力量的崛起。」")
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
