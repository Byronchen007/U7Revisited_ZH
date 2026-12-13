--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=53, Jorvin)
function npc_jorvin_0053(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(53)
        start_conversation()
        add_dialogue("「歡迎，訪客！多虧了吟遊詩人 Iolo 美妙的歌聲，你們在我們這座美好的城市裡獲得了青睞。」")
        add_dialogue("「夫人希望正式歡迎你們來到幼鹿城( Fawn )。過午之後，你們可以到宮殿裡的王座室覲見她。」")
        add_dialogue("「一定要帶上那個叫 Iolo 的傢伙——夫人希望賜予他一份榮譽。」")
        add_answer({"塔樓", "蒙利多人", "長槍兵", "過路費", "Yelinda 夫人", "總理", "大船長們", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "塔樓" then
                add_dialogue("「當哥布林佔領塔樓時，我們擔心沒有長槍兵( Pikemen )的幫助，幼鹿城( Fawn )會被摧毀。那真是個可怕的想法——被困在風暴和哥布林之間，無處可逃。」 「肯定是蒙利多( Monitor )人中最勇敢的人帶領了奪回塔樓的突擊。」 「你當時在場嗎？」")
                add_dialogue("「真是了不起！妳肯定像 Yelinda 夫人一樣美麗，也像任何一個長槍兵( Pikeman )一樣勇敢。」 「請原諒我的驚訝。在幼鹿城( Fawn )，所有女性——特別是美麗的女性——都被禁止讓自己處於危險之中。我們無法忍受看到像妳這樣的美麗( Beauty )受到任何損傷。」")
                add_dialogue("「哦，我多麼希望能和你們並肩作戰！但我對 Yelinda 夫人的責任如此重大——即使我們有足夠的壯丁來嘗試——我也不能讓她失去保護去執行這個任務。」 「我羨慕你，")
                add_dialogue("「也許這是最好的安排。別誤會我，")
                remove_answer("塔樓")
            elseif answer == "蒙利多人" then
                add_dialogue("「從你臉上的印記來看，我判斷你是蒙利多( Monitor )人。也許我弄錯了。你來自蒙利多城( Monitor )嗎，")
                add_dialogue("「很榮幸見到你。我一直很敬重保護我們道路的勇敢長槍兵( Pikemen )。」")
                add_dialogue("「那你一定非常勇敢！蒙利多城( Monitor )以前從未允許外人加入長槍兵( Pikemen )的行列。」 「很榮幸能認識你。」")
                add_dialogue("「我確信 Yelinda 夫人一旦知道你在城裡，會希望正式接見你。當她想見你時，我會確保你得到妥善的護送。」")
                remove_answer("蒙利多人")
            elseif answer == "長槍兵" then
                add_dialogue("「從你臉上的印記來看，我判斷你是個長槍兵( Pikeman )。也許我弄錯了。你來自蒙利多城( Monitor )嗎，")
                add_dialogue("「很榮幸見到你。我一直很敬重保護我們道路的勇敢長槍兵( Pikemen )。」")
                add_dialogue("「那你一定非常勇敢！蒙利多城( Monitor )以前從未允許外人加入長槍兵( Pikemen )的行列。」 「很榮幸能認識你。」")
                add_dialogue("「我確信 Yelinda 夫人一旦知道你在城裡，會希望正式接見你。當她想見你時，我會確保你得到妥善的護送。」")
                remove_answer("長槍兵")
            elseif answer == "過路費" then
                add_dialogue("「幼鹿城塔樓( Fawn tower )的長槍兵( Pikemen )向每一個走這段路的人徵收通行費。」 「長槍兵不僅要保護旅行者，還要確保塔樓和這段道路的維護。我不認為這個收費是不合理的。」")
                add_dialogue("「幼鹿城塔樓( Fawn tower )的長槍兵( Pikemen )曾向每一個走這段路的人徵收通行費。」 「長槍兵不僅保護了旅行者，還確保了塔樓和這段道路的維護。我不認為這個收費是不合理的，儘管現在塔樓落入哥布林手中，城裡有些人不同意我的看法。」")
                remove_answer("過路費")
            elseif answer == "Yelinda 夫人" then
                add_dialogue("「Yelinda 夫人是幼鹿城( Fawn )的統治者，也是城裡最美麗的女人。如果你尋求覲見她，你必須與總理( Chancellor )談談。」")
                remove_answer("Yelinda 夫人")
            elseif answer == "總理" then
                add_dialogue("「他名叫 Zulith。你可以透過他綠色的長袍認出他。你絕對不會錯過。」")
                add_dialogue("「你最常在宮殿裡找到 Zulith，他擔任 Yelinda 夫人的秘書。」")
                add_dialogue("「你最常在宮殿裡找到 Zulith，擔任 Yelinda 夫人給大船長們( Great Captains )的使者，或者在神殿裡。他似乎是『美』的狂熱追隨者。」")
                remove_answer("總理")
            elseif answer == "大船長們" then
                add_dialogue("「大船長們( Great Captains )擔任 Yelinda 夫人的顧問。他們處理大部分的貿易事務，並監督艦隊的調度。大多數時候你可以在碼頭附近找到他們。」")
                remove_answer("大船長們")
            else
                break
            end
        end
        end_conversation()
    end
end
