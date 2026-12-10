require "modules/helper"

local lpeg = require "lpeg"
local loc = lpeg.locale()

print(">>>> Aggregating Captures")

local p = (loc.space^0 * lpeg.C(loc.alpha^1))^0
testar(p:match("hello my world"))

print("> Flat table com For")

local all = {p:match("hello my world")}
for _, w in ipairs(all) do print(w) end


print("> Lista de assignments")
print("insira uma lista (no formato: a = b, c = d, a = d)")

local lista = io.read()
local spaces = loc.space^0
local name = lpeg.C(loc.alpha^1) * spaces
local comma = "," * spaces
local eq = "=" * spaces
local assign = name * (eq * name)^-1

local patt = spaces * (assign * (comma * assign)^0)^-1

print(anchored_match(patt, lista))
-- local results = { anchored_match(patt, lista) }

-- -- Se deu match, #results > 0
-- testar(#results > 0, table.concat(results, " "))

print("> Simple arithmetic expression (+ e -)")

local entrada = io.read()
local num = (loc.digit^1 / tonumber) * spaces
local opSoma = lpeg.C("+") * spaces
local opSub = lpeg.C("-") * spaces 
local operacoes = opSoma + opSub 

local exp = lpeg.Ct(spaces * num * (operacoes * num)^0) / avaliador_1

local resultado = anchored_match(exp, entrada)

print(resultado)