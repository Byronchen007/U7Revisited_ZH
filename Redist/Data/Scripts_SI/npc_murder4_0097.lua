--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=97, Murder4)
function npc_murder4_0097(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(97)
        start_conversation()
        add_dialogue("「你毀了一切！去死！」")
        add_dialogue("「七號( Number 7 )拋棄了他的崗位！鑰匙不見了！」")
        add_dialogue("「再也沒有人能去噴泉冥想了！」")
        add_answer({"拋棄", "噴泉", "姓名", "指控", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "拋棄" then
                add_dialogue("「七號為何不在這裡，除非有人摧毀了他？如果七號在履行他的職責，我們就會有讓你冥想的鑰匙…這是我們發誓的職責。」")
                add_dialogue("「我們任何人最後一次見到七號時，我和二號( Number 2 )在一起…而那已經是一段時間前的事了。」")
                remove_answer("拋棄")
            elseif answer == "噴泉" then
                add_dialogue("「噴泉裡盛放著邏輯( Logic )的珍貴水源，純淨、甘甜、清澈如水晶。保護它不被任何想要污染它的人玷污，是我們的職責。」")
                remove_answer("噴泉")
            elseif answer == "姓名" then
                add_dialogue("「你可以叫我四號( Number 4 )，")
                remove_answer("姓名")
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
