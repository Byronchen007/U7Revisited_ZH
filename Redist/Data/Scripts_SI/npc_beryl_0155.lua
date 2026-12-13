--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=155, Beryl)
function npc_beryl_0155(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(155)
        start_conversation()
        add_dialogue("「我的名字是 Beryl。我需要你的幫助，但我現在不能說話…」")
        add_dialogue("「你在和那個陌生人說什麼，Beryl？」")
        add_dialogue("「我會像以前一樣去見你。現在，走吧…」")
        add_answer({"害怕", "另外兩個人", "燒毀的船", "死去的丈夫", "逃跑", "定居點", "後果", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "害怕" then
                add_dialogue("「由 Draygan 帶領來到這裡的四十名定居者中，只有我們三個活了下來！而且另外兩個人還在為他工作！」")
                add_dialogue("「Draygan 燒毀了船，讓其他人等死！我知道他也參與了我丈夫的死。」")
                remove_answer("害怕")
            elseif answer == "另外兩個人" then
                add_dialogue("「當心他們！他們盲目地服從 Draygan 的命令！他們甚至會聽他的話去殺人！」")
                remove_answer("另外兩個人")
            elseif answer == "燒毀的船" then
                add_dialogue("「其中一名定居者 Falcon 想要離開定居點。許多其他人也選擇離開。當 Draygan 這麼輕易地讓 Falcon 的團隊離開時，我簡直不敢相信。」")
                add_dialogue("「我發現了原因。Draygan 讓人把船燒了，讓他們全都被狼吃掉！」")
                remove_answer("燒毀的船")
            elseif answer == "死去的丈夫" then
                add_dialogue("「我的丈夫 Carvell，在 Draygan 帶領一群人去尋找黃金時死了。只有 Draygan 一個人回來。」")
                add_dialogue("「他編造了一個他們如何被狼群襲擊的故事，但他撒了謊。直到不久前，Draygan 喝醉酒吹噓他殺了 Carvell 和其他人，我才發現真相。那時我就逃跑了。」")
                remove_answer("死去的丈夫")
            elseif answer == "逃跑" then
                add_dialogue("「是的，我無法和謀殺我丈夫的人待在一起！我深入森林…但是 Draygan 的走狗找到了我，把我帶了回來。」")
                add_dialogue("「現在他們嚴密地監視著我——但還不夠嚴密！」")
                remove_answer("逃跑")
            elseif answer == "定居點" then
                add_dialogue("「一年前，我們一群人乘船來到了北部大陸。我們是來尋找據說充滿這片土地的黃金和珍貴寶石。我們最初的營地在南方，但我們在那裡運氣不佳，所以來到了這個地方。一到這裡，Draygan 就奪取了控制權！我們必須聽從他的命令，否則就會承擔後果。」")
                remove_answer("定居點")
            elseif answer == "後果" then
                add_dialogue("「他們會打人，還有其他的事情…我寧願不談這個。」")
                remove_answer("後果")
            else
                break
            end
        end
        end_conversation()
    end
end
