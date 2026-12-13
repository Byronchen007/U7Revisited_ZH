--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=51, Voldin)
function npc_voldin_0051(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(51)
        start_conversation()
        add_dialogue("「所以你是來可憐我的，是嗎，")
        add_dialogue("？哼，我還沒完呢！」")
        add_dialogue("「你竟敢來面對我？你這個把褻瀆者帶到 Yelinda 夫人面前的人！」")
        add_answer({"虛假的神諭", "騙局", "為什麼？", "Kylista", "還沒完", "風暴", "上天的不悅", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "虛假的神諭" then
                add_dialogue("「神諭( Oracle )一直都是個騙局！你還不明白嗎？」")
                add_dialogue("「即使在我們古老的故鄉，『美』的雕像也是由大船長( Great Captains )控制的。我們叫它說什麼，它就說什麼。」")
                remove_answer("虛假的神諭")
            elseif answer == "騙局" then
                add_dialogue("「幾百年來，我們文化中的女人一直相信自己是神聖的。然而，男人透過神諭( Oracle )發布的啟示秘密地進行統治。」")
                add_dialogue("「你毀了一個偉大的傳統，外國人！它曾經是那麼輝煌，當它還存在的時候…」")
                remove_answer("騙局")
            elseif answer == "為什麼？" then
                add_dialogue("「你不會明白的…」")
                add_dialogue("「從我們的經驗中學習吧，")
                add_dialogue("！女人很容易被她們的虛榮心控制。告訴她們她們很優越——然後再操縱她們。這就是關鍵！」")
                add_dialogue("「我們種族的女性極其任性，卻缺乏常識。如果沒有男人來支配她們，她們會毀了一切的。」")
                remove_answer("為什麼？")
            elseif answer == "Kylista" then
                add_dialogue("「她只是我們的棋子——一個漂亮的東西，有些小聰明，但永遠只是我們的工具。」")
                add_dialogue("「閉上你的嘴，Voldin，不然我就把你的眼睛抓出來！」")
                add_dialogue("「多麼聰明的威脅，女孩！妳難道沒意識到妳是靠我的施捨才活著的嗎？」")
                add_dialogue("「別擔心——只要夜晚依然寒冷，我就還用得著妳…」")
                remove_answer("Kylista")
            elseif answer == "還沒完" then
                add_dialogue("「你總不會認為傳教士 Leon 和織工 Alyssand 已經贏了吧？他們沒有統治的實力。」")
                add_dialogue("「給它點時間。也許三個月。然後人們就會吵著要恢復舊的制度，並想起在牢房裡的 Voldin。」")
                add_dialogue("「那時我將如我一直應得的那樣統治，作為幼鹿城( Fawn )之王！」")
                remove_answer("還沒完")
            elseif answer == "風暴" then
                add_dialogue("「這些風暴是招惹上天不悅的令人遺憾的後果。我確定只要我們遵守『美』的真理，我們的懲罰很快就會結束。」")
                remove_answer("風暴")
            elseif answer == "上天的不悅" then
                add_dialogue("「出於被誤導的仁慈，我們允許異教徒進入我們的城市。他們傳播了他們的傳染病，用他們被誤導的道路腐化了我們的許多人民。這讓上天很不高興。風暴顯然是派來懲罰我們的。」")
                remove_answer("上天的不悅")
            else
                break
            end
        end
        end_conversation()
    end
end
