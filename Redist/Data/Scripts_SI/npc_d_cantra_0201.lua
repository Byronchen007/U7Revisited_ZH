--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=201, D_Cantra)
function npc_d_cantra_0201(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(201)
        start_conversation()
        add_dialogue("「你為什麼攻擊我？你的眼睛欺騙了你嗎？」 「去殺了那個想吞噬我的邪惡毒物吧！如果不阻止它，它會摧毀我們所有人！」 「我再也受不了這場惡夢了…」")
        add_dialogue("「咿呀啊啊啊…救命！」 「我逃不掉…」 「它會抓住我並把我吃掉！」 「你看不見它嗎？求求你，救救我！」")
        add_dialogue("「你瞎了嗎！你看不見那隻邪惡的野獸嗎？」 「發發慈悲吧！我求你去殺了那種怪物！拜託，你必須在它抓走我之前殺了它！」")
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
