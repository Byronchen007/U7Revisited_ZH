--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=209, Miggim)
function npc_miggim_0209(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(209)
        start_conversation()
        add_dialogue("「我的名字是 Miggim。我是僧侶島( Monk Isle )上的圖書管理員。」")
        add_dialogue("「我一直在等待你的到來…」")
        add_dialogue("「所以，你就是我們一直等待著其到來的那個人。」")
        add_answer({"幫助", "不祥預感", "圖書管理員", "Xenka", "世界末日", "偉大的天平", "對立的力量", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "幫助" then
                add_dialogue("「在幫助你這件事上我必須謹慎，")
                add_dialogue("。但我可以說，你應該努力讓你的三位忠實夥伴留在你身邊。」")
                add_dialogue("「你的朋友——那位歌聲與歡笑的大師——在你繼續冒險之前，必須先找到他。」")
                add_dialogue("。但請放心，我會盡可能地提示你。」")
                remove_answer("幫助")
            elseif answer == "不祥預感" then
                add_dialogue("「我看出你已經引起了戰士領袖的敵意，")
                add_dialogue("。如果沒有他的青睞以及蒙利多城( Monitor )的力量，你別想能繼續你的任務。」")
                add_dialogue("「只有放棄你的朋友兼贊助人——也就是派你來這裡的那位統治者，你才有可能繼續前進。」")
                add_dialogue("「這簡直不可思議！我從沒聽過如此荒謬的事！」")
                remove_answer("不祥預感")
            elseif answer == "圖書管理員" then
                add_dialogue("「我的職責是抄寫並保管 Xenka 的預言。」")
                add_dialogue("「是我找到了預言你到來的段落。」")
                remove_answer("圖書管理員")
            elseif answer == "Xenka" then
                add_dialogue("「她是一位非常有智慧的女性，")
                add_dialogue("「她預言了將你帶到我們土地上的風暴，並看見了世界末日。」")
                add_dialogue("「那些相信她幻象的人聚集在一起研究她的話語，以便我們能幫助避免她所預見的命運。」")
                remove_answer("Xenka")
            elseif answer == "世界末日" then
                add_dialogue("「在 Xenka 的神聖著作中有這樣一段話——『當偉大的天平最終失衡時，不堪重負的世界將被對立的力量撕裂。』」")
                remove_answer("世界末日")
            elseif answer == "偉大的天平" then
                add_dialogue("「它可以代表任何東西，")
                add_dialogue("。音階( Music scales )、比例尺( map scales )、蛇鱗( snake scales )或是天平( weight scales )…」")
                remove_answer("偉大的天平")
            elseif answer == "對立的力量" then
                add_dialogue("「我不知道…不過我大膽猜測，它指的是善與惡的力量。」")
                remove_answer("對立的力量")
            else
                break
            end
        end
        end_conversation()
    end
end
