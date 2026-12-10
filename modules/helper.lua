function anchored_match(patt, str)
    return patt:match(str)
end

function testar(validation, message)
    assert(validation, message)
    print("OK!", " - ", message)
end

function avaliador_1(list)
    local exp = list[1]
    for i = 2, #list, 2 do
        if list[i] == "+" then
            exp = exp + list[i + 1]
        else
            exp = exp - list[i + 1]
        end
    end
    return exp
end