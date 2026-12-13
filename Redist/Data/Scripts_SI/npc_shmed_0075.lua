--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=75, Shmed)
function npc_shmed_0075(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(75)
        start_conversation()
        add_dialogue("「太可怕了！我變成了一匹野狼！我知道我是！我在水坑的倒影裡看到了自己！」")
        add_dialogue("「但我不明白。你怎麼能在騎士考驗中活下來？我們在那個地方佈置了陷阱，絕對是致命的！」")
        add_dialogue("「我不想這麼做的。她誘惑我試圖殺死你！但即使現在，我也不能背叛她…」")
        add_answer({"職責", "考驗", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "職責" then
                add_dialogue("「但你已經知道了！」")
                add_dialogue("「我是負責騎士考驗的騎士。」")
                add_dialogue("「考驗就在這裡進行，在那扇鎖著的門後面。」")
                remove_answer("職責")
            elseif answer == "考驗" then
                add_dialogue("「所有蒙利多城人必須通過考驗才能被授予騎士頭銜。」")
                add_dialogue("「騎士考驗是一項只有心臟堅強、頭腦敏銳、手臂強壯的人才能通過的挑戰。它是專門為了測試你的力量、敏捷、勇氣和智慧而設計的。如果你完成了考驗，你應該遵循你將找到的捲軸中所包含文字的指示。然後你的圖騰動物就會出現。殺死它並把它帶回城鎮。 Cellia 會用它的皮為你製作一件斗篷。 Lucilla 會烹煮它的肉。所有的騎士都會為你舉辦一場宴會——如果你通過了考驗的話。」")
                add_dialogue("「這是一項必須單獨忍受、沒有同伴的考驗。」")
                add_dialogue("「如果你想參加考驗，你必須與 Marsten 領主談談並獲得他的許可。」")
                remove_answer("考驗")
            else
                break
            end
        end
        end_conversation()
    end
end
