--- Confrontational dialogue when Tseramed believes the Avatar lied about identity.
function npc_deception_apology_1010(player_name, fellowship_leader)
    save_answers()
    local confessed = false
    local demand_blood = true
    local insult = utility_random_insult_1009("")
    add_dialogue("\"" .. player_name .. "！你這個 " .. insult .. "!\"")
    local stakes = {"性命", "項上人頭", "鮮血"}
    local stake = stakes[math.random(1, #stakes)]
    add_dialogue("「你是要向我賠罪，還是留下你的 " .. stake .. "?\"")
    local forgive = "請寬恕我"
    local wrath = "承受我的怒火吧"
    clear_answers()
    add_answer({wrath, forgive})

    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            -- Resume after yield can hand back a non-string once; re-read global.
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        local lower = string.lower(answer)

        if lower == string.lower(forgive) then
            insult = utility_random_insult_1009("")
            add_dialogue("「寬恕你！像你這樣的人，有什麼值得我寬恕的， " .. insult .. "?\"")
            remove_answer(wrath)
            remove_answer(forgive)
            add_answer({"我的罪行", "我的所作所為", "我的謊言"})
        elseif lower == string.lower(wrath) then
            break
        elseif lower == "我的謊言" then
            remove_answer({"我的罪行", "我的所作所為", "我的謊言"})
            add_dialogue("「你說的是什麼謊言？難道你不是 " .. player_name .. "?\"")
            if ask_yes_no() then
                insult = utility_random_insult_1009("")
                add_dialogue("「或許你根本不是 " .. player_name .. "，因為我從未見過 " .. insult .. "。現在就從實招來你的真實身分！」")
                add_answer(fellowship_leader)
                if not get_flag(353) then
                    add_answer("聖者")
                end
            else
                break
            end
        elseif lower == "我的所作所為" then
            add_dialogue("「休要再提你的所作所為！如此惡行，必當受同等的報應！」")
            break
        elseif lower == "我的罪行" then
            add_dialogue("「罪大惡極，令人髮指的罪行！」")
            demand_blood = false
            break
        elseif lower == "聖者" then
            remove_answer("聖者")
            add_dialogue("「我看你不過是在進一步欺瞞我罷了。若真如此，你也玷污了這份名號。快說出你的真名！」")
            confessed = true
            set_flag(353, true)
        elseif lower == string.lower(fellowship_leader) then
            insult = utility_random_insult_1009("")
            local insult2 = utility_random_insult_1009(insult)
            add_dialogue("\"" .. fellowship_leader .. "！或許坦誠能讓你擺脫那些 " .. insult .. " " .. player_name .. "...\"")
            confessed = true
            break
        end
    end

    if not confessed then
        insult = utility_random_insult_1009("")
        local insult2 = utility_random_insult_1009(insult)
        if demand_blood then
            add_dialogue("^" .. insult .. "! ^" .. insult2 .. "！你的靈魂將在冥界的地下墓穴中哀嚎！")
            set_schedule_type(10, 0)
            set_alignment(10, 2)
        else
            add_dialogue("^" .. insult .. "！立刻滾出此地！我會用我的弓箭「護送」你離開。若敢再回來，後果自負， " .. insult2 .. ".")
            set_schedule_type(10, 9)
            set_alignment(10, 0)
        end
    else
        add_dialogue("「我絕不會輕饒這種欺騙行徑。」")
        set_flag(29, true)
        set_alignment(10, 0)
    end
    restore_answers()
end
