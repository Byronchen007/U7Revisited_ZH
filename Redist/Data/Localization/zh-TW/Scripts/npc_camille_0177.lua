--- Best guess: Manages Camille's dialogue in Paws, a widowed farmer defending her son Tobias against theft accusations and selling carrots.
function npc_camille_0177(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008, var_0009

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_CAMILLE)
        var_0000 = get_lord_or_lady()
        if get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) and not get_flag(FLAG_CAMILLE_BEGGED_CLEAR_TOBIAS) then
            add_dialogue("「聖者！我兒子 Tobias 被人冤枉了！他才不是小偷！我簡直不敢相信他身上會被搜出一瓶毒液，我深信那一定是有人栽贓的！拜託——我求求你！請洗清我兒子的清白，他什麼錯事也沒做！」")
            add_dialogue("「我知道我兒子 Tobias 從小沒有父親陪伴，吃了很多苦。我已經盡力獨自將他拉拔長大，但這座農莊需要做太多農活，我只怕沒能抽出足夠的時間照顧他。不過我心裡非常清楚，我兒子絕不是小偷。」")
            add_dialogue("「或許你可以再去跟 Morfin 談談。他可能曾注意到村裡其他人有使用過這種邪惡毒物的跡象。」")
            set_schedule_type(NPC_CAMILLE, 11)
            set_flag(FLAG_CAMILLE_BEGGED_CLEAR_TOBIAS, true)
            return
        end
        add_answer({"告辭", "職業", "姓名"})
        -- usecode: thief if already heard of theft (530)
        if get_flag(FLAG_STOLEN_VENOM) then
            add_answer("小偷")
        end
        -- usecode: Feridwyn topic after he framed Tobias (531)
        if get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) then
            add_answer("Feridwyn")
        end
        -- usecode: cleared after case solved (536)
        if get_flag(FLAG_VENOM_CASE_SOLVED) then
            add_answer("Tobias 洗清冤屈")
            remove_answer({"小偷", "Feridwyn"})
        end
        if not get_flag(FLAG_MET_CAMILLE) then
            add_dialogue("你看到一位農家婦人。她搓揉著自己沾滿泥土與辛勞紋路的雙手。")
            add_dialogue("「我的夢想成真了。閣下就是聖者吧？我一眼就認出你了！」")
            set_flag(FLAG_MET_CAMILLE, true)
            utility_paws_check_frame_ready()
        else
            add_dialogue("「你好嗎， " .. var_0000 .. "？」Camille 問道。")
        end
        while true do
            coroutine.yield()
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我叫 Camille，聖者。能見到閣下真是莫大的榮幸。」")
                set_flag(FLAG_MET_CAMILLE, true)
                utility_paws_check_frame_ready()
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我和我兒子 Tobias 在 Paws 這裡經營一座小農莊。我是一位寡婦。」")
                add_answer({"Tobias", "Paws"})
                if not get_flag(FLAG_CAMILLE_GAVE_WHEAT) then
                    add_answer("農莊")
                end
            elseif answer == "農莊" then
                add_dialogue("「我種了幾種作物，主要是胡蘿蔔和小麥。」")
                add_answer({"小麥", "胡蘿蔔"})
                remove_answer("農莊")
            elseif answer == "胡蘿蔔" then
                add_dialogue("「我覺得自己種的胡蘿蔔特別美味。想買一些嗎？三根只要一枚金幣而已。」")
                var_0001 = ask_yes_no()
                if var_0001 then
                    add_dialogue("「想要買多少？」")
                    var_0002 = input_numeric_value(3, 3, 30, 3)
                    var_0003 = var_0002 / 3
                    var_0004 = remove_party_items(true, 359, 644, 359, var_0003)
                    if var_0004 then
                        var_0005 = add_party_items(true, 18, 359, 377, var_0002)
                        if var_0005 then
                            add_dialogue("「相信你一定會喜歡。」")
                        else
                            add_dialogue("「你得先減輕點隨身負重，我才能把這些美味的胡蘿蔔交給你。」")
                            var_0006 = add_party_items(true, 359, 359, 644, var_0003)
                        end
                    else
                        add_dialogue("「很抱歉，聖者。」她遺憾地搖了搖頭。「你身上的金幣不夠品嚐這些胡蘿蔔呢。」")
                        add_dialogue("她凝視了你一會兒，顯然陷入了思索。隨後壓低聲音說道：")
                        add_dialogue("「拿去吧，聖者，吃一根吧。」")
                        var_0007 = add_party_items(true, 18, 359, 377, 1)
                        if var_0007 then
                            add_dialogue("她溫柔地笑著，遞給你一根胡蘿蔔。")
                        else
                            add_dialogue("「你拿了太多東西了……」她看起來真的非常失望。")
                        end
                    end
                else
                    add_dialogue("「既然你這麼決定，聖者，不過它們真的非常好吃喔！」")
                end
                remove_answer("胡蘿蔔")
            elseif answer == "小麥" then
                add_dialogue("「這倒讓我想起來了。這個包裹今天得送到磨坊去。如果你能替我送過去，Thurston 會付給你報酬的。你願意嗎？」")
                var_0008 = ask_yes_no()
                if var_0008 then
                    var_0009 = add_party_items(true, 359, 359, 677, 1)
                    if var_0009 then
                        add_dialogue("「請務必把這交給磨坊主 Thurston，他會酬謝你的辛勞。」")
                        set_flag(FLAG_CAMILLE_GAVE_WHEAT, true)
                    else
                        add_dialogue("「你身上帶太多東西了！先去放下一些東西，再來拿吧。」")
                    end
                else
                    add_dialogue("「我明白聖者正忙於你的使命。」")
                end
                remove_answer("小麥")
            elseif answer == "Paws" then
                add_dialogue("「在 Paws 討生活並不容易。這是個窮人聚集的小鎮，充斥著貧困帶來的種種弊病。至少友誼會還給了我們些許救濟。」")
                add_answer({"友誼會", "弊病"})
                remove_answer("Paws")
            elseif answer == "Tobias" then
                if get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) then
                    add_dialogue("「我了解我兒子。我知道他成長得並不快樂，但我不相信他會去偷東西。」")
                end
                add_dialogue("「他本性是個好孩子，做事勤勞，只是很想念他的父親。」")
                remove_answer("Tobias")
            elseif answer == "友誼會" then
                add_dialogue("「我不確定自己是否信任友誼會。它毫無疑問在世上做過不少善事，所以應該不至於全是壞人……或者至少，裡頭的人不全都是壞人吧。」")
                remove_answer("友誼會")
            elseif answer == "弊病" then
                add_dialogue("「最近，我們鎮上一直飽受竊賊的騷擾。」")
                add_answer("小偷")
                remove_answer("弊病")
            elseif answer == "小偷" then
                if not get_flag(FLAG_FERIDWYN_ACCUSED_TOBIAS) then
                    add_dialogue("「經營屠宰場的商人 Morfin 失竊了一些銀蛇毒液。」")
                    set_flag(FLAG_STOLEN_VENOM, true)
                else
                    add_dialogue("「我不管 Feridwyn 怎麼說！我兒子絕對不是小偷！」")
                end
                remove_answer("小偷")
            elseif answer == "Feridwyn" then
                add_dialogue("「那個 Feridwyn 知道我不信任友誼會，因此把我視為他的眼中釘。我不曉得他為什麼要拿我兒子開刀來對付我，但絕不能讓他得逞。」")
                remove_answer("Feridwyn")
            elseif answer == "Tobias 洗清冤屈" then
                add_dialogue("你告訴 Camille 你如何查出真正的竊賊其實是 Garritt，而她的兒子 Tobias 已經洗清了嫌疑。「我要感謝你找出了鎮上的小偷，並洗刷了我兒子的冤屈。看到聖者再次回到我們身邊，而且還如此關心不列顛尼亞的子民，願意幫忙解決我們 Paws 當地的小麻煩，真的讓我感到無比欣慰。聖者，我再次向你致謝。」")
                remove_answer("Tobias 洗清冤屈")
            elseif answer == "告辭" then
                add_dialogue("「祝你旅途平安，聖者。」")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_CAMILLE)
    end
end
