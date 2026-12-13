--- Best guess: Initiates a quest to deliver a sealed package to Elynor in Minoc, checking inventory and setting quest flags.
function quest_package_to_elynor_0849()
    if not get_flag(214) then
        add_dialogue("「我需要你將這份密封的包裹原封不動地交給 Minoc 友誼會分部的領袖 Elynor。一旦 Elynor 收到包裹，必會重賞於你，我以名譽保證。我能信任你辦妥此事嗎？」")
    else
        add_dialogue("「你重新考慮過這項任務了嗎？你願意將包裹送到 Minoc 交給 Elynor 嗎？」")
    end

    if ask_yes_no() then
        -- Take the package (shape 798) from Batlin and hand it to the Avatar.
        local package = find_object(-26, 798, -359, -359)
        if package then
            set_last_created(package)
        else
            -- Batlin should be carrying it; make one so the quest can't get stuck.
            -- It must match his: quality 1, with the contents (797, quality 8)
            -- inside, or Elynor won't recognise it.
            package = create_new_object(798)
            set_object_quality(package, 1)
            add_object_to_container(package, 797, 0, 8)
        end

        if give_last_created(-356) then
            add_dialogue("「好極了！拿去吧。你現在就必須啟程了！」")
            set_flag(143, true) -- has the package
            utility_set_party_quest_prop8_1041(200)
            abort()
        else
            give_last_created(-26)
            add_dialogue("「天哪！你的雙手拿滿了東西，根本拿不動這只盒子。請先卸下一些隨身物品吧。」")
            set_flag(215, true) -- agreed, but could not take it
            abort()
        end
    else
        add_dialogue("「聖者，我知道你曾歷經無數冒險。正如同你我都明白的，心靈的追尋往往是最令人畏懼也最難以捉摸的試煉。不要懼怕自己，聖者，因為正是這份恐懼阻礙了我們去做該做之事。等你重新考慮清楚後，我們再談這件事。明天再來向我詢問包裹的事吧。」")
        set_flag(214, true) -- declined for now
        abort()
    end
end
