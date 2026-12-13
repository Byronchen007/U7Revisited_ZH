--- Best guess: Handles dialogue with Nystul, the mage in Britain, discussing his faltering magic, Lord British, and spell/reagent sales, with signs of mental decline.
function npc_nystul_0024(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 0 then
        abort()
    end
    switch_talk_to(24)
    add_answer({"告辭", "職業", "姓名"})
    if not get_flag(153) then
        add_dialogue("你看見你的老友 Nystul，如今已是個穿著法師長袍、老邁衰弱的老人。他似乎陷入遙遠的沉思中。")
        set_flag(153, true)
    else
        if not get_flag(3) then
            add_dialogue("「我認識你嗎？」Nystul 問道。")
        else
            add_dialogue("「有什麼事嗎，聖者？」Nystul 問道。")
        end
    end
    while true do
        coroutine.yield()
        var_0000 = get_answer()
        if var_0000 == "姓名" then
            if not get_flag(3) then
                add_dialogue("法師困惑了片刻。「我的名字是 Nystul？對，就是這個！」")
            else
                add_dialogue("「哎呀，就是 Nystul 啊！」")
            end
            remove_answer("姓名")
        elseif var_0000 == "職業" then
            if not get_flag(3) then
                add_dialogue("「嗯，我以前常施展不少魔法，」他帶著歉意說道。「至少……我『想』我以前是這樣。好像有位名叫不列顛王的人吧，我想是這樣。我為他效力。」")
            else
                add_dialogue("「我是不列顛王的御用法師！」")
            end
            add_answer({"不列顛王", "魔法"})
        elseif var_0000 == "魔法" then
            if not get_flag(3) then
                add_dialogue("「有時魔法靈驗，有時卻不靈。」他揮了揮手，結果魔杖掉了下來。「哎呀！」他喊了一聲，彎腰去撿。")
                var_0000 = npc_id_in_party(2) --- Guess: Checks player status
                if var_0000 then
                    second_speaker(2, 0, "「你確定這個人真的不是弄臣嗎？」")
                    add_dialogue("「總之，就像我剛才說的，嗯，我剛才說到哪了？喔對，魔法。如果你需要的話，我還是可以賣你一些法術或藥材。」")
                end
            else
                add_dialogue("「現在的魔法好多了。我的法術全都能順利施展。謝謝你淨化了乙太，聖者。有興趣買些法術或藥材嗎？」")
            end
            remove_answer("魔法")
            add_answer({"藥材", "法術"})
        elseif var_0000 == "法術" then
            add_dialogue("「你想買些法術嗎？」")
            var_0001 = select_option()
            if var_0001 then
                utility_shop_0965() --- Guess: Processes spell purchases
            else
                add_dialogue("「喔，那就算了。」")
            end
        elseif var_0000 == "藥材" then
            add_dialogue("「你想買些藥材嗎？」")
            var_0002 = select_option()
            if var_0002 then
                utility_shopreagents_0966() --- Guess: Processes reagent purchases
            else
                add_dialogue("「喔，那就算了。」")
            end
        elseif var_0000 == "不列顛王" then
            if not get_flag(3) then
                add_dialogue("「什麼王？你是說那個偶爾坐在王座上的老頭嗎？」")
            else
                add_dialogue("「他是這片土地有史以來最偉大的統治者，我為能效忠他而自豪。」")
            end
            remove_answer("不列顛王")
        elseif var_0000 == "告辭" then
            break
        end
    end
    if not get_flag(3) then
        add_dialogue("「我們要去哪裡嗎？」")
    else
        add_dialogue("「再見了，聖者。記得很快再來看看我們。」")
    end
end