--- 提示玩家選擇一位隊伍成員或「無人」，回傳所選成員 ID 或 0（Usecode 0x90E）
function utility_select_party_member_1038(exclude)
    local names = get_party_members()
    local ids = get_party_list2()
    local shown_names = {}
    local shown_ids = {}
    for i, npc in ipairs(ids) do
        if npc ~= exclude and names[i] then
            table.insert(shown_names, names[i])
            table.insert(shown_ids, npc)
        end
    end

    -- ask_multiple_choice 依反序顯示選項，因此反向傳入以維持原順序
    local choices = {""}
    table.insert(choices, "無人")
    for i = #shown_names, 1, -1 do
        table.insert(choices, shown_names[i])
    end
    local picked = ask_multiple_choice(choices)

    for i, name in ipairs(shown_names) do
        if name == picked then
            if shown_ids[i] == 0 then
                return -356
            end
            return -shown_ids[i]
        end
    end
    return 0
end
