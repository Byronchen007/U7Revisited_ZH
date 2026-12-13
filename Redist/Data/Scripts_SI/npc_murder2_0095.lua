--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=95, Murder2)
function npc_murder2_0095(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(95)
        start_conversation()
        add_dialogue("「你很好地運用了你的邏輯( Logic )，")
        add_dialogue("。我真不敢相信我們的一員會做出這樣的事。感謝你找出我們之中的叛徒。」")
        add_dialogue("「使用鑰匙來獲取邏輯之水( waters of Logic )吧。你理應獲得這份榮譽。」")
        add_answer({"陌生的法師", "同伴", "破壞", "囚禁容器", "鑰匙", "指控", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "陌生的法師" then
                add_dialogue("「他是個面目可憎的小矮子，")
                add_dialogue("。他和那些卑劣的同伴闖進來，完全不顧神殿的神聖性。真是令人震驚！」")
                remove_answer("陌生的法師")
            elseif answer == "同伴" then
                add_dialogue("「我看不清楚他們，因為那個法師在進行他邪惡的勾當時，把我跟同伴們困在一個能量場裡。」")
                add_dialogue("「我能告訴你的就是他們有三個人。其中一個非常高大，而且穿著厚重的斗篷。」")
                remove_answer("同伴")
            elseif answer == "破壞" then
                add_dialogue("「那個法師摧毀了我們負責保護的囚禁容器…我不知道他究竟為了什麼秩序( Order )的名義要做這種可怕的事。」")
                remove_answer("破壞")
            elseif answer == "囚禁容器" then
                add_dialogue("「我不知道那裡面關押著什麼巨大的邪惡，")
                add_dialogue("。但我知道，秩序大祭司( Order Hierophant )耗盡了所有的魔力才將它囚禁在這裡。」")
                add_dialogue("「誰知道現在有什麼邪惡被釋放到了這個世界上！」")
                remove_answer("囚禁容器")
            elseif answer == "鑰匙" then
                add_dialogue("「保管噴泉室鑰匙是七號( Number 7 )的職責。我們已經有很長一段時間沒見到七號了。」")
                add_dialogue("「我只記得我們最後一次見到七號時，我和一號( Number 1 )在一起。我想知道他去哪裡了？」")
                remove_answer("鑰匙")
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
