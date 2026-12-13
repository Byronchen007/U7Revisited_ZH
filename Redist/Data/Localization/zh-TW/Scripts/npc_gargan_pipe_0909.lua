--- Best guess: Manages a brief dialogue with Gargan, who coughs and smokes a pipe, responding to a health inquiry.
function npc_gargan_pipe_0909()
    local var_0000, var_0001
    debug_print("In Unknown 0909")
    var_0000 = npc_id_in_party(1)
    if not var_0000 then
        second_speaker(1, 0, "「老兄，你感覺還好嗎？」")
        add_dialogue("Gargan 咳嗽著、喘著氣，隨即點燃了他的煙斗。吸了一口後，他劇烈地嗆咳了一陣，好不容易才喘過氣來。")
        add_dialogue("「感覺再好不過了。」")
    end
end