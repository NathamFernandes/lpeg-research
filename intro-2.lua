require "modules/helper"

local lpeg = require "lpeg"
local io = require "io"

-- raising patterns

print(">>> Raising patterns (^)")
print("0 ou mais a's")

local p = lpeg.P("a")^0;

print(p:match("a"))
print(p:match("b"))
print(p:match("aa"))
print(p:match("  "))

print("dois ou mais abc's")

local p = lpeg.P("abc")^2;
 
print(p:match("a"))
print(p:match("abc"))
print(p:match("aabc"))
print(p:match("aaaaabcabc"))
print(p:match("abcabc"))
print(p:match("abcabcabc"))
print(p:match("abc     abc  abc"))
print(p:match("abc   aa  abca  abc"))

print("um elefante incomoda muita gente. N elefantes incomada N vezes mais.")

print("Quantos elefantes?")

local e = io.read()

local p = lpeg.P("incomoda ")^e;

local frase = io.read()

print(p:match(frase))

print("raising with negative numbers")

print("expressar numeros negativos ou positivos")

local new_p = lpeg.P("-")^-1 * lpeg.R("09")^1

print(new_p:match("-10"))
print(new_p:match("10"))
print(new_p:match("0"))
print(new_p:match(""))
print(new_p:match("-11111"))
print(new_p:match("-a"))
print(new_p:match("a"))

print(">> ordered choice")

local ordered = (lpeg.P(1) - "o")^0 * lpeg.P("o") * lpeg.P("b")^-1 * "aaa"

print(ordered:match("oaaa"))

