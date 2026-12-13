--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=213, Draxta)
function npc_draxta_0213(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(213)
        start_conversation()
        add_dialogue("「我在異世界的英雄面前顫抖！你果然就如 Xenka 所說的那樣！」")
        add_dialogue("「再次歡迎你，異世界的英雄！你的命運再次將你帶到了 Xenka 智慧的殿堂！」")
        add_dialogue("「噢！你的一位朋友不幸去世了。這不該發生…如果你準備好再次見到你的朋友，只要開口，我就會把他們帶回你身邊。」")
        add_answer({"姓名", "命運", "神聖之書", "祭壇", "禮拜堂", "不干涉", "世界末日", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "姓名" then
                add_dialogue("「我的名字微不足道，偉大的人。我不過是你命運與 Xenka 榮光中的一道影子。」")
                add_dialogue("「但是，如果你願意屈尊直呼我的名字，我是 Draxta 。」")
                remove_answer("姓名")
            elseif answer == "命運" then
                add_dialogue("「 Xenka 預見了每個男人、女人和孩子的命運！它們都寫在她神聖的書中。我不能告訴你你的命運，因為我立誓不干涉，但你可以憑著自己的意願去翻閱 Xenka 的智慧，就像任何人都可以那樣。」")
                remove_answer("命運")
            elseif answer == "神聖之書" then
                add_dialogue("「當然是一部神聖智慧的傑作！那是 Xenka 記錄她所有幻象的地方。」")
                add_dialogue("「你可以在這裡的禮拜堂( Chapel )祭壇上找到這本書。」")
                add_dialogue("「你可以在禮拜堂( Chapel )內的祭壇上找到這本書。」")
                remove_answer("神聖之書")
            elseif answer == "祭壇" then
                add_dialogue("「尋找安卡( Ankh )，那古老的生命象徵。這非常合適， Xenka 的話語就安放在她那受神聖啟發之語所將拯救的一切事物的象徵面前！」")
                remove_answer("祭壇")
            elseif answer == "禮拜堂" then
                add_dialogue("「禮拜堂( Chapel )是我們冥想的地方。它是修道院的中心大廳。這就是我們聚集在一起思考 Xenka 預言奧秘的地方。」")
                remove_answer("禮拜堂")
            elseif answer == "不干涉" then
                add_dialogue("「上面寫著：『異世界英雄的朋友，將成為")
                add_dialogue("敵人。』」")
                add_dialogue("「我不會尋求與你交朋友，因為我不想引發世界末日！」")
                remove_answer("不干涉")
            elseif answer == "世界末日" then
                add_dialogue("「 Xenka 的幻象是關於世界末日的，偉大的人。」")
                add_dialogue("「上面寫著：『如果異世界的英雄失敗了，世界將在戰慄中走向死亡。』」")
                remove_answer("世界末日")
            else
                break
            end
        end
        end_conversation()
    end
end
