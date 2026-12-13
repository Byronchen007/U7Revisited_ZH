--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=129, Password)
function npc_password_0129(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(129)
        start_conversation()
        add_dialogue("「我是秩序之城的守護者。你想進入偉大的碎脊者( Spinebreaker )之城嗎？」")
        add_dialogue("「在你告訴我密碼之前，我不能讓你進去。你能告訴我密碼是什麼嗎？」")
        add_dialogue("「但是聖者，你肯定不知道密碼！你怎麼能騙過這個該死的東西？」")
        add_answer({"我不知道密碼", "試著猜密碼", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "我不知道密碼" then
                add_dialogue("「那麼你就不能進入這座地下城。以曾經在這裡居住和統治的人之名義，我命令你立即離開這裡！」")
                remove_answer("我不知道密碼")
            elseif answer == "試著猜密碼" then
                add_dialogue("你根本不知道密碼到底是什麼，於是你隨便猜了一個，說了一些聽起來像是正確密碼的話。")
                add_dialogue("「那不是正確的密碼！禁止你進入！」")
                add_dialogue("「你不該在這裡逗留。你必須立即離開這個地方。」")
                add_dialogue("「我猜那只是隨便說的！哈！我就知道你不可能知道正確的密碼！我建議我們別再猜密碼了，去找個更好的方法進入這個地方。光靠猜的可能會花上一輩子！」")
                remove_answer("試著猜密碼")
            else
                break
            end
        end
        end_conversation()
    end
end
