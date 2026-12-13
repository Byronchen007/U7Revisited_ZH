--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=159, Morghrim)
function npc_morghrim_0159(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(159)
        start_conversation()
        add_dialogue("「你必須把伊勒里昂之心( Heart of Elerion )還給我！我需要它來恢復森林和生物的平衡。」")
        add_dialogue("「我必須擁有伊勒里昂之心。Draygan 拿走了它，但它屬於我。如果你能找到它，我會獎賞你。」")
        add_dialogue("「我是 Morghrim，這些森林的主人。」")
        add_answer({"轉移話題", "給予法球", "獎賞", "王者救星", "森林主人", "追風者", "佩根", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "轉移話題" then
                add_dialogue("「陌生人，你想和我談什麼？」")
                remove_answer("轉移話題")
            elseif answer == "給予法球" then
                add_dialogue("「感謝你的善舉！作為回報，我將給你召喚多斯卡之犬( Hound of Doskar )的哨子。」")
                add_dialogue("「當你沒有給牠東西去追蹤時，牠往往會離你遠去。如果你需要牠，你只需要吹響這個魔法哨子。」")
                remove_answer("給予法球")
            elseif answer == "獎賞" then
                add_dialogue("「把法球( Orb )給我，你將得到一份非常特別的獎賞——多斯卡之哨( Whistle of Doskar )。」")
                add_dialogue("「使用它，你將召喚出我那個世界裡的一隻偉大的超自然獵犬。這隻獵犬可以追蹤任何東西，不受距離限制。」")
                remove_answer("獎賞")
            elseif answer == "王者救星" then
                add_dialogue("「你在找他們稱為王者救星( King's Savior )的植物嗎？這是一種有帶刺葉子和微小黃色花朵的綠色植物。」")
                add_dialogue("「你可以在這片土地西岸、山脊的另一邊，在蘑菇附近找到王者救星。」")
                add_dialogue("「我不會問你要它做什麼。那不關我的事。」")
                remove_answer("王者救星")
            elseif answer == "森林主人" then
                add_dialogue("「沒錯！我是森林主人！追風者( Windrunner )的朋友！伊勒里昂( Elerion )前任保護者，現在是佩根( Pagan )的難民！當然，對你這樣的異鄉人來說，這些毫無意義。你知道我能和動物、樹木說話嗎？別傻笑了，無賴！」")
                remove_answer("森林主人")
            elseif answer == "追風者" then
                add_dialogue("「牠是一隻偉大的灰狼，也是我多年的朋友。牠和我一樣，也是個難民。我們一起經歷過許多冒險。」")
                remove_answer("追風者")
            elseif answer == "佩根" then
                add_dialogue("「啊，佩根( Pagan )！一個奇妙的世界，比這個悲慘的地方好多了。至少，在它被邪惡之尊( Evil One )和他的追隨者摧毀之前是如此。」")
                remove_answer("佩根")
            else
                break
            end
        end
        end_conversation()
    end
end
