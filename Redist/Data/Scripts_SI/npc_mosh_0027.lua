--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=27, Mosh)
function npc_mosh_0027(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(27)
        start_conversation()
        add_dialogue("「那你在看什麼，嗯？」")
        add_dialogue("「我聞到什麼味道…你有魚！你是帶給我的！噢，我太愛好魚了。」")
        add_dialogue("「噢，是我的朋友！你有帶東西給我嗎？沒有，我想也是…」")
        add_answer({"綁架", "姓名", "Mosh", "姊妹", "鼠婦", "家", "陪伴", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綁架" then
                add_dialogue("「好吧，別那樣盯著我看。我是無辜的。他們從未判定我有任何罪行…」")
                remove_answer("綁架")
            elseif answer == "姓名" then
                add_dialogue("「關你什麼事？有些人叫我鼠婦(Rat Woman)，但我要讓你知道我的真名是 Mosh 。」")
                remove_answer("姓名")
            elseif answer == "Mosh" then
                add_dialogue("「是的， Mosh …」")
                add_dialogue("「…而我和綠衣女巫(Green Enchantress) Columna 命運相連！她就是我的親姊妹。」")
                add_dialogue("「要是你能相信我，我就能講個故事給你聽！事情已經過去了…雖然還沒忘記。我現在不想談這個。」")
                remove_answer("Mosh")
            elseif answer == "姊妹" then
                add_dialogue("「我告訴你，我有一個雙胞胎姊妹。她就是 Columna ！然而，如果你看到我們在一起，就會發現我們之間已經沒有任何相似之處了。」")
                add_dialogue("「她擁有了我不久前珍視的青春與美貌。但如果你問我們之間是否有愛，我會告訴你沒有。」")
                remove_answer("姊妹")
            elseif answer == "鼠婦" then
                add_dialogue("「別對我竊笑！我有足夠的陪伴——我家的客人比你家還多。」")
                add_dialogue("「在我全盛時期，我也曾是一位強大的女巫。在我被騙走力量之前。」")
                remove_answer("鼠婦")
            elseif answer == "家" then
                add_dialogue("「這不是個居住的壞地方。」")
                add_dialogue("「別對 Mosh 怒目相視。你根本不知道自己在說什麼。我們每個人都在盡力生活，不論是出於命運，還是他人的背叛。你有看到我在批判你嗎？」")
                add_dialogue("「我們每個人都在盡力生活，不論是出於命運，還是他人的背叛。你有看到我在批判你嗎？」")
                remove_answer("家")
            elseif answer == "陪伴" then
                add_dialogue("「老鼠們是我的朋友。你不喜歡我的同伴嗎？」")
                add_dialogue("「很好！那麼隨著時間的推移，也許我們能學著去喜歡你。」")
                add_dialogue("「那我也不喜歡你！」")
                remove_answer("陪伴")
            else
                break
            end
        end
        end_conversation()
    end
end
