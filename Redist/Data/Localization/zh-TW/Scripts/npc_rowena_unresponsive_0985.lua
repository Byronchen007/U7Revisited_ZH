--- Best guess: Manages Rowena's unresponsive state in Skara Brae, displaying different messages based on a flag, indicating she cannot respond.
function npc_rowena_unresponsive_0985()
    start_conversation()
    if not get_flag(457) then
        add_dialogue("這位美麗的幽靈此刻似乎無法回應你，事實上對任何人都一樣。")
    else
        add_dialogue("Rowena 此刻似乎無法回應你，事實上對任何人都一樣。")
    end
    return
end