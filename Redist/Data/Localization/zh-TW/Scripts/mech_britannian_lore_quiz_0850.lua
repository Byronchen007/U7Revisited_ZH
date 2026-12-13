--- Best guess: Batlin's Book of Fellowship test: two questions on Britannian lore; a wrong answer means the Avatar must study and retake it (flag 56).
-- Usecode 0x852. The first time, two questions are picked at random and
-- remembered in flags 50-55, so a retake asks the same two. Flag 56 is set when
-- an answer is wrong (Batlin then asks the Avatar to study and come back) and
-- cleared when both are right.
-- The original asked for each answer on a number bar (0-60). Here each
-- question offers a few numbers as answers instead; ask_multiple_choice saves
-- the conversation's answer list, shows these, and puts the list back after.
function mech_britannian_lore_quiz_0850(objectref)
    local questions = {
        "根據《上古知識之書》記載，每 10,000 顆珍珠之中，黑珍珠佔不到幾顆？",
        "根據《旅人指南》記載，人應該用盔甲保護身體的幾個部位？",
        "在《友誼之書》第三頁的插圖中，可以看到幾名強盜正包圍著那位老人？",
        "根據《上古知識之書》記載，曼陀羅根自然生長於幾處地點？",
        "在古老的不列顛尼亞文體中，共有幾個盧恩符文？",
        "根據《上古知識之書》記載，人蔘必須反覆熬煮幾次，才能妥善作為魔法藥材使用？"
    }
    local correct = {1, 6, 6, 2, 31, 40}
    local choices = {
        {"1", "5", "10", "100"},
        {"4", "5", "6", "8"},
        {"3", "4", "5", "6"},
        {"1", "2", "3", "4"},
        {"26", "29", "31", "33"},
        {"7", "12", "30", "40"}
    }

    local picked = {}
    local anyFlagged = false
    for q = 1, 6 do
        if get_flag(49 + q) then
            anyFlagged = true
        end
    end
    if not anyFlagged then
        while #picked < 2 do
            local q = random(1, 6)
            if not table.contains(picked, q) then
                picked[#picked + 1] = q
            end
        end
        for _, q in ipairs(picked) do
            set_flag(49 + q, true)
        end
    else
        for q = 1, 6 do
            if get_flag(49 + q) and #picked < 2 then
                picked[#picked + 1] = q
            end
        end
    end

    local wrong = false
    for _, q in ipairs(picked) do
        local prompt = { "\"" .. questions[q] .. "\"" }
        -- ask_multiple_choice shows answers in reverse order; add them
        -- backwards so they read smallest first.
        for i = #choices[q], 1, -1 do
            prompt[#prompt + 1] = choices[q][i]
        end
        local reply = ask_multiple_choice(prompt)
        if reply ~= tostring(correct[q]) then
            wrong = true
        end
    end

    if wrong then
        set_item_flag(objectref, 25)
        set_flag(56, true)
    else
        clear_item_flag(objectref, 25)
        set_flag(56, false)
    end
end
