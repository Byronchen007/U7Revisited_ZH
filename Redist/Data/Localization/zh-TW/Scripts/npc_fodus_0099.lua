--- Best guess: Handles dialogue with Fodus, a sick gargoyle miner in the Minoc mine, discussing his job, the “secret ore” (blackrock), and his need for “silver fluid” (possibly venom), revealing delirious insights into mine operations.
function npc_fodus_0099(eventid, objectref)
    local var_0000

    start_conversation()
    if eventid == 0 then
        abort()
    end
    if eventid == 1 then
        switch_talk_to(99)
        var_0000 = get_lord_or_lady()
        if not get_flag(285) then
            add_dialogue("你看見一名罹患嚴重皮膚病的無翼石像鬼。他的臉看起來彷彿正一塊塊地脫落。")
            set_flag(285, true)
        else
            add_dialogue("「還想要別的嗎？」Fodus 問道。")
        end
        add_answer({"告辭", "職業", "姓名"})
        while true do
            var_0001 = get_answer()
            if var_0001 == "姓名" then
                add_dialogue("「名為 Fodus。」")
                remove_answer("姓名")
            elseif var_0001 == "職業" then
                add_dialogue("「是礦坑裡的挖掘工。負責尋找鐵礦、鉛礦，還有……」")
                add_answer("還有……")
            elseif var_0001 == "還有……" then
                add_dialogue("「那秘密的礦石……」")
                add_dialogue("一陣神智不清的譫妄襲向這名石像鬼。「要……現在就要回去幹活了，Mikos！……會賣力幹活的！……不用再給我喝那銀色的液體了……」")
                set_flag(263, true)
                remove_answer("還有……")
                add_answer({"銀色液體", "秘密礦石"})
            elseif var_0001 == "秘密礦石" then
                add_dialogue("「名叫……黑石。」")
                remove_answer("秘密礦石")
                add_answer("黑石")
            elseif var_0001 == "黑石" then
                add_dialogue("「礦脈就位在礦坑裡一處隱蔽的區域……」這名石像鬼雙眼上翻。他顯然病得很重。")
                remove_answer("黑石")
            elseif var_0001 == "銀色液體" then
                add_dialogue("「需要那毒液……想再要更多毒液……」")
                remove_answer("銀色液體")
            elseif var_0001 == "告辭" then
                break
            end
        end
        add_dialogue("「現在就要回去幹活了，Mikos……」")
    end
end