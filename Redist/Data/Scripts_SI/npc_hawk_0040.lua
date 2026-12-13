--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=40, Hawk)
function npc_hawk_0040(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(40)
        start_conversation()
        add_dialogue("「你能打開這扇門放我走嗎？」")
        add_dialogue("「我本希望能再見到你，")
        add_dialogue("。」 「我的健康每況愈下，我想確保 Arabella 能交給我信任的人照顧。」 「我已經沒有在世的親人了…」 「所以我想把它交給你。」")
        add_answer({"監獄", "Arabella", "乘客", "Kane", "鳥", "Flindo", "賄賂", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "監獄" then
                add_dialogue("「這根本就是恩將仇報！」 「我拒絕讓 Arabella 和乘客們在可怕的惡劣天氣中冒險。」 「結果他們之中居然有人跑去叫長矛兵來抓我！」")
                remove_answer("監獄")
            elseif answer == "Arabella" then
                add_dialogue("「 Arabella 是我的船，")
                add_dialogue("。」 「她是以我親愛且已故的妻子命名的…」 「對我來說，她比一杯好烈酒還要珍貴！」")
                remove_answer("Arabella")
            elseif answer == "乘客" then
                add_dialogue("「我有三名要去月影城( Moonshade )的乘客。」 「有一個叫 Kane 的傢伙，一個叫 Flindo 的卑鄙商人，還有一個叫 Selina 的漂亮小姑娘。」")
                remove_answer("乘客")
            elseif answer == "Kane" then
                add_dialogue("「我好像聽說他是個牧羊人什麼的。」 「 Kane 想去月影城( Moonshade )找那些花俏的巫師談談…」 「看看他們能不能幫他找出他幾個月前失蹤的哥哥到底發生了什麼事。」 「你絕對不會錯認他…他身邊總是帶著一隻鳥。」")
                remove_answer("Kane")
            elseif answer == "鳥" then
                add_dialogue("「那隻鳥肯定是個水手，")
                add_dialogue("！」 「我從沒見過這種事！那隻鳥對烈酒有著真正的偏好。」 「而且牠說話也挺流利的。」")
                remove_answer("鳥")
            elseif answer == "Flindo" then
                add_dialogue("「那條蛆！」 「如果他覺得能從中賺錢，他甚至會在你最後一杯酒裡吐口水！」")
                add_dialogue("「你這底艙老鼠倒是挺會說的！」 「你竟然為了一己私慾酗酒，而把誠實的商人扣為人質！」")
                add_dialogue("「哎呀，你這隻長太大的屎甲蟲！」 「我上岸時就告訴過你，在這些該死的風暴中，海上絕對不安全！」 「而你這『誠實』的商人，真該連喝幾天的鹹海水！」 「那樣你就會知道酒鬼和口渴的人有什麼差別了！」")
                add_dialogue("「你這個吹牛大王，還說自己能航行穿過地獄之火再回來！」 「而你唯一渴望的只有更多的錢，你這小偷！」")
                remove_answer("Flindo")
            elseif answer == "賄賂" then
                add_dialogue("「對，賄賂！」 「我聽到那些人渣…」")
                add_dialogue("「…呃，長矛兵。抱歉， Argus 。」")
                add_dialogue("「就在我剛醒來的時候說的。」 「看來 Flindo 賄賂他們來揍我一頓，好讓我決定不留下來，回去月影城( Moonshade )。」 「但是，財迷心竅的 Flindo 沒算到那些豬玀會變得貪婪！」")
                remove_answer("賄賂")
            else
                break
            end
        end
        end_conversation()
    end
end
