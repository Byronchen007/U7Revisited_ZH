--- Best guess: Manages Mordra's dialogue in Skara Brae, providing information about NPCs, the Liche, and the Well of Souls, with flag-based progression and topic selection.
function npc_mordra_dialogue_0960()
    start_conversation()
    local var_0000, var_0001, var_0002, var_0003, var_0004, var_0005, var_0006

    var_0000 = false
    var_0001 = false
    var_0002 = false
    var_0003 = false
    var_0004 = false
    var_0005 = false
    var_0006 = false
    save_answers()
    while true do
        if not get_flag(460) then
            add_answer("Forsythe")
        end
        if not get_flag(451) then
            add_answer("擺渡人")
        end
        if not get_flag(452) then
            add_answer("Markham")
        end
        if not get_flag(459) then
            add_answer("Quenton")
        end
        if not get_flag(455) then
            add_answer("Trent")
        end
        if not get_flag(450) then
            add_answer("Caine")
        end
        add_answer("沒有人")
        add_dialogue("「那好吧。你想談論誰？」")
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        local response = answer
        if response == "Forsythe" then
            add_dialogue("她對你怒目而視了一會兒。「關於『那個』笨手笨腳的蠢材，我沒什麼好說的！」")
            remove_answer("Forsythe")
        elseif response == "擺渡人" then
            add_dialogue("「我對那個人所知甚少。自從巫妖從墳墓中喚起憤怒亡靈以來，他就在這裡了。不過我確知一件事：就算你打敗了 Horance，他仍會受制於自己背負的誓約而留在此地。」說這話時，她看起來有些傷感。")
            remove_answer("擺渡人")
            add_answer("憤怒亡靈")
        elseif response == "憤怒亡靈" then
            add_dialogue("「我們祖先的墳墓湧出了 Skara Brae 的死者。他們的心智與靈魂已經腐朽，對生者毫無憐憫。因此才被稱為『憤怒亡靈』。」")
            remove_answer("憤怒亡靈")
        elseif response == "Markham" then
            add_dialogue("她歪嘴對你露出一抹微笑。「那個無賴開了 Buccaneer's Den 這一帶數一數二的好酒館，至少他是這麼想讓你相信的。他為人雖有些粗魯，但確實懂得如何採買好酒。而且他挑酒館女侍的眼光也不賴，」她眨眨眼。「如果你見過 Paulette，就知道我在說什麼了。」")
            remove_answer("Markham")
            add_answer("Paulette")
        elseif response == "Quenton" then
            add_dialogue("「那個可憐的男人一生充滿了悲痛，那是我的法術也無力回天的唯一宿疾。~~「他的妻子 Gwen，在他們的女兒 Marney 出生幾年後，被一群極為惡劣的傢伙擄走了。我知道她的遭遇，但出於憐憫，我沒有告訴 Quenton 真相。~~「那些歹徒因她絕世的美貌，誤以為她是名門貴婦。當他們發現她只是個卑微漁夫的妻子後，便殘忍地凌辱了她，並將她賣到一間聲名狼藉的妓院。幸好她到那裡沒多久便香消玉殞了。」Mordra 看起來悲痛萬分。")
            remove_answer("Quenton")
            add_answer("Marney")
            var_0000 = true
        elseif response == "Marney" then
            add_dialogue("「是啊，是啊，話說一半等於沒說。」她繼續講述 Quenton 悲慘的生平。~~「Marney 在母親被擄走後便一病不起，又苟延殘喘了好幾年。最後，Quenton 再也撐不下去了。他向一個名叫 Michael、綽號 Blade 的暴徒借了錢。當他無力償還債務時，Blade 便殺了他。~~「然而，這段悲慘的故事還未結束，因為 Quenton 死後，他的亡魂仍被迫留在這座靈性之城，眼睜睜看著心愛的 Marney 病情惡化，最終離世。~~「Yorl——那位在 Marney 父親死後照顧她的男人——為她的遺體建造了一座神龕。」她垂下眼簾，沉默了片刻。~~「我衷心期盼你能為我們除掉 Horance，好讓 Quenton 能與他的摯愛團聚，無論他們身在何方。」")
            remove_answer("Marney")
            add_answer("Blade")
        elseif response == "Blade" then
            add_dialogue("自你見到她以來，她的臉龐首次變得毫無波瀾。~~「我之所以知道這件事，是因為我已故的兄長 Rinaldo 曾在 Yew 的高等法院擔任法官。他曾寫信告訴我，不僅 Blade 被捕了，連當初擄走 Quenton 妻子的海盜們也落網了。那些海盜在地牢最底層的牢房裡度過了餘生，而 Blade 則在斷頭台的利刃下迎來了他的結局。~~「真是死得其所，你不覺得嗎？」")
            remove_answer("Blade")
        elseif response == "Paulette" then
            add_dialogue("「她是個相當可愛的姑娘，只是想法有些稚氣。我想她的父親並非此界之人。他說話帶著奇特的腔調，外貌也與大多數不列顛尼亞人大不相同。~~「不過你也很清楚，這片土地上有許多來自異界的人。我甚至聽說過傳聞，連不列顛王本人都是個異界來客。你能想像嗎。」她的臉上閃過一絲狡黠的神情。")
            remove_answer("Paulette")
        elseif response == "Trent" then
            remove_answer("Trent")
            var_0001 = true
            if get_flag(422) then
                add_dialogue("「那對戀人能重聚真是太好了。只盼 Quenton 也能迎來同樣的命運。」她的聲音充滿了期盼。")
                if not var_0000 then
                    add_answer("Quenton")
                end
            elseif get_flag(421) then
                if not get_flag(424) then
                    add_dialogue("「既然 Trent 已經從消沉中振作起來，我想是時候讓他打造那座將成為巫妖棺槨的靈魂之籠了。」她冷笑了一聲。~~「如果你想將這座城鎮從 Horance 的魔掌中解放出來，就去幫他一把吧。」")
                    if not var_0004 then
                        add_answer("巫妖 Horance")
                    end
                else
                    add_dialogue("「我感覺彷彿卸下了千斤重擔。對於你的所作所為，我實在感激不盡。然而，在靈魂之井被摧毀之前，我們都無法徹底擺脫巫妖的力量。」")
                    add_answer("靈魂之井")
                end
            else
                add_dialogue("「你必須善用他的牢籠來阻止那個巫妖。」")
            end
        elseif response == "Rowena" then
            remove_answer("Rowena")
            var_0002 = true
            if get_flag(422) then
                add_dialogue("「那對戀人能重聚真是太好了。只盼 Quenton 也能迎來同樣的命運。」她的聲音充滿了期盼。")
                if not var_0000 then
                    add_answer("Quenton")
                end
            elseif not get_flag(425) then
                add_dialogue("「你必須設法讓她擺脫巫妖的魅惑，哪怕只有片刻也好。我敢肯定，她是讓 Trent 恢復神智的關鍵。也許，如果你能找到一件她的貼身物品——比方說 Trent 送給她的東西——並帶去給她，或許就能破除她身上的魔咒。」")
            else
                add_dialogue("Mordra 女士微微皺起眉頭。「希望那個可憐的姑娘能再撐久一點，直到有人能把她帶離那個可怕的地方。」")
            end
        elseif response == "Caine" then
            if not get_flag(448) then
                add_dialogue("「他是個備受折磨的靈魂。他將城鎮的毀滅歸咎於自己。在他的妄想之中，他無時無刻不在感受著死亡時的烈焰焚身。然而，我認為這種狀態也賦予了他某種淨化與智慧。據說他甚至知曉生死之謎。」~~她露出了若有所思的神情。「無論如何，你必須從他那裡取得消滅巫妖的魔法藥劑。不過，我可以先將材料清單告訴你。」")
                add_answer("材料")
                set_flag(448, true)
                if not var_0004 then
                    add_answer("巫妖 Horance")
                end
                var_0003 = true
            else
                if not get_flag(424) then
                    add_dialogue("「你成功調配出那個魔法配方真是太好了；現在你必須將它與靈魂之籠一同使用，藉此消滅 Horance。」")
                    if not var_0004 then
                        add_answer("巫妖 Horance")
                    end
                else
                    add_dialogue("她的笑容更深了。「你把那個配方運用得十分出色。現在，我們必須找出摧毀靈魂之井的方法，徹底解放 Skara Brae。」")
                    if not var_0005 then
                        add_answer("靈魂之井")
                    end
                end
            end
            remove_answer("Caine")
        elseif response == "材料" then
            add_dialogue("「如果我告訴你，你務必記準確了。否則，當初我告訴那個該死的鎮長後發生的慘劇將會重演。我們 Skara Brae 的人已經沒有性命可丟了，但你的小命可寶貴得很！~~「用以消融巫妖所需的材料有：一瓶隱形藥水、一瓶治癒藥水，以及一小瓶曼陀羅精華——我屋子裡某處就放著一瓶。切記，只要『一』小瓶！」")
            remove_answer("材料")
        elseif response == "巫妖 Horance" then
            add_dialogue("「火災發生時，我正試圖消滅的便是那個該死的巫妖。法師 Horance 顯然在某天認定凡人的壽數不適合他，於是開始研究規避死亡的方法。最終，他找到了將自己轉化為不死族——一個永生不朽的——巫妖的配方。不幸的是，這場轉化加上他本就偏執的性格，將他變成了如今這副邪惡的怪物！~~「而正是他那邪惡的『黑暗侍奉』在支配著我們所有人！」")
            remove_answer("巫妖 Horance")
            add_answer("黑暗侍奉")
            var_0004 = true
        elseif response == "黑暗高塔" then
            add_dialogue("「黑暗高塔坐落於 Skara Brae 的西北角。它的構造有些古怪，因為我發現自己的魔法感知很難穿透那裡。~~就在那裡面，」她說，「你會找到靈魂之井。」")
            remove_answer("黑暗高塔")
            if not var_0005 then
                add_answer("靈魂之井")
            end
            var_0006 = true
        elseif response == "靈魂之井" then
            var_0005 = true
            add_dialogue("「靈魂之井是一件強大的神器，位於黑暗高塔後方，巫妖正是從那裡汲取力量的。死者的靈魂被囚禁於其中，註定要遭受 Horance 那貪得無厭的慾望所折磨。」她的神情流露出一絲痛苦。")
            if not var_0004 then
                add_answer("巫妖 Horance")
            end
            remove_answer("靈魂之井")
            var_0005 = true
        elseif response == "黑暗侍奉" then
            if not get_flag(424) then
                add_dialogue("Mordra 憤怒地說道：「每晚午夜鐘響之際，Skara Brae 的幽魂便會前往黑暗高塔，被用來為 Horance 灌注力量，維繫他那黑暗的存在。這件事發生時其他人都毫無察覺，但我卻能感受到，而且無力阻止自己。」")
                if not var_0006 then
                    add_answer("黑暗高塔")
                end
            else
                add_dialogue("「即便巫妖已經消亡，我們依然會被吸引到他舉行黑暗侍奉的地方。他必定是以誓約束縛了我們，並將其與靈魂之井的力量綁定在一起。噢，他是個何等狡詐的惡棍啊。」Mordra 的神情中夾雜著厭惡，以及對一位高明法師不情願的敬畏。")
                if not var_0005 then
                    add_answer("靈魂之井")
                end
            end
            remove_answer("黑暗侍奉")
        elseif response == "沒有人" then
            add_dialogue("「我明白了。那麼，你想談些什麼？」")
            clear_answers()
            restore_answers()
            break
        end
    end
    return
end