--- Best guess: Manages Rayburt's dialogue, a combat trainer specializing in meditation, discussing his dog Regal and his wife Pamela, with flag-based training sessions and business hour checks.
function npc_rayburt_0076(eventid, objectref)
    local var_0000, var_0001

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(76)
        end
        add_dialogue("Rayburt 鞠躬致意。")
        set_flag(238, true)
        return
    end

    start_conversation()
    switch_talk_to(76)
    var_0000 = get_schedule_time() -- part of the day (0-7)
    var_0001 = get_schedule_type(get_npc_name(76))
    add_answer({"告辭", "職業", "姓名"})
    if get_flag(228) and get_flag(238) then
        add_answer("Pamela")
    end
    if not get_flag(233) then
        add_dialogue("你驚動了一位看似正陷入沉思的戰士。")
        if var_0001 == 27 then
            add_dialogue("他的狗兒似乎也在一同冥想。")
        end
        set_flag(233, true)
    else
        add_dialogue("「又見面了，」Rayburt 說道。")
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
            add_dialogue("「我是 Rayburt。」")
            if var_0001 == 27 then
                add_dialogue("他轉向那隻狗。「而這一位是 Regal。」")
                add_answer("Regal")
            end
            remove_answer("姓名")
            if get_flag(228) then
                add_answer("Pamela")
            end
            set_flag(238, true)
        elseif answer == "職業" then
            add_dialogue("「我是一名訓練師。我專精於講求專注與冥想的戰鬥流派。此法不僅能增進你的敏捷與智力，亦能精進你的戰鬥技藝。」")
            add_answer({"訓練", "冥想"})
        elseif answer == "Regal" then
            add_dialogue("「牠是隻極為聰慧的生靈，深諳冥想之道。」~~Rayburt 朝狗兒拋去一塊餅乾，眨眼間便被牠一口吞下。「而且牠還很可愛，」Rayburt 一本正經地說道。")
            remove_answer("Regal")
        elseif answer == "Pamela" then
            add_dialogue("你看見 Rayburt 臉上浮現一絲微笑。「她與我如同一人。」")
            remove_answer("Pamela")
        elseif answer == "冥想" then
            add_dialogue("「大多數的戰鬥，在第一擊揮出之前便已在心中展開。克敵制勝的關鍵，在於先贏得內心那場無形之戰。而這正是我教導門下弟子修習的要訣。」")
            remove_answer("冥想")
        elseif answer == "訓練" then
            if var_0001 == 27 then
                add_dialogue("「每堂課程收費 60 枚金幣，但你定能獲益良多。意下如何？」")
                if ask_yes_no() then
                    utility_training_rayburt_0976(60, 4, 2, {1})
                else
                    add_dialogue("「這已非我頭一回被人嫌收費太高了。」")
                end
            else
                add_dialogue("「若你有意受訓，請於營業時間前來我的武館。」")
                remove_answer("訓練")
            end
        elseif answer == "告辭" then
            break
        end
    end
    return
end