function anchored_match(patt, str)
    return patt:match(str)
end

function testar(validation, message)
    assert(validation, message)
    print("OK!", " - ", message)
end