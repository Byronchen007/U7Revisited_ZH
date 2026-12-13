--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=35, Erstam)
function npc_erstam_0035(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(35)
        start_conversation()
        add_dialogue("「終於，一生的勞力終於大功告成！我認為 Boydon 被創造得相當好。你在協助我創造他方面做得非常出色。」")
        add_dialogue("「為了你出色的工作，我將獎賞你。這是我儲藏室的鑰匙。在那裡你會找到傳送的秘密。那是一塊古老的巨蛇顎骨。」")
        add_dialogue("「另外，請收下這顆巨蛇之牙，作為我的一點謝意。」")
        add_answer({"介紹你自己", "瘋狂法師", "打擾？", "實驗", "生命", "四肢", "不朽", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "介紹你自己" then
                add_dialogue("「我不在乎知道你的名字！至於我自己，我的名聲隨著每一個世紀的過去而增長。我是 Erstam ，那些有些人敢稱之為瘋狂法師(Mad Mage)的人！」")
                remove_answer("介紹你自己")
            elseif answer == "瘋狂法師" then
                add_dialogue("「我說過有些人叫我瘋狂法師！我沒有允許你那樣叫我！這是我自從帶著野獸不列顛統治下的異議者離開，到這裡居住以來，一直被稱呼的名字。」")
                remove_answer("瘋狂法師")
            elseif answer == "打擾？" then
                add_dialogue("「我是一個高階法師，因此我致力於我一生的工作——我的實驗！我正在尋找不朽的秘密，為了找到它，我必須能夠解開生與死之謎。」")
                remove_answer("打擾？")
            elseif answer == "實驗" then
                add_dialogue("「既然我對 Boydon 的初步實驗已經完成，我真正的工作才剛剛開始。我現在要休息，直到我學會了宇宙中所有的秘密。什麼？你還在這裡！我沒有時間跟你說話！我還有工作要做！」")
                add_dialogue("「這些實驗是非常危險的！如果你膽子小，我建議你離遠點！如果你看看四周，你就會發現這些實驗對生命…和四肢都是一種威脅！」")
                add_dialogue("「多虧了你，我在創造生命方面的實驗已經成功了！但我還有很多事情要做！很多研究！現在我已經創造了自己獨特的方法來解決生與死之謎，我必須開始著手解決宇宙中其餘的問題。」")
                remove_answer("實驗")
            elseif answer == "生命" then
                add_dialogue("「我所追求的可怕科學已經奪走了無數助手的生命。但如果這能引領我找到永生的秘密，那麼這個代價是非常值得的。」")
                remove_answer("生命")
            elseif answer == "四肢" then
                add_dialogue("「是的，當你環顧莊園時，你會看到很多他們散落一地。」")
                remove_answer("四肢")
            elseif answer == "不朽" then
                add_dialogue("「隨著 Boydon 的成功創造，我們在實現全人類的偉大夢想——不朽的道路上，邁出了雖小但至關重要的第一步！」")
                add_dialogue("「快點！你必須完成實驗！我發誓，有你這樣的助手，在我發現不朽的秘密之前，我就會老死了！」")
                add_dialogue("「不朽代表著對死亡的最終勝利。我必須盡快獲得這個…毫無疑問，你已經聽說過，甚至可能目睹過傳送風暴(teleportation storms)。」")
                add_dialogue("「我似乎記得莊園裡大約在傳送風暴發生時出現了一把奇怪的匕首。也許那把匕首還在某個地方…」")
                remove_answer("不朽")
            else
                break
            end
        end
        end_conversation()
    end
end
