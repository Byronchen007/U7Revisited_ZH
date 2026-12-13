--- 提示玩家從隊長開始選擇隊伍成員或「無人」
function utility_select_party_member_leader_1037()
    local var_0000, var_0001, var_0002, var_0003, var_0004

    var_0000 = get_party_leader()
    var_0001 = get_party_members()
    var_0002 = {0, 0}
    var_0003 = _SelectIndex({var_0000, "無人"})
    var_0004 = var_0002[var_0003]
    if var_0004 == 0 then
        return 0
    end
    return get_npc_number(var_0004)
end
