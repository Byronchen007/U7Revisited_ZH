--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=219, D_Ensorcio)
function npc_d_ensorcio_0219(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(219)
        start_conversation()
        add_dialogue("「不要干涉我，聖者！」 「我現在是法師領主( MageLord )了…」")
        add_dialogue("「你知道 Filbercio 比豬還不如…」 「他所做的一切惡行，被折磨也是罪有應得。」")
        add_dialogue("「請救救我！我哀求你…」 「我快撐不下去了…」 「嗚啊啊啊！」")
        add_answer({"這裡是什麼地方", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "這裡是什麼地方" then
                add_dialogue("「你現在正身處巨蛇之島上，旅途務必小心。」")
                remove_answer("這裡是什麼地方")
            else
                break
            end
        end
        end_conversation()
    end
end
