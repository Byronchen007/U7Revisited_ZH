-- Ellen's NPC number is 236 decimal, EC hex.
function npc_ellen_0236(eventid, objectref)
    local var_0000, var_0001
    start_conversation()
    if eventid == 1 then
        switch_talk_to(236)
        var_0000 = get_schedule_time()
        if var_0000 == 7 then
            var_0001 = utility_distance_under_20_1020(236, 16) -- the leader (Klog) is near: the meeting is in progress
            if var_0001 then
                add_dialogue("Ellen 將手指抵在唇邊示意噤聲。友誼會的集會正在進行中。")
            else
                add_dialogue("「你好。恕我失禮，但我參加友誼會的集會快遲到了。我們改天再談好嗎？」")
            end
            return
        end
        if not get_flag(80) then
            add_dialogue("眼前這位女子看起來親切又熱情好客。「能見到聖者真是我的榮幸，」她眉開眼笑地說道。")
            set_flag(80, true)
            else
                add_dialogue("「有什麼事嗎，聖者？」Ellen 問道。")
        end

        add_answer({"告辭", "謀殺案", "職業", "姓名"})

        while true do
            coroutine.yield()
            local answer = get_answer()
            debug_print("Answer is " .. answer .. ".")
            if answer == "姓名" then
                add_dialogue("「我的名字是 Ellen。」")
                remove_answer("姓名")
            elseif answer == "職業" then
                add_dialogue("「我在友誼會分部負責記帳事宜，與我丈夫 Klog 一同共事。」")
                add_answer({"Klog", "友誼會"})
            elseif answer == "謀殺案" then
                add_dialogue("「這真是太慘絕人寰了，不是嗎？當然了，我整晚都和 Klog 待在家裡。」")
                remove_answer("謀殺案")
            elseif answer == "友誼會" then
                add_dialogue("「或許你可以稱之為一種『充滿自信的哲學理念』。我們每晚都會在分部會所聚會。」")
                add_answer({"分部會所", "理念"})
                remove_answer("友誼會")
            elseif answer == "分部會所" then
                add_dialogue("「友誼會在不列顛尼亞各地都設有分部，是個極受歡迎的哲學社團。」")
                remove_answer("分部會所")
            elseif answer == "Klog" then
                add_dialogue("「我的丈夫 Klog 是位卓越的分部領袖，對所有 Trinsic 的會員而言，他都是令人敬佩的榜樣。」")
                remove_answer("Klog")
            elseif answer == "理念" then
                remove_answer("理念")
                utility_fellowship_philosophy_1050()
            elseif answer == "告辭" then
                add_dialogue("「再見，希望不久後能再見到你。」")
                clear_answers()
            end
        end
    elseif eventid == 0 then
        utility_npc_random_bark_1070(236)
    end
end