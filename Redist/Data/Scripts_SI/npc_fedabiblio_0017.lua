--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=17, Fedabiblio)
function npc_fedabiblio_0017(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(17)
        start_conversation()
        add_dialogue("「在你凝視過我的水晶球之前，我不能給你你所渴望的，")
        add_dialogue("。當你完成這件事後再來找我。」")
        add_dialogue("「難道我沒有告訴你要去和 Gustacio 談談嗎？」")
        add_answer({"綁架", "無序災厄 Shamino", "改變話題", "任何事", "被遺棄的", "留下的人", "教長", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "綁架" then
                add_dialogue("「最不祥的…我再次建議你去找領主法師。他是個智力低下但狡猾的人。毫無疑問他能幫到你。」")
                add_dialogue("「別在遊俠身上浪費你的時間——這顯然是法師該管的案子！」")
                add_dialogue("「我建議你立即帶著這件事去找領主法師 Filbercio 。」")
                add_dialogue("「你的朋友被帶走了！靠著魔法！這是對評議會的冒犯…」")
                remove_answer("綁架")
            elseif answer == "無序災厄 Shamino" then
                add_dialogue("「你那位怪物同伴進城後，做的第一件事…就是罷黜領主法師和法師評議會。當他們反抗他的法令時， Shamino 殺了他們！」")
                add_dialogue("「你絕對不會相信的，")
                add_dialogue("！無序災厄輕易地彈開了他們所有的法術…它們完全沒有任何效果。」")
                add_dialogue("「遊俠變成了他製造混亂的工具…只要持有無序災厄發的『許可證』，任何事都是被允許的。」")
                remove_answer("無序災厄 Shamino")
            elseif answer == "改變話題" then
                add_dialogue("「啊，你的思緒又在探索了！我們現在要談些什麼？」")
                remove_answer("改變話題")
            elseif answer == "任何事" then
                add_dialogue("「許多法師死於無序災厄那狂野的正義之下。其他人則死於他們同僚法師的非正統魔法。而我，因為『不』使用死亡法術，落得你發現我時那種悲慘的處境！」")
                add_dialogue("「我試圖從無序災厄手中救出 Hawk 船長，但我的力量不夠。」")
                add_dialogue("「當他奄奄一息時， Hawk 給了我這把鑰匙。他說這把鑰匙可以打開他在藍野豬旅店的海員箱，裡面的東西總有一天會派上用場。」")
                add_dialogue("「我想這把鑰匙可能對你有用，所以我把它給你。」")
                remove_answer("任何事")
            elseif answer == "被遺棄的" then
                add_dialogue("「這看起來可能不怎麼高尚，但我建議你應該去那些空蕩蕩的莊園裡尋找魔法卷軸和其他可能對你任務有用的物品。」")
                add_dialogue("「例如，你也許能收集到一套幾乎完整的傳說中的巨蛇之齒——」")
                add_dialogue("「從老 Erstam 那裡偷走這樣的神器是一次大膽的行動，但現在這些戰利品卻被遺棄在豪宅裡…」")
                add_dialogue("「我不知道那些牙齒的力量是什麼，但它們也許會向你揭示它們的秘密。」")
                remove_answer("被遺棄的")
            elseif answer == "留下的人" then
                add_dialogue("「在我惹怒無序災厄之前，我最後所知的是， Stefano 還活著…儘管他正被某個可怕的生物追趕。」")
                add_dialogue("「 Ducio 依然健在。 Torrissio 也是。我只能祈禱 Andrio 和 Freli 能躲過那個怪物的注意！」")
                remove_answer("留下的人")
            elseif answer == "教長" then
                add_dialogue("「你不知道教長是做什麼的嗎？教長是魔法學院的管理者——那是這整片土地上唯一的一所法師學校。」")
                add_dialogue("「我的職責之一就是為這所學校尋找有天賦的孩子。一旦找到他們，我就會把他們帶到學校來。」")
                add_dialogue("「我被任命為終身教長。」")
                remove_answer("教長")
            else
                break
            end
        end
        end_conversation()
    end
end
