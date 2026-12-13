--- Best guess: Manages Timmons's dialogue, a new fighter in Jhelom seeking to prove himself to Master De Snel at the Library of Scars by dueling Sprellic over the stolen honor flag, with flag-based combat triggers.
function npc_timmons_0127(eventid, objectref)
    local var_0000, var_0001, var_0002, var_0003, var_0004

    if eventid ~= 1 then
        if eventid == 0 then
            utility_npc_random_bark_1070(127)
        end
        return
    end

    start_conversation()
    switch_talk_to(127)
    var_0000 = get_lord_or_lady()
    var_0001 = get_schedule_time() -- part of the day (0-7)
    var_0002 = get_npc_name(127)
    var_0003 = get_npc_name(126)
    var_0004 = get_npc_name(125)
    if not get_flag(377) then
        add_dialogue("你看到一位神情十分嚴肅的年輕男子。他舉止優雅，宛如一名博學多禮的紳士。")
        set_flag(377, true)
    else
        add_dialogue("「請問你有事想找我談嗎？」Timmons 問道。")
    end
    if not get_flag(360) and not get_flag(356) then
        add_dialogue("「我看見你身上帶著榮譽戰旗。在這件事上，我雖只是個略感興趣的局外人，但仍懇請你將戰旗歸還給 Syria。請務必這麼做。」")
        return
    end
    if get_flag(368) then
        if var_0001 == 4 then
            add_dialogue("「那麼， " .. var_0000 .. "，我必須向 De Snel 證明自己。如果因此傷到你，我先向你致歉，但我絕不會退縮！」")
            add_dialogue("「準備受死吧！」")
            utility_set_party_quest_prop8_1041(100)
            set_alignment(3, var_0002)
            set_alignment(3, var_0003)
            set_alignment(3, var_0004)
            set_schedule_type(0, var_0002)
            set_schedule_type(0, var_0003)
            set_schedule_type(0, var_0004)
            return
        else
            add_dialogue("「那麼， " .. var_0000 .. "，我必須向 De Snel 證明自己。如果因此吃虧的人是你，那就這樣吧！明天正午在決鬥場見！」")
        end
    end
    add_answer({"告辭", "職業", "姓名"})
    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        if answer == "姓名" then
            add_dialogue("「我名叫 Timmons， " .. var_0000 .. ".\"")
            remove_answer("姓名")
        elseif answer == "職業" then
            add_dialogue("「我目前沒有工作。我把過去的一切都留在了 New Magincia。我來到 Jhelom，是為了在傷痕圖書館向 De Snel 大師拜師學藝。」")
            add_answer({"傷痕圖書館", "Jhelom"})
        elseif answer == "Jhelom" then
            add_dialogue("「恐怕我幫不上你的忙。除了決鬥之外，我對這座城鎮所知甚少。我自己也是剛到這裡不久。也許你該去問問別人。」")
            add_answer("決鬥")
            remove_answer("Jhelom")
        elseif answer == "決鬥" then
            if not get_flag(356) then
                add_dialogue("「我聽說有個名叫 Sprellic 的人自稱比傷痕圖書館裡的任何人都還要強，還從他們牆上偷走了榮譽戰旗。於是我便找上這個人，親自向他提出決鬥挑戰。」")
                add_answer("傷痕圖書館")
            else
                add_dialogue("「可惜的是，我還沒來得及向 De Snel 大師展現實力，與 Sprellic 的決鬥就被取消了。」")
            end
            remove_answer("決鬥")
        elseif answer == "傷痕圖書館" then
            if not get_flag(356) then
                add_dialogue("「當初是在 New Magincia 港口的一艘船上，有位水手向我提起了傷痕圖書館，說那是不列顛尼亞最偉大的戰鬥公會，而那裡的導師 De Snel 大師更創立了完美的戰鬥流派。我立刻花光了身上所有的錢趕來這裡。但 De Snel 現在卻拒絕收我為徒。我知道，只要我能擊敗一個自稱勝過公會所有人的戰士，並順便幫公會挽回榮譽，De Snel 最終就不得不接納我了。」")
            else
                add_dialogue("「傷痕圖書館的導師 De Snel 大師在我於實戰中證明自己之前，拒絕讓我入門。而在 Jhelom 城裡證明實戰能力的唯一方法就是決鬥。可是我母親從小就把我教養成一位彬彬有禮的紳士。到目前為止，我還沒能成功冒犯任何人到讓他向我下戰帖的地步。嗯……也許我根本不適合加入傷痕圖書館吧。」")
            end
            remove_answer("傷痕圖書館")
        elseif answer == "告辭" then
            break
        end
    end
    add_dialogue("「很高興能與你交談， " .. var_0000 .. ".\"")
end