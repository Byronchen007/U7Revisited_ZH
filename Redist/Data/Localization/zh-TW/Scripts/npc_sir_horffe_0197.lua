--- Best guess: Manages Sir Horffe's dialogue in Serpent's Hold, a gargoyle captain revealing he was wounded trying to stop the statue vandal.
function npc_sir_horffe_0197(eventid, objectref)
    local var_0000, var_0001, var_0002

    if eventid == 1 then
        switch_talk_to(197)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if get_flag(606) and not get_flag(613) then
            add_answer("雕像")
        end
        if get_flag(630) and not get_flag(609) then
            add_answer("Pendaran 所為")
        end
        if not get_flag(622) then
            var_0000 = get_distance(-195, -197)
            if var_0000 < 11 then
                if not get_flag(620) then
                    var_0001 = " 正挺胸立正於 John-Paul 爵士身後。"
                else
                    var_0001 = " 正挺胸立正於另一名騎士身後。"
                end
            else
                var_0001 = "."
            end
            add_dialogue("你看到一名神情極為肅穆的石像鬼" .. var_0001)
            var_0002 = npc_id_in_party(195)
            set_flag(622, true)
        else
            add_dialogue("「欲問有何效勞之處。」他雙眼微微瞇起。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名為 Horffe。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「擔任衛隊隊長。職在效忠並守護 Serpent's Hold 之民。」")
                add_answer({"Serpent's Hold", "隊長"})
            elseif answer == "隊長" then
                add_dialogue("「奉命護衛 Serpent's Hold 的居民，並維繫諸位騎士的軍紀秩序。」")
                remove_answer("隊長")
                add_answer({"騎士", "居民"})
            elseif answer == "居民" or answer == "Serpent's Hold" then
                add_dialogue("「建議閣下前去請教 Hallowed Dock 酒館的店主 Denton 爵士。彼對要塞與居民之熟稔，遠勝於吾。」")
                remove_answer({"Serpent's Hold", "居民"})
            elseif answer == "Pendaran 所為" then
                add_dialogue("「感謝閣下告知此事。得悉襲擊吾輩者之身分，甚感欣慰。」")
                remove_answer("Pendaran 所為")
            elseif answer == "騎士" then
                add_dialogue("「謹告閣下，要塞高牆之內駐有諸多精銳戰士。無須畏懼盜匪或猛獸來襲。」")
                remove_answer("騎士")
            elseif answer == "雕像" then
                add_dialogue("「對此毫不知情！」")
                if get_flag(607) then
                    add_answer("碎片上的血跡")
                end
                remove_answer("雕像")
            elseif answer == "碎片上的血跡" then
                add_dialogue("他原本冷峻的神態緩和了下來。")
                add_dialogue("「實乃吾之鮮血。」他嘆了口氣。「但毀損雕像者絕非吾也！乃是在試圖阻止那名破壞者時負傷所致。」")
                add_answer("破壞者")
                remove_answer("碎片上的血跡")
                set_flag(613, true)
            elseif answer == "破壞者" then
                add_dialogue("他低頭看著自己的雙腳。")
                add_dialogue("「不知彼為何人。當時夜色甚暗。懇請閣下切勿告知 Richter 爵士。」")
                remove_answer("破壞者")
                add_answer({"Richter 爵士", "夜色"})
            elseif answer == "夜色" then
                add_dialogue("「當時視線極為昏暗，然吾確信當時正與一名全副武裝的騎士纏鬥。」")
                remove_answer("夜色")
            elseif answer == "Richter 爵士" then
                add_dialogue("「深知彼絕不肯相信公然違抗友誼會之人。」")
                remove_answer("Richter 爵士")
                add_answer("友誼會")
            elseif answer == "友誼會" then
                add_dialogue("「對此所知甚少。對此亦無甚好感。」")
                remove_answer("友誼會")
            elseif answer == "告辭" then
                add_dialogue("「謹此告辭。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(197)
    end
    return
end