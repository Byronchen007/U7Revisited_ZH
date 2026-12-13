--- Best guess: Manages Ansikart's dialogue in Vesper, a gargoyle tavern keeper serving food and drink, aware of local gargoyle tensions.
function npc_ansikart_0215(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005

    if eventid == 1 then
        switch_talk_to(215)
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(660) then
            add_dialogue("這名有翼石像鬼散發著十分沉靜的氣息。他一看到你，臉上便浮現認出故人的微笑。「致上問候，聖者。」")
            set_flag(660, true)
        else
            add_dialogue("「請問有何需要協助之處？」")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名為 Ansikart。」")
                add_answer("Ansikart")
                remove_answer("姓名")
            elseif answer == "Ansikart" then
                add_dialogue("「意指『解渴大師』。」")
                remove_answer("Ansikart")
            elseif answer == "職業" then
                add_dialogue("「為眾人提供飲食與酒水。」")
                add_answer({"眾人", "買賣"})
            elseif answer == "買賣" then
                var_0000 = get_schedule_type(get_npc_name(215))
                if var_0000 == 7 then
                    utility_food_drink_purchase_0833()
                else
                    add_dialogue("「深感抱歉，請於本店營業時再行前來。」")
                end
            elseif answer == "眾人" then
                var_0001 = ask_yes_no()
                if var_0001 then
                    add_dialogue("「也許想打聽補給商或賢者的消息？」")
                    add_answer({"補給商", "賢者"})
                else
                    add_dialogue("「特此警告，許多同胞因遭受苛待而心懷怨恨。請務必小心。」")
                end
                add_answer("Vesper")
                remove_answer("眾人")
            elseif answer == "Vesper" then
                add_dialogue("「是座充滿仇恨的城鎮——人類憎恨我們，而許多同胞也憎恨他們，尤其是 Anmanivas 和 Foranamo。此非好事。」他顯得有些哀傷。")
                add_answer({"Foranamo", "Anmanivas"})
                remove_answer("Vesper")
            elseif answer == "賢者" then
                add_dialogue("「名為 Wis-Sur。」")
                if get_flag(3) then
                    add_dialogue("「曾擁有過人的才智。如今卻變得多疑且離群索居。為 Wis-Sur 感到惋惜。」")
                else
                    add_dialogue("「擁有過人的才智，博學多聞。」")
                end
                remove_answer("賢者")
            elseif answer == "補給商" then
                add_dialogue("「乃是 Aurvidlem。近來變得鬱鬱寡歡，卻不知緣由。」")
                remove_answer("補給商")
            elseif answer == "For-Lem" then
                add_dialogue("「是為這座城鎮效力的苦力。」")
                remove_answer("For-Lem")
            elseif answer == "Lap-Lem" then
                add_dialogue("「受僱於此地的礦業公司採礦。是唯一仍在這裡採礦的石像鬼。」他點了點頭。")
                add_dialogue("「極具容忍之心，與 For-Lem 一樣。」")
                add_answer({"For-Lem", "容忍之心"})
                remove_answer("Lap-Lem")
            elseif answer == "容忍之心" then
                add_dialogue("「如今只與人類共事，那些人既憎恨他又貶低他。然而即便如此，仍舊堅持工作。對人類的偏狹極盡寬容。」他點點頭，彷彿在強調自己的看法。")
                remove_answer("容忍之心")
            elseif answer == "Anmanivas" then
                var_0002 = is_dead(get_npc_name(217))
                if var_0002 then
                    var_0003 = "曾被"
                    add_dialogue("「正是你親手在這間酒館裡將他殺害的。不記得了嗎？」")
                    add_dialogue("「雖說是咎由自取，但仍要告知，我為他與他兄弟感到悲痛。」")
                else
                    var_0003 = "被"
                end
                add_dialogue("「曾與 Lap-Lem 一同在礦坑工作，但近日剛離開。」他搖了搖頭。")
                add_dialogue("「痛恨在那裡工作及住在綠洲另一側的人類。性情過於暴躁。因此\" .. var_0003 .. \"禁止進入另一側。」")
                add_answer("Lap-Lem")
                remove_answer("Anmanivas")
            elseif answer == "Foranamo" then
                var_0004 = is_dead(get_npc_name(218))
                var_0005 = var_0004 and "曾被" or "被"
                add_dialogue("「乃 Anmanivas 之兄弟，由同一親長撫養長大。與 Anmanivas 同樣痛恨人類，而且，」他嘆了口氣，「也\" .. var_0005 .. \"禁止造訪人類那一側。」")
                remove_answer("Foranamo")
            elseif answer == "告辭" then
                add_dialogue("「盼望你能為我們族人再次帶來和平，聖者。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(215)
    end
    return
end