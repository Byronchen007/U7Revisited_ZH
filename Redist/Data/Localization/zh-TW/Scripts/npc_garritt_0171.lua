--- Best guess: Handles dialogue with Garritt, a young Fellowship member in Paws, covering his aspirations, family, and involvement in framing Tobias for venom theft, with playful taunts for eventid 0.
function npc_garritt_0171(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007, var_0008

    start_conversation()
    if eventid == 1 then
        switch_talk_to(NPC_GARRITT)
        var_0000 = get_lord_or_lady()
        var_0001 = is_player_wearing_fellowship_medallion()

        if not get_flag(FLAG_MET_GARRITT) then
            add_dialogue("你看見一個神情愉快的年輕人，正親切地向你問候。")
            set_flag(FLAG_MET_GARRITT, true)
            utility_paws_check_frame_ready()
        else
            add_dialogue("「祝你今日順心， " .. var_0000 .. "。」Garritt 說道。")
        end

        add_answer({"告辭", "職業", "姓名"})
        -- usecode: Tobias option after Feridwyn framed him
        if get_flag(FLAG_TOBIAS_FRAMED) then
            add_answer("Tobias")
        end
        var_0002 = is_object_in_party_inventory(SHAPE_SILVER_SERPENT_VENOM)
        if var_0002 then
            add_answer("找到毒液")
        end
        while true do
            coroutine.yield()
            var_0003 = get_answer()
            if var_0003 == "姓名" then
                add_dialogue("「我是 Garritt，Feridwyn 與 Brita 的兒子。」")
                add_answer({"Brita", "Feridwyn"})
                remove_answer("姓名")
            elseif var_0003 == "職業" then
                add_dialogue("「我年紀還太小，還沒開始學自己的手藝，不過我有幫忙父母打理收容所。我希望有朝一日能成為友誼會的輔導員，或者當一名職業排笛演奏家。」")
                add_answer({"排笛", "友誼會", "收容所"})
            elseif var_0003 == "Feridwyn" then
                add_dialogue("「我父親替友誼會效力，幫助 Paws 的窮人。他試著招募他們入會，但大多數人都拒絕了。」")
                remove_answer("Feridwyn")
                add_answer({"窮人", "招募", "Paws"})
            elseif var_0003 == "Paws" then
                add_dialogue("「其實我不太喜歡這個鎮子。這裡的人個個窮困潦倒，而唯一跟我同年紀的只有 Tobias。」")
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("「而且，」他補充道：「這裡還有個竊賊。」")
                    add_answer("竊賊")
                end
                remove_answer("Paws")
                add_answer("Tobias")
            elseif var_0003 == "排笛" then
                add_dialogue("「我從小就開始吹排笛了。不是我自誇，我現在吹得可不錯呢！我都把這支排笛放在床邊，每天睡前都會練習！」")
                remove_answer("排笛")
            elseif var_0003 == "Tobias" then
                if get_flag(FLAG_VENOM_CASE_SOLVED) then
                    add_dialogue("「關於 Tobias 偷走毒液的事，我或許沒說實話，但我知道他絕非善類。他遲早會自食惡果，你等著瞧吧！」")
                elseif not get_flag(FLAG_TOBIAS_FRAMED) then
                    add_dialogue("「他和他母親都排斥友誼會。他們既無知又愚蠢，我不喜歡他們。」")
                else
                    add_dialogue("「我都說過一千遍了，Tobias 品格薄弱！他和母親會這麼窮，全是因為懶惰。現在證明我是對的了，因為 Tobias 就是個竊賊，一個被抓個正著的竊賊！」")
                end
                remove_answer("Tobias")
            elseif var_0003 == "招募" then
                add_dialogue("「我父親以前曾在 Britain 擔任首席招募員，後來他們才把他調到這裡。有一次我聽見他跟母親談起，說友誼會在這裡簡直是在浪費時間。」")
                remove_answer("招募")
            elseif var_0003 == "窮人" then
                add_dialogue("「我父親說，窮人會排斥友誼會，是因為『內在力量三原則』需要堅毅的品格才能實踐。」")
                remove_answer("窮人")
                add_answer("品格")
            elseif var_0003 == "品格" then
                add_dialogue("「我父親說窮人之所以窮，就是因為品格薄弱。他們明明不必如此，只是懶得工作罷了。你同意嗎？」")
                var_0004 = ask_yes_no()
                if not var_0004 then
                    add_dialogue("「我原本也不太確定，但既然這是我父親說的，那就一定是真的。」")
                elseif var_0001 then
                    add_dialogue("「哼。身為友誼會的一員，你卻缺乏領悟力。你根本不了解友誼會的教誨。」")
                else
                    add_dialogue("「那你一定也是個品格薄弱的人。」")
                end
                remove_answer("品格")
            elseif var_0003 == "Brita" then
                add_dialogue("「噢，她就是我母親嘛。我父親叫她做什麼，她就做什麼。」")
                remove_answer("Brita")
            elseif var_0003 == "收容所" then
                add_dialogue("「如果你想在收容所過夜，這裡還有大把空床呢。」他用居高臨下的語氣說道。")
                remove_answer("收容所")
            elseif var_0003 == "友誼會" then
                if var_0001 then
                    add_dialogue("「我是會員，而且我很自豪自己也替他們招募新血。」")
                else
                    add_dialogue("「噢，關於我們的事，我全都能告訴你！」")
                    utility_fellowship_intro_1049()
                    add_answer("理念")
                end
                remove_answer("友誼會")
            elseif var_0003 == "理念" then
                add_dialogue("「談到我們的理念，我也頗有心得。我們奉行『內在力量三原則』，絕不讓個人的失敗阻礙或拖慢我們的腳步。」")
                add_dialogue("「你想加入嗎？」")
                var_0005 = ask_yes_no()
                if var_0005 then
                    add_dialogue("「又拉到一個啦！」他得意洋洋地說：「你必須馬上跟我父親談談！」")
                else
                    add_dialogue("「那你暫且先好好考慮吧。」")
                end
                remove_answer("理念")
            elseif var_0003 == "找到毒液" then
                add_dialogue("「被你識破了！沒錯，是我把毒液栽贓到 Tobias 頭上的。他活該！求求你，千萬別告訴我父母！」")
                set_flag(FLAG_VENOM_CASE_SOLVED, true)
                add_answer({"父母", "栽贓"})
                remove_answer("找到毒液")
            elseif var_0003 == "栽贓" then
                add_dialogue("「我從 Morfin 那裡偷了毒液，好把罪名推到 Tobias 身上。」")
                add_answer("Morfin")
                remove_answer("栽贓")
            elseif var_0003 == "Morfin" then
                add_dialogue("「我不知道 Morfin 為什麼會有那東西，也不知道他拿來做什麼。我只知道它很值錢，一旦失竊一定會讓大家擔憂不已。」")
                add_dialogue("Garritt 閃避著你的目光。你直覺知道他沒說實話，而且他自己很可能正在吸食那種毒液。")
                remove_answer("Morfin")
                add_answer({"吸食毒液？", "擔憂"})
            elseif var_0003 == "吸食毒液？" then
                add_dialogue("Garritt 侷促地挪動腳步，皺起眉頭。「好吧……我只是試過那麼一次而已。我知錯了，我再也不會碰它了。」")
                remove_answer("吸食毒液？")
            elseif var_0003 == "擔憂" then
                add_dialogue("「我想說，只要 Tobias 被指控偷了眾人矚目的東西，他母親就會加入友誼會，還會逼他也跟著入會。這樣就能改善他們的生活，也能迫使他們看清自己的真面目。」")
                remove_answer("擔憂")
            elseif var_0003 == "父母" then
                add_dialogue("「你會告訴我父母嗎？」")
                var_0005 = ask_yes_no()
                if var_0005 then
                    if var_0001 then
                        add_dialogue("「可是我跟你一樣，都是友誼會的成員啊。你必須和我團結一致，支持我這麼做的苦心！」")
                    else
                        add_dialogue("「你真是品格薄弱！否則你就會明白我的一片苦心了！」")
                    end
                else
                    add_dialogue("「真是太感謝你了！那就當作我們之間的小秘密吧。」")
                    set_flag(FLAG_GARRITT_PARENTS_SECRET, true)
                end
                remove_answer("父母")
            elseif var_0003 == "竊賊" then
                add_dialogue("「這個鎮上出了個竊賊！我們的商人 Morfin 失竊了一批珍貴的銀蛇毒液。犯人至今仍逍遙法外，所以千萬要小心！」")
                set_flag(FLAG_MORFIN_TAUNTED_AVATAR, true)
                remove_answer("竊賊")
            elseif var_0003 == "告辭" then
                add_dialogue("「那就再會了。」")
                if not get_flag(FLAG_VENOM_CASE_SOLVED) then
                    set_schedule_type(NPC_GARRITT, 25)
                end
                clear_answers()
                break
            end
        end
    elseif eventid == 0 then
        var_0006 = get_schedule_type(get_npc_name(NPC_GARRITT))
        var_0007 = random(1, 4)
        if var_0006 == 25 then
            if var_0007 == 1 then
                var_0008 = "「略略略！」"
            elseif var_0007 == 2 then
                var_0008 = "「抓不到我！」"
            elseif var_0007 == 3 then
                var_0008 = "「有本事來抓我呀！」"
            elseif var_0007 == 4 then
                var_0008 = "「抓到啦！換你當鬼！」"
            end
            bark(NPC_GARRITT, var_0008)
        else
            utility_npc_random_bark_1070(NPC_GARRITT)
        end
    end
end
