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

print("> Arithmetic expression")

local function add (a, b) return a + b end
local function sub (a, b) return a - b end
local function mul (a, b) return a * b end
local function div (a, b) return a / b end

local entrada = io.read()
local num = (loc.digit^1 / tonumber) * spaces
local opA = lpeg.P("+") * lpeg.Cc(add) * spaces
local opS = lpeg.P("-") * lpeg.Cc(sub) * spaces
local opM = lpeg.P("*") * lpeg.Cc(mul) * spaces
local opD = lpeg.P("/") * lpeg.Cc(div) * spaces

local function avaliador_1(lst)
    local acc = lst[1]
    for i = 2, #lst, 2 do
        local op = lst[i]
        acc = op(acc, lst[i + 1])
    end
    return acc
end

local term = lpeg.Ct(num * ((opM + opD) * num)^0) / avaliador_1
local exp = lpeg.Ct(term * ((opA + opS) * term)^0) / avaliador_1

exp = spaces * exp

local resultado = anchored_match(exp, entrada)

print(resultado)