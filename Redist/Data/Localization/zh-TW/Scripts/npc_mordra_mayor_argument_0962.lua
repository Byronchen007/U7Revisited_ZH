--- Best guess: Manages a heated dialogue between Mordra and Mayor Forsythe in Skara Brae, discussing his sacrifice for the Well of Souls, with NPC interactions.
function npc_mordra_mayor_argument_0962()
    start_conversation()
    local var_0000, var_0001

    var_0000 = get_lord_or_lady()
    var_0001 = get_player_name()
    add_dialogue("「喲，這不是 Forsythe 市長嗎。你總算決定為拯救咱們的小鎮出一份力了。」她意味深長地瞪了他一眼。")
    switch_talk_to(147)
    add_dialogue("「聽著，把那個蠢配方交給 Caine 的人可不是我，對吧？」")
    hide_npc(147)
    second_speaker(143, 0, "「正是那個蠢配方剛剛替我們除掉了 Horance。」Mordra 女士咬牙切齒地說道。")
    add_dialogue("「哼。夫人您可真是好整以暇啊。如今我這就準備投井去了。」")
    hide_npc(147)
    second_speaker(143, 0, "「無知的蠢貨！」")
    add_dialogue("「老太婆！」")
    hide_npc(147)
    second_speaker(143, 0, "「你會後悔的，老蟾蜍。」她眼底燃起熊熊怒火，髮絲間電光噼啪作響。她舉起雙臂，彷彿要施展某種駭人的法術，嚇得 Forsythe 嗚咽一聲躲到你身後。她看見你臉上的神情，才緩緩放下雙臂。烈焰與電光閃爍了幾下，隨即熄滅。~~「請原諒我的失態， " .. var_0000 .. "。方才說到投井是怎麼回事？」你向她解釋 Forsythe 已自願犧牲自己，以換取其餘亡靈的解脫。她直視著他的雙眼。他拍了拍身上的灰塵，挺直腰桿。「我真沒想到你竟有這份擔當，市長大人。這份恩情我記下了。」")
    add_dialogue("「嗯，這……我想不用客氣。」他看起來總算找回了幾分尊嚴。")
    hide_npc(147)
    switch_talk_to(143)
    add_dialogue("「那我看你還是動身吧。一路走好，Forsythe。在乙太界遊蕩倒也沒有那麼糟。至少一旦習慣之後就還好。」~~她轉向你。「告辭了， " .. var_0001 .. "。倘若你此行順利成功，我們便不會再相見了。願幸運之神眷顧於你。」")
    return
end