--- Best guess: Handles dialogue with Csil, Britain's healer, discussing his healing services, past as Abrams, and a theory on antibiotics, with tensions regarding the Fellowship.
function npc_csil_0035(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        switch_talk_to(35)
        var_0000 = get_schedule_type(35) --- Guess: Gets object state
        add_answer({"告辭", "服務", "職業", "姓名"})
        if not get_flag(164) then
            add_dialogue("你看見一位神情睿智而誠懇的治療師。")
            add_dialogue("「我一直期盼著你的到來，聖者。消息傳得可真快。很高興見到你！」")
            set_flag(164, true)
        else
            add_dialogue("「又見面了，聖者！」Csil 微笑著說道。")
        end
        while true do
            coroutine.yield()
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「我是治療師 Csil，不過在過去我曾被稱為 Abrams。在我獲得晉升之後，便改名為 Csil。」")
                remove_answer("姓名")
                add_answer("晉升")
            elseif var_0001 == "職業" then
                add_dialogue("「我是 Britain 的治療師，行醫已經許多年了。如果你需要我的醫療服務，請儘管開口。我非常樂意效勞。」")
            elseif var_0001 == "晉升" then
                add_dialogue("「當我還叫 Abrams 的時候，我住在 New Magincia 島上，在那裡擔任學徒。後來我的名聲逐漸傳開，沒多久我就開始乘船前往 Moonglow 替那裡的病患看診。」")
                remove_answer("晉升")
                add_answer({"行醫", "病患"})
            elseif var_0001 == "病患" then
                add_dialogue("「很快地，我在三座島嶼上都有了病患。就在那時，不列顛王聽聞了我的醫術。」")
                remove_answer("病患")
                add_answer("不列顛王")
            elseif var_0001 == "行醫" then
                add_dialogue("「我的醫務拓展得非常迅速。我雖然為人謙遜，但也並不諱言自己當時是一位頗受歡迎的治療師。」")
                remove_answer("行醫")
                var_0001 = npc_id_in_party(3) --- Guess: Checks player status
                if var_0001 then
                    second_speaker(3, 0, "「他恐怕是全不列顛尼亞最出色的治療師了。你瞧，我之前有個、呃，特別的毛病，他三兩下就幫我治好了。」")
                    var_0002 = npc_id_in_party(1) --- Guess: Checks player status
                    if var_0002 then
                        second_speaker(1, 0, "「喔？是什麼毛病呀？」")
                        second_speaker(3, 0, "「沒什麼。這事可不需要讓全世界都知道。」")
                    end
                end
            elseif var_0001 == "不列顛王" then
                add_dialogue("「事情是這樣的，不列顛王本人當時染上了一種怪病。他派人來召見我。我一安頓好病患就立刻趕往城堡，並替國王診治。在我看來，似乎有什麼東西入侵了他的血液。我對此提出了一個理論，而且我深信它是對的。然而，其他人並不認同我的看法。」")
                remove_answer("不列顛王")
                add_answer({"其他人", "理論"})
            elseif var_0001 == "理論" then
                add_dialogue("「我相信大多數的疾病都是由微小的生物引起的。我們無法用肉眼看見這些東西。不過，我正在研發一種『能』看見這些生物的儀器。我相信有朝一日，治病將不再仰賴魔法，而是透過某種療法，讓人體不再那麼容易受到這些微小生物的侵害。既然這些生物是生命體，我便將這種理論上的療法稱為『抗生素』。你覺得呢，聖者？我的方向正確嗎？」")
                remove_answer("理論")
                var_0003 = select_option()
                if var_0003 then
                    add_dialogue("「很好。我也這麼認為。」")
                else
                    add_dialogue("「不對嗎？嗯……」Csil 看起來有些憂慮。「好吧，反正我無法苟同那種幫人放血直到病氣離開體內的古老傳統。一定還有別的方法才對……」")
                    add_dialogue("Csil 望著他的筆記，擔心自己的理論並不成立。")
                end
            elseif var_0001 == "其他人" then
                add_dialogue("「有一群人並不贊同我的研究。我們完全處不來。我覺得他們對治療師懷有某種成見，而且遠不止是單純的不信任而已。你知道我指的是誰嗎？」")
                var_0004 = select_option()
                if var_0004 then
                    add_dialogue("Csil 點了點頭。「我就知道。友誼會並不像……表面上看起來那樣。」")
                else
                    add_dialogue("「不知道嗎？」Csil 壓低了聲音。「就是友誼會。」")
                end
                remove_answer("其他人")
                add_answer("友誼會")
            elseif var_0001 == "友誼會" then
                add_dialogue("「他們有一套闡述其信仰的教義。他們認為如果一個人面臨痛苦，就別無選擇必須去承受它，才能藉此成為『更好的人』。我無法認同這種說法。沒有人應該承受無謂的痛苦。不過……每個人都有權利抱持自己的觀點。」")
                remove_answer("友誼會")
            elseif var_0001 == "服務" then
                utility_healer_services_0880(450, 30, 40) --- Guess: Performs healing, curing, or resurrection
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「再會了，聖者。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(35) --- Guess: Triggers a game event
    end
end