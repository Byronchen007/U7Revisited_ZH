--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=59, Ruggs)
function npc_ruggs_0059(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(59)
        start_conversation()
        add_dialogue("「喔，拜託，")
        add_dialogue("，幫個忙！」")
        add_dialogue("「我的名字是 Ruggs。我是個可憐的水手，因為我的容貌冒犯了幼鹿城( Fawn )的好人們，所以我被禁止進入城內。」")
        add_answer({"大家都在哪裡？", "發生了什麼事？", "Iolo", "嘲弄", "不列顛尼亞", "巴特林", "同伴", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "大家都在哪裡？" then
                add_dialogue("「全死了！你難道沒看到他們的屍體堆滿在那些荒涼的建築周圍嗎？」")
                add_dialogue("「我記不太清楚了，因為當我找到黛爾菲妮亞的屍體時，我就失去理智了。」")
                add_dialogue("「Yelinda 夫人也倖免於難，但她已經走進 Gorlab 沼澤了。我本該跟著她的，但我沒有。只有我一個人留在幼鹿城( Fawn )。」")
                remove_answer("大家都在哪裡？")
            elseif answer == "發生了什麼事？" then
                add_dialogue("「你庇護了什麼邪惡的同伴啊，")
                add_dialogue("？吟遊詩人 Iolo 來到這裡，把幼鹿城( Fawn )變成了一場嘲弄…」")
                remove_answer("發生了什麼事？")
            elseif answer == "Iolo" then
                add_dialogue("「瘋子 Iolo( Mad Iolo )，他現在是這麼稱呼自己的！他的眼睛充滿了火光，行為舉止就像被附身一樣。」")
                add_dialogue("「他做出了如此殘忍的行為，以至於我無法轉述，免得我的靈魂枯萎死去。」")
                add_dialogue("「然而瘋子 Iolo 全程都在大笑…」")
                remove_answer("Iolo")
            elseif answer == "嘲弄" then
                add_dialogue("「你什麼也做不了——一切都結束了，一切都完了！」")
                add_dialogue("「美之城( City of Beauty )已經變成了血與廢墟之城。只有我還活著。」")
                add_dialogue("「你不覺得諷刺嗎？只有我這個最醜陋的人，還留在幼鹿城( Fawn )！」")
                remove_answer("嘲弄")
            elseif answer == "不列顛尼亞" then
                add_dialogue("「巴特林租用了我們的船，用來運送學者去探索新大陸，並傳播友誼會的福音。」")
                add_dialogue("「現在，就算我們想拋下巴特林回去，我們也不敢出海，因為這些可怕的風暴。」")
                remove_answer("不列顛尼亞")
            elseif answer == "巴特林" then
                add_dialogue("「你沒聽說過巴特林嗎？他是不列顛尼亞( Britannia )友誼會運動的創始人。」")
                add_dialogue("「他是個虔誠且有價值的人，儘管他有一些奇怪的同伴。」")
                remove_answer("巴特林")
            elseif answer == "同伴" then
                add_dialogue("「巴特林吩咐 Leon 留下來向幼鹿城( Fawn )的民眾傳教，然後帶著三個同伴離開了船：Palos、Brunt 和 Deadeye。」")
                add_dialogue("「從那以後我們就沒見過他們了。雖然他們答應會很快回來。」")
                remove_answer("同伴")
            else
                break
            end
        end
        end_conversation()
    end
end
