--- Best guess: Manages Inforlem's dialogue in Terfin, a gargoyle trainer and weapon seller, discussing local conflicts and residents.
function npc_inforlem_0181(eventid, objectref)
    local var_0000, var_0001

    if eventid == 1 then
        switch_talk_to(181)
        var_0000 = false
        var_0001 = get_schedule_time() -- part of the day (0-7)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(582) then
            add_dialogue("這名石像鬼臉上帶著和善的神情。")
            set_flag(582, true)
        else
            add_dialogue("「欣見你再度歸來，人類。」Inforlem 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「吾名為 Inforlem。」")
                remove_answer("姓名")
                add_answer("Inforlem")
            elseif answer == "Inforlem" then
                add_dialogue("「意指『使之強大者』。」")
                remove_answer("Inforlem")
            elseif answer == "職業" then
                add_dialogue("「在 Terfin 訓練眾人變得強壯有力。亦兼售些許武器。」")
                add_answer({"買賣", "Terfin", "他人", "訓練"})
                if get_flag(580) and not var_0000 then
                    add_answer("衝突")
                end
            elseif answer == "買賣" then
                if var_0001 == 3 or var_0001 == 4 or var_0001 == 5 then
                    utility_shopweapons_0924()
                else
                    add_dialogue("「僅於營業時間販售。請於該時段再來找我。」")
                end
            elseif answer == "訓練" then
                if var_0001 == 3 or var_0001 == 4 or var_0001 == 5 then
                    add_dialogue("「欲精進為戰士，抑或法師？」")
                    add_answer({"法師", "戰士"})
                else
                    add_dialogue("「僅於訓練時段授課。請於該時段再來找我。」")
                end
            elseif answer == "戰士" then
                add_dialogue("「每次訓練收費 50 枚金幣。可否接受？」")
                if ask_yes_no() then
                    utility_gargoyle_combat_training_0923(50, 4, 1, 0)
                else
                    add_dialogue("「深感抱歉，但吾必須收取此數額！」")
                end
            elseif answer == "法師" then
                add_dialogue("「每次訓練收費 50 枚金幣。是否妥當？」")
                if ask_yes_no() then
                    utility_gargoyle_magic_training_0922(50, 2, 6)
                else
                    add_dialogue("「深感抱歉，但吾必須收取此數額！」")
                end
            elseif answer == "衝突" then
                add_dialogue("「知曉祭壇與友誼會之間的衝突，卻無從得知詳情。建議你去見 Quan，此地的友誼會領袖，向他詢問。」")
                var_0000 = true
                set_flag(572, true)
                remove_answer("衝突")
            elseif answer == "Terfin" then
                add_dialogue("「見此地確有紛擾，卻不知其緣由與解決之道。」")
                remove_answer("Terfin")
            elseif answer == "他人" then
                add_dialogue("「告訴你，Forbrak 對 Terfin 及其居民所知甚詳，而且，」他說道，「對那些衝突亦然。」")
                remove_answer("他人")
                add_answer("Forbrak")
                if not var_0000 then
                    add_answer("衝突")
                end
            elseif answer == "Forbrak" then
                add_dialogue("「乃酒館掌櫃。」")
                remove_answer("Forbrak")
            elseif answer == "告辭" then
                add_dialogue("「期待與你再會，人類。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(181)
    end
    return
end