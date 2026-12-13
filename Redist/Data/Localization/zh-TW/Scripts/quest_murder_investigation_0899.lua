--- Best guess: Introduces a murder investigation, switching dialogue to an NPC (Petre) and prompting a search.
function quest_murder_investigation_0899()
    local var_0000, var_0001

    start_conversation()
    switch_talk_to(12) --- Guess: Initiates dialogue
    var_0000 = check_npc_presence(11) --- Guess: Checks NPC presence
    if var_0000 then
        add_dialogue("「這邊的 Petre 對這整件事略知一二。」")
        second_speaker(11, 0, "「我今天一大早發現了可憐的 Christopher 和石像鬼 Inamo。」")
    else
        switch_talk_to(12) --- Guess: Initiates dialogue
        add_dialogue("「馬廄管理員 Petre 今天一大早發現了可憐的 Christopher 和 Inamo。」")
    end
    switch_talk_to(12) --- Guess: Initiates dialogue
    add_dialogue("「市長繼續說道：『你搜查過馬廄了嗎？』」")
    quest_murder_evidence_discuss_0901() --- External call to evidence discussion
end