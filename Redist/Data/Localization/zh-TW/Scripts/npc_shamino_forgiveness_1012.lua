--- Party greeting for Tseramed: forgive past deception if needed, then offer help.
---@param party_size integer The number of party members
---@param player_name string The player's name or title
function npc_shamino_forgiveness_1012(party_size, player_name)
    local whom = "你"
    if party_size > 2 then
        whom = "這支隊伍"
    end
    -- Flag 349: Tseramed was angered by a false Fellowship identity claim.
    if get_flag(349) then
        add_dialogue("^" .. player_name .. "，我已將你的種種作為與過往行徑相權衡。如今既與 " .. whom .. "...")
        add_dialogue("我原諒你初次見面時的虛言掩飾。")
        set_flag(349, false)
    end
    if math.random(1, 3) == 1 then
        add_dialogue("「我很享受與 " .. whom .. ".\"")
    end
    if get_item_flag(0, 356) then
        add_dialogue("「聖者！能交談卻看不見說話之人，真是奇特。隱形術真是古怪的魔法。」")
    end
    add_dialogue("「我能如何協助 " .. whom .. ", " .. player_name .. "?\"")
    add_answer({"離隊", "蜜蜂"})
end
