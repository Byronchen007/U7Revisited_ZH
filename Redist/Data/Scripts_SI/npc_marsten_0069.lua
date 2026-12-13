--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=69, Marsten)
function npc_marsten_0069(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(69)
        start_conversation()
        add_dialogue("「你毀了一切！以城市目前的情緒和精神狀態，哥布林肯定會在這場針對我們的戰爭中獲勝！」")
        add_dialogue("「問題在於巨熊和野狼——他們的爭吵削弱了我們。所以我有一個計畫！獵豹將會統治，而我將會成為國王。」")
        add_dialogue("「有了我們隱藏軍械庫中的奇蹟武器，就連哥布林也無法攻下這座城市…」")
        add_answer({"棕色瓶子", "我放棄不列顛王", "我為不列顛王效勞", "Astrid", "蒙利多頭盔", "Gurnordir", "突襲哥布林", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "棕色瓶子" then
                add_dialogue("「把那個髒瓶子拿開！它看起來像是在森林裡躺了幾個星期…」")
                add_dialogue("「我不在乎你在森林裡找到了什麼。這可能是哥布林的戰利品。」")
                add_dialogue("「蒙利多城沒有叛徒。不要去尋找證據，因為你不會找到它的。相反，來幫助我們消滅哥布林！」")
                remove_answer("棕色瓶子")
            elseif answer == "我放棄不列顛王" then
                add_dialogue("「是嗎？你想對我說些什麼？」")
                add_dialogue("「我放棄不列顛王和他所代表的一切。從這一刻起，我不再是他的朋友，也不再是他的僕人。」")
                add_dialogue("「聖者！我不敢相信你說的話！」")
                add_dialogue("「你怎麼能放棄你合法的君主？」")
                remove_answer("我放棄不列顛王")
            elseif answer == "我為不列顛王效勞" then
                add_dialogue("「滾開，你這個野獸的骯髒僕人！」 「放棄你對那個殘酷暴君的效忠，否則就讓長槍兵護送你離開我們美麗城鎮時，嘗嘗背上挨一戟的滋味！」")
                remove_answer("我為不列顛王效勞")
            elseif answer == "Astrid" then
                add_dialogue("「你能想像被活活吃掉的恐懼嗎？！她是一位大師級的戰士，本應有更好的死法…」")
                add_dialogue("「沒有人可以取代她，當然也沒有人能夠從哥布林那裡奪回蒙利多頭盔。」")
                remove_answer("Astrid")
            elseif answer == "蒙利多頭盔" then
                add_dialogue("「這是一件曾經屬於哥布林的神聖物品。正是它賦予了他們的古代領袖 Gurnordir 建立哥布林部落的力量。」")
                add_dialogue("「當我們的祖先殺死 Gurnordir 時，頭盔就歸蒙利多城所有了。從那時起，它就一直由冠軍騎士配戴著。」")
                add_dialogue("「我們必須奪回它！否則，哥布林會再次建立他們的部落，並入侵這座偉大的城市。」")
                remove_answer("蒙利多頭盔")
            elseif answer == "Gurnordir" then
                add_dialogue("「如果你想了解更多關於這個邪惡種族和它的歷史，請去和 Templar 談談。他是這方面的專家。」")
                remove_answer("Gurnordir")
            elseif answer == "突襲哥布林" then
                add_dialogue("「我們必須粉碎哥布林！他們的酋長必須被殺死，頭盔必須被奪回，他們的村莊必須被洗劫。」")
                add_dialogue("「當然，你在處決那個白痴 Simon 之前，逼他給了你一些線索！」")
                add_dialogue("「如果你現在發動攻擊，哥布林將毫無防備。只帶上你的同伴，並給他們一個驚喜，因為更大規模的軍隊會被他們的斥候發現。」")
                add_dialogue("「現在去，奪回頭盔！」")
                remove_answer("突襲哥布林")
            else
                break
            end
        end
        end_conversation()
    end
end
