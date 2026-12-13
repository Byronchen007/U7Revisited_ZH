--- Best guess: Manages a dialogue with a healer explaining how the player was rescued and brought to their shelter, with location-specific details based on flags.
function npc_healer_rescue_shelter_0981()
    start_conversation()
    local var_0000

    if not get_flag(58) then
        var_0000 = "幸好你就倒在離我們庇護所不遠之處。冥冥之中必有庇佑者在看顧著你。"
    else
        var_0000 = "是 Elizabeth 與 Abraham 發現了你，並將你送到我們這裡來的。"
    end
    add_dialogue("「謝天謝地，你總算醒過來了！我們大夥兒都十分擔心你的傷勢。~~你昏迷了這麼久，我們還以為你已經性命垂危了呢！~~" .. var_0000 .. "*")
    if not get_flag(58) then
        return
    end
    if not get_flag(135) then
        add_dialogue("「他們是在前往 Britain 的途中將你帶到此處的。」")
    end
    if get_flag(135) and not get_flag(261) then
        add_dialogue("「他們是在前往 Minoc 的途中將你帶到此處的。」")
    end
    if get_flag(261) and not get_flag(535) then
        add_dialogue("「他們是在前來 Paws 的途中將你交給我們的，不過他們隨後便動身前往 Jhelom 了。」")
        set_flag(535, true)
    end
    if get_flag(535) and not get_flag(363) then
        add_dialogue("「他們是在前往 Jhelom 的途中將你帶到此處的。」")
    end
    if get_flag(363) and not get_flag(136) then
        add_dialogue("「他們是在前往 Britain 的途中將你帶到此處的。」")
    end
    if get_flag(136) and not get_flag(644) then
        add_dialogue("「他們是在前往 Vesper 的途中將你帶到此處的。」")
    end
    if get_flag(644) and not get_flag(495) then
        add_dialogue("「他們是在前往 Moonglow 的途中將你帶到此處的。」")
    end
    if get_flag(495) and not get_flag(579) then
        add_dialogue("「他們是在前往 Terfin 的途中將你帶到此處的。」")
    end
    if get_flag(579) and not get_flag(612) then
        add_dialogue("「他們是在前往 Serpent's Hold 附近的友誼會冥想靜修所途中將你帶到此處的。」")
    end
    if get_flag(612) and not get_flag(680) then
        add_dialogue("「他們是在前往 Buccaneer's Den 的途中將你帶到此處的。」")
    end
    if get_flag(680) then
        add_dialogue("「他們將你帶到此處後便返回 Buccaneer's Den 了。」")
    end
    if get_flag(38) then
        add_dialogue("「這種事竟一再發生在你身上，真是令人匪夷所思！」")
    end
    return
end