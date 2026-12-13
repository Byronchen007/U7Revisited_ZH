--- 依據玩家性別回傳對應中文稱謂
function utility_milord_milady_1033()
    if is_player_female() == 0 then
        return "大人"
    else
        return "女士"
    end
end
