--- 巨蛇之島 NPC 繁體中文對話腳本 (ID=42, Flindo)
function npc_flindo_0042(eventid, objectref)
    if eventid == 1 then
        switch_talk_to(42)
        start_conversation()
        add_dialogue("「所以，你還活著！」 「當你的同伴以如此奇怪的狀態出現時，我還覺得納悶。」")
        add_dialogue("「我從沒想過有生之年能看到強大的月影城被貶低，但 Shamino 顯然輕易地辦到了。」")
        add_dialogue("「如果我是你，現在在街上我會小心點，")
        add_answer({"奇怪的狀態", "落魄的 Filbercio", "Hawk", "Kane", "Ensorcio", "Vasculio", "傳說", "再見"})
        while true do
            local answer = get_answer()
            if answer == "再見" or answer == "bye" then
                break
            elseif answer == "奇怪的狀態" then
                add_dialogue("「他現在自稱為無序災厄 Shamino( Shamino the Anarch )。」")
                add_dialogue("「在他的命令下，上可能變成下，進可能變成出。而且任何反對他的人都會倒大楣。他徹底瓦解了禁制令( Strictures )…外面現在簡直是個充滿魔法的瘋人院！」")
                remove_answer("奇怪的狀態")
            elseif answer == "落魄的 Filbercio" then
                add_dialogue("「當無序災厄 Shamino 接管時，他把 Filbercio 趕出了宮殿，讓他成了一個乞丐。」")
                add_dialogue("「不用說，這讓法師領主( MageLord )非常難以接受。 Filbercio 想跟你談談…也許身為 Shamino 的同伴，你能找到克服他力量的方法。」")
                add_dialogue("「去街上找 Filbercio 吧，")
                add_dialogue("。無序災厄 Shamino 已經下令，任何人都不准收留 Filbercio 或是以任何方式幫助他。」")
                remove_answer("落魄的 Filbercio")
            elseif answer == "Hawk" then
                add_dialogue("「那個吹牛大王！還敢稱自己是水手…哈！」")
                add_dialogue("「現在，我問問你…有什麼樣的船長會把我和又可憐又蠢的 Kane ——記住，我們可是付了錢的乘客——困在這個偏僻的小客棧裡，就因為一些…風暴？」")
                add_dialogue("「所以我去找了長矛兵…」")
                remove_answer("Hawk")
            elseif answer == "Kane" then
                add_dialogue("「去找一個正在跟鸚鵡說話的年輕小夥子。那就是他了。」")
                add_dialogue("「那無腦的傢伙居然沒常識到不知道要離 Ensorcio 遠一點。跑來問 Ensorcio 是不是法師，還有 Ensorcio 能不能幫他和 Ale 找到他失蹤的哥哥！」")
                add_dialogue("「 Kane 的腦袋連貓都不如！」")
                remove_answer("Kane")
            elseif answer == "Ensorcio" then
                add_dialogue("「如果世界上有人是你絕對應該避開的，那就是他了！」")
                add_dialogue("「法師們一直很納悶為什麼 Vasculio 會收 Ensorcio 做學徒。那種脾氣，對一個法師來說可不是好事。而且當你考慮到 Vasculio 的興趣…好吧，這足以讓人擔心了。」")
                add_dialogue("「然後發生了那件關於某位高階法師女兒的事…當法師議會( Council of Mages )介入並流放了 Ensorcio 時，沒有人感到驚訝——除了解 Ensorcio 本人之外！」")
                remove_answer("Ensorcio")
            elseif answer == "Vasculio" then
                add_dialogue("「別告訴我你沒聽過那個傳說！」")
                add_dialogue("「先說清楚，這一切發生的時候我還不在場。我甚至還沒出生… Ensorcio 可不像他外表看起來那麼年輕，畢竟他是個法師。但我父親常常談起這件事——那發生在他還只是個男孩的時候。」")
                remove_answer("Vasculio")
            elseif answer == "傳說" then
                add_dialogue("「好吧，很多年前，法師們做了大量的實驗。那時根本沒有像現在這麼多限制。」")
                add_dialogue("「 Vasculio 專精於死亡魔法。請注意，不是像 Mortegro 那樣。不， Vasculio 不想與死者交談…他想製造死亡。」")
                add_dialogue("「而且他一點也不在乎那是不是一種快速的死亡。總之，很快地他的『研究』連法師議會( Council of Mages )都感到不安。」")
                add_dialogue("「當議會去向 Vasculio 下達最後通牒時，他們發現他正在進行極其可怕的行為，因此判定他已經不再是人類了。」")
                remove_answer("傳說")
            else
                break
            end
        end
        end_conversation()
    end
end
