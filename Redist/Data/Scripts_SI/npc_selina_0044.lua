--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=44, Selina)
function npc_selina_0044(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(44)
        start_conversation()
        add_dialogue("「我想一個人靜一靜。」")
        add_dialogue("「如果你有勇氣面對巨大的危險，也許我們能繼續尋找那批失落黃金的任務。」")
        add_dialogue("「請允許我自我介紹。我的名字是 Selina。而且我聽說你現在需要…資金，我們就這麼說吧。」")
        add_answer({"我們到了沒？", "資金", "離隊", "幫忙", "摯愛", "鑰匙", "教導", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "我們到了沒？" then
                add_dialogue("「我們還有很長的一段路要走。」")
                add_dialogue("「就是這裡了！」")
                add_dialogue("「我們非常接近了！」")
                add_dialogue("「我們必須沿著海岸向北走，然後轉向東邊。」")
                remove_answer("我們到了沒？")
            elseif answer == "資金" then
                add_dialogue("「我只能說，有隻小鳥告訴我你急需搭船去月影城( Moonshade )。」")
                add_dialogue("「現在，隨著 Hawk 船長成為塔樓守衛的囚犯，你肯定正在想辦法湊齊足夠的贖金，來滿足那些貪婪的惡棍。」")
                add_dialogue("「只要稍微想想，這一切都非常明顯…」")
                remove_answer("資金")
            elseif answer == "離隊" then
                add_dialogue("「但我們已經說好要成為夥伴了。從現在開始，你和我形影不離！」")
                remove_answer("離隊")
            elseif answer == "幫忙" then
                add_dialogue("「不久之前，其中一場奇怪的風暴把這海岸以北和以東的那座燈塔給捲走了。」")
                add_dialogue("「取而代之的是一棟奇怪的建築，門鎖得死死的，據說裡面充滿了可怕的怪物和大量的寶藏！」")
                add_dialogue("「曾經被我視為摯愛的人在建築外面的一個生物身上找到了一把鑰匙。他為了某種…回報…把這把鑰匙給了我，並答應在這裡跟我碰面，這樣我們就能一起尋寶了。」")
                remove_answer("幫忙")
            elseif answer == "摯愛" then
                add_dialogue("「他人不在這裡，而且看起來也不打算遵守諾言。男人！」")
                add_dialogue("「坦白說，如果我們能完全擺脫男人的話就最好了！我們應該建立一個什麼樣的姊妹會才好呢…」")
                add_dialogue("「我感覺很糟，因為這次我交出了我的真心，而現在它碎了…」")
                remove_answer("摯愛")
            elseif answer == "鑰匙" then
                add_dialogue("「你發誓這次會直接去藏金地點嗎？」")
                add_dialogue("「如果你願意讓我加入你，我可以帶你去找到足夠我們倆分的寶藏。」")
                add_dialogue("「我有鑰匙和指示，但我對付不了前面可能出現的危險。你願意和我一起尋找寶藏嗎？」")
                add_dialogue("「我會記住你的承諾！」")
                remove_answer("鑰匙")
            elseif answer == "教導" then
                add_dialogue("「在蒙利多城( Monitor )，女性可以成為戰士…但代價是失去她們的女性氣質。」")
                add_dialogue("「在幼鹿城( Fawn )，女性因其美貌而受重視…代價是她們的獨立和智慧。」")
                add_dialogue("「而在月影城( Moonshade )，女性可以成為法師…但真正的權力掌握在男人手中。」")
                add_dialogue("「所以，你看…你勇敢、聰明又美麗。你不是其中之一…而是兼具了所有特質。」")
                remove_answer("教導")
            else
                break
            end
        end
        end_conversation()
    end
end
