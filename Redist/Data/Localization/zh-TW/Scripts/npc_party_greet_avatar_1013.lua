--- Introduce party companions to Tseramed (NPC 10).
--- Presents each non-Avatar / non-Tseramed party member until the player picks "nobody".
---@param party_members table Array of party member names from get_party_members()
---@return table party_members Unchanged party name list
function npc_party_greet_avatar_1013(party_members, _unused)
    save_answers()

    local remaining = {}
    if type(party_members) == "table" then
        for _, name in ipairs(party_members) do
            local npc_id = get_npc_id_from_name(name)
            if npc_id ~= 0 and npc_id ~= 10 then
                table.insert(remaining, { name = name, id = npc_id })
            end
        end
    end

    local heard_avatar_title = false

    while #remaining > 0 do
        local choices = {}
        for _, member in ipairs(remaining) do
            table.insert(choices, member.name)
        end
        table.insert(choices, "nobody")

        local choice = ask_answer(choices)
        if type(choice) ~= "string" or choice == "無人" then
            break
        end

        local idx = nil
        local member = nil
        for i, entry in ipairs(remaining) do
            if entry.name == choice then
                idx = i
                member = entry
                break
            end
        end
        if not member then
            break
        end
        table.remove(remaining, idx)

        local greeted = false
        if member.id == 1 then
            add_dialogue("「祝您安康，閣下。您的眉宇間盡顯歷經百戰的風霜。能與您相識實乃榮幸。」")
            second_speaker(1, 0, "「聖者，我越看這位陌生人越覺得順眼。他定能成為我們旅途中的得力夥伴。」")
            local quipper = nil
            if npc_id_in_party(3) then
                quipper = 3
            elseif npc_id_in_party(4) then
                quipper = 4
            end
            if quipper then
                second_speaker(quipper, 0, "「哦，別這樣。」")
                second_speaker(1, 0, "「安靜點， " .. utility_get_character_name_1039(quipper) .. ".\"")
            end
            greeted = true
            heard_avatar_title = true
        elseif member.id == 3 then
            add_dialogue("「別來無恙，Shamino？你的林野技藝在整個不列顛尼亞可是享譽盛名啊。」")
            second_speaker(3, 0, "「名聲總是伴隨著與聖者同行之人。多謝誇獎。」")
            greeted = true
            heard_avatar_title = true
        elseif member.id == 2 then
            add_dialogue("「向你問好，年輕人。年紀輕輕的你，怎麼會加入這樣的一群旅伴之中？」")
            second_speaker(2, 0, "「我是個孤兒！我父親在 Trinsic 的馬廄裡慘遭殘忍殺害、肢解了。」")
            add_dialogue("「這真是令人悲痛的遭遇！但悲傷的時刻理當過去了。你如今已置身於一群偉大夥伴的行列之中。」")
            second_speaker(2, 0, "「你說得對。我定要將殺父仇人繩之以法，否則寧可死在這條復仇之路上。」")
            greeted = true
        end

        if not greeted then
            add_dialogue("「向你問好， " .. member.name .. ".\"")
            local greetings = {
                "願好運與你同在。",
                "祝你身體安康。",
                "你今天氣色看起來好極了。",
            }
            add_dialogue("\"" .. greetings[math.random(1, #greetings)] .. "\"")
            second_speaker(member.id, 0, "「很高興認識你。」")
            greeted = true
        end

        if heard_avatar_title and not get_flag(353) then
            add_dialogue("「等等，我剛才是不是聽到你說『聖者』？莫非你們的領袖正是那位貨真價實的聖者！」")
            second_speaker(member.id, 0, "「千真萬確。」")
            add_dialogue("「能見到您實乃榮幸，聖者。」")
            set_flag(353, true)
            heard_avatar_title = false
        end
    end

    restore_answers()
    if #remaining == 0 then
        set_flag(351, true)
    end
    return party_members
end
