--- Best guess: Recites a poem about Hubert the Lion, likely for storytelling or a quest-related dialogue, with party member presence checks.
function utility_poem_hubert_lion_1004()
    start_conversation()
    local var_0000, var_0001, var_0002

    var_0000 = npc_id_in_party(2)
    var_0001 = npc_id_in_party(1)
    var_0002 = npc_id_in_party(3)
    add_dialogue("「獅子 Hubert 既傲慢又虛榮，~尤其自豪他那頭飄逸的鬃毛。~然而如此狂妄實非正道，~獅子 Hubert 終究要吃盡苦頭。」")
    add_dialogue("有天他正對著岩石磨爪子，~卻突然遭遇一場可怕的驚嚇。~一顆炙熱的火星飛上半空，~正好落在他頭上點燃了毛髮。")
    add_dialogue("他驚吼一聲如閃電般狂奔，~穿越叢林直奔 Zamboozi Creek。~撲通一聲躍入水中激起漫天水花，~浮出水面時卻只剩滿頭焦黑的短茬。")
    add_dialogue("起初他只是張大著嘴呆呆凝望，~看著那團黑煙緩緩飄向南方。~接著他用爪子摸了摸耳後，~頓時察覺最可怕的噩夢已然成真。")
    add_dialogue("『我毀了，』他大喊道，『喔，這下該怎麼辦才好！~我寧可死掉，或乾脆去動物園裡住到老！~要是被誰看見了，喔，那真是奇恥大辱，~我看還是趕緊找個絕佳的藏身之處！』")
    restore_answers()
    return
end