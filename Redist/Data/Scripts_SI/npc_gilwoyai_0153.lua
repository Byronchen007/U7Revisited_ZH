--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=153, Gilwoyai)
function npc_gilwoyai_0153(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(153)
        start_conversation()
        add_dialogue("「再次問候。」")
        add_dialogue("「小心冰龍的利爪！」")
        add_answer({"姓名", "冰龍", "利爪", "洞穴", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「仍是 Gilwoyai 。」")
                add_dialogue("「我是 Gilwoyai ，意思是『乘風者』。」")
                remove_answer("姓名")
            elseif answer == "冰龍" then
                add_dialogue("「我們試圖獵殺冰龍，取其血液來治癒 Neyobi 。我們失敗了。牠用利爪攻擊，我被撞進洞穴牆壁。我需要 Baiyanda 來治傷。」")
                remove_answer("冰龍")
            elseif answer == "利爪" then
                add_dialogue("「兇猛的野獸！這頭冰龍是在保護牠的幼崽的母龍。」")
                remove_answer("利爪")
            elseif answer == "洞穴" then
                add_dialogue("「要找冰龍巢穴，往北走。搭乘冰筏越過水道。小心正面入口！」")
                remove_answer("洞穴")
            else
                break
            end
        end
        end_conversation()
    end
end
