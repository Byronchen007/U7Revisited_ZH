--- Best guess: Handles dialogue with Inwisloklem, a gargoyle on the Great Council, discussing gargoyle heritage, integration efforts, and the Fellowship, with references to Miranda's work on a new law.
function npc_inwisloklem_0071(eventid, objectref)
    start_conversation()
    if eventid == 1 then
        switch_talk_to(71)
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(200) then
            add_dialogue("一隻長著雙翼的石像鬼帶著興趣與顯而易見的智慧望著你。")
            add_dialogue("「歡迎你來到 Britain ，聖者！」")
            set_flag(200, true)
        else
            add_dialogue("「再次向你問候，聖者！」 Inwisloklem 微笑道。")
        end
        while true do
            coroutine.yield()
            var_0000 = get_answer()
            if var_0000 == "姓名" then
                add_dialogue("「吾名為 Inwisloklem 。」")
                remove_answer("姓名")
                add_answer("Inwisloklem")
            elseif var_0000 == "Inwisloklem" then
                add_dialogue("「在你們的語言中，意為『譯者』。」")
                remove_answer("Inwisloklem")
            elseif var_0000 == "職業" then
                add_dialogue("「吾在故鄉確為一名譯者。如今於大議會中效力，侍奉吾等最崇高的統治者不列顛王。能身為議會中唯二的石像鬼之一，實乃莫大榮耀。」")
                add_answer({"大議會", "石像鬼"})
            elseif var_0000 == "石像鬼" then
                add_dialogue("「吾乃倖存的石像鬼之一，保存吾族的傳承便是吾畢生志業。實不相瞞，吾族於許多年以前便遷徙至不列顛尼亞，並定居於名為 Terfin 的島嶼。」")
                add_answer({"Terfin", "倖存"})
                remove_answer("石像鬼")
            elseif var_0000 == "倖存" then
                add_dialogue("「兩百年前的偽先知之戰中，吾族有太多同胞慘遭殺戮。正是你終結了那場戰爭，為吾等兩族帶來和平。」")
                remove_answer("倖存")
            elseif var_0000 == "Terfin" then
                add_dialogue("「那是個孤寂之地，荒涼貧瘠，並非人類口中所謂『舒適的家園』。吾等渴望為不列顛尼亞的石像鬼開創新的生活方式，並消除人類對吾族的仇恨與誤解。吾深知無知滋生偏見，而吾正是致力於扭轉此局之人。」")
                add_answer({"那些人", "生活方式"})
                remove_answer("Terfin")
            elseif var_0000 == "生活方式" then
                add_dialogue("「吾所期盼的，是人類與石像鬼能在不列顛尼亞社會中平起平坐、和平共處的世界。」")
                remove_answer("生活方式")
            elseif var_0000 == "那些人" then
                add_dialogue("「名為友誼會。」")
                add_answer("友誼會")
                remove_answer("那些人")
            elseif var_0000 == "友誼會" then
                add_dialogue("「該組織致力於在此地宣揚善意與信任。吾正考慮近日便加入其中！」")
                remove_answer("友誼會")
            elseif var_0000 == "大議會" then
                add_dialogue("「負責制定國土律法。吾之同僚 Miranda 可向你詳述吾等近況。可惜目前議會多數成員皆不在席。」")
                add_answer({"不在席", "Miranda"})
                remove_answer("大議會")
            elseif var_0000 == "Miranda" then
                add_dialogue("「 Miranda 乃聰慧之女子，心繫全體不列顛尼亞子民之福祉，亦是不列顛王最信賴的謀臣之一。」")
                remove_answer("Miranda")
            elseif var_0000 == "不在席" then
                add_dialogue("「眾人目前皆在休假，僅有 Miranda 與吾留守於此，頒布這項新律法。」")
                add_answer("律法")
                remove_answer("不在席")
            elseif var_0000 == "律法" then
                add_dialogue("「此事你可去請教 Miranda ，她知曉得比吾更為詳盡。」")
                remove_answer("律法")
            elseif var_0000 == "告辭" then
                break
            end
        end
        add_dialogue("「就此道別。」")
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(71) --- Guess: Triggers gargoyle-specific event
    end
end