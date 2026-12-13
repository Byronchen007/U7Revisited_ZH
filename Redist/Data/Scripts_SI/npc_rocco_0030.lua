--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=30, Rocco)
function npc_rocco_0030(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(30)
        start_conversation()
        add_dialogue("「歡迎來到藍野豬旅館(Blue Boar Inn)。我是旅館老闆。我的名字是 Rocco 。」")
        add_dialogue("「我不認為我們見過面。我是 Rocco ，藍野豬旅館(Blue Boar)的老闆。」")
        add_dialogue("「能再次有更多的訪客真是太好了。我們本來都絕望了，因為那些風暴什麼的。」")
        add_answer({"綁架", "藍野豬", "渡海", "篡位國王", "舊大陸", "這片土地", "廢墟", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綁架" then
                add_dialogue("「我不能說我很驚訝，")
                add_dialogue("。你的到來極大地擾亂了法師們。」")
                add_dialogue("「現在有許多嫌疑人—— Torrissio 絕對是個狡猾的傢伙，而 Mortegro 確實有著奇怪的興趣——但我們都知道你的敵人是誰…」")
                add_dialogue("「就是那個女巫， Rotoluncia ！大家都知道她在跟你作對。」")
                remove_answer("綁架")
            elseif answer == "藍野豬" then
                add_dialogue("「很有趣的名字，不是嗎？」")
                add_dialogue("「我想一切皆有可能。我從父母那裡繼承了這家旅館，而他們又是從他們父母那裡繼承的。這是一個古老的名字…也許是從渡海(crossing)那個時代傳下來的。」")
                remove_answer("藍野豬")
            elseif answer == "渡海" then
                add_dialogue("「我已經很久沒聽過完整的故事了。讓我看看我還記不記得…主要是關於一個篡位國王和法師們的事。但對我的人民來說，我想那只是為了錢。」")
                remove_answer("渡海")
            elseif answer == "篡位國王" then
                add_dialogue("「在舊大陸，一個名叫…布拉提什(Brattish)，或是布魯提什(Brutish)，或者類似名字的專橫男人，篡奪了王位。他的統治嚴酷而不公，所以許多人逃過大海來到這片土地。」")
                remove_answer("篡位國王")
            elseif answer == "舊大陸" then
                add_dialogue("「讓我想一下。我對這種名字記性很差…啊哈！我想起來了！舊大陸被稱為索沙利亞(Sosaria)。」")
                remove_answer("舊大陸")
            elseif answer == "這片土地" then
                add_dialogue("「嗯，當人們到達這裡時，他們想用他們故鄉的名字來命名這片土地…啊，等一下…新索沙利亞(New Sosaria)。但後來他們發現這裡到處散佈著廢墟，上面還畫著所有那些蛇，所以大多數人稱這裡為巨蛇之島。儘管有些人仍然用它正確的名字來稱呼它，新索沙利亞。」")
                remove_answer("這片土地")
            elseif answer == "廢墟" then
                add_dialogue("「嗯，廢墟都在大陸上。我小時候見過蒙利多城( Monitor )周圍的廢墟。它們沒什麼特別的，只是新索沙利亞人到來很久以前的定居者留下的一堆舊石頭。」")
                remove_answer("廢墟")
            else
                break
            end
        end
        end_conversation()
    end
end
