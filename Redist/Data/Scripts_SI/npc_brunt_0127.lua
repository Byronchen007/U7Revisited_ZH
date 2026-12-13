--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=127, Brunt)
function npc_brunt_0127(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(127)
        start_conversation()
        add_dialogue("「聖者！如果不阻止巴特林那個惡魔，他會毀滅我們所有人的！」 「這將會是我們的末日！他企圖打開那道被詛咒的光之牆( Wall of Lights )！」 「快跟我來！我會直接帶你去找他。」")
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
