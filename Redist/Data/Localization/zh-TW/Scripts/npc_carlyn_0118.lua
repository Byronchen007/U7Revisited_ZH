--- Best guess: Handles dialogue with Carlyn, the tailor and part-time bartender in Moonglow, discussing her sewing, serving food and drink at the Friendly Knave, and the local Fellowship branch led by Rankin.
function npc_carlyn_0118(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        switch_talk_to(118)
        var_0000 = get_lord_or_lady()
        var_0001 = get_schedule_time() -- part of the day (0-7)
        var_0002 = false
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(520) then
            add_dialogue("見你走近，這名女子挑起眉毛，示意她已注意到你的到來，並對你接下來要說的話頗感興趣。")
            set_flag(520, true)
        else
            add_dialogue("「那麼，我能為你效勞嗎， " .. var_0000 .. "？」Carlyn 問道。")
        end
        while true do
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「我是 Carlyn。」她展露開朗的笑容。")
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                add_dialogue("「我是 Moonglow 的裁縫。」")
                if var_0001 == 7 then
                    add_dialogue("「晚上我也會替 Phearcy 看顧吧檯。」")
                    add_answer("購買餐飲")
                    if not var_0002 then
                        add_answer("Phearcy")
                    end
                end
                add_answer({"Moonglow", "裁縫"})
            elseif var_0003 == "購買餐飲" then
                add_dialogue("「你想要吃的還是喝的， " .. var_0000 .. "?\"")
                save_answers()
                add_answer({"飲料", "食物"})
                remove_answer("購買餐飲")
            elseif var_0003 == "食物" then
                utility_shopfood_0861() --- Guess: Purchases food
                restore_answers()
                remove_answer("食物")
            elseif var_0003 == "飲料" then
                utility_tavern_buy_drinks_0862() --- Guess: Purchases drink
                restore_answers()
                remove_answer("飲料")
            elseif var_0003 == "Phearcy" then
                if var_0001 == 7 then
                    var_0003 = "這裡"
                else
                    var_0003 = "在友善惡棍酒館"
                end
                add_dialogue("「他是老闆兼酒保。每晚九點他都會去參加友誼會的聚會，所以我得替他供應餐點與飲品—— " .. var_0003 .. ".\"")
                var_0002 = true
                remove_answer("Phearcy")
                add_answer("友誼會")
            elseif var_0003 == "Moonglow" then
                add_dialogue("「這是個非常宜人的城鎮， " .. var_0000 .. "。這裡有形形色色的人，真希望我能多認識他們一些。」")
                add_dialogue("「如果你對他們有什麼疑問，我強烈建議你去跟 Phearcy 談談。」")
                if not var_0002 then
                    add_answer("Phearcy")
                end
                remove_answer("Moonglow")
            elseif var_0003 == "友誼會" then
                add_dialogue("「我對這個組織所知不多。每晚九點他們似乎都會召集全體成員開會。如果我沒記錯的話，那個分會的領袖還會發表演說——我想他們稱之為佈道。」")
                add_dialogue("「如果你對友誼會還有疑問，鎮上還有另一位成員可以問。」")
                add_answer({"領袖", "另一位成員"})
                remove_answer("友誼會")
            elseif var_0003 == "另一位成員" then
                add_dialogue("「我記得他叫 Tolemac。據我聽說他是個農夫。Phearcy 知道的應該比我多，或者你也可以去問問他們的書記。」")
                add_answer("書記")
                remove_answer("另一位成員")
            elseif var_0003 == "書記" then
                add_dialogue("「我知道那是位女士，但我不清楚她的名字。」")
                remove_answer("書記")
            elseif var_0003 == "領袖" then
                add_dialogue("「他叫 Rankin。我想他來這裡應該還沒多久。」")
                remove_answer("領袖")
            elseif var_0003 == "裁縫" then
                if var_0001 == 3 or var_0001 == 4 or var_0001 == 5 or var_0001 == 6 then
                    add_dialogue("「是的，我很喜歡縫製衣物。你有興趣看看或買些我的作品嗎？」")
                    var_0004 = select_option()
                    if var_0004 then
                        utility_shop_0860() --- Guess: Purchases clothing
                    else
                        add_dialogue("她臉上滿是震驚之色。")
                        add_dialogue("「好吧，」她慍怒地哼了一聲。")
                    end
                else
                    add_dialogue("「是的， " .. var_0000 .. "。這既是我的職業，也是我的熱情所在。我熱愛縫製衣物。要是你在我店鋪營業時過來，我可以給你看許多精緻的衣裳。」")
                end
                remove_answer("裁縫")
            elseif var_0003 == "告辭" then
                break
            end
        end
        add_dialogue("「一路順風， " .. var_0000 .. ".\"")
        abort()
    elseif eventid == 0 then
        utility_npc_random_bark_1070(118) --- Guess: Triggers a game event
    end
end