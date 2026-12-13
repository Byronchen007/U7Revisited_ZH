--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=207, Karnax)
function npc_karnax_0207(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(207)
        start_conversation()
        add_dialogue("「我很榮幸能親眼目睹這般奇蹟！連我也沒想到會有如此重大的事情發生。")
        add_dialogue("「既然平衡之樹( Tree of Balance )在這個神聖的林地中茁壯成長，它強健的根將開始治癒我們這片土地的裂痕。")
        add_dialogue("「一旦你恢復了我們世界的平衡( Balance )，誰知道會發生什麼奇蹟呢？我甚至聽說，一旦平衡恢復，死者的靈魂將起死回生。")
        add_answer({"發現", "之前的會面", "勸阻", "魔法", "法師", "虛空", "技術", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "發現" then
                add_dialogue("「在為圖書館尋找更多資料時，Miggim 在我們修道院地下的通道裡，靠近巨蛇之門( Serpent gate )的地方發現了一個古老的箱子。")
                add_dialogue("「這個箱子裡有一個奇怪的護身符和一張腐朽的碎卷軸。卷軸上指出這是平衡護身符( Amulet of Balance )。我們認為這個護身符是為你準備的，我的")
                add_dialogue("「我要警告你，我們並不知道它有什麼力量，因為卷軸在 Miggim 完全翻譯出來之前就碎裂了。")
                add_dialogue("「但我確信它以某種方式與巨蛇遺跡( Serpent ruins )有關。也許如果你在巨蛇之門( Serpent gate )附近使用它，就會觸發它的力量。」")
                remove_answer("發現")
            elseif answer == "之前的會面" then
                add_dialogue("「當我試圖勸阻 Thoxa 直接幫助你時，這並不是對你的攻擊。」")
                add_dialogue("「預言中說，那些試圖成為你朋友的人將會導致你任務的失敗。這不是我們奉獻一生的目的。」")
                remove_answer("之前的會面")
            elseif answer == "勸阻" then
                add_dialogue("「我試圖用理性的爭辯來說服她放棄愚蠢的行為。遺憾的是，這演變成了一場魔法的較量。」")
                add_dialogue("「如你所見，Thoxa 和我的技術都足夠高超，所以我們都活了下來。」")
                remove_answer("勸阻")
            elseif answer == "魔法" then
                add_dialogue("「與那些愚昧的月影( Moonshade )法師不同，我們的力量並非來自發霉的施法材料( reagents )。」")
                add_dialogue("「Xenka 僧侶的力量來自與環繞宇宙的無垠虛空( Void )的連結。」")
                remove_answer("魔法")
            elseif answer == "法師" then
                add_dialogue("「月影( Moonshade )的法師不過是些在玩弄技藝的孩童，他們根本沒有耐心去學習。」")
                add_dialogue("「真正的魔法來自長年累月的冥想和自我犧牲。」")
                remove_answer("法師")
            elseif answer == "虛空" then
                add_dialogue("「你可以把虛空( Void )當作是束縛我們宇宙的框架。它是無法想像的力量之源…」")
                add_dialogue("「這力量你可以自由汲取，只要你透過長時間的冥想，鍛造出通往其中的通道。」")
                remove_answer("虛空")
            elseif answer == "技術" then
                add_dialogue("「不像你在我們之中看到的那些沉默的新手，Thoxa 和我都已經鍛造了通往虛空( Void )力量的通道。」")
                add_dialogue("「藉由接入這股洪流，任何受過認可的 Xenka 僧侶都能克服自身的死亡。但有些事情仍然超越了單一僧侶的力量，需要我們所有人齊心協力。」")
                remove_answer("技術")
            else
                break
            end
        end
        end_conversation()
    end
end
