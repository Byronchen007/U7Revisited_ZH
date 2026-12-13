--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=20, Frigidazzi)
function npc_frigidazzi_0020(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(20)
        start_conversation()
        add_dialogue("「是的，我們在領主法師的宴會上見過。當然，我是 Frigidazzi 。」")
        add_dialogue("「這麼快就回來了？當然是這樣。」")
        add_answer({"毛皮帽", "哥布林", "Gwenno", "巴特林", "巨蛇遺物", "月影城", "法術", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "毛皮帽" then
                add_dialogue("「哎呀，你拿著我最喜歡的毛皮帽！我到處都在找它！事實上，自從前陣子那場風暴之後，我就再也沒見過它了。嗯，那表示我這裡可能有屬於你的東西。我會用你的頭盔換我的毛皮帽。」")
                add_dialogue("「你一定是在說我最喜歡的毛皮帽！我到處都在找它！事實上，自從前陣子那場風暴之後，我就再也沒見過它了。嗯，或許那表示我這裡有屬於你的東西。如果你把我的毛皮帽還給我，我會看看我這裡有什麼是你的。」")
                remove_answer("毛皮帽")
            elseif answer == "哥布林" then
                add_dialogue("「是的，我有一個哥布林僕人。怎麼了嗎？她是個完美的僕人，因為她幾乎完全不怕冷。但我們肯定能想到更有趣的話題…」")
                remove_answer("哥布林")
            elseif answer == "Gwenno" then
                add_dialogue("「是的，她待在我們城市的時候，我曾簡短地見過她幾次。她在魔法學院花了很多時間。 Gwenno 對我們土地上的異國種族非常感興趣。」")
                remove_answer("Gwenno")
            elseif answer == "巴特林" then
                add_dialogue("「那個噁心的笨蛋！他想向我買巨蛇遺物，但我沒賣給他！」")
                add_dialogue("「我們不能換個話題嗎？」")
                remove_answer("巴特林")
            elseif answer == "巨蛇遺物" then
                add_dialogue("「它並不起眼——只是一塊巨蛇牙齒形狀的石頭。據我所知它沒有什麼魔力…」")
                add_dialogue("「我們很多人都有這些石頭。事實上，擁有一個或多個這種石頭是頂尖法師的傳統。」")
                add_dialogue("「你能保守秘密嗎？」")
                add_dialogue("「我可以告訴你巨蛇之牙是從哪裡來的…」")
                remove_answer("巨蛇遺物")
            elseif answer == "月影城" then
                add_dialogue("「一座美麗的城市，不是嗎？但當月光照耀著它的夜晚，它更是美得無以復加。你同意嗎？」")
                remove_answer("月影城")
            elseif answer == "法術" then
                add_dialogue("「我可以教你很多事情，")
                add_dialogue("。午夜過後，獨自一人來我的莊園，我會向你展示你從未見過的知識。」")
                add_dialogue("「我睡得很沉，所以你很可能必須叫醒我…」")
                remove_answer("法術")
            else
                break
            end
        end
        end_conversation()
    end
end
