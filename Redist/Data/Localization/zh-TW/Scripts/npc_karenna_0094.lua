--- Best guess: Manages Karenna's dialogue, a combat trainer in Minoc, discussing local murders, her colleague Jakher, and the gypsies, with flag-based training sessions and companion interactions.
function npc_karenna_0094(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(94)
        end
        add_dialogue("「珍重，願你所有的旅程都充滿樂趣。」")
        return
    end

    start_conversation()
    switch_talk_to(94)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_schedule_type(get_npc_name(94))
    add_answer({"謀殺案", "告辭", "職業", "姓名"})
    if get_flag(244) then
        add_answer("吉普賽人")
    end
    if get_flag(245) then
        add_answer("迷人")
    end
    if not get_flag(281) then
        add_dialogue("你看到一位一身綠衣、看似身手矯捷的女子，臉上掛著一抹狡黠的微笑。")
        set_flag(281, true)
    else
        add_dialogue("「很高興再次見到你，」 Karenna 說道。")
    end
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我只認 Karenna 這個名字，其餘一概不應。」")
            remove_answer("姓名")
        elseif answer == "職業" then
            if get_flag(287) then
                add_dialogue("「我是 Minoc 的教師，與 Jakher 一同授課。」")
                add_answer({"Jakher", "Minoc", "教師"})
            else
                add_dialogue("「在這種時候問這種問題可真奇怪， " .. var_0000 .. "。你難道不知道有兩個人橫屍在那座鋸木廠裡，至今仍不知是哪個或哪些兇手下的毒手嗎？」")
                set_flag(287, true)
                add_answer("謀殺案")
            end
        elseif answer == "Minoc" then
            add_dialogue("「Minoc 平時雖然忙碌，卻也相當平靜。先是鎮上被 Owen 紀念碑這檔荒唐事搞得烏煙瘴氣，現在又發生了這些謀殺案。」")
            add_answer({"謀殺案", "紀念碑"})
            remove_answer("Minoc")
        elseif answer == "謀殺案" then
            add_dialogue("「太震驚了！這種事平時在這裡可不會發生。這正好證明了懂得自我防衛有多重要。」")
            remove_answer("謀殺案")
        elseif answer == "Jakher" then
            add_dialogue("「平心而論，他是個頗有本事的導師。當然，身手還不如我就是了。不過我確實覺得他挺可愛的，但我拜託你，千萬別告訴他我說過這話，否則只會讓他得意忘形。」")
            var_0003 = npc_id_in_party(95)
            if var_0003 then
                second_speaker(95, 0, "「你們在談論我嗎？我耳朵正發燙呢！」")
                add_dialogue("「沒什麼需要你操心的事，Jakher。」她向你眨了眨眼。")
            end
            set_flag(246, true)
            remove_answer("Jakher")
        elseif answer == "教師" then
            if var_0002 == 27 then
                add_dialogue("「我傳授一門能讓人體悟人生種種教訓、卻又不致為此送命的獨門技藝——那就是戰鬥！~~「每次訓練我會向你收取 20 枚金幣，你還有興趣嗎？」")
                if ask_yes_no() then
                    utility_combat_training_karenna_0934(20, 4, {1})
                else
                    add_dialogue("「很好。若你夠幸運的話，便不會有後悔的一天。」")
                    remove_answer("教師")
                end
            else
                add_dialogue("「本武館現已打烊，請於營業時間再來。」")
                remove_answer("教師")
            end
        elseif answer == "紀念碑" then
            add_dialogue("「據我所知，那座雕像將高達三十英尺，造型是我們當地的造船匠高舉著六分儀。你簡直難以置信，如此微不足道的事竟會惹出這般麻煩。」")
            remove_answer("紀念碑")
            add_answer("麻煩")
        elseif answer == "麻煩" then
            add_dialogue("「看來這群尊貴的市民因為造船匠紀念碑一事而日益劍拔弩張，讓不少當地居民燃起了學習戰鬥技巧的強烈渴望。我的生意從沒這麼好過！」")
            remove_answer("麻煩")
            add_answer("敵對衝突")
        elseif answer == "敵對衝突" then
            add_dialogue("「鎮上每個人都在為了這個那個而群情激憤。但關於這些地方派系糾紛，其他人肯定比我更清楚，我可沒興趣理會。」")
            remove_answer("敵對衝突")
        elseif answer == "迷人" then
            add_dialogue("「Jakher 告訴你他覺得我很迷人？他嘴上當然會否認，但我早就知道這幾年來他對我一直有好感。」")
            var_0003 = npc_id_in_party(95)
            if var_0003 then
                second_speaker(95, 0, "「什麼？你剛才說什麼？」")
                add_dialogue("「沒事，Jakher，你走開啦。」她朝你露出心照不宣的竊笑。")
            end
            remove_answer("迷人")
        elseif answer == "吉普賽人" then
            add_dialogue("「吉普賽人的領袖 Frederico 和他的妻子 Tania 都是好人。說真的，我所知道他們倆做過最出格的事，也不過是一場無傷大雅的惡作劇罷了。」")
            remove_answer("吉普賽人")
            add_answer("惡作劇")
        elseif answer == "惡作劇" then
            add_dialogue("「有一次 Frederico 拿石頭砸破了當地友誼會分會的窗戶……哎呀，好吧，我倒覺得挺有趣的！」")
            remove_answer("惡作劇")
        elseif answer == "告辭" then
            break
        end
    end
    return
end