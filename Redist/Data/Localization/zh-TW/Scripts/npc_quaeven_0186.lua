--- Best guess: Manages Quaeven's dialogue in Terfin, a Fellowship member running the Recreation Facility and Learning Center, recruiting Betra.
function npc_quaeven_0186(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid == 1 then
        switch_talk_to(186)
        var_0000 = get_schedule_time() -- part of the day (0-7)
        var_0001 = false
        start_conversation()
        add_answer({"告辭", "友誼會", "職業", "姓名"})
        if var_0000 == 7 then
            var_0002 = utility_distance_under_20_1020(185, 186)
            if var_0002 then
                add_dialogue("「此刻無暇交談。聚會之後再議。」")
            else
                add_dialogue("「此刻無暇交談。正趕往友誼會聚會。」")
            end
            return
        end
        if not get_flag(587) then
            add_dialogue("這名石像鬼臉上掛著滿足的微笑，與你握手致意。")
            set_flag(587, true)
        else
            add_dialogue("「對閣下的歸來深感欣喜，」Quaeven 說道。")
        end
        while true do
            local answer = get_answer()
            if answer == "姓名" then
                add_dialogue("「名為 Quaeven，人類。」")
                remove_answer("姓名")
                add_answer("Quaeven")
            elseif answer == "Quaeven" then
                add_dialogue("「意為『尋問題者』，乃善於觀察之人。」")
                remove_answer("Quaeven")
            elseif answer == "職業" then
                add_dialogue("「掌管康樂設施與學習中心。職司諸多對石像鬼一族極為珍貴的典籍資訊。」")
                add_answer({"學習中心", "康樂設施"})
            elseif answer == "康樂設施" then
                add_dialogue("「乃石像鬼鍛鍊筋骨之良所。備有諸多器材，包括可供揮拳練習戰技的沙袋。」")
                remove_answer("康樂設施")
            elseif answer == "學習中心" then
                add_dialogue("「與康樂中心設於同一棟建築內。提供絕佳環境以磨礪石像鬼之心智。館內藏有大量書籍與教育典材。」")
                remove_answer("學習中心")
            elseif answer == "友誼會" then
                var_0003 = is_player_wearing_fellowship_medallion()
                if var_0003 then
                    add_dialogue("「亦為其中一員。」他舉起自己的徽章。「曾需藉助友誼會，方得快樂。」")
                    add_answer("需要友誼會")
                else
                    add_dialogue("「欲知組織詳情，抑或信條？」")
                    add_answer("組織")
                    if var_0001 then
                        add_answer("信條")
                    end
                end
                remove_answer("友誼會")
            elseif answer == "組織" then
                add_dialogue("「乃一群靈性追尋者之集會，致力激發石像鬼最高潛能。與全體石像鬼及人類共享。」")
                add_answer("共享")
                remove_answer("組織")
            elseif answer == "共享" then
                add_dialogue("「共享信條與物質福祉。」")
                add_answer("物質福祉")
                if var_0001 then
                    add_answer("信條")
                end
                remove_answer("共享")
            elseif answer == "物質福祉" then
                add_dialogue("「以財力及人力資助 Paws 的救濟院。於不列顛尼亞舉辦饗宴與慶典以振奮士氣。實乃全體石像鬼與人類所急需之團體。連我自身亦曾亟需友誼會！」")
                add_answer("需要友誼會")
                remove_answer("物質福祉")
            elseif answer == "信條" then
                add_dialogue("「透過內在力量三位一體，實踐樂觀有序之思維。」")
                add_answer("三位一體")
                set_flag(574, true)
                remove_answer("信條")
            elseif answer == "三位一體" then
                add_dialogue("「即『追求團結』、『信任手足』與『先求配德，方得獎賞』此三大理念。」")
                remove_answer("三位一體")
            elseif answer == "需要友誼會" then
                add_dialogue("「加入友誼會前，生活困頓不堪。曾受眾人輕忽、虐待，痛苦萬分。」")
                add_dialogue("「如今於新生活中甚感欣喜，且盼望不久便能聽見那聲音。」他興奮地睜大雙眼。「不久也將為另一人的人生帶來幸福。」")
                add_answer({"另一人", "聲音"})
                remove_answer("需要友誼會")
            elseif answer == "聲音" then
                add_dialogue("「乃助我抉擇之良善聲音，亦能助我在 Buccaneer's Den 獲勝。」")
                remove_answer("聲音")
            elseif answer == "另一人" then
                add_dialogue("他興奮地繼續說下去。")
                add_dialogue("「正著手勸化首位入會者。深知此舉將帶來無比喜樂與福祉。內心感到充實而快樂。」")
                add_answer({"入會者", "著手勸化"})
                remove_answer("另一人")
            elseif answer == "著手勸化" then
                add_dialogue("「尚需多費些唇舌勸說，」他垂下眼簾，「不過幾乎已準備好加入了！」")
                remove_answer("著手勸化")
            elseif answer == "入會者" then
                add_dialogue("「乃雜貨商 Betra。深信他不久便會加入。」")
                remove_answer("入會者")
            elseif answer == "告辭" then
                add_dialogue("「祝願閣下安康幸福。」")
                break
            end
        end
    elseif eventid == 0 then
        utility_gargoyle_random_bark_1071(186)
    end
    return
end