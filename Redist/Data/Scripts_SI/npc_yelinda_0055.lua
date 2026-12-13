--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=55, Yelinda)
function npc_yelinda_0055(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(55)
        start_conversation()
        add_dialogue("「在神諭( Oracle )審判你之前，我不適合和你見面。」")
        add_dialogue("「在神諭( Oracle )做出裁決之前，請不要再靠近我！」")
        add_dialogue("「謝謝你，聖者！謝謝你讓我恢復了以前的『美』。」")
        add_answer({"哥布林", "長槍兵", "蒙利多城", "大船長", "總理", "風暴", "異教徒", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "哥布林" then
                add_dialogue("「哦，可怕、邪惡的生物！他們殺死了所有守衛通往我們美麗城市道路的長槍兵( Pikemen )。」")
                add_dialogue("「我們現在該怎麼辦？」")
                remove_answer("哥布林")
            elseif answer == "長槍兵" then
                add_dialogue("「很棒的人們。他們來自蒙利多城( Monitor )。他們保護道路的安全。」")
                remove_answer("長槍兵")
            elseif answer == "蒙利多城" then
                add_dialogue("「在我們南邊。我不和他們來往。他們太好戰了。」")
                add_dialogue("「總理( Chancellor ) Zulith 替我跟他們打交道。」")
                add_dialogue("「大船長( Great Captains )們替我跟他們打交道。」")
                remove_answer("蒙利多城")
            elseif answer == "大船長" then
                add_dialogue("「是的，Joth、Garth 和 Voldin。他們是我最信任的顧問…當然，除了總理( Chancellor )以外。」")
                add_dialogue("「他們處理管理這座城市所有繁瑣的小細節。沒了他們，我肯定會不知所措。」")
                remove_answer("大船長")
            elseif answer == "總理" then
                add_dialogue("「Zulith 是個親切的小個子。我擔心他太過溺愛我了。如果他不照顧我，他簡直就沒有自己的生活了。他幫我保管所有的文書工作，並安排我的會見。不過，他是個像老鼠一樣膽小的人。」")
                remove_answer("總理")
            elseif answer == "風暴" then
                add_dialogue("「老實說，相當討厭。」")
                add_dialogue("「Alyssand 告訴我，風暴是因為缺乏對『美』的純粹概念的虔誠所致。」")
                add_dialogue("「她對我很有幫助。我想我會讓她成為我的首席顧問…」")
                add_dialogue("「神諭( Oracle )說風暴是允許異教徒進入城門的結果。」")
                remove_answer("風暴")
            elseif answer == "異教徒" then
                add_dialogue("「那些在城門外紮營的骯髒水手完全不把『美』放在眼裡。他們宣揚一些關於兄弟情誼…之類的荒謬觀念。」")
                remove_answer("異教徒")
            else
                break
            end
        end
        end_conversation()
    end
end
