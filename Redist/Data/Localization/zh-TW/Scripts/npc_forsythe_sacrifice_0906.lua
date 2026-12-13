--- Best guess: Manages Forsythe's decision to sacrifice himself, checking party size and leading him to a well, updating flags and dialogue.
function npc_forsythe_sacrifice_0906()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006, var_0007

    var_0000 = get_lord_or_lady()
    add_dialogue("得知鎮上沒有半個人願意為了大義犧牲自己後， Forsythe 的眼中閃過一絲異樣的光芒。他緊繃下顎，挺直了雙肩。")
    add_dialogue("「那好吧，這件事總得有人去做！既然沒有其他勇者肯挺身而出，或許就得由我來讓他們見識什麼才是真正的勇氣。」他像位領主般昂首闊步上前，站穩腳步。「請好心帶我去那口井邊吧， " .. var_0000 .. ".\"")
    remove_answer("犧牲")
    var_0001 = 0
    var_0002 = get_party_members()
    var_0003 = get_npc_name(-8)
    var_0004 = get_npc_name(-9)
    for var_0005 in ipairs(var_0002) do
        var_0001 = var_0001 + 1
    end
    if var_0001 < 8 then
        add_dialogue("他排入隊伍之中，示意你帶路。")
        add_to_party(147)
        set_flag(408, false)
        abort()
    else
        add_dialogue("「你的同伴太多了，我現在無法跟隨你同行。」")
        abort()
    end
end