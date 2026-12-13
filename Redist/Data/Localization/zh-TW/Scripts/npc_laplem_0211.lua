--- Best guess: Manages Lap-Lem's dialogue in Vesper, a gargoyle miner facing racial tensions and seeking the return of a stolen amulet.
function npc_laplem_0211(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(211)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(656) then
            add_dialogue("這名石像鬼微笑著向你致意。")
            set_flag(656, true)
        else
            add_dialogue("「很高興再次見到你，人類。」 Lap-Lem 微笑道。")
        end
        var_0000 = utility_party_has_items_1073(3, 359, 955, 1, 357)
        if get_flag(641) or var_0000 then
            if not get_flag(735) then
                add_answer("歸還護身符")
            end
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「吾乃汝所知之 Lap-Lem 。」")
                add_answer("Lap-Lem")
                remove_answer("姓名")
                if get_flag(640) and not get_flag(735) then
                    add_answer("Blorn")
                end
            elseif answer == "Lap-Lem" then
                add_dialogue("「意為『磐石之人』。」")
                remove_answer("Lap-Lem")
            elseif answer == "職業" then
                add_dialogue("「吾為礦工，亦是如今城鎮中唯一屬於吾族的礦工。」")
                add_answer({"城鎮", "種族", "唯一的礦工"})
            elseif answer == "種族" then
                add_dialogue("「據吾所知，其他礦坑尚有許多石像鬼在工作，但如今 Vesper 礦坑裡只有人類了。」")
                remove_answer("種族")
            elseif answer == "城鎮" then
                add_dialogue("「此地名為 Vesper 。除 Britain 部分區域外，此處是唯一石像鬼與人類混居之地。實不相瞞，這裡的衝突更為頻繁。」他嘆了口氣。")
                add_dialogue("「吾常思索，或許 Terfin 才是安身立命的更佳選擇。」")
                remove_answer("城鎮")
                add_answer({"Terfin", "衝突"})
            elseif answer == "衝突" then
                add_dialogue("「眼見人類對吾等敵意日深，可悲的是，許多石像鬼亦開始心生怨懟。但願局勢永不演變為流血暴力。」")
                remove_answer("衝突")
            elseif answer == "Terfin" then
                add_dialogue("「乃石像鬼之故土家園。建於兩百年前，彼時法典被置入虛空，石像鬼無家可歸。雖未設禁令，然並無人類居住於此。」")
                remove_answer("Terfin")
            elseif answer == "唯一的礦工" then
                add_dialogue("「實不相瞞，原本尚有另一名同胞—— Anmanivas 。他因種族仇恨而離去，如今終日與兄弟 Foranamo 坐在酒館裡。吾為 Anmanivas 與其兄弟感到難過，但吾仍須保有這份工作。」他聳了聳肩。")
                add_dialogue("「只得忍受這份仇恨。」")
                remove_answer("唯一的礦工")
            elseif answer == "Blorn" then
                add_dialogue("「你知曉那起事端？」")
                var_0001 = ask_yes_no()
                if not var_0001 then
                    add_dialogue("「吾對出手襲擊深感懊悔，但實乃為守護私產所迫。」他低下頭，顯得頗為愧疚。")
                else
                    add_dialogue("「吾心懷慚愧，只盼那名人類能將吾之失物歸還。」")
                end
                add_answer("失物")
                remove_answer("Blorn")
            elseif answer == "失物" then
                add_dialogue("「吾曾擁有一枚極具紀念意義的護身符，卻遭那名人類竊走。」他低頭望著自己的雙腳。「吾想討回它。」")
                remove_answer("失物")
                set_flag(642, true)
            elseif answer == "歸還護身符" then
                add_dialogue("「已帶回護身符了嗎？」")
                var_0002 = remove_party_items(false, 3, 359, 955, 1)
                if var_0002 then
                    utility_set_party_quest_prop8_1041(50)
                    add_dialogue("當你將那件飾物還給他時，他露出了燦爛的笑容。")
                    add_dialogue("「感謝你，人類！你實乃你們種族的楷模！」")
                    set_flag(735, true)
                else
                    add_dialogue("「喔。你身上並未帶著護身符。」他隨即打起精神笑了笑。「請稍後帶著護身符回來吧！」")
                end
                remove_answer("歸還護身符")
            elseif answer == "告辭" then
                add_dialogue("「期盼不久後能再與你相見。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(211)
    end
    return
end