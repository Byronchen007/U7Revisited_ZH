--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=165, Prison2)
function npc_prison2_0165(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(165)
        start_conversation()
        add_dialogue("「你終於找到我了，聖者…當那道奇怪的閃電將我傳送到這裡時，我還以為我已經擺脫你了…」 「但現在我們又結合在一起，我會一直跟著你，直到你釋放我為止！」")
        add_dialogue("「我已經完成了你在不列顛尼亞交給我的任務。難道我在火之島( Isle of Fire )上沒有好好服侍你嗎？你並沒有將我束縛在另一片土地上為你服務。你應該將我從監獄中釋放，讓我重獲自由。你願意嗎？」")
        add_dialogue("「自由了！自由了！終於自由了！」")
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
