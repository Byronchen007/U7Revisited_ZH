--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=99, Murder6)
function npc_murder6_0099(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(99)
        start_conversation()
        add_dialogue("「你很好地運用了你的邏輯( Logic )，")
        add_dialogue("。我真不敢相信我們的一員會做出這樣的事。感謝你找出我們之中的叛徒。」")
        add_dialogue("「使用鑰匙來獲取邏輯之水( waters of Logic )吧。你理應獲得這份榮譽。」")
        add_answer({"七號", "失職", "指控", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "七號" then
                add_dialogue("「七號是噴泉室鑰匙的保管者，")
                add_dialogue("。他肩負著最重要的職責——確保沒有人玷污邏輯之水( waters of Logic )。」")
                add_dialogue("「自從我和一號( Number 1 )在一起的那天後，我們就再也沒有人見過七號了。」")
                remove_answer("七號")
            elseif answer == "失職" then
                add_dialogue("「雖然邏輯之水是安全的，但沒有噴泉室的鑰匙，我們就再也無法幫助那些前來尋求邏輯的人了。因此，我們已經失職了。」")
                remove_answer("失職")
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
