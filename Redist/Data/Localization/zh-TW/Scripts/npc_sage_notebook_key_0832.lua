--- Best guess: Manages a sage conversation, offering a notebook key if dialogue choices are correct.
function npc_sage_notebook_key_0832()
    local var_0000, var_0001, var_0002, var_0003, var_0004

    save_answers() --- Guess: Saves dialogue answers
    var_0000 = show_dialogue_options({"我不知道", "心懷信仰", "追求合一", "沒有答案", "行善積德"}) --- Guess: Shows dialogue options
    if var_0000 == "沒有答案" then
        add_dialogue("智者微微一笑。「你已踏上通往啟蒙的道路。誠如你所聽聞的，師長所授並非全貌，實乃憾事。如今我想你是來借那本筆記的吧？」")
        var_0001 = get_dialogue_choice() --- Guess: Gets dialogue choice
        if var_0001 then
            add_dialogue("「很好。你可答應定會歸還我的筆記？」")
            var_0002 = get_dialogue_choice() --- Guess: Gets dialogue choice
            if var_0002 then
                if check_object_ownership(359, 254, 641, 357) then
                    add_dialogue("「那就去找吧！鑰匙就在你手上了！」")
                elseif add_object_to_inventory(359, 254, 641, 1) then
                    add_dialogue("「很好。我可全指望你親自將它還給我了。若你食言未還，難保不會有什麼災厄降臨在你身上。為了多給你一點動力，只要你能平安將筆記歸還，我或許還會送你一件能助你完成冒險的東西。~~「這是儲藏室的鑰匙，就在由此往南的第一棟建築。」他狡黠地咧嘴一笑。「至於如何找到那本筆記，就得靠你自己費心了！」")
                else
                    add_dialogue("「你身上沒有足夠的空間帶走我的鑰匙！先把行囊清空些，我們再重新來過吧！」")
                end
            else
                add_dialogue("「那麼我便不能將筆記借給你了！」")
            end
        else
            add_dialogue("「哦。那就算了吧。」")
        end
    else
        add_dialogue("智者皺起眉頭。「這並不正確。去追尋真正的答案吧。」")
    end
    restore_answers() --- Guess: Restores dialogue answers
end