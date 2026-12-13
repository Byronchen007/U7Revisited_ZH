--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=124, D_Stefano)
function npc_d_stefano_0124(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(124)
        start_conversation()
        add_dialogue("「你為什麼要打斷我的美夢？你沒看到我還有重要的事情要處理嗎？」 「啊！我要醒了…」")
        add_dialogue("「啊，聖者！」 「這就對了…食物美味，酒水甘甜，氣氛也很溫馨！你想要加入我嗎？」")
        add_dialogue("「我懂了，你依舊被你的追尋所束縛。」 「好吧，如果你改變心意，隨時歡迎你來這裡。」 「喔，還有，聖者？」 「說真的，你應該稍微放鬆一下…」")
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
