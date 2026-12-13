-- Start zella_0920.lua
local strings = {
    [0x0062] = "看來你的金幣不夠支付訓練費用。",
    [0x0110] = "你收攏身上的金幣，發現只有 ",
    [0x014A] = " 枚金幣。",
    [0x015C] = "看來你的金幣不夠支付訓練費用。",
    [0x01E1] = "看來你目前還無法領悟更多技巧。",
    [0x024E] = "你支付了 ",
    [0x0257] = " 枚金幣。",
    [0x025E] = "Zella 開始授課。她向 ",
    [0x0283] = " 示範了正確的戰鬥架勢，並指導 ",
    [0x0325] = " 練習了幾個步法，與之過招並 ",
    [0x034A] = " ",
    [0x034C] = " 互相切磋，逐漸 ",
    [0x035D] = " 這套技巧的訣竅。兩人輪流試著向 ",
    [0x03AC] = " 彼此出招刺探。接著 Zella 教導 ",
    [0x03CB] = " ",
    [0x03CD] = " 正確的防禦技巧。 ",
    [0x0405] = " ",
    [0x0407] = " ",
    [0x0409] = " ",
    [0x040B] = " 更為精進的戰鬥掌握力。"
}
answers = {}
answer = nil
local debug = true
function log(...) if debug then print(...) end end

function zella_0920(eventid, objectref)
    log("zella_0920 called with objectref:", objectref, "eventid:", eventid)
    local player_id = objectref -- TODO: Map to player ID
    local player_name = get_player_name() or "聖者"
    local is_female = is_player_female() -- Requires implementation
    local pronoun = is_female and "她" or "他"
    local pronoun_lower = is_female and "她" or "他"
    local mimic = is_female and "模仿動作" or "模仿動作"
    local develops = is_female and "掌握" or "掌握"
    local them = is_female and "他們" or "你"
    local feels = is_female and "覺得" or "覺得"
    local has = is_female and "擁有" or "擁有"
    local learns = is_female and "習得" or "習得"

    if player_id == -356 then
        player_name = is_female and "你" or "你"
        mimic = "模仿動作"
        develops = "掌握"
        them = "你"
        feels = "覺得"
        has = "擁有"
        learns = "習得"
    end

    if eventid == 2 then
        local gold_amount = get_gold() -- Placeholder: callis 0028
        if gold_amount == 0 then
            add_dialogue(strings[0x0062])
        elseif gold_amount == 1 then
            add_dialogue(strings[0x0110] .. gold_amount .. strings[0x014A])
            if gold_amount < 644 then
                add_dialogue(strings[0x015C])
            end
        elseif gold_amount == 2 then
            add_dialogue(strings[0x01E1])
        else
            add_dialogue(strings[0x024E] .. gold_amount .. strings[0x0257])
            spend_gold(gold_amount) -- Placeholder: callis 002B
            add_dialogue(strings[0x025E] .. player_name .. strings[0x0283] .. player_name .. strings[0x0325] .. pronoun_lower .. strings[0x034A] .. mimic .. strings[0x034C] .. develops .. strings[0x035D] .. them .. strings[0x03AC] .. player_name .. strings[0x03CB] .. learns .. strings[0x03CD] .. pronoun .. strings[0x0405] .. feels .. strings[0x0407] .. pronoun_lower .. strings[0x0409] .. has .. strings[0x040B])
            local strength = get_stat(player_id, 1) -- Requires implementation
            local dexterity = get_stat(player_id, 4)
            if strength < 30 then
                set_stat(player_id, 1, strength + 1)
            end
            if dexterity < 30 then
                set_stat(player_id, 4, dexterity + 1)
            end
        end
    end
    log("zella_0920 completed")
end
-- End zella_0920.lua