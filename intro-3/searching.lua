require "modules/helper"

local lpeg = require "lpeg"
local locale = lpeg.locale()

local space = locale.space^0
local word = locale.alpha^1

print(">>> Searching")
print("> Procurando a primeira ocorrência de uma palavra")
print("Digite o texto")
local s = io.read()
print("Digite a palavra que quer encontrar")
local palavra = io.read()

local p = lpeg.P(palavra)

local searchP = (1 - p)^0 * lpeg.Cp() * p
local result = anchored_match(searchP, s)

testar(result ~= nil, result)

print("> Identificando identificadores (sem ser palavra reservada - while, if, true)!")
print("Insira um id, considere um id no estilo regex: [a-z][a-zA-Z0-1_]* ")

local id = io.read()
local az = lpeg.R("az")
local reservadas = lpeg.P("while") + "if" + "true"
local patt = (az * (locale.alnum)^0) - (reservadas * -locale.alnum)

local result = anchored_match(patt, id)

testar(result ~= nil, result)

-- Uma alternativa:

-- rw = {"if", "then", "else", "while", "do", }
-- Using this list, the following loop builds reserved:
-- reserved = lpeg.P(false)
-- for _, w in ipairs(rw) do
-- reserved = reserved + w
-- end
-- reserved = reserved * -loc.alnum

print("> Lista de assignments")
print("insira uma lista (no formato: a = b, c = d, a = d)")

local lista = io.read()

local spaces = locale.space^0
local name = lpeg.C(locale.alpha^1) * spaces
local comma = "," * spaces
local eq = "=" * spaces

local assign = name * eq * name

local patt = spaces * (assign * (comma * assign)^0)^-1

local results = { anchored_match(patt, lista) }

-- Se deu match, #results > 0
testar(#results > 0, table.concat(results, " "))