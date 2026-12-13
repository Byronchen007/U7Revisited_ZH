--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=168, Stefano)
function npc_stefano_0168(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(168)
        start_conversation()
        add_dialogue("「我不是個懦弱的人，")
        add_dialogue("，但我非常高興再次見到你。我遇上大麻煩了。」")
        add_dialogue("「事實上，我想我會緊緊跟著你——那對我來說最安全！」")
        add_answer({"你的死", "改變話題", "岩石巨蛇", "發生的事", "感激", "麻煩", "詛咒", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "你的死" then
                add_dialogue("「你記得很對——我們上次見面時我已經死了…")
                add_dialogue("「接下來我只記得，這個美麗的女人站在我身旁。她吻了我，一股暖流傳遍了我的全身…」")
                add_dialogue("「她說她叫 Thoxa ，而我必須活下來才能完成你的命運，")
                add_dialogue("。所以我現在在這裡。」")
                remove_answer("你的死")
            elseif answer == "改變話題" then
                add_dialogue("「嗯…我很抱歉喋喋不休。你想談點什麼？」")
                add_dialogue("「我的話讓你覺得無聊，是吧？所以你認為我用長篇大論的故事在喋喋不休…」")
                add_dialogue("「好吧，事實上，這是真的。這是一個我很想改掉的壞習慣。」")
                add_dialogue("「無論如何，你想談點什麼？」")
                remove_answer("改變話題")
            elseif answer == "岩石巨蛇" then
                add_dialogue("「你只要到我舊房子後面的保險庫裡找就行了，")
                add_dialogue("。我不會再碰它了。它已經給我帶來夠多厄運了…」")
                add_dialogue("「我不是像你這樣大膽的冒險家，")
                add_dialogue("。我不需要這種東西，但我相信你會覺得它有用。」")
                remove_answer("岩石巨蛇")
            elseif answer == "發生的事" then
                add_dialogue("「一個可怕、發光的生物來到了月影城，並與所有的法師戰鬥！我相信他們都死了…」")
                add_dialogue("「我沒有留下來確認，而是來這裡躲藏。這是世界末日了，")
                remove_answer("發生的事")
            elseif answer == "感激" then
                add_dialogue("「我萬分感謝你救了我的命，")
                add_dialogue("！我無以回報，但我擁有的一件物品可能對你的任務有幫助。」")
                add_dialogue("「這是我舊房子後面保險庫的鑰匙，房子在城市西邊。有了它，你就能取回那個給我帶來這麼多麻煩的被詛咒的岩石巨蛇。帶著我的祝福收下它吧！」")
                remove_answer("感激")
            elseif answer == "麻煩" then
                add_dialogue("「這一切都始於我為已故法師領主做的一份工作，內容涉及獲取一些絲襪…」")
                add_dialogue("「說來話長，簡單來說，綠巫婆 Columna 因為我做的事而恨我。她現在死了，但她的詛咒( curse )還在。」")
                remove_answer("麻煩")
            elseif answer == "詛咒" then
                add_dialogue("「如果她有墳墓的話，我會在上面吐口水，那個老巫婆！」")
                add_dialogue("「從某個地獄的深處，她召喚出一個不知疲倦的戰士來追殺我！」")
                add_dialogue("「那是一個死亡騎士( Death Knight )，他唯一的目的是殺死他被承諾的受害者。 Columna 把我的靈魂許諾給了這個傢伙。」")
                add_dialogue("「你一定能救我！幫我殺了他，你就會得到我最無價的獎賞！」")
                remove_answer("詛咒")
            else
                break
            end
        end
        end_conversation()
    end
end
