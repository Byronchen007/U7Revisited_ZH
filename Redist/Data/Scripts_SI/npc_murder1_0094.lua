--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=94, Murder1)
function npc_murder1_0094(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(94)
        start_conversation()
        add_dialogue("「你很好地運用了你的邏輯( Logic )，")
        add_dialogue("。我真不敢相信我們的一員會做出這樣的事。感謝你找出我們之中的叛徒。」")
        add_dialogue("「使用鑰匙來獲取邏輯之水( waters of Logic )吧。你理應獲得這份榮譽。」")
        add_answer({"冥想", "被摧毀", "指控", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "冥想" then
                add_dialogue("「在你喝下邏輯之水之前，你對邏輯( Logic )的探索無法再進一步。而且在找到噴泉室的鑰匙之前，沒有人可以品嚐純淨的邏輯之水。」")
                remove_answer("冥想")
            elseif answer == "被摧毀" then
                add_dialogue("「我無法做出任何指控，但我們無法離開我們的崗位。七號( Number 7 )一定是遭遇了什麼可怕的事。」")
                add_dialogue("「我被限制不能對我的同伴採取行動，所以只能由你來查明鑰匙保管者發生了什麼事。」")
                add_dialogue("「就我而言，我只能說當我們最後一次見到七號時，我和二號( Number 2 )以及六號( Number 6 )在一起。」")
                remove_answer("被摧毀")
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
