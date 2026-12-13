--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=33, Torrissio)
function npc_torrissio_0033(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(33)
        start_conversation()
        add_dialogue("「我是 Torrissio ，月影城的法師。」")
        add_dialogue("「我不是個善於交際的人，所以長話短說。你對我有什麼渴望，又願意付出什麼代價？」")
        add_answer({"綁架", "Torrissio", "月影城", "高階法師", "家族血統", "儀器", "拖鞋", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綁架" then
                add_dialogue("「哦？你竟懷疑是我帶走了你的同伴，")
                add_dialogue("？你竟敢來質問我——一個法師！」")
                add_dialogue("「你的懷疑讓我感到受寵若驚，但是哎呀…在這種情況下我是無辜的。」")
                add_dialogue("「你肯定看得很清楚，你的同伴並沒有被關在我的莊園裡。請隨意四處看看。」")
                remove_answer("綁架")
            elseif answer == "Torrissio" then
                add_dialogue("「我是月影城的 Torrisso ，高階法師(Adept Mage)兼生命法術大師。」")
                remove_answer("Torrissio")
            elseif answer == "月影城" then
                add_dialogue("「月影城在許多方面都是一個完美的城市，一個擁有最高政府形式——法師政治(Magocracy)的文明完美典範。」")
                remove_answer("月影城")
            elseif answer == "高階法師" then
                add_dialogue("「我來自全巨蛇之島歷史最悠久的法師家族之一。你必須知道，這就是分辨一個優秀法師的方法——看他的家族血統。優秀的法師是優良血統的結果。我父親總是這麼說。」")
                remove_answer("高階法師")
            elseif answer == "家族血統" then
                add_dialogue("「一千年前，我們的祖先變戲法來娛樂農民。幾百年前，他們是國王和這片土地統治者最信任的顧問。說到魔法，唯一比我更純正的血統就是統治家族了。當然，我的家族在舊戰爭(old war)中被摧毀了。如果不是那樣，我今天可能就是統治者了。」")
                remove_answer("家族血統")
            elseif answer == "儀器" then
                add_dialogue("「那看起來像是瘋狂法師 Erstam 所使用的那種設備！他住在一個叫做瘋狂法師島(Mad Mage Island)的地方。」")
                add_dialogue("「如果你有那件物品，我肯定能告訴你更多關於它的事。」")
                remove_answer("儀器")
            elseif answer == "拖鞋" then
                add_dialogue("「如果我是你，我會去睡牛(Sleeping Bull)旅館問問看。」")
                remove_answer("拖鞋")
            else
                break
            end
        end
        end_conversation()
    end
end
