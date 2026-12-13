--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=215, Xenka_monk)
function npc_xenka_monk_0215(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(215)
        start_conversation()
        add_dialogue("「我們又見面了，")
        add_dialogue("。我該如何幫助你？」")
        add_dialogue("「讓鐘聲響起…因為 Xenka 歸來了！！！」")
        add_answer({"歸來", "任務", "危險", "災難", "混淆幻象", "為時已晚", "英雄", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "歸來" then
                add_dialogue("「我知道如果我不承諾歸來，這些懶散的僧侶就會偏離我給他們設定的任務。」")
                add_dialogue("「事實上，他們差點給我們所有人帶來災難…包括你，來自異世界的英雄。」")
                remove_answer("歸來")
            elseif answer == "任務" then
                add_dialogue("「他們本該密切關注你的到來，噢，強大的英雄，並讓人民為即將到來的危險做好準備。」")
                remove_answer("任務")
            elseif answer == "危險" then
                add_dialogue("「我認為魔法風暴和地震已經算是足夠的危險了，不過我又不是英雄。」")
                remove_answer("危險")
            elseif answer == "災難" then
                add_dialogue("「由於無可救藥地把我的幻象深陷在那些高傲虛華的語言泥潭中，他們耽誤了你，直到現在幾乎為時已晚。」")
                remove_answer("災難")
            elseif answer == "混淆幻象" then
                add_dialogue("「我是一個直言不諱、心直口快的女人，高貴的英雄。對於那些想要覺得自己追隨了某位神聖聖賢話語的人來說，這太樸實了。」")
                add_dialogue("「所以我的幻象變成了神秘的謎題與拙劣的詩歌，就像某個愚蠢的吟遊詩人寫的。更糟糕的是，他們忘記了那些華麗詞藻背後的真實含意！」")
                remove_answer("混淆幻象")
            elseif answer == "為時已晚" then
                add_dialogue("「世界是個沉重的東西，英雄。一旦它積聚了足夠的力量，試圖把那些讓它生病的人從它的皮膚上抖落，你認為回頭會很容易嗎？」")
                add_dialogue("「還不如試圖站在一塊落下的巨石下，命令它停下來。」")
                remove_answer("為時已晚")
            elseif answer == "英雄" then
                add_dialogue("「你心中珍視的夥伴們不是稱呼你為聖者嗎？」")
                add_dialogue("「你不是來自一個你們稱之為地球( Earth )的奇異土地嗎？」")
                add_dialogue("「那麼我想，你確實配得上異世界英雄的稱號。」")
                remove_answer("英雄")
            else
                break
            end
        end
        end_conversation()
    end
end
