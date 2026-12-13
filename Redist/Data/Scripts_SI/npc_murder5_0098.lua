--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=98, Murder5)
function npc_murder5_0098(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(98)
        start_conversation()
        add_dialogue("「你很好地運用了你的邏輯( Logic )，")
        add_dialogue("。我真不敢相信我們的一員會做出這樣的事。感謝你找出我們之中的叛徒。」")
        add_dialogue("「使用鑰匙來獲取邏輯之水( waters of Logic )吧。你理應獲得這份榮譽。」")
        add_answer({"公平", "陌生的法師", "擾亂", "巨大的邪惡之力", "鑰匙的保管者", "指控", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "公平" then
                add_dialogue("「你可以叫我五號( Number 5 )，因為我不再擁有凡人的名字。當我誓言永恆地守護邏輯( Logic )噴泉時，我便放棄了那個名字。」")
                add_dialogue("「我被永遠束縛在一具永不衰老的軀殼裡，而現在我甚至無法履行我的誓言！帶著破碎的誓言永遠活著，這有何公平可言？」")
                remove_answer("公平")
            elseif answer == "陌生的法師" then
                add_dialogue("「他是個粗魯的胖子，")
                add_dialogue("。我以為他是來尋求邏輯( Logic )的，但我早該意識到，他這種人不會對邏輯的清明感興趣的。」")
                remove_answer("陌生的法師")
            elseif answer == "擾亂" then
                add_dialogue("「很久以前，秩序大祭司( Order Hierophant )將一股巨大的邪惡之力封印在一個容器中，並放置在這裡讓我們守護。」")
                add_dialogue("「如今那個法師將昔日的囚禁之物釋放了，身為這個空殼守護者的我們，還剩下什麼安寧可言？」")
                remove_answer("擾亂")
            elseif answer == "巨大的邪惡之力" then
                add_dialogue("「我不知道那是什麼，")
                add_dialogue("。很抱歉。如果大祭司選擇不告訴我，我也不該去問。」")
                add_dialogue("「我只希望我和同伴們的失職沒有讓這個世界陷入太大的危險。」")
                remove_answer("巨大的邪惡之力")
            elseif answer == "鑰匙的保管者" then
                add_dialogue("「也許那個法師攔截了七號( Number 7 )並偷走了鑰匙…」")
                add_dialogue("「但不，那不可能。因為七號消失那天，我和三號( Number 3 )在一起，早在那個陌生的法師到來之前。」")
                remove_answer("鑰匙的保管者")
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
