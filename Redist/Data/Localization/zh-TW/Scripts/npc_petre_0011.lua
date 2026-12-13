--- 管理 Petre 的對話，涵蓋 Trinsic 謀殺案、馬廄與馬車買賣
function npc_petre_0011(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(-11)
        end
        add_dialogue("「告辭了，」男子吸了吸鼻子說道。")
        return
    end

    start_conversation()
    var_0000 = get_lord_or_lady()
    var_0001 = get_party_members()
    var_0002 = is_player_female()
    switch_talk_to(11)
    if not get_flag(20) then
        var_0003 = var_0002 and "女人" or "男人"
        add_dialogue("農夫看著你，彷彿見了鬼似的！「 Iolo ！這個" .. var_0003 .. "憑空冒了出來！救命啊！」")
        return
    end
    if not get_flag(60) then
        add_dialogue("「快去馬廄看看！太可怕了！我會回答你的問題，但請你先去看看馬廄！」")
        return
    end
    if not get_flag(75) then
        var_0004 = ask_yes_no("你看見一位驚魂未定的農夫。「你真的就是聖者嗎？」")
        if var_0004 then
            add_dialogue("Petre 向你鞠躬致意。「" .. var_0000 .. "。」")
            set_flag(75, true)
        else
            add_dialogue("Petre 一臉困惑。「請別拿我尋開心了！」他轉過頭去。")
            set_flag(75, true)
            return
        end
    end
    add_dialogue("「有什麼事嗎，" .. var_0000 .. "？」 Petre 問道。")
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(60) then
        add_answer({"腳印", "謀殺案"})
    end
    if get_flag(63) then
        add_answer({"Spark", "Klog", "友誼會"})
    end
    while true do
        coroutine.yield()
        local answer = get_answer()
        if answer == "姓名" then
            add_dialogue("「我叫做 Petre ，」男子吸著鼻子說道。")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我是負責管理馬廄的看守人。」")
            add_answer("馬廄")
        elseif answer == "馬廄" then
            add_dialogue("「我在這裡工作好多年了。如果你想要的話，我可以賣你一組好馬配馬車。馬匹與馬車就停在鎮北門外不遠處的小棚子裡。」")
            if not get_flag(87) then
                add_dialogue("「不過現在那裡真是嚇死人了！」")
                add_dialogue("他的雙眼因恐懼而睜得老大。")
            else
                add_dialogue("「直到你離開 Trinsic 整整二十四小時後，市長才准我去清理那裡。他說必須保持犯罪現場的完整。不過老實說，那裡面到現在聞起來還是像世界末日一樣臭！」")
            end
            remove_answer("馬廄")
            add_answer("馬車")
        elseif answer == "謀殺案" then
            add_dialogue("「我今天一大早發現了可憐的 Christopher 和 Inamo 。我什麼都沒敢碰，看得我都快吐了！」")
            remove_answer("謀殺案")
            add_answer({"Inamo", "Christopher"})
        elseif answer == "Christopher" then
            add_dialogue("「他是個好人，常幫我的馬釘蹄鐵。」")
            remove_answer("Christopher")
        elseif answer == "Inamo" then
            add_dialogue("「他領著微薄的工錢，在馬廄和酒館裡打雜。我讓他睡在後面那間小房間裡。他一定是在錯的時間待在了錯的地方。」")
            remove_answer("Inamo")
        elseif answer == "馬車" then
            var_0005 = ask_yes_no("「馬匹加上馬車一套售價 60 枚金幣，你要購買產權狀嗎？」")
            if var_0005 then
                var_0006 = count_objects(59, 359, 644, 357)
                if var_0006 >= 60 then
                    var_0007 = add_party_items(false, 359, 28, 797, 1)
                    if var_0007 then
                        add_dialogue("「太好了。做點正經生意正好能讓我暫時忘掉馬廄裡那可怕的一幕。」")
                        var_0008 = remove_party_items(60, 644, -359, -359)
                    else
                        add_dialogue("「哎呀，你的雙手拿滿了東西，拿不下產權狀！」")
                    end
                else
                    add_dialogue("「噢，你身上的金幣不夠買下產權狀呢。」")
                end
            else
                add_dialogue("「那就改天再說吧。」")
            end
            remove_answer("馬車")
        elseif answer == "腳印" then
            add_dialogue("「那些腳印一路通往後門外，對吧？那一定是兇手留下的足跡！」")
            add_dialogue("他的眼睛又睜大了一些。")
            add_dialogue("「或者是……好幾個兇手！」")
            remove_answer("腳印")
        elseif answer == "友誼會" then
            add_dialogue("「我是不打算加入他們啦，不過他們看起來人還不錯。」")
            remove_answer("友誼會")
        elseif answer == "Klog" then
            add_dialogue("「我對那個人不太熟，跟他沒什麼往來。」")
            remove_answer("Klog")
        elseif answer == "Spark" then
            if -2 == var_0001 then
                add_dialogue("「那是 Christopher 的兒子，是個不錯的孩子。」")
            else
                add_dialogue("Petre 揉了揉男孩的頭髮。")
                add_dialogue("「這就是 Christopher 的兒子 Spark 。只要他別老是從誠實的店主那裡順手牽羊，其實是個挺乖的小伙子。」")
            end
            remove_answer("Spark")
        elseif answer == "告辭" then
            clear_answers()
            break
        end
    end
    return
end
