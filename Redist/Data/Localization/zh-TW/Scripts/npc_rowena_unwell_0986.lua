--- Best guess: Manages a dialogue with a ghost (likely Rowena) who is unwell and requests to postpone conversation.
function npc_rowena_unwell_0986()
    start_conversation()
    local var_0000

    var_0000 = get_lord_or_lady()
    add_dialogue("當你剛要開口時，那位美麗的幽靈舉起了手，「拜託， " .. var_0000 .. "，請原諒我，我現在身體不太舒服。過些時候再來吧，也許到時我會更有興致交談。」")
    return
end