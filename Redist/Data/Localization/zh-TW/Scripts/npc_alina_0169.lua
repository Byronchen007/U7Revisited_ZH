--- Best guess: Handles dialogue with Alina, a poor mother in the Fellowship shelter in Paws, discussing her husband Weston's imprisonment, her daughter Cassie, and pressure to join the Fellowship.
function npc_alina_0169(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_ALINA)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(FLAG_MET_ALINA) then
            add_dialogue("你看到一位樸實的農婦，臉上滿是哀愁。")
            set_flag(FLAG_MET_ALINA, true)
        else
            add_dialogue("「日安， " .. var_0000 .. "，」Alina 說道。")
        end
        while true do
            coroutine.yield()
            var_0002 = get_answer()
            if var_0002 == "姓名" then
                add_dialogue("「我叫 Alina。」")
                remove_answer("姓名")
            elseif var_0002 == "職業" then
                add_dialogue("「我沒有什麼職業， " .. var_0000 .. "，除了身為我孩子的母親之外。我正在等我的丈夫 Weston 從 Britain 回來。」")
                add_answer({"Weston", "孩子"})
            elseif var_0002 == "孩子" then
                add_dialogue("「Cassie 是我的女兒。她還只是個小嬰兒，卻是我唯一的慰藉。」")
                remove_answer("孩子")
            elseif var_0002 == "Weston" then
                if get_flag(FLAG_WESTON_PARDONED) then
                    add_dialogue("「好消息， " .. var_0000 .. "！我丈夫獲得了不列顛王的赦免。陛下甚至給了 Weston 一份短期差事，讓他能帶著足夠的盤纏回到我身邊，讓我們好一陣子都不愁吃穿！~~「這真是太棒的消息了，不是嗎？」")
                else
                    add_dialogue("「我丈夫因為被控在皇家果園偷竊水果，正被關押在 Britain 的大牢裡。」")
                    add_answer("偷竊")
                end
                remove_answer("Weston")
            elseif var_0002 == "偷竊" then
                add_dialogue("「我丈夫絕不是小偷， " .. var_0000 .. "。他是去那裡買水果給我跟孩子吃的，好讓我們不至於挨餓。他是被冤枉的，我敢肯定！」")
                add_answer("溫飽")
                remove_answer("偷竊")
            elseif var_0002 == "溫飽" then
                add_dialogue("「我們家境十分貧寒。我和我的寶寶目前住在友誼會的收容所裡，因為我們無處可去。」")
                add_answer({"收容所", "友誼會"})
                remove_answer("溫飽")
            elseif var_0002 == "友誼會" then
                if not var_0001 then
                    add_dialogue("「指控我丈夫的正是友誼會的一名成員。如今他們卻想讓我加入他們。」")
                    add_answer({"指控", "加入他們"})
                else
                    add_dialogue("「我丈夫是清白的，我知道！他原本是打算花錢買水果的。為什麼我非得加入你們的組織，別人才肯相信我說的話？」")
                end
                remove_answer("友誼會")
            elseif var_0002 == "收容所" then
                add_dialogue("「我們很幸運能承蒙友誼會的恩惠棲身於此，但我不知道他們還願意讓我們待多久。」")
                add_answer("容留")
                remove_answer("收容所")
            elseif var_0002 == "加入他們" then
                add_dialogue("「只要想到要加入友誼會，我就覺得自己背叛了丈夫。我怎麼能成為那些誣陷他的人的一份子？可若我不加入，他們就不會讓我跟孩子繼續住在這裡。」")
                add_dialogue("她雙手掩面啜泣起來。「這太不公平了。我必須在餓死與背叛之間做選擇。要是 Weston 在這裡就好了。我真不知道該怎麼辦！」")
                remove_answer("加入他們")
            elseif var_0002 == "指控" then
                add_dialogue("「他們說如果我入會，就會設法救出我丈夫。但當初冤枉他的就是他們啊。我無法信任他們，卻又擔心自己別無選擇。」")
                remove_answer("指控")
            elseif var_0002 == "容留" then
                add_dialogue("「他們告訴我，收容所只開放給友誼會的會員。除非我盡快入會，否則就會被請出去。而我已經無處可去了。」")
                remove_answer("容留")
            elseif var_0002 == "告辭" then
                add_dialogue("「祝你有個愉快的一天， " .. var_0000 .. ".\"")
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(NPC_ALINA)
    end
end
