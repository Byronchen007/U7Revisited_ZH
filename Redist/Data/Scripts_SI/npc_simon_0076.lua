--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=76, Simon)
function npc_simon_0076(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(76)
        start_conversation()
        add_dialogue("「所以，你發現我的真面目了？好吧，去死吧！」")
        add_dialogue("「不尋常的品味，是吧？我敢說我是幼鹿城以外唯一喝它的人。」")
        add_dialogue("「我會與你分享更多，但我認為你不會欣賞。此外，我必須清理這些污穢！」")
        add_answer({"職責", "旅店老闆", "生活", "不幸", "過去", "沉睡士兵", "蒙利多城", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "職責" then
                add_dialogue("「我是沉睡士兵( The Sleeping Soldier )旅店的旅店老闆，這是蒙利多城的旅店。如果你需要一張床，我當然可以為你提供住宿。」")
                add_dialogue("「或者如果你願意和我一起喝瓶麥酒( ale )，我很樂意和你分享。」")
                remove_answer("職責")
            elseif answer == "旅店老闆" then
                add_dialogue("「我擔任蒙利多城的旅店老闆已經——嗯，久到我都不想記得了！我可能是鎮上最老的人。我還記得我們現任的蒙利多城領主 Marsten 還是個嬰兒的時候！但我沒有抱怨。這是一段美好的人生。」")
                remove_answer("旅店老闆")
            elseif answer == "生活" then
                add_dialogue("「嗯，人不能真正控制自己的命運，不是嗎？我有過我的不幸。我學會了向前看，並試圖忘記過去。」")
                remove_answer("生活")
            elseif answer == "不幸" then
                add_dialogue("「唉，很久以前，我年輕的新娘被哥布林殺死了。我們冒險上路前往幼鹿城。那時我是一名騎士，而且我愚蠢地相信我能獨自保護她。我們遭到了那些骯髒生物的伏擊。我勉強才逃出性命。」")
                remove_answer("不幸")
            elseif answer == "過去" then
                add_dialogue("「當我年輕時，我是蒙利多城的騎士。我想嚴格來說我現在仍然是。當然，我的年齡使我無法執行任何勇氣任務或去巡邏。我通過了騎士考驗，但不久之後就發生了哥布林事件。恐怕在那之後我就沒有戰鬥的慾望了。我選擇平靜地生活並經營這家旅店。」")
                remove_answer("過去")
            elseif answer == "沉睡士兵" then
                add_dialogue("「這是一間古老的旅店。和蒙利多城一樣古老。如果你願意，我很樂意為你提供住宿。」")
                remove_answer("沉睡士兵")
            elseif answer == "蒙利多城" then
                add_dialogue("「我一輩子都住在這裡。我的父母在我很小的時候就被殺了。當然是在一次哥布林突襲中。大多數死亡通常都是哥布林造成的。我們整個歷史都在與這些生物戰鬥。」")
                remove_answer("蒙利多城")
            else
                break
            end
        end
        end_conversation()
    end
end
