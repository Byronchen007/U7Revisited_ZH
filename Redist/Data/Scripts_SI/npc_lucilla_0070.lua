--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=70, Lucilla)
function npc_lucilla_0070(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(70)
        start_conversation()
        add_dialogue("「噢，親愛的！我們去我的臥室見吧…」")
        add_dialogue("「原諒我的大膽，但我必須說你的身材真好，大人！想必你已經用你武器強而有力的刺擊克服了許多敵人…」")
        add_dialogue("「親愛的，我能為你做什麼嗎？」")
        add_answer({"叛徒", "棕色瓶子", "姓名", "職業", "買賣", "斬劍酒館", "曾祖父", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "叛徒" then
                add_dialogue("「這一切都太令人困惑了。 Brendann 大人確信一定有叛徒，而且野狼軍團都在背後支持他。」")
                add_dialogue("「然而我也聽說絕對沒有叛徒，我們不該陷入歇斯底里…」")
                add_dialogue("「嗯…其實沒有特定的人。我只是在閒聊中聽到的。在酒館裡，什麼都聽得到。」")
                remove_answer("叛徒")
            elseif answer == "棕色瓶子" then
                add_dialogue("「這是一個非常髒的瓶子。你是在樹林裡找到的嗎？」")
                add_dialogue("「啊！這是 Simon 的麥酒瓶之一。我專門為他訂的，因為只有他受得了那種味道。」")
                add_dialogue("「布恩麥酒( Fawnish ale )——呸！一種難喝的酒。」")
                add_dialogue("「如果你能把瓶子帶給我，我肯定能認出來。我們酒館供應全鎮的麥酒和烈酒。」")
                remove_answer("棕色瓶子")
            elseif answer == "姓名" then
                add_dialogue("「我的名字是 Lucilla 。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我經營斬劍酒館( Slashing Sword )，蒙利多城最好的酒館。你也許覺得煮飯不是什麼騎士的活動，但我向你保證，餵飽這個鎮上的戰士確實是一項勇氣的考驗( Quest of Courage )！」")
                add_dialogue("「如果你想吃點或喝點什麼，只要說一聲，")
                add_dialogue("「有空請來酒館坐坐。」")
                add_dialogue("「我很樂意跟你多聊聊，但我不跟陌生人說話。我的標準很高，而你不是蒙利多城的騎士。」")
                remove_answer("職業")
            elseif answer == "買賣" then
                add_dialogue("「你想要點什麼，」")
                add_dialogue("「如果你在我們營業的時候回來，也許我能為你提供食物或飲料…」")
                remove_answer("買賣")
            elseif answer == "斬劍酒館" then
                add_dialogue("「這間酒館是代代相傳的祖業，最早是由我曾祖父創立的。雖然這裡是享用佳餚的好地方，但鎮上大半的男人上門，其實都是為了向我獻殷勤呢！」")
                add_dialogue("「我很享受所有的關注…」")
                remove_answer("斬劍酒館")
            elseif answer == "曾祖父" then
                add_dialogue("「他不僅是酒館的創始人，還是蒙利多城的冠軍騎士！他戴著蒙利多頭盔( Helm of Monitor )好幾年，直到在競技場上被擊敗。」")
                remove_answer("曾祖父")
            else
                break
            end
        end
        end_conversation()
    end
end
