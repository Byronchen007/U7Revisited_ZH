--- Best guess: Handles dialogue with Bradman, an archer trainer in Yew, discussing his training services, love for the forest, admiration for archers Iolo and Tseramed, and his friend Penni's lack of hunting skill.
function npc_bradman_0104(eventid, objectref)
    local var_0000, var_0001, var_0002

    start_conversation()
    if eventid == 1 then
        switch_talk_to(104)
        var_0000 = get_lord_or_lady()
        add_answer({"告辭", "職業", "姓名"})
        if not get_flag(322) then
            add_dialogue("你看見一名男子正倚著一把長弓站立。")
            set_flag(322, true)
        else
            add_dialogue("Bradman 向你致意。「你好， " .. var_0000 .. ".\"")
        end
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「我是 Bradman。」")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                add_dialogue("「嗯，我的工作就是訓練造訪 Yew 的人們，讓他們變得更為敏捷。」")
                add_answer({"造訪者", "訓練", "Yew"})
                if get_flag(333) then
                    add_answer("Penni")
                end
            elseif var_0001 == "造訪者" then
                add_dialogue("「這片森林吸引了許多想暫時遠離 Minoc 或 Britain 等大城鎮的人，所以他們便來到了 Yew。」")
                add_dialogue("「而且，這座樹林似乎有股魔力，總讓大多數人忍不住想深入探索。」他輕拍著手中的弓。")
                add_dialogue("「這就是它派上用場的時候了。長弓是在森林中求生的必備工具。而我，」他用大拇指指了指自己的胸口，「專門傳授用弓的技藝。」")
                remove_answer("造訪者")
                add_answer({"長弓", "探索"})
            elseif var_0001 == "探索" then
                add_dialogue("「森林裡有許多令人驚奇的事物。沒有一天不讓我發現有趣的東西：新品種的鳥兒、美麗的蝴蝶，或者最棒的——一頭野鹿。」")
                remove_answer("探索")
            elseif var_0001 == "長弓" then
                add_dialogue("「那是我最鍾愛的武器。想要精準射擊，需要敏銳的雙眼與穩健的手臂。我認為這比使劍或揮矛更有巧思與韻味。」")
                remove_answer("長弓")
            elseif var_0001 == "Yew" then
                add_dialogue("「我熱愛這片森林，這裡美極了。此外，」他舉起手中的弓，「我搬到這裡來，也是為了能親近兩位偉大的弓箭手：Iolo 與 Tseramed。」")
                var_0001 = npc_id_in_party(1) --- Guess: Checks player status
                var_0002 = npc_id_in_party(10) --- Guess: Checks player status
                if var_0001 then
                    second_speaker(1, 0, "Iolo 臉紅了起來。「真令我受寵若驚，朋友。我倒不知道自己在這片土地上有位仰慕者。」他向 Bradman 鞠躬致意，Bradman 也回禮致敬。")
                end
                if var_0002 then
                    second_speaker(10, 0, "「感謝閣下的美言。也許將來我們有機會一起切磋箭術。」")
                    add_dialogue("「那將是我莫大的榮幸，閣下！」")
                else
                    add_answer("Tseramed")
                end
                remove_answer("Yew")
            elseif var_0001 == "Tseramed" then
                add_dialogue("「他是位隱居在森林裡的偉大弓箭手。他搬到這裡，是為了避開那些擴張得太過迅速的城鎮。」")
                remove_answer("Tseramed")
            elseif var_0001 == "訓練" then
                add_dialogue("「如果你想接受訓練，我的收費是 30 枚金幣。你還有興趣嗎？」")
                if select_option() then
                    utility_archery_training_bradman_0854(30, 1) --- Guess: Trains player
                else
                    add_dialogue("「我明白， " .. var_0000 .. ".\"")
                end
            elseif var_0001 == "Penni" then
                add_dialogue("「你見過 Penni 了？希望你沒有找她訓練，」他眨了眨眼。「她是個值得信賴的好友，但她打獵的本事簡直跟雜草沒兩樣，動作又笨拙得像頭公牛。恐怕她對戰鬥根本一竅不通。」")
                remove_answer("Penni")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「願林木為你讓道， " .. var_0000 .. ".\"")
    elseif eventid == 0 then
        utility_npc_random_bark_1070(104) --- Guess: Triggers a game event
    end
end