--- Best guess: Manages Anton's dialogue in a prison, a bitter prisoner accused of spying on The Fellowship, interacting with a troll and revealing his true feelings about the group.
function npc_anton_0240(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    if eventid == 1 then
        switch_talk_to(240)
        var_0000 = get_lord_or_lady()
        var_0001 = npc_id_in_party(220)
        var_0002 = npc_id_in_party(154)
        var_0003 = false
        var_0004 = false
        if get_flag(737) then
            add_dialogue("「我感謝你， " .. var_0000 .. "。你真是個品格高尚之人！盼望他日能報答你的恩情！」")
            return
        end
        var_0005 = get_npc_name(240)
        set_schedule_type(240, 15)
        if not get_flag(707) then
            add_dialogue("一名一臉苦相的男子向你致意。")
            set_flag(707, true)
        else
            add_dialogue("「哼，」Anton 說道。")
        end
        start_conversation()
        add_answer({"告辭", "職業", "姓名"})
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「我，」他抓了抓鼻子說，「是 Anton，倒不是你會在意我這樣的人。除非，你正打算把我拷上木枷。」")
                if var_0001 then
                    add_dialogue("*")
                    second_speaker(220, 0, "「禮貌點，Anton。我確定 " .. var_0000 .. " 確實很想知道你的名字。」")
                end
                remove_answer("姓名")
                add_answer({"木枷", "在意"})
            elseif answer == "職業" then
                add_dialogue("「這算什麼該死的蠢問題？我人就在監獄裡！你覺得我能有什麼職業？」")
                if var_0002 then
                    add_dialogue("*")
                    second_speaker(154, 0, "「沒錯，真是個蠢問題。」")
                end
                if var_0001 then
                    add_dialogue("*")
                    second_speaker(220, 0, "「放輕鬆，Anton。我敢保證你很快就會重操舊業的。」他轉向你。")
                    second_speaker(220, 0, "「他曾是賢者 Alagner 的學徒，受命前去打探友誼會的情報……」")
                    add_dialogue("「閉嘴，蠢貨！這下他們肯定會殺了我的！」他絕望地望著你。")
                    second_speaker(220, 0, "「你已經忘了嗎，親愛的 Anton？你前陣子早就把那些情報洩漏給他們了。」")
                    add_dialogue("「我有嗎？」")
                    second_speaker(220, 0, "他點了點頭。")
                    if var_0002 then
                        add_dialogue("Anton 轉向巨魔。")
                        add_dialogue("「我有嗎？」")
                        second_speaker(154, 0, "巨魔點了點頭。")
                    end
                    add_dialogue("「喔，好吧，那就這樣。請便！」")
                    second_speaker(220, 0, "「正如我剛才所說，他的導師派他去監視友誼會。想當然耳，他被發現了，還被帶到這裡受刑。」他轉頭回去看著 Anton。")
                    second_speaker(220, 0, "「不過別擔心，Anton。要不了多久你就會重獲自由，回到你的導師 Alagner 身邊繼續鑽研學問了，」他微笑著說道。")
                    var_0004 = true
                    add_answer("Alagner")
                    if not var_0003 then
                        add_answer("友誼會")
                    end
                end
            elseif answer == "木枷" then
                if var_0004 then
                    add_dialogue("「是啊，下次他們大概會把我關在木枷裡直到爛掉。或者，至少直到我被那隻巨魔活活鞭打致死。」")
                    add_answer({"鞭打", "他們"})
                else
                    add_dialogue("「我被關在這裡是因為被控充當間諜， " .. var_0000 .. "。這是莫須有的罪名，但他們多半還是會殺了我……」")
                    add_answer({"他們", "莫須有", "間諜"})
                end
                remove_answer("木枷")
            elseif answer == "在意" then
                add_dialogue("「嗯，說真的，確實沒幾個人真有罪就是了。」")
                remove_answer("在意")
            elseif answer == "莫須有" then
                add_dialogue("「總之，我絕對沒有犯下那種勾當！」")
                remove_answer("莫須有")
            elseif answer == "間諜" then
                add_dialogue("「竟敢說我打探消息是為了求知以外的目的，簡直荒謬絕倫！這簡直……這簡直太可笑了！」")
                remove_answer("間諜")
            elseif answer == "他們" then
                add_dialogue("「還能是誰，就是友誼會啊， " .. var_0000 .. ".\"")
                remove_answer("他們")
                if not var_0003 then
                    add_answer("友誼會")
                end
            elseif answer == "鞭打" then
                add_dialogue("「那隻巨魔白天會鞭打我好幾次。我撐不了多久了。」")
                if var_0001 then
                    add_dialogue("*")
                    second_speaker(220, 0, "「得了吧，Anton，事情肯定沒那麼糟。畢竟友誼會給我們提供了容身之處，還有吃不完的……更多的食物……總之，他們也供我們吃喝啊！」")
                end
                remove_answer("鞭打")
            elseif answer == "Alagner" then
                add_dialogue("「他是位住在 New Magincia 的賢者，或許是全不列顛尼亞最博學之人！而如今，」他嘆了口氣，「我再也沒有機會從他淵博的智慧寶庫中汲取知識了。」")
                remove_answer("Alagner")
            elseif answer == "友誼會" then
                add_dialogue("「哎呀，他們是一群了不起的人，總是致力於為不列顛尼亞的人民帶來健康、幸福與心靈啟迪。」")
                var_0006 = is_player_wearing_fellowship_medallion()
                if not var_0006 then
                    add_dialogue("他用食指朝你勾了勾，示意你靠過去些，接著壓低了聲音。")
                    add_dialogue("「鬼才信那一套！我一有機會就會逃離這個魔窟。我勸你也最好趕快閃人！」")
                end
                var_0003 = true
                remove_answer("友誼會")
            elseif answer == "告辭" then
                add_dialogue("「別太著急， " .. var_0000 .. "，因為我們所熟知的世界很快就要毀滅了。」")
                break
            end
        end
    elseif eventid == 0 then
        return
    end
    return
end