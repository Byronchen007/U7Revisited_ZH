--- Best guess: Handles dialogue with Henry, a heartbroken peddler in New Magincia, discussing his lost locket meant for Constance, his childhood friend Katrina, and three strangers who may have taken it.
function npc_henry_0132(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    start_conversation()
    if eventid == 1 then
        switch_talk_to(132)
        var_0000 = get_lord_or_lady()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(384) then
            add_answer("陌生人")
        end
        if get_flag(383) and not get_flag(461) then
            add_answer("找到了")
        end
        if not get_flag(397) then
            add_dialogue("你看到一位衣衫略顯邋遢的年輕男子，顯然正飽受心碎之苦。")
            set_flag(397, true)
        else
            add_dialogue("Henry 向你問候。「很高興能再次與你交談， " .. var_0000 .. "!\"")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「我名叫 Henry， " .. var_0000 .. ".\"")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                if not get_flag(381) or get_flag(461) then
                    add_dialogue("「職業？！心都碎了，誰還做得下去工作啊？！」")
                    add_answer("心碎")
                else
                    add_dialogue("「雖然大家只叫我小販，但我這裡有著全 New Magincia 最齊全的商品。」")
                    add_answer("New Magincia")
                end
            elseif var_0001 == "New Magincia" then
                add_dialogue("「我這輩子都住在這裡，從未去過別的地方。這基本上是個非常美好的所在，人們至今仍恪守著古老的傳統與美德。外面的世界或許以為我們被時代拋在了後頭，但真正遺失初衷的其實是他們。」")
                remove_answer("New Magincia")
            elseif var_0001 == "心碎" then
                add_dialogue("「我被我深愛的女人拒絕了。」")
                add_answer("女人")
                remove_answer("心碎")
            elseif var_0001 == "女人" then
                add_dialogue("他的雙眼頓時亮了起來。「她名叫 Constance，是世上最美麗的女子，我們曾經一度相愛。」他的臉色隨即黯淡下來，深深嘆了口氣。「但那是在我犯下一個可怕的錯誤之前……」")
                add_answer({"錯誤", "Constance"})
                remove_answer("女人")
            elseif var_0001 == "Constance" then
                add_dialogue("「她是鎮上的挑水女，每天從謙卑之井挑水送到鎮上家家戶戶。」")
                remove_answer("Constance")
            elseif var_0001 == "錯誤" then
                add_dialogue("「我曾許諾要送給她一枚非常古老且珍貴的墜飾盒，作為我愛意的信物。那枚墜飾盒是我青梅竹馬的好友 Katrina 送給我的。」")
                remove_answer("錯誤")
                add_answer({"Katrina", "墜飾盒"})
            elseif var_0001 == "墜飾盒" then
                add_dialogue("「還沒來得及送給她，我就把墜飾盒弄丟了。我找遍了每個角落卻始終找不到。現在 Constance 以為我是個負心漢，就此離我而去了。」")
                remove_answer("墜飾盒")
                add_answer("弄丟了")
            elseif var_0001 == "Katrina" then
                add_dialogue("「Katrina 是 New Magincia 這裡的牧羊女，從我年少時起便一直是我的好友。」")
                var_0002 = npc_id_in_party(9) --- Guess: Checks player status
                if var_0002 then
                    second_speaker(9, 0, "「我們曾有過許多美好的回憶，不是嗎，Henry？」")
                    add_dialogue("「喔，那是自然！只不過你不願成為我的心上人，所以我們很久以前就認命當『普通朋友』了，不也是如此嗎？」")
                    second_speaker(9, 0, "「你說了算，親愛的 Henry。」")
                end
                remove_answer("Katrina")
            elseif var_0001 == "弄丟了" then
                add_dialogue("「昨天我和那三個陌生人說過話後，隨即就發現墜飾盒不見了。你願意幫我找回來嗎？」")
                var_0003 = select_option()
                if var_0003 then
                    add_dialogue("「喔，謝謝你， " .. var_0000 .. "！若不是有你相助，我真不知該如何是好。」")
                    set_flag(381, true)
                else
                    add_dialogue("「喔，好吧……我知道你忙於自己的冒險重任。還是謝謝你願意聽我傾訴， " .. var_0000 .. ".\"")
                end
                remove_answer("弄丟了")
            elseif var_0001 == "陌生人" then
                add_dialogue("「New Magincia 還有另外三個陌生人，他們比你早幾天來到這裡。他們的船沉了，九死一生才漂流到此地。」")
                remove_answer("陌生人")
                set_flag(384, true)
            elseif var_0001 == "找到了" then
                add_dialogue("「你找到墜飾盒了！」")
                var_0004 = remove_party_items(true, 2, 359, 955, 1) --- Guess: Deducts item and adds item
                if var_0004 then
                    utility_set_party_quest_prop8_1041(50) --- Guess: Submits item or advances quest
                    add_dialogue("你將墜飾盒交給 Henry。「現在我終於能把它送給 Constance，信守對她的諾言了！我真是感激不盡，聖者！」")
                    set_flag(461, true)
                    var_0004 = npc_id_in_party(9) --- Guess: Checks player status
                    if var_0004 then
                        second_speaker(9, 0, "「看到這件事能如你所願圓滿落幕，我真為你高興，親愛的 Henry。」")
                        add_dialogue("「謝謝妳，Katrina。」")
                    end
                else
                    add_dialogue("見你遲遲沒有把東西交給他，他神情顯得十分焦急。「它在哪裡？！我需要它才能向我心愛的女人證明自己的心意！」")
                end
                remove_answer("找到了")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「祝你旅途平安，一切順遂。」")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(132) --- Guess: Triggers a game event
    end
end