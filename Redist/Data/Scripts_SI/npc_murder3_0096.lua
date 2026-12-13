--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=96, Murder3)
function npc_murder3_0096(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(96)
        start_conversation()
        add_dialogue("「你很好地運用了你的邏輯( Logic )，")
        add_dialogue("。我真不敢相信我們的一員會做出這樣的事。感謝你找出我們之中的叛徒。」")
        add_dialogue("「使用鑰匙來獲取邏輯之水( waters of Logic )吧。你理應獲得這份榮譽。」")
        add_answer({"保護", "獨處", "七號", "指控", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "保護" then
                add_dialogue("「保護神殿，並協助來到這裡對純淨的邏輯之水( waters of Logic )進行冥想的人，是我和同伴們的職責。而我們失敗了！」")
                remove_answer("保護")
            elseif answer == "獨處" then
                add_dialogue("「沒有人會干涉你與邏輯之水的交流。」")
                remove_answer("獨處")
            elseif answer == "七號" then
                add_dialogue("「七號一定出事了。讓我想想，我們最後一次見到七號時，我和五號( Number 5 )在一起…而那已經是很久以前的事了。」")
                add_dialogue("「我擔心我們現在可能永遠也找不到噴泉室的鑰匙了。」")
                remove_answer("七號")
            elseif answer == "指控" then
                add_dialogue("「我必須警告你，")
                add_dialogue("，我們都發誓要互相保護。如果你錯誤地指控我，我們就會攻擊你。」")
                add_dialogue("「如果你已經和我們每個人談過，並確定我們其中一人有罪，那就提出相應的指控吧。但在你的判斷上不要過於草率。」")
                add_dialogue("「你要指控我嗎？」")
                remove_answer("指控")
            else
                break
            end
        end
        end_conversation()
    end
end
