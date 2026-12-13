--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=156, Draygan)
function npc_draygan_0156(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(156)
        start_conversation()
        add_dialogue("「我不認為我們見過面。我的名字是 Draygan。我是我所見之地的主人。」")
        add_dialogue("「目前，我正努力完成我命中注定的命運。與你交談只會讓我分心，無助於達成目標。」")
        add_dialogue("「看來我們又見面了。」")
        add_answer({"轉移話題", "命運", "財富", "受苦", "發現", "狩獵探險", "分裂", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "轉移話題" then
                add_dialogue("「但我們很快就會聽到最精彩的部分了…」")
                remove_answer("轉移話題")
            elseif answer == "命運" then
                add_dialogue("「我生來就是個窮光蛋的兒子。我父親是個令人作嘔的乞丐，住在路邊的泥土裡。我討厭這樣的生活，就像我討厭他一樣。但他總告訴我一件事。他說總有一天我會成為一個富有而強大的人。我相信這就是我的命運。當我還是個小男孩的時候，我偷了他那幾乎空了的錢包，去尋找我的財富。」")
                add_dialogue("「我只獲得了一半的遺產…雖然我已經擁有了力量！」")
                remove_answer("命運")
            elseif answer == "財富" then
                add_dialogue("「一年前，我帶領我的人來到這裡。我們都聽說過這裡可以找到黃金和傳說中的寶石。我們乘船而來——綠寶石淑女號( Emerald Lady )。因為我們打算在這裡定居，所以他們都帶來了妻子和孩子。幾個月來，我們運氣一直很差。後來其中一名礦工有了一個重大發現。那是在我去狩獵探險之前——不過，啊，我扯遠了。我已經太久沒有和新面孔交談了。該死的分心！」")
                remove_answer("財富")
            elseif answer == "受苦" then
                add_dialogue("「有三個月的時間，我們在最初登陸的地點附近辛苦工作。但我們什麼也沒找到。這讓人們非常沮喪，他們幾乎要放棄了。最後，我們拔營來到了這裡。」")
                remove_answer("受苦")
            elseif answer == "發現" then
                add_dialogue("「其中一個人，一個名叫 Hamlin 的傢伙，發現了一塊像我拇指一樣大的金塊。距離我們現在的位置不遠。願他的靈魂安息。」")
                remove_answer("發現")
            elseif answer == "狩獵探險" then
                add_dialogue("「在第一次重大發現後沒多久，我們計劃舉行一場盛宴來慶祝。我帶領一群獵人進入森林尋找獵物。我們遭到了一群兇猛的狼群襲擊。只有我活著回到了營地。就在那時，我發現了我的力量。但那次失敗的探險是個不祥之兆。很快地…我的人就分裂了，我們的團隊陷入了叛亂。」")
                remove_answer("狩獵探險")
            elseif answer == "分裂" then
                add_dialogue("「一個名叫 Falcon 的人宣稱自己是反對派的領袖，這群人幾乎佔了我們一半的人數。」")
                add_dialogue("「他是一個性格極其軟弱的人。他建議我們身無分文地回家，連一件財寶都不帶！就因為少數婦女和兒童在荒野中度過了一段艱難的時光。」")
                add_dialogue("「嗯，這一切都過去了，死人是無能為力的。而且我們有財寶…」")
                remove_answer("分裂")
            else
                break
            end
        end
        end_conversation()
    end
end
