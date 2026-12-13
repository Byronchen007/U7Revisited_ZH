--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=150, Brendann)
function npc_brendann_0150(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(150)
        start_conversation()
        add_dialogue("「我是 Brendann ，陌生人。」")
        add_dialogue("「我是 Brendann 。我們在宴會廳見過面。」")
        add_dialogue("「而妳是我見過最美麗的生物。」")
        add_answer({"蒙利多頭盔", "改變話題", "棕色瓶子", "Gwenno", "歡迎來到狼之軍團", "職責", "狼之軍團", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "蒙利多頭盔" then
                add_dialogue("「既然你贏回了蒙利多頭盔( Helm of Monitor )，你確實配得上冠軍騎士( Champion Knight )的頭銜。我向你致敬！」")
                remove_answer("蒙利多頭盔")
            elseif answer == "改變話題" then
                add_dialogue("「我們來談談什麼？」")
                remove_answer("改變話題")
            elseif answer == "棕色瓶子" then
                add_dialogue("「多麼清晰的思路，")
                add_dialogue("！現在我明白騎士測試( Test of Knighthood )的智慧了，當它宣布你成為我們軍團的一員時。」")
                add_dialogue("「這當然證明了 Krayg 的清白，因為他不喝酒。」")
                add_dialogue("「這確實是個獨特的瓶子，不像普通的麥酒瓶。」")
                remove_answer("棕色瓶子")
            elseif answer == "Gwenno" then
                add_dialogue("「一個長得不錯的女人，但我對她一無所知。要問經過鎮上的陌生人的情報， Simon 會是合適的人選。」")
                remove_answer("Gwenno")
            elseif answer == "歡迎來到狼之軍團" then
                add_dialogue("「很高興你能成為我們的一員，")
                add_dialogue("。再次恭喜你獲得騎士頭銜。」")
                remove_answer("歡迎來到狼之軍團")
            elseif answer == "職責" then
                add_dialogue("「我是狼之軍團( Command of the Wolf )的領袖。就像所有的狼一樣，我是一個兼具狡猾與力量的戰士。」")
                add_dialogue("「哎呀，我敢說我可能是整個蒙利多城最能幹的騎士…除了你之外，冠軍騎士( Champion Knight )。既然你無可否認地贏得了這份榮譽，女士們肯定會對你阿諛奉承！」")
                add_dialogue("「當我從哥布林那裡找回蒙利多頭盔( Helm of Monitor )時，我的英勇將會無人不知，我將成為下一任蒙利多城冠軍騎士！」")
                add_dialogue("「到那時，榮耀將屬於我。女士們也將真正對我阿諛奉承！」")
                remove_answer("職責")
            elseif answer == "狼之軍團" then
                add_dialogue("「狼之軍團是蒙利多城中最精明的戰士。我們迅速、安靜且致命。我們是追蹤和狩獵獵物的專家，當我們攻擊時——沒有什麼能阻擋我們。總有一天，整個巨蛇之島都將屬於蒙利多城，而這將是因為狼之軍團！」")
                remove_answer("狼之軍團")
            else
                break
            end
        end
        end_conversation()
    end
end
