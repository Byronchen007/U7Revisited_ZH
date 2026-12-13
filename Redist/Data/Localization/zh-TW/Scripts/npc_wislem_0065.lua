--- Best guess: Handles dialogue with Wislem, a gargoyle advisor to Lord British, discussing gargoyle integration into Britannian society and the murder of Inamo in Trinsic, urging the player to inform Draxinusom.
function npc_wislem_0065(eventid, objectref)
    local var_0000

    start_conversation()
    if eventid == 0 then
        abort()
    elseif eventid == 1 then
        switch_talk_to(65)
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(194) then
            add_dialogue("你看到一隻氣度威嚴、生有雙翼的石像鬼，令人肅然起敬。")
            set_flag(194, true)
        else
            add_dialogue("「謹此再度向閣下致意，」Wislem 說道。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「吾名為 Wislem。」")
                remove_answer("姓名")
                add_answer("Wislem")
            elseif var_0000 == "Wislem" then
                add_dialogue("實乃意指『智者』之詞。")
                remove_answer("Wislem")
            elseif var_0000 == "職業" then
                add_dialogue("「擔任不列顛王之顧問，並代表吾族駐留於 Britain。能躋身歷代國王顧問之列，實乃莫大榮幸。」")
                add_answer("顧問")
            elseif var_0000 == "顧問" then
                add_dialogue("「職責在於確保石像鬼一族之聲音能達於王宮之中。欲獲不列顛尼亞社會接納與融入，實乃一段漫長艱辛之途。」")
                add_answer({"社會", "融入"})
                remove_answer("顧問")
            elseif var_0000 == "融入" then
                add_dialogue("「謹告閣下，自閣下上次造訪後不久，石像鬼一族便定居於東南方名為 Terfin 之島嶼。隨後才漸次遷入本土大陸。」")
                remove_answer("融入")
            elseif var_0000 == "社會" then
                add_dialogue("「多數城鎮皆已接納吾等。然仍有若干城鎮排斥吾族，實令吾輩感到遺憾。幸而吾族之王與領主 Draxinusom 尚在人世，且治政卓著。其心繫並襄助世間每一名在世之石像鬼。」")
                add_answer("Inamo")
                remove_answer("社會")
            elseif var_0000 == "Inamo" then
                add_dialogue("Wislem 靜靜聆聽你講述 Trinsic 發生的謀殺案。「聞此噩耗，深感哀痛。建請閣下前往 Terfin 拜謁 Draxinusom 領主，將 Inamo 一事相告。彼必知曉 Inamo 之親長為何人。務請閣下儘速轉達此訊。」")
                add_dialogue("「閣下可願儘快動身，將 Inamo 之事稟報 Draxinusom？」")
                var_0000 = select_option()
                if var_0000 then
                    add_dialogue("「深知閣下向來信實可靠。」")
                else
                    add_dialogue("「憂慮 Inamo 之親長恐將永遠無從得知真相。」他神色看來甚是悲傷。")
                end
                remove_answer("Inamo")
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("「謹此別過。」")
    end
end