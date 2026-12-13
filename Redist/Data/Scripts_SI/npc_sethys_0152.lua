--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=152, Sethys)
function npc_sethys_0152(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(152)
        start_conversation()
        add_dialogue("「我們必須趕往巨蛇之門( Serpent Gate )！」")
        add_dialogue("「你來遲了！我已等了你非常非常久…」")
        add_dialogue("「你又回來了！秩序走狗，你又想折磨我了？」")
        add_answer({"秩序走狗", "贏得戰爭", "褻瀆", "摧毀了平衡", "殘廢和孩子", "鑰匙", "守護藏匿", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "秩序走狗" then
                add_dialogue("「贏得戰爭還不夠！不，你們還必須屠殺所有膽敢信仰你們所珍視之物以外事物的人！」 「真是了不起的勇士，專門殺殘廢和孩子！」")
                remove_answer("秩序走狗")
            elseif answer == "贏得戰爭" then
                add_dialogue("「你們這一類摧毀了平衡…所有的力量如今都落入秩序惡棍的手中！」")
                add_dialogue("「神廟已遭褻瀆，祭壇被推倒…」")
                add_dialogue("「看看你要如何使用這力量…去殺死一個手無寸鐵的人！」")
                remove_answer("贏得戰爭")
            elseif answer == "褻瀆" then
                add_dialogue("「別否認，惡魔！我知道你的用心。就連現在，你也在覬覦著推倒這座神廟的祭壇。」")
                add_dialogue("「但我不會告訴你它在哪裡！我不會協助你阻斷從祭壇流出的神聖水流，也不會協助你將神聖容器放置其上…」")
                remove_answer("褻瀆")
            elseif answer == "摧毀了平衡" then
                add_dialogue("「我確信是你們那群豺狼殺死了偉大的大祭司！沒有 Ssithnos 的引領，我們都迷失了…就連你，走狗！」")
                remove_answer("摧毀了平衡")
            elseif answer == "殘廢和孩子" then
                add_dialogue("「你的軍隊向熱忱神廟( Temple of Enthusiasm )進軍時，我正在那裡！我親眼看見孩子們倒在你士兵的刀刃之下！」 「而現在你來到這裡——這裡住的全是不成器的人和殘廢者…我確信你會同樣毫不留情地殺死我們！」")
                remove_answer("殘廢和孩子")
            elseif answer == "鑰匙" then
                add_dialogue("「你知道那把鑰匙？是混沌大祭司派你來的！」 「唉，我辜負了我的職責…我本應守護並藏好那把鑰匙，如今它卻不見了！」")
                remove_answer("鑰匙")
            elseif answer == "守護藏匿" then
                add_dialogue("「在秩序士兵趕來之際，我們的主人把鑰匙交給了我。他命我用性命守護這把鑰匙，讓它不落入那些骯髒之手。」 「從那以後我就再沒見過主人…但到目前為止，我還是一直在躲避秩序的爛人。」")
                remove_answer("守護藏匿")
            else
                break
            end
        end
        end_conversation()
    end
end
