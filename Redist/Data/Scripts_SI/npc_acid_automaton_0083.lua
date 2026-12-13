--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=83, Acid_Automaton)
function npc_acid_automaton_0083(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(83)
        start_conversation()
        add_dialogue("「士兵…紀律…噴泉…」")
        add_dialogue("「尋找( Seek )…溫順( Meek )…」")
        add_dialogue("「在酸液中死吧！…魔導人偶( automaton )…取水！」")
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
