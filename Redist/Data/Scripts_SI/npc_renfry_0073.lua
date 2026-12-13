--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=73, Renfry)
function npc_renfry_0073(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(73)
        start_conversation()
        add_dialogue("「喂，慢著！我是『火葬者』 Renfry ，現在正在舉行葬禮。 Marsten 、 Spektor 、 Brendann 和 Caladin 幾位大人，此刻全都在地下墓穴中致上最後的敬意。」")
        add_dialogue("「我說，我說那是誰？你是一個陌生人嗎？」")
        add_dialogue("「不，不，我不和陌生人說話…我只和我的騎士同伴說話。」")
        add_answer({"姓名", "職業", "殯葬業者", "死者骨灰", "焚化者", "死者", "墓穴", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「火焰( Flame )？喔，是的，我們讓火一直燒著。」")
                add_dialogue("「喔。如你所見，我的聽力大不如前了。是爐火的轟鳴聲造成的…」")
                add_dialogue("「我是 Renfry ，騎士兼焚化者。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「什麼？為什麼，我是蒙利多城的殯葬業者。你不知道嗎？我以為大家都知道。別忘了，騎士，總有一天我會火化你！」")
                remove_answer("職業")
            elseif answer == "殯葬業者" then
                add_dialogue("「我負責照顧死者。我掌管火葬場。我為火化準備屍體，並監督存放死者骨灰的房間。」")
                remove_answer("殯葬業者")
            elseif answer == "死者骨灰" then
                add_dialogue("「你對我們的習俗了解這麼少，實在很奇怪——你確定你是一名騎士嗎？」")
                add_dialogue("「那麼你在競技場上花太多時間了，而沒有花足夠的時間思考我們人民的傳統。注意聽！」")
                add_dialogue("「我不和陌生人說話！」")
                add_dialogue("「將死者火化是蒙利多城( Monitor )的習俗。死去的騎士骨灰是神聖的。它們代表了那個人一生的精華，由焚化爐的神秘過程所提煉。」")
                remove_answer("死者骨灰")
            elseif answer == "焚化者" then
                add_dialogue("「當你站在焚化機關面前時要心懷敬畏，因為它代表了死亡本身。」")
                add_dialogue("「當我拉下開關，幫浦就會開始運轉。當熱量聚集，頂部的活板門就會打開。接著屍體就會掉進下方的火中。」")
                add_dialogue("「機關會取回死者的骨灰，並把它們放在一個甕裡。一條輸送帶會把甕運出機器的火肚，好讓我能把它收集起來並帶到死者墓穴。」")
                add_dialogue("「小心你放在那東西附近的東西！它幾乎可以摧毀世界上任何物體！」")
                remove_answer("焚化者")
            elseif answer == "死者" then
                add_dialogue("「我很高興你提到了這個。記住，如果你無意間發現了死去的勇敢長槍兵遺骸，你必須把他的屍體帶回來火化。」")
                add_dialogue("「如果你不這麼做，死者的鬼魂會折磨你直到你死的那一天！」")
                add_dialogue("「 Marsten 領主授權我，每帶回一具長槍兵的屍體就支付 100 蒙里他利幣( Monetaris )。這樣他們才能被妥善地安葬在墓穴中。」")
                remove_answer("死者")
            elseif answer == "墓穴" then
                add_dialogue("「它們就在火葬場的簾子後面。」")
                remove_answer("墓穴")
            else
                break
            end
        end
        end_conversation()
    end
end
