--- Ask the Avatar about combat preferences (enchantment vs valor, melee vs ranged).
--- Sets flag 350 when the Avatar prefers mystical enchantment.
function npc_shamino_combat_prefs_1011(party_members)
    save_answers()
    clear_answers()
    add_answer({"告辭", "武勇之力", "奧法魔力"})
    add_dialogue("「請告訴我一件事。自從我初習林野技藝以來，已過了許多年歲。此等技藝亦包含武藝之學，而我必須知道……聖者究竟偏好以奧秘魔法克敵制勝，抑或倚重體魄之力與武勇？」")

    local asked_again = false
    local discussed_women = false
    local finished_arms = false

    while true do
        local answer = get_answer()
        if type(answer) ~= "string" then
            answer = get_answer()
        end
        if type(answer) ~= "string" then
            break
        end
        local lower = string.lower(answer)

        if lower == "奧法魔力" then
            add_dialogue("「我早有預料！我對此等深奧之學毫無造詣，但待我們完成使命之後，或許也能聊聊魔法之道。」")
            set_flag(350, true)
            break
        elseif lower == "武勇之力" then
            add_dialogue("「我向來如此猜想！能與你同行實乃莫大榮幸。我定當潛心觀摩，畢竟你無疑是古往今來最偉大的戰士。」")
            add_dialogue("「待使命達成之日，我們定要暢敘各自的豐功偉績。告訴我，你更偏愛近身肉搏，還是遠程兵器？」")
            remove_answer({"武勇之力", "奧法魔力"})
            add_answer({"遠程兵器", "近身搏鬥"})
            set_flag(350, false)
            asked_again = false
        elseif lower == "近身搏鬥" then
            remove_answer("近身搏鬥")
            local qualifier = "而你看起來頗有擔當得起這等近身硬仗的男子氣概"
            if is_player_female() then
                qualifier = "於女子而言更是如此。不列顛尼亞的女子鮮少具備這般特質"
                discussed_women = true
            end
            add_dialogue("「此類兵器需要過人的膂力與膽識！我向來敬佩這般品格， " .. qualifier .. ".\"")
            add_dialogue("「不過我個人偏愛長弓。那是既古老又優雅的兵器，一張精良的 Yew 長弓往往比長劍更快放倒獵物。」")
            finished_arms = true
        elseif lower == "遠程兵器" then
            remove_answer("遠程兵器")
            add_dialogue("「我亦作此選擇。論及箭術，世間鮮少有人能與我匹敵。這需要敏銳的眼力與沉穩的雙手，在現今男子之中已屬罕見，於女子更是鳳毛麟角。可惜不列顛尼亞的女子竟無緣此道！」")
            discussed_women = true
            finished_arms = true
        elseif discussed_women then
            discussed_women = false
            -- Optional party push-back from a female companion if one is present.
            local speaker = nil
            if npc_id_in_party(5) then
                speaker = 5 -- Jaana
            elseif npc_id_in_party(8) then
                speaker = 8 -- Julia
            elseif npc_id_in_party(9) then
                speaker = 9 -- Katrina
            end
            if speaker then
                second_speaker(speaker, 0, "「林野大師，還請慎言。」")
                add_dialogue("「我絕非指在座諸位雅士！你自是不列顛尼亞的翹楚，亦是巾幗不讓鬚眉的奇女子。」")
                second_speaker(speaker, 0, "「算你說話得體。唉！如今習武的女子實在太少了。」")
            end
        elseif finished_arms then
            break
        elseif lower == "告辭" then
            if not asked_again then
                add_dialogue("「拜託了，聖者，我實在非知道不可。」")
                asked_again = true
            else
                break
            end
        end
    end
    restore_answers()
end
