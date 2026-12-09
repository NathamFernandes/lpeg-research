require "modules/helper"

local lpeg = require "lpeg"
local locale = lpeg.locale()

local space = locale.space^0
local word = locale.alpha^1

print(">>> Predicados")

print("> Primeiro predicado -> not predicate (-)")
print("Aceita apenas palavras que não possuem vogais")
local third_p = (word - lpeg.S("aeiou"))^1;
local third_s = io.read()

local resultado = anchored_match(third_p, third_s)

testar(resultado ~= nil, resultado)

print("> Segundo predicado -> and predicate (#)")
print("Aceita apenas palavras possuem vogais no início")
local fourth_p = #lpeg.S("aeiou") * lpeg.R("az"); 
local fourth_s = io.read()

local resultado = anchored_match(fourth_p, fourth_s)

testar(resultado ~= nil, resultado)